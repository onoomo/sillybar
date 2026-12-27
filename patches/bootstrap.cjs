// Mobile entry point: invoked by JNI node::Start with argv:
//   node <bootstrap.cjs> <port> <session>
// Bootstraps SillyTavern's ESM server.js with the correct argv.
// ST-NOICU-5
'use strict';
const path = require('node:path');
const fs = require('node:fs');

// ── [ST opt] Node 堆内存上限（保守值，防大量角色卡时内存峰值）──────
// 用 try/catch 包裹：即使精简版 nodejs-mobile 不支持 v8 模块或该 flag，
// 也只是跳过，绝不影响服务启动。512MB 是移动端安全值，避免被系统低内存杀进程。
try {
    const v8 = require('node:v8');
    if (v8 && typeof v8.setFlagsFromString === 'function') {
        v8.setFlagsFromString('--max-old-space-size=512');
        console.log('[ST opt] V8 heap cap set to 512MB');
    }
} catch (e) {
    try { console.log('[ST opt] heap cap skipped: ' + (e && e.message ? e.message : String(e))); } catch (e2) {}
}

// ── [ST opt] 日志瘦身：普通日志只进 logcat，只有 ERROR/WARN 才写盘 ──
// 原版每条 log 都 appendFileSync 同步写 bootstrap-trace.log，启动阶段十余次
// 同步磁盘 IO 拖慢启动。改为仅错误/警告落盘，正常日志仍进 logcat 便于排障。
function log(tag, msg) {
    const line = '[' + tag + '] ' + msg;
    try { console.log(line); } catch (e) {}
    if (tag === 'ERROR' || tag === 'WARN') {
        try { fs.appendFileSync(path.join(__dirname, 'bootstrap-trace.log'), line + '\n'); } catch (e) {}
    }
}

log('boot', 'bootstrap.cjs started, raw argv=' + JSON.stringify(process.argv));
log('boot', 'process.version=' + process.version + ' __dirname=' + __dirname);

const port = parseInt(process.argv[2], 10) || 8000;
const session = process.argv[3] || '';

// Build the argv that SillyTavern's yargs parser expects (hideBin drops first 2).
process.argv = [
  process.argv[0],
  path.join(__dirname, 'server.js'),
  '--port', String(port),
  '--listen', 'true',
  '--listenAddressIPv4', '0.0.0.0',
  '--listenAddressIPv6', '[::1]',
  '--enableIPv6', 'false',
  '--browserLaunchEnabled', 'false',
];
process.env.NODE_ENV = process.env.NODE_ENV || 'production';
if (session) process.env.ST_SESSION = session;
log('boot', 'rewritten argv=' + JSON.stringify(process.argv));

// ── nodejs-mobile 精简 ICU 兼容 ────────────────────────────────────
// nodejs-mobile 的 Node 未编译完整 ICU，TextDecoder 传入 fatal:true 会抛
// ERR_NO_ICU。@jsquash/png、tiktoken、isomorphic-git 等依赖在模块顶层就
// new TextDecoder(..., { fatal: true })，会让整个 ESM 加载直接失败。
// 这里在加载 server.js 之前把全局 TextDecoder 换成薄包装，静默丢弃 fatal。
// fatal 只决定非法 UTF-8 是否抛错，丢弃后由 U+FFFD 替换，不影响酒馆功能。
(function patchTextDecoderForNoICU() {
  try {
    const Native = globalThis.TextDecoder;
    if (typeof Native !== 'function') return;
    let noIcu = false;
    try { new Native('utf-8', { fatal: true }); } catch (e) { noIcu = true; }
    if (!noIcu) return;
    const Shim = class TextDecoderNoICU extends Native {
      constructor(label, options) {
        if (options && typeof options === 'object' && options.fatal) {
          const safe = Object.assign({}, options);
          delete safe.fatal;
          super(label, safe);
        } else {
          super(label, options);
        }
      }
    };
    globalThis.TextDecoder = Shim;
    // 兼容 module.require('util').TextDecoder 这类 fallback 写法
    try {
      const util = require('node:util');
      if (util.TextDecoder === Native) util.TextDecoder = Shim;
    } catch (e) {}
    log('boot', 'TextDecoder patched: ignored unsupported fatal option (no-ICU build)');
  } catch (e) {
    log('WARN', 'TextDecoder patch skipped: ' + (e && e.stack ? e.stack : String(e)));
  }
})();

