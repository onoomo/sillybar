// Mobile entry point: invoked by JNI node::Start with argv:
//   node <bootstrap.cjs> <port> <session>
// Bootstraps SillyTavern's ESM server.js with the correct argv.
// ST-NOICU-3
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