// ── no-ICU Node 兼容：Unicode 属性转义正则 ─────────────────────────────────
// sillytavern-transformers 的 tokenizer 与 tts 的 kokoro bundle 顶层含
//   /^\p{Cc}|\p{Cf}|\p{Co}|\p{Cs}$/u
// no-ICU 的 nodejs-mobile 18 解析该正则字面量即抛 SyntaxError（Invalid property name），
// 导致 server.js 的 ESM 加载链整体失败 -> 「酒馆服务已退出 code=0」。
// 这里在 import('./server.js') 之前，把这些文件里的正则替换为等价的显式 UTF-16 范围判断
// （逐字符正则，语义相同：仅当 char 属于 Cc/Cf/Co/Cs 时为 true），不依赖 ICU。
// 替换用字符串 split/join，避免本文件自身出现 \p{} 字面量而在解析期崩溃。
// 幂等：替换后不再含原串，二次启动跳过。
(function patchUnicodePropertyRegexForNoICU() {
  var files = [
    'node_modules/sillytavern-transformers/dist/transformers.js',
    'node_modules/sillytavern-transformers/dist/transformers.min.js',
    'node_modules/sillytavern-transformers/src/tokenizers.js',
    'public/scripts/extensions/tts/lib/kokoro.web.js'
  ];

  // ── [冷启动提速] 指纹缓存：原版每次启动都同步 readFileSync 这 4 个大 JS 文件做
  // indexOf，即便早已打过补丁也照读不误（transformers/kokoro 可达数 MB，低速
  // eMMC 上耗时明显）。改为仅 stat 5 个文件的 size+mtimeMs 与 .st_noicu4.done
  // 比对；一致则直接跳过全部读取，runtime 升级/重装导致指纹变化时自动重新校验打补丁。
  var marker = path.join(__dirname, '.st_noicu4.done');
  var watch = files.concat(['bootstrap.cjs']);
  function fingerprint() {
    return watch.map(function (rel) {
      try {
        var st = fs.statSync(path.join(__dirname, rel));
        return [st.size, st.mtimeMs || 0];
      } catch (e) { return null; }
    });
  }
  try {
    var cached = JSON.parse(fs.readFileSync(marker, 'utf8'));
    var now = fingerprint();
    if (cached && cached.v === 'ST-NOICU-4' && cached.files &&
        cached.files.length === now.length &&
        cached.files.every(function (f, i) {
          return (!f && !now[i]) ||
                 (f && now[i] && f[0] === now[i][0] && f[1] === now[i][1]);
        })) {
      log('boot', 'no-ICU regex patch cached (skipped file reads)');
      return;
    }
  } catch (e) {}

  // 原正则文本（用反斜杠拼接，源码中不出现完整 \p{} 字面量）
  var bs = String.fromCharCode(92); // backslash
  var OLD = '/' + '^' + bs + 'p{Cc}|' + bs + 'p{Cf}|' + bs + 'p{Co}|' + bs + 'p{Cs}' + '$/u';
  // 等价的显式范围判断：Cc=00..1F,7F..9F; Cf 常见区; Co=E000..F8FF; Cs=D800..DFFF
  // 替换为带 .test 方法的对象，调用方 /regex/.test(c) 原样保留即可工作。
  var NEW = '{test:function(c){var n=c.charCodeAt(0);return ' +
    '(n>=0&&n<=31)||(n>=127&&n<=159)||n===173||' +
    '(n>=0x200B&&n<=0x200F)||(n>=0x202A&&n<=0x202E)||' +
    '(n>=0x2060&&n<=0x206F)||n===0xFEFF||' +
    '(n>=0xD800&&n<=0xDFFF)||(n>=0xE000&&n<=0xF8FF)}}';
  // [ST-NOICU-3] 第二组：cl100k BPE 分词正则 /'s|...\p{L}+|\p{N}+.../gu。
  // sillytavern-transformers 的 tokenizer 顶层 new RegExp 字面量含 \p{L}\p{N}，
  // no-ICU 解析期即抛 SyntaxError(Invalid property name)，导致 server.js ESM 加载失败
  // ->「酒馆服务已退出 code=0」。替换为显式 Unicode 范围的等价正则，语义一致。
  // 同样用 bs 拼接，源码不出现 \p{} 字面量。
  var BPE_OLD = '/' + "'s|'t|'re|'ve|'m|'ll|'d| ?" + bs + 'p{L}+| ?' + bs + 'p{N}+| ?[^' +
    bs + 's' + bs + 'p{L}' + bs + 'p{N}]+|' + bs + 's+(?!' + bs + 'S)|' + bs + 's+/gu';
  var LR = 'A-Za-z' + bs + 'u00C0-' + bs + 'u02FF' + bs + 'u0370-' + bs + 'u1FFF' +
    bs + 'u2C00-' + bs + 'uD7FF' + bs + 'uF900-' + bs + 'uFDCF' + bs + 'uFDF0-' + bs + 'uFFFD';
  var NR = '0-9' + bs + 'u0660-' + bs + 'u0669' + bs + 'u06F0-' + bs + 'u06F9' + bs + 'uFF10-' + bs + 'uFF19';
  var BPE_NEW = '/' + "'s|'t|'re|'ve|'m|'ll|'d| ?[" + LR + ']+| ?[' + NR + ']+| ?[^' +
    bs + 's' + LR + NR + ']+|' + bs + 's+(?!' + bs + 'S)|' + bs + 's+/gu';

  var changed = 0;
  files.forEach(function (rel) {
    try {
      var abs = path.join(__dirname, rel);
      if (!fs.existsSync(abs)) return;
      var src = fs.readFileSync(abs, 'utf8');
      var patched = src;
      // 组1：控制字符正则 /^\p{Cc}...$/u -> __ST_ISCNTRL__
      if (patched.indexOf(OLD) >= 0) {
        var p1 = patched.split(OLD + '.test').join('__ST_ISCNTRL__.test');
        if (p1 === patched) p1 = patched.split(OLD).join('__ST_ISCNTRL__');
        if (p1 !== patched) {
          var fn = 'var __ST_ISCNTRL__=' + NEW + ';';
          if (p1.indexOf('var __ST_ISCNTRL__=') < 0) p1 = fn + '\n' + p1;
          patched = p1;
          log('boot', 'patched control regex in ' + rel);
        }
      }
      // 组2：cl100k BPE 正则 -> 显式 Unicode 范围（幂等：替换后不再含原串）
      if (patched.indexOf(BPE_OLD) >= 0) {
        patched = patched.split(BPE_OLD).join(BPE_NEW);
        log('boot', 'patched BPE regex in ' + rel);
      }
      if (patched === src) return;
      fs.writeFileSync(abs, patched, 'utf8');
      changed++;
    } catch (e) {
      log('WARN', 'no-ICU regex patch skipped for ' + rel + ': ' + (e && e.message ? e.message : String(e)));
    }
  });
  if (changed) log('boot', 'no-ICU unicode regex patched in ' + changed + ' file(s)');
  // 记录打补丁后的文件指纹，供下次冷启动零读取跳过
  try {
    fs.writeFileSync(marker, JSON.stringify({ v: 'ST-NOICU-4', files: fingerprint() }), 'utf8');
  } catch (e) {
    log('WARN', 'no-ICU patch marker skipped: ' + (e && e.message ? e.message : String(e)));
  }
})();

// ── [扩展延迟加载] 首屏只激活核心内置扩展，重型/第三方扩展空闲后分批加载 ──
// 原版 public/scripts/extensions.js 的 activateExtensions() 逐个 await 串行激活
// 所有扩展，且被 script.js 首屏 await；装的扩展越多，首屏白屏/卡住越久。
// 这里在 server 启动前给前端 extensions.js 打一次幂等补丁：
//   1) activateExtensions(__stOnly) 增加批次白名单过滤，依赖判定仍基于完整 manifests；
//   2) loadExtensionSettings 中先 await 核心扩展，页面 load 后用 requestIdleCallback
//      每批 2 个激活 tts/vectors/translate/stable-diffusion/third-party 等重型扩展。
// 回退：浏览器控制台执行 localStorage.setItem('__st_ext_defer', '0') 后刷新即可恢复原版行为。
(function patchExtensionLazyLoad() {
  var rel = 'public/scripts/extensions.js';
  var abs = path.join(__dirname, rel);
  var marker = path.join(__dirname, '.st_extdefer1.done');
  var watch = [rel, 'bootstrap.cjs'];
  function fingerprint() {
    return watch.map(function (f) {
      try {
        var st = fs.statSync(path.join(__dirname, f));
        return [st.size, st.mtimeMs || 0];
      } catch (e) { return null; }
    });
  }
  try {
    var cached = JSON.parse(fs.readFileSync(marker, 'utf8'));
    var now = fingerprint();
    if (cached && cached.v === 'ST-EXTDEFER-1' && cached.files &&
        cached.files.length === now.length &&
        cached.files.every(function (f, i) {
          return (!f && !now[i]) ||
                 (f && now[i] && f[0] === now[i][0] && f[1] === now[i][1]);
        })) {
      log('boot', 'extension lazy-load patch cached (skipped file read)');
      return;
    }
  } catch (e) {}

  try {
    if (!fs.existsSync(abs)) return;
    var src = fs.readFileSync(abs, 'utf8');
    if (src.indexOf('__ST-EXT-DEFER') >= 0) {
      log('boot', 'extension lazy-load patch already present');
    } else {
      var A = 'async function activateExtensions() {';
      var B = '    for (let entry of extensions) {\n        const name = entry[0];';
      var C = '    if (versionChanged && enableAutoUpdate) {\n        await autoUpdateExtensions(false);\n    }\n\n    await activateExtensions();';
      if (src.indexOf(A) < 0 || src.indexOf(B) < 0 || src.indexOf(C) < 0) {
        log('WARN', 'extension lazy-load patch anchors not found, skipped (runtime version mismatch)');
        return;
      }
      var patched = src.replace(A, 'async function activateExtensions(__stOnly) {');
      patched = patched.replace(B,
        '    for (let entry of extensions) {\n' +
        '        if (__stOnly && !__stOnly.has(entry[0])) continue; // __ST-EXT-DEFER\n' +
        '        const name = entry[0];');
      var deferBlock = [
        '    // __ST-EXT-DEFER: 首屏先激活核心扩展，重型/第三方扩展空闲后分批激活',
        '    await (async () => {',
        '        const DEFER = /^(tts|vectors|translate|stable-diffusion|third-party\\/)/;',
        '        let enabled = true;',
        '        try { enabled = localStorage.getItem(\'__st_ext_defer\') !== \'0\'; } catch (e) {}',
        '        const allNames = Object.keys(manifests);',
        '        const deferredSet = new Set(enabled ? allNames.filter(n => DEFER.test(n)) : []);',
        '        for (const n of allNames) {',
        '            if (deferredSet.has(n)) continue;',
        '            const deps = manifests[n] && manifests[n].dependencies;',
        '            if (Array.isArray(deps) && deps.some(d => deferredSet.has(d))) deferredSet.add(n);',
        '        }',
        '        const deferred = allNames.filter(n => deferredSet.has(n));',
        '        if (!deferred.length) return await activateExtensions();',
        '        const immediate = new Set(allNames.filter(n => !deferredSet.has(n)));',
        '        await activateExtensions(immediate);',
        '        const queue = deferred.slice();',
        '        const runBatch = () => {',
        '            const batch = queue.splice(0, 2);',
        '            if (!batch.length) return;',
        '            return activateExtensions(new Set(batch))',
        '                .catch(e => console.warn(\'[ST-EXT-DEFER] batch failed\', e))',
        '                .finally(() => { if (queue.length) schedule(); });',
        '        };',
        '        const schedule = () => {',
        '            const fire = () => {',
        '                if (typeof requestIdleCallback === \'function\') requestIdleCallback(runBatch, { timeout: 2000 });',
        '                else setTimeout(runBatch, 0);',
        '            };',
        '            if (document.readyState === \'complete\') fire();',
        '            else window.addEventListener(\'load\', fire, { once: true });',
        '        };',
        '        schedule();',
        '        console.log(\'[ST-EXT-DEFER] immediate=\' + immediate.size + \', deferred=\' + deferred.length);',
        '    })();'
      ].join('\n');
      patched = patched.replace(C,
        '    if (versionChanged && enableAutoUpdate) {\n        await autoUpdateExtensions(false);\n    }\n\n' + deferBlock);
      fs.writeFileSync(abs, patched, 'utf8');
      log('boot', 'extension lazy-load patch applied to ' + rel);
    }
    fs.writeFileSync(marker, JSON.stringify({ v: 'ST-EXTDEFER-1', files: fingerprint() }), 'utf8');
  } catch (e) {
    log('WARN', 'extension lazy-load patch skipped: ' + (e && e.stack ? e.stack : String(e)));
  }
})();

// ── [角色卡延迟加载] 后端 shallow 浅加载 + 首屏并行拉取角色列表 ──
// 原版 firstLoadInit() 串行 await getCharacters() 后才执行 getBackgrounds /
// initTokenizers / initWelcomeScreen / initScrapers 等，且 /api/characters/all
// 默认返回每张卡的完整 JSON，角色多时网络 + DOMPurify + printCharacters 阻塞首屏。
// 这里在 server 启动前打两处幂等补丁：
//   1) src/endpoints/characters.js: performance.lazyLoadCharacters 默认 true
//      （/all 仅返回列表所需浅字段；选中角色时前端 unshallowCharacter →
//      /api/characters/get 按需拉完整卡；config.yaml 显式设 false 可关闭）
//   2) public/script.js: firstLoadInit 中 getCharacters() 与后续初始化并行，
//      在 initLoaderHandle.hide() / APP_READY 之前 await 汇合，语义不变但省去串行等待
(function patchCharacterLazyLoad() {
  var jobs = [
    {
      rel: 'src/endpoints/characters.js',
      from: "const useShallowCharacters = !!getConfigValue('performance.lazyLoadCharacters', false, 'boolean');",
      to: "// __ST_CHAR_LAZY: 默认开启角色卡浅加载（config.yaml 显式设 false 可关闭）\n" +
          "const useShallowCharacters = getConfigValue('performance.lazyLoadCharacters', true, 'boolean') !== false;"
    },
    {
      rel: 'public/script.js',
      from: '    await getCharacters();\n    await getBackgrounds();',
      to: '    // __ST_CHAR_LAZY: 角色列表与后续首屏初始化并行，后端 shallow 减小传输与解析\n' +
          "    const __stCharactersPromise = getCharacters().catch(function (e) { console.error('[ST char lazy] getCharacters failed', e); });\n" +
          '    await getBackgrounds();'
    },
    {
      rel: 'public/script.js',
      from: '    await initLoaderHandle.hide();\n    await fixViewport();',
      to: '    await __stCharactersPromise;\n    await initLoaderHandle.hide();\n    await fixViewport();'
    }
  ];
  var watched = ['src/endpoints/characters.js', 'public/script.js', 'bootstrap.cjs'];
  var marker = path.join(__dirname, '.st_charlazy1.done');
  function fingerprint() {
    return watched.map(function (f) {
      try {
        var st = fs.statSync(path.join(__dirname, f));
        return [st.size, st.mtimeMs || 0];
      } catch (e) { return null; }
    });
  }
  try {
    var cached = JSON.parse(fs.readFileSync(marker, 'utf8'));
    var now = fingerprint();
    if (cached && cached.v === 'ST-CHARLAZY-1' && cached.files &&
        cached.files.length === now.length &&
        cached.files.every(function (f, i) {
          return (!f && !now[i]) ||
                 (f && now[i] && f[0] === now[i][0] && f[1] === now[i][1]);
        })) {
      log('boot', 'character lazy-load patch cached (skipped file reads)');
      return;
    }
  } catch (e) {}

  try {
    var byRel = {};
    jobs.forEach(function (j) { (byRel[j.rel] = byRel[j.rel] || []).push(j); });
    var allOk = true;
    Object.keys(byRel).forEach(function (rel) {
      var abs = path.join(__dirname, rel);
      if (!fs.existsSync(abs)) { allOk = false; return; }
      var src = fs.readFileSync(abs, 'utf8');
      if (src.indexOf('__ST_CHAR_LAZY') >= 0) {
        log('boot', 'character lazy-load patch already present in ' + rel);
        return;
      }
      var patched = src;
      byRel[rel].forEach(function (j) {
        if (patched.indexOf(j.from) < 0) allOk = false;
        else patched = patched.replace(j.from, j.to);
      });
      if (patched !== src) {
        fs.writeFileSync(abs, patched, 'utf8');
        log('boot', 'character lazy-load patch applied to ' + rel);
      }
    });
    if (!allOk) {
      log('WARN', 'character lazy-load patch anchors incomplete, marker not written');
      return;
    }
    fs.writeFileSync(marker, JSON.stringify({ v: 'ST-CHARLAZY-1', files: fingerprint() }), 'utf8');
  } catch (e) {
    log('WARN', 'character lazy-load patch skipped: ' + (e && e.stack ? e.stack : String(e)));
  }
})();

// ── [首页开关同步] 读取原生首页写入的 home_flags/*.flag，生成前端可访问的 JSON ──
// 首页 HomeActivity 把夜间/懒加载等开关写到 SillyTavern/home_flags/*.flag，
// 这里转成 public/home_flags.json，前端 lan_button.js 启动时 fetch 后同步 localStorage。
(function syncHomeFlags() {
  try {
    var flagsDir = path.join(__dirname, 'home_flags');
    var out = {};
    var map = {
      night: '__st_night', img_lazy: '__st_img_lazy', bg_save: '__st_bg_save',
      chat_cv: '__st_chat_cv', enter_send: '__st_enter_send'
    };
    if (fs.existsSync(flagsDir)) {
      fs.readdirSync(flagsDir).forEach(function (name) {
        if (!name.endsWith('.flag')) return;
        var key = name.slice(0, -5);
        if (!map[key]) return;
        try {
          var v = fs.readFileSync(path.join(flagsDir, name), 'utf8').trim();
          out[map[key]] = v === '1' ? '1' : '0';
        } catch (e) {}
      });
    }
    var pub = path.join(__dirname, 'public');
    if (fs.existsSync(pub)) {
      fs.writeFileSync(path.join(pub, 'home_flags.json'), JSON.stringify(out), 'utf8');
      log('boot', 'home_flags.json written: ' + Object.keys(out).length + ' flags');
    }
  } catch (e) {
    log('WARN', 'syncHomeFlags skipped: ' + (e && e.message ? e.message : String(e)));
  }
})();

const serverPath = path.join(__dirname, 'server.js');
log('boot', 'server.js exists=' + fs.existsSync(serverPath));

// Keep the event loop alive while the dynamic import settles. nodejs-mobile's
// node::Start can otherwise return 0 before an un-awaited import() resolves.
const keepAlive = setInterval(() => {}, 1 << 30);

import('./server.js').then(() => {
  log('boot', 'server.js imported OK');
  clearInterval(keepAlive);
}).catch((err) => {
  log('ERROR', 'Bootstrap failed: ' + (err && err.stack ? err.stack : String(err)));
  clearInterval(keepAlive);
  process.exitCode = 1;
});
