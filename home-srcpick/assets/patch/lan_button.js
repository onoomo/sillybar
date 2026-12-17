/*
 * 局域网设置 —— 集成进酒馆原生「Recent Chats Settings」弹窗。
 * 从 assets 注入，升级 APK 即生效，不修改 runtime 目录里的酒馆源码。
 * 依赖 qrcode-lib.js 提供的全局 qrcode() 与 Java 桥 window.STLan。
 * 三个分栏（外部存储权限 / 存储瘦身 / 局域网访问）均可点击标题展开或收起，
 * 整个注入区带独立滚动条，避免长内容被弹窗截断。
 */
(function () {
'use strict';
if (window.__stLanPopupInstalled) return;
window.__stLanPopupInstalled = true;

// 注入滚动条样式（只注入一次）
try {
    if (!document.getElementById('__st_scroll_style')) {
        var st = document.createElement('style');
        st.id = '__st_scroll_style';
        st.textContent = '#__st_root::-webkit-scrollbar{width:6px;}'
            + '#__st_root::-webkit-scrollbar-thumb{background:rgba(140,140,150,.55);border-radius:3px;}'
            + '#__st_root::-webkit-scrollbar-track{background:transparent;}';
        (document.head || document.documentElement).appendChild(st);
    }
} catch (e) {}

// ===== 界面 / 体验优化（纯前端，零 dex 改动）=====
var __stFontScale = 1;
var __stAnimOff = false;
var __stChatCv = true;     // 长对话防卡顿：content-visibility 跳过离屏消息渲染
var __stEnterSend = true;  // 回车发送：Enter 直接发送（移动端原版默认关闭）
var __stBgSave = true;     // 后台省电：切后台暂停动画与轮询
var __stNight = false;     // 夜间模式
var __stImgLazy = true;    // 图片懒加载
var __stBgHidden = false;
// 占位图：由构建脚本从 patches/图片/placeholder.svg 生成的 data URI 替换此标记
var __stPlaceholder = 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIxMjAiIGhlaWdodD0iMTIwIiB2aWV3Qm94PSIwIDAgMTIwIDEyMCI+CiAgPHJlY3Qgd2lkdGg9IjEyMCIgaGVpZ2h0PSIxMjAiIGZpbGw9IiMyYjJiMzAiLz4KICA8Y2lyY2xlIGN4PSI0MiIgY3k9IjQwIiByPSIxMSIgZmlsbD0iIzZiNmI3MyIvPgogIDxwYXRoIGQ9Ik0xOCA5NiBMNTAgNTggTDcwIDgwIEw4NCA2NCBMMTA0IDk2IFoiIGZpbGw9IiM2YjZiNzMiLz4KPC9zdmc+Cg==';
function __stFlagOn(key) { try { return localStorage.getItem(key) !== '0'; } catch (e) { return true; } }
try {
    __stFontScale = parseFloat(localStorage.getItem('__st_ui_font_scale') || '1');
    if (isNaN(__stFontScale) || __stFontScale < 0.8 || __stFontScale > 1.3) __stFontScale = 1;
    __stAnimOff = localStorage.getItem('__st_ui_anim_off') === '1';
    __stChatCv = __stFlagOn('__st_chat_cv');
    __stEnterSend = __stFlagOn('__st_enter_send');
    __stBgSave = __stFlagOn('__st_bg_save');
    __stNight = localStorage.getItem('__st_night') === '1';
    __stImgLazy = __stFlagOn('__st_img_lazy');
} catch (e) {}

// [首页开关同步] 定时轮询 home_flags.json：首页改开关会即时重建该文件，
// 这样酒馆服务在后台跑着时，首页改的开关也能秒级生效（不必重启应用）。
// 只在有 flag 时覆盖（首页没动过的开关沿用前端旧值），避免清掉用户在酒馆内的设置。
var __stHomeFlagsSig = '';
function __stSyncHomeFlags() {
    try {
        if (!window.jQuery || !jQuery.ajax) return;
        jQuery.ajax({ url: '/home_flags.json', dataType: 'json', cache: false, timeout: 3000 })
            .done(function (flags) {
                if (!flags || typeof flags !== 'object') return;
                var keys = ['__st_night', '__st_img_lazy', '__st_bg_save', '__st_chat_cv', '__st_enter_send'];
                // 内容签名：无变化就不重复应用，避免抖动
                var sig = '';
                keys.forEach(function (k) { sig += k + '=' + (typeof flags[k] === 'string' ? flags[k] : '-') + ';'; });
                if (sig === __stHomeFlagsSig) return;
                __stHomeFlagsSig = sig;
                keys.forEach(function (k) {
                    if (typeof flags[k] === 'string') {
                        try { localStorage.setItem(k, flags[k]); } catch (e) {}
                    }
                });
                __stNight = localStorage.getItem('__st_night') === '1';
                __stImgLazy = __stFlagOn('__st_img_lazy');
                __stBgSave = __stFlagOn('__st_bg_save');
                __stChatCv = __stFlagOn('__st_chat_cv');
                __stEnterSend = __stFlagOn('__st_enter_send');
                applyUiOptions();
            }).fail(function () {});
    } catch (e) {}
}
__stSyncHomeFlags();
setInterval(__stSyncHomeFlags, 1500);

function applyUiOptions() {
    // SillyTavern 自带 --fontScale 变量，改它即可全局缩放字号，零副作用
    try { document.documentElement.style.setProperty('--fontScale', String(__stFontScale)); } catch (e) {}
    try {
        if (document.body) {
            if (__stAnimOff) document.body.classList.add('__st_no_anim');
            else document.body.classList.remove('__st_no_anim');
            if (__stChatCv) document.body.classList.add('__st_chat_cv');
            else document.body.classList.remove('__st_chat_cv');
            if (__stBgSave && __stBgHidden) document.body.classList.add('__st_bg_pause');
            else document.body.classList.remove('__st_bg_pause');
            if (__stNight) {
                document.body.classList.add('__st_night');
                document.body.classList.remove('__st_day');
            } else {
                document.body.classList.add('__st_day');
                document.body.classList.remove('__st_night');
            }
        }
    } catch (e) {}
}
applyUiOptions();

// 回车发送：捕获阶段拦截，Enter(无 shift/ctrl/alt/composing) 触发发送按钮。
// 移动端原版 shouldSendOnEnter() 恒为 false，故由本开关接管，不与原生逻辑冲突。
try {
    document.addEventListener('keydown', function (e) {
        if (!__stEnterSend) return;
        if (e.isComposing || e.shiftKey || e.ctrlKey || e.altKey || e.metaKey || e.key !== 'Enter') return;
        var ae = document.activeElement;
        if (!ae || ae.id !== 'send_textarea') return;
        var btn = document.getElementById('send_but');
        if (!btn || btn.classList.contains('displayNone')) return;
        e.preventDefault();
        btn.click();
    }, true);
} catch (e) {}

// 后台省电：切到后台暂停所有 CSS 动画并降低轮询；回到前台恢复
try {
    document.addEventListener('visibilitychange', function () {
        __stBgHidden = !!document.hidden;
        applyUiOptions();
    });
} catch (e) {}

// ===== 图片懒加载：离屏图片先占位，进入视口（提前 300px）再恢复真实 src =====
// 只处理角色卡缩略图 / 聊天图片等普通 <img>；不动 data: URI 与已加载完成的图。
var __stLazyIO = null;
try {
    if ('IntersectionObserver' in window) {
        __stLazyIO = new IntersectionObserver(function (entries) {
            for (var i = 0; i < entries.length; i++) {
                var en = entries[i];
                if (!en.isIntersecting) continue;
                var im = en.target;
                var real = im.getAttribute('data-st-lazy-src');
                if (real) {
                    im.src = real;
                    im.removeAttribute('data-st-lazy-src');
                    im.classList.remove('__st_lazy_pending');
                }
                try { __stLazyIO.unobserve(im); } catch (e) {}
            }
        }, { rootMargin: '300px 0px' });
    }
} catch (e) {}

// ===== 流畅设置：省电模式（精细版，对齐手机酒馆 mt-calm）=====
// 只暂停"无限循环"的装饰动画（美化里一直动的发光/呼吸/变色），保留加载转圈、
// 生成中的提示动画——截图里明确"加载、生成中的转圈不受影响"。与 __stAnimOff
// （全局把动画时长压到 0）相互独立，二者可同时存在互不干扰。
var __stCalmOn = true;
try { __stCalmOn = localStorage.getItem('mt-calm') !== 'off'; } catch (e) {}
var __stCalmPaused = [];
var __stCalmKEEP = '.fa-spin,.fa-spinner,.fa-pulse,.fa-circle-notch,.fa-hourglass-half,#mes_stop,.typing_indicator,[class*="spinner"],[class*="loading"],[class*="loader"]';
function __stCalmShouldPause(anim) {
    try {
        var eff = anim.effect, tgt = eff && eff.target;
        if (!tgt || anim.playState !== 'running') return false;
        if (eff.getTiming().iterations !== Infinity) return false;
        if (tgt.closest && tgt.closest(__stCalmKEEP)) return false;
        return true;
    } catch (e) { return false; }
}
function __stCalmPauseDoc(doc) {
    try {
        var list = doc.getAnimations ? doc.getAnimations() : [];
        for (var i = 0; i < list.length; i++) {
            if (!__stCalmShouldPause(list[i])) continue;
            try { list[i].currentTime = 0; list[i].pause(); __stCalmPaused.push(list[i]); } catch (e) {}
        }
    } catch (e) {}
}
function __stCalmPauseAll() {
    __stCalmPaused = [];
    __stCalmPauseDoc(document);
    try {
        var fs = document.querySelectorAll('iframe');
        for (var i = 0; i < fs.length; i++) { try { __stCalmPauseDoc(fs[i].contentDocument); } catch (e) {} }
    } catch (e) {}
}
function __stCalmSetOn(v) {
    __stCalmOn = !!v;
    try { localStorage.setItem('mt-calm', __stCalmOn ? 'on' : 'off'); } catch (e) {}
    if (__stCalmOn) __stCalmPauseAll();
    else {
        for (var i = 0; i < __stCalmPaused.length; i++) { try { __stCalmPaused[i].play(); } catch (e) {} }
        __stCalmPaused = [];
    }
}
// 新装饰动画一启动就顺手暂停（加载/转圈类已被 KEEP 排除）
try {
    document.addEventListener('animationstart', function (e) {
        if (!__stCalmOn) return;
        var t = e.target;
        if (!t || !t.getAnimations || (t.closest && t.closest(__stCalmKEEP))) return;
        try {
            var list = t.getAnimations();
            for (var i = 0; i < list.length; i++) {
                if (!__stCalmShouldPause(list[i])) continue;
                try { list[i].currentTime = 0; list[i].pause(); __stCalmPaused.push(list[i]); } catch (e2) {}
            }
        } catch (e3) {}
    }, true);
} catch (e) {}
window.__stCalmPauseAll = __stCalmPauseAll;
window.__stCalm = { isOn: function () { return __stCalmOn; }, setOn: __stCalmSetOn };

// ===== 流畅设置：读写 SillyTavern 原生 powerUserSettings =====
function __stGetPUS(key, def) {
    try {
        var c = window.SillyTavern && window.SillyTavern.getContext && window.SillyTavern.getContext();
        if (c && c.powerUserSettings && c.powerUserSettings[key] !== undefined && c.powerUserSettings[key] !== null) {
            var n = Number(c.powerUserSettings[key]);
            if (!isNaN(n)) return n;
        }
    } catch (e) {}
    return def;
}
function __stSetPUS(key, value) {
    // 先走原生滑块（让酒馆自己更新 UI 与状态），再直接改上下文对象兜底
    try {
        var el = document.getElementById(key);
        if (el && window.jQuery) jQuery(el).val(value).trigger('input');
    } catch (e) {}
    try {
        var c = window.SillyTavern && window.SillyTavern.getContext && window.SillyTavern.getContext();
        if (c && c.powerUserSettings) c.powerUserSettings[key] = value;
        if (c && c.saveSettingsDebounced) c.saveSettingsDebounced();
    } catch (e) {}
}

// ===== 首页「流畅设置」同步：轮询 smooth_flags.json（与 home_flags 解耦）=====
// 首页写入：trunc(显示层数) / fps(出字频率) / calm(省电) / lazy(远处不排版)
var __stSmoothSig = '';
function __stSyncSmoothFlags() {
    try {
        if (!window.jQuery || !jQuery.ajax) return;
        jQuery.ajax({ url: '/smooth_flags.json', dataType: 'json', cache: false, timeout: 3000 })
            .done(function (f) {
                if (!f || typeof f !== 'object') return;
                var sig = [f.trunc, f.fps, f.calm, f.lazy].join('|');
                if (sig === __stSmoothSig) return;
                __stSmoothSig = sig;
                // 出字刷新频率 -> streaming_fps
                if (f.fps != null && !isNaN(parseInt(f.fps, 10))) __stSetPUS('streaming_fps', parseInt(f.fps, 10));
                // 一次显示层数 -> chat_truncation
                if (f.trunc != null && !isNaN(parseInt(f.trunc, 10))) __stSetPUS('chat_truncation', parseInt(f.trunc, 10));
                // 省电模式 -> mt-calm
                if (f.calm != null && window.__stCalm) {
                    var calmOn = (f.calm === '1' || f.calm === 1);
                    if (calmOn !== window.__stCalm.isOn()) window.__stCalm.setOn(calmOn);
                }
                // 远处楼层先不排版 -> content-visibility (chat_cv)
                if (f.lazy != null) {
                    var lazyOn = (f.lazy === '1' || f.lazy === 1);
                    if (lazyOn !== __stChatCv) {
                        __stChatCv = lazyOn;
                        try { localStorage.setItem('__st_chat_cv', lazyOn ? '1' : '0'); } catch (e) {}
                        applyUiOptions();
                    }
                }
            }).fail(function () {});
    } catch (e) {}
}
__stSyncSmoothFlags();
setInterval(__stSyncSmoothFlags, 1500);

// ===== 角色导入自动刷新：轮询 char_reload.json =====
// App 端相册/网址/删除角色后写入毫秒时间戳，酒馆前端检测到变化就重新拉取
// 角色列表并刷新显示——不整页 reload、更不用手动「重启」应用。
//
// 关键点（v1.9.12 修复"必须重启才能看到角色卡"）：
//  1) 已处理 sig 只放【会话内存变量】。旧版写进 localStorage 跨页面持久化，
//     导致"首页导入→进酒馆"时新页面读到相同 sig 直接跳过；WebView 复用时
//     又因 sig 相等漏刷。改为每次页面加载都从 -1 开始，第一次轮询只登记，
//     之后任何时间戳变化都会触发刷新。
//  2) 刷新用 SillyTavern 官方 getCharacters()（走 /api/characters/all 实时读磁盘、
//     内部会 printCharacters 重绘列表），比 location.reload() 更稳、更快、不闪屏；
//     取不到该接口时兜底整页 reload。这样无论"首页导入后进酒馆"还是"酒馆开着时
//     导入"，都能立刻看到新卡，无需重启 node 服务。
//  3) 页面首次可见时也主动对齐一次 sig，覆盖"导入发生在页面加载之前"的竞态。
var __stCharReloadSig = -1;
var __stCharReloadFirstDone = false;
function __stReloadCharList(reason, silent) {
    var done = false;
    try {
        var c = window.SillyTavern && window.SillyTavern.getContext && window.SillyTavern.getContext();
        if (c && typeof c.getCharacters === 'function') {
            done = true;
            var r = c.getCharacters();
            if (r && typeof r.then === 'function') {
                r.then(function () { if (!silent) { try { if (window.toastr) toastr.success('角色列表已自动刷新'); } catch (e) {} } })
                 .catch(function () { if (!silent) { try { location.reload(); } catch (e) {} } });
            }
        }
    } catch (e) {}
    if (!done && !silent) {
        try { if (window.toastr) toastr.info(reason || '检测到角色变更，正在刷新列表…'); } catch (e) {}
        setTimeout(function () { try { location.reload(); } catch (e) {} }, 400);
    }
}
function __stSyncCharReload() {
    try {
        if (!window.jQuery || !jQuery.ajax) return;
        jQuery.ajax({ url: '/char_reload.json', dataType: 'json', cache: false, timeout: 3000 })
            .done(function (s) {
                if (!s || !s.t) return;
                var sig = String(s.t);
                if (sig === String(__stCharReloadSig)) return;
                if (__stCharReloadSig === -1) {
                    // 本会话首次对齐：登记时间戳，并静默拉取一次角色列表。
                    // 页面刚加载时 script.js 本身也会 getCharacters，这里再补一次，
                    // 覆盖"WebView 复用缓存页面 / 导入发生在页面加载之前"的竞态，
                    // 用 getCharacters 原地刷新不闪屏；每个页面加载只做这一次。
                    __stCharReloadSig = sig;
                    if (!__stCharReloadFirstDone) {
                        __stCharReloadFirstDone = true;
                        setTimeout(function () { __stReloadCharList('', true); }, 1500);
                    }
                    return;
                }
                __stCharReloadSig = sig;
                __stReloadCharList('检测到角色变更，正在刷新列表…');
            }).fail(function () {});
    } catch (e) {}
}
__stSyncCharReload();
setInterval(__stSyncCharReload, 1000);

function lazyScanImgs() {
    if (!__stImgLazy || !__stLazyIO || !__stPlaceholder) return;
    var imgs = document.querySelectorAll('#chat img, .avatar img, #char-list img, .mes img');
    for (var i = 0; i < imgs.length; i++) {
        var im = imgs[i];
        if (im.getAttribute('data-st-lazy-src')) continue;          // 已挂起
        var src = im.getAttribute('src') || '';
        if (!src || src.indexOf('data:') === 0 || src === __stPlaceholder) continue;
        if (im.complete && im.naturalWidth > 0) continue;           // 已加载完成，不动
        // 视口内（含 300px 缓冲）的让它正常加载，避免首屏闪烁
        var r = im.getBoundingClientRect();
        if (r.bottom > -300 && r.top < (window.innerHeight || 800) + 300) continue;
        im.setAttribute('data-st-lazy-src', src);
        im.src = __stPlaceholder;
        im.classList.add('__st_lazy_pending');
        try { __stLazyIO.observe(im); } catch (e) {
            im.src = src; im.removeAttribute('data-st-lazy-src'); im.classList.remove('__st_lazy_pending');
        }
    }
}

try {
    if (!document.getElementById('__st_ui_opt_style')) {
        var ust = document.createElement('style');
        ust.id = '__st_ui_opt_style';
        ust.textContent = ''
            // 全面屏底部适配：输入栏补 safe-area 内边距，避免被手势栏/刘海遮挡
            + '#form_sheld{padding-bottom:calc(env(safe-area-inset-bottom,0px) + 6px)!important;}'
            + 'body{padding-bottom:env(safe-area-inset-bottom,0px);}'
            // 关闭动画：全局禁用过渡/动画/模糊，WebView 滚动与切换更跟手、更省电
            + '.__st_no_anim *,.__st_no_anim *::before,.__st_no_anim *::after{'
            +   'animation-duration:.01ms!important;animation-iteration-count:1!important;'
            +   'transition-duration:.01ms!important;scroll-behavior:auto!important;'
            +   'backdrop-filter:none!important;-webkit-backdrop-filter:none!important;}'
            // 弹窗内按钮触控优化：加大点击热区与间距
            + '.__st_fold .menu_button{min-height:42px!important;padding:8px 10px!important;margin-bottom:8px!important;}'
            // 长对话防卡顿：离屏消息跳过布局/绘制，保留占位高度避免滚动跳动
            + '.__st_chat_cv #chat>.mes{content-visibility:auto;contain-intrinsic-size:auto 96px;}'
            // 后台省电：切后台暂停所有 CSS 动画/过渡，回到前台自动恢复
            + '.__st_bg_pause *,.__st_bg_pause *::before,.__st_bg_pause *::after{'
            +   'animation-play-state:paused!important;transition:none!important;}'
            // 主题模式：直接覆盖酒馆主题变量（body/popup/聊天区全部走这组变量），
            // 不用 filter 反色——反色底色取决于原色，永远出不来纯黑，且图片会被染。
            // 夜间=纯黑 #000 + 浅字；日间=纯白 #fff + 深字。关闭毛玻璃避免透出灰。
            + '.__st_night{--SmartThemeBlurTintColor:#000000!important;'
            +   '--SmartThemeChatTintColor:#000000!important;'
            +   '--SmartThemeBlurStrength:0px!important;'
            +   '--SmartThemeBodyColor:#e8e8e8!important;'
            +   '--SmartThemeEmColor:#b0b0b0!important;}'
            + '.__st_day{--SmartThemeBlurTintColor:#ffffff!important;'
            +   '--SmartThemeChatTintColor:#ffffff!important;'
            +   '--SmartThemeBlurStrength:0px!important;'
            +   '--SmartThemeBodyColor:#1a1a1a!important;'
            +   '--SmartThemeEmColor:#555555!important;}'
            // 纯背景上关闭通用毛玻璃/半透明遮罩，确保纯黑纯白不被染灰
            + '.__st_night [style*="backdrop-filter"],.__st_day [style*="backdrop-filter"]{backdrop-filter:none!important;-webkit-backdrop-filter:none!important;}'
            // 懒加载：挂起状态的图片先显示占位图并降低不透明度，加载完成由 JS 清除类
            + 'img.__st_lazy_pending{opacity:.55;}';
        (document.head || document.documentElement).appendChild(ust);
    }
} catch (e) {}

function decodeBridge(s) {
    try { return JSON.parse(decodeURIComponent(s)); }
    catch (e) { return { ip: '', port: 0, customPort: 8000, url: '', enabled: false, username: 'admin', password: '' }; }
}
function getInfo() {
    try {
        var raw = window.STLan && window.STLan.getLanInfo && window.STLan.getLanInfo();
        return decodeBridge(raw || '');
    } catch (e) { return {}; }
}
function makeQr(url) {
    try {
        if (!url || typeof qrcode !== 'function') return '';
        var qr = qrcode(0, 'M');
        qr.addData(url);
        qr.make();
        return qr.createSvgTag({ cellSize: 3, margin: 1, scalable: true });
    } catch (e) { return ''; }
}

// ===== STBackup 备份桥调用封装 =====
function hasBackupBridge() {
    return !!(window.STBackup && typeof window.STBackup.listBackups === 'function');
}
function parseBridge(s) {
    try { return JSON.parse(decodeURIComponent(s || '')); }
    catch (e) { try { return JSON.parse(s || '{}'); } catch (e2) { return {}; } }
}
function safeBridgeJson(method) {
    try { return parseBridge(window.STBackup[method]()); }
    catch (e) { return {}; }
}
function callBackup(method) {
    try {
        var args = Array.prototype.slice.call(arguments, 1);
        return parseBridge(window.STBackup[method].apply(window.STBackup, args));
    } catch (e) { return { ok: false, msg: String(e) }; }
}

function textRow(block, id, label, val) {
    var l = document.createElement('label');
    l.className = 'text_label justifyCenter';
    l.htmlFor = id;
    var s = document.createElement('span');
    s.textContent = label;
    var i = document.createElement('input');
    i.className = 'text_pole result-control';
    i.type = 'text';
    i.id = id;
    i.value = val || '';
    i.autocomplete = 'off';
    l.appendChild(s);
    l.appendChild(i);
    block.appendChild(l);
    return i;
}

// 创建一个可折叠分栏，返回 {wrap, body, setTitle, setOpen}
function makeFold(id, titleText, defaultOpen) {
    var wrap = document.createElement('div');
    wrap.className = '__st_fold';
    wrap.style.cssText = 'border-top:1px solid rgba(128,128,128,.35);margin-top:10px;padding-top:6px;';

    var head = document.createElement('div');
    head.style.cssText = 'display:flex;align-items:center;justify-content:space-between;cursor:pointer;padding:9px 2px;user-select:none;-webkit-user-select:none;';
    var title = document.createElement('span');
    title.textContent = titleText;
    title.style.cssText = 'font-weight:600;flex:1;text-align:center;';
    var arrow = document.createElement('span');
    arrow.style.cssText = 'font-size:12px;opacity:.8;width:18px;text-align:right;';
    head.appendChild(arrow);
    head.appendChild(title);
    // 占位，使标题真正居中
    var spacer = document.createElement('span');
    spacer.style.cssText = 'width:18px;';
    head.insertBefore(spacer, arrow);

    var body = document.createElement('div');
    body.style.cssText = 'overflow:hidden;padding-bottom:4px;';

    var open = defaultOpen !== false;
    // 记住每个分栏的展开/收起状态（localStorage 持久化）
    var storeKey = '__st_fold_' + id;
    try {
        var memo = localStorage.getItem(storeKey);
        if (memo === '1') open = true;
        else if (memo === '0') open = false;
    } catch (e) {}
    function render() {
        arrow.textContent = open ? '\u25B2' : '\u25BC';
        body.style.display = open ? '' : 'none';
    }
    head.addEventListener('click', function () {
        open = !open;
        try { localStorage.setItem(storeKey, open ? '1' : '0'); } catch (e) {}
        render();
    });
    render();

    wrap.appendChild(head);
    wrap.appendChild(body);
    return {
        wrap: wrap,
        body: body,
        setTitle: function (t) { if (title.textContent !== t) title.textContent = t; },
        setOpen: function (v) { open = !!v; render(); }
    };
}

// 把弹窗标题与两个原生设置项标签译为中文（i18n 文本，改 textContent + data-i18n）
function tr(el, zh) {
    if (el && el.textContent !== zh) {
        el.textContent = zh;
        if (el.dataset) el.dataset.i18n = zh;
    }
}
function translate(popup) {
    tr(popup.querySelector('.popup-content'), '最近聊天设置');
    tr(popup.querySelector('label[for="maxRecentChats"] span'), '最近聊天显示数量');
    tr(popup.querySelector('label[for="collapsedRecentChats"] span'), '折叠后显示数量');
}

function inject(popup) {
    if (!popup) return;
    // 精确识别「Recent Chats Settings」弹窗：同时含这两个原生输入项
    var inputs = popup.querySelector('.popup-inputs');
    if (!inputs || !popup.querySelector('#maxRecentChats') || !popup.querySelector('#collapsedRecentChats')) return;

    // 翻译独立于注入区：每次 scan 都纠正，防止 i18n 覆盖
    translate(popup);

    if (popup.querySelector('#__st_root')) return;

    var info = getInfo();

    var root = document.createElement('div');
    root.id = '__st_root';
    root.style.cssText = 'max-height:54vh;overflow-y:auto;overflow-x:hidden;margin-top:6px;';

    // ===== 分栏 0：流畅设置（对齐手机酒馆「更多 → 流畅设置」）=====
    var smooth = makeFold('__st_smooth', '流畅设置', true);
    var smHint = document.createElement('div');
    smHint.style.cssText = 'font-size:12px;opacity:.8;line-height:1.5;margin-bottom:10px;';
    smHint.textContent = '手机容易卡、发烫、出字一顿一顿的，照下面调。所有改动实时生效并自动记住。';
    smooth.body.appendChild(smHint);

    // —— 通用：分段选择器（返回 redraw 函数）——
    function smSeg(options, getCur, onPick) {
        var wrap = document.createElement('div');
        wrap.style.cssText = 'display:flex;gap:4px;padding:3px;background:rgba(0,0,0,.15);border:1px solid rgba(128,128,128,.35);border-radius:12px;margin-top:8px;';
        var redraws = [];
        options.forEach(function (opt) {
            var b = document.createElement('button');
            b.type = 'button';
            b.className = 'menu_button';
            b.style.cssText = 'flex:1 1 0;min-width:0;height:38px;padding:0 2px;font-size:14px;text-align:center;white-space:nowrap;margin:0;';
            function render() {
                var on = getCur() === opt.v;
                b.textContent = opt.t;
                b.style.outline = on ? '2px solid #a8492e' : '';
                b.style.background = on ? '#a8492e' : '';
                b.style.color = on ? '#fff' : '';
                b.setAttribute('aria-pressed', on ? 'true' : 'false');
            }
            render();
            redraws.push(render);
            b.addEventListener('click', function () { onPick(opt.v); redraws.forEach(function (f) { f(); }); });
            wrap.appendChild(b);
        });
        wrap.__redraw = function () { redraws.forEach(function (f) { f(); }); };
        return wrap;
    }
    function smCard(title, desc) {
        var box = document.createElement('div');
        box.style.cssText = 'padding:12px;margin-bottom:10px;background:rgba(127,127,127,.08);border:1px solid rgba(128,128,128,.28);border-radius:14px;';
        var h = document.createElement('div');
        h.textContent = title;
        h.style.cssText = 'font-size:14px;font-weight:600;line-height:1.4;margin-bottom:6px;';
        box.appendChild(h);
        var p = document.createElement('div');
        p.textContent = desc;
        p.style.cssText = 'font-size:12px;opacity:.78;line-height:1.6;';
        box.appendChild(p);
        return box;
    }

    // 1) 一次显示多少层：20/30/50/100/全部(0)
    var c1 = smCard('聊天里一次显示多少层', '层数越多越卡（每层的状态栏、前端都要画）。手机上建议 30 层；往上翻到头点"显示更多消息"还能看更早的。');
    var seg1 = smSeg(
        [{ v: 20, t: '20 层' }, { v: 30, t: '30 层' }, { v: 50, t: '50 层' }, { v: 100, t: '100 层' }, { v: 0, t: '全部' }],
        function () { return __stGetPUS('chat_truncation', 100); },
        function (v) {
            __stSetPUS('chat_truncation', v);
            // 显示层数要重新打开聊天才生效
            try {
                var c = window.SillyTavern && window.SillyTavern.getContext && window.SillyTavern.getContext();
                if (c && c.reloadCurrentChat) c.reloadCurrentChat();
            } catch (e) {}
        }
    );
    c1.appendChild(seg1);
    smooth.body.appendChild(c1);

    // 2) 出字刷新频率：流畅(30)/均衡(20)/省电(10)
    var c2 = smCard('出字时每秒刷新几次', '生成回复时屏幕刷新的频率。卡多、手机发烫时调低，字会一小段一小段地出。');
    var seg2 = smSeg(
        [{ v: 30, t: '流畅' }, { v: 20, t: '均衡' }, { v: 10, t: '省电' }],
        function () { return __stGetPUS('streaming_fps', 30); },
        function (v) { __stSetPUS('streaming_fps', v); }
    );
    c2.appendChild(seg2);
    smooth.body.appendChild(c2);

    // 3) 省电模式（暂停无限循环装饰动画，保留转圈）
    var calmBtn = document.createElement('button');
    calmBtn.type = 'button';
    calmBtn.className = 'menu_button';
    calmBtn.style.cssText = 'width:100%;margin-bottom:10px;text-align:left;line-height:1.4;position:relative;min-height:44px;padding:8px 58px 8px 10px;';
    function renderCalm() {
        var on = window.__stCalm && window.__stCalm.isOn();
        calmBtn.textContent = (on ? '省电模式：已开启' : '省电模式：已关闭') + '  （暂停一直在动的装饰动画，加载/生成转圈不受影响）';
        calmBtn.style.outline = on ? '2px solid #a8492e' : '';
    }
    renderCalm();
    calmBtn.addEventListener('click', function () {
        if (window.__stCalm) window.__stCalm.setOn(!window.__stCalm.isOn());
        // 页面就绪后补一次全量暂停（刚开时动画可能还没起来）
        if (window.__stCalm && window.__stCalm.isOn()) setTimeout(function () { window.__stCalmPauseAll && window.__stCalmPauseAll(); }, 300);
        renderCalm();
    });
    smooth.body.appendChild(calmBtn);

    // 4) 远处的楼层先不排版（content-visibility，离屏楼层跳过排版）
    var cvBtn = document.createElement('button');
    cvBtn.type = 'button';
    cvBtn.className = 'menu_button';
    cvBtn.style.cssText = 'width:100%;margin-bottom:10px;text-align:left;line-height:1.4;';
    function renderCv() {
        cvBtn.textContent = (__stChatCv ? '\u2714 ' : '') + '远处的楼层先不排版：' + (__stChatCv ? '已开启' : '已关闭')
            + '  （离屏楼层先不排版，楼层多时出字和滑动更顺）';
        cvBtn.style.outline = __stChatCv ? '2px solid #a8492e' : '';
    }
    renderCv();
    cvBtn.addEventListener('click', function () {
        __stChatCv = !__stChatCv;
        applyUiOptions();
        try { localStorage.setItem('__st_chat_cv', __stChatCv ? '1' : '0'); } catch (e) {}
        // 同步给首页开关（双向：首页 → 前端的 home_flags 也会写这个 key）
        renderCv();
    });
    smooth.body.appendChild(cvBtn);

    // 5) 一键推荐
    var recBtn = document.createElement('button');
    recBtn.type = 'button';
    recBtn.className = 'menu_button';
    recBtn.style.cssText = 'width:100%;margin-top:2px;text-align:center;line-height:1.4;font-weight:600;background:#a8492e;color:#fff;min-height:46px;';
    recBtn.textContent = '一键推荐';
    recBtn.addEventListener('click', function () {
        __stSetPUS('chat_truncation', 30);
        __stSetPUS('streaming_fps', 30);
        if (window.__stCalm && !window.__stCalm.isOn()) window.__stCalm.setOn(true);
        setTimeout(function () { window.__stCalmPauseAll && window.__stCalmPauseAll(); }, 300);
        if (!__stChatCv) { __stChatCv = true; applyUiOptions(); try { localStorage.setItem('__st_chat_cv', '1'); } catch (e) {} }
        seg1.__redraw(); seg2.__redraw(); renderCalm(); renderCv();
        try {
            var c = window.SillyTavern && window.SillyTavern.getContext && window.SillyTavern.getContext();
            if (c && c.reloadCurrentChat) c.reloadCurrentChat();
        } catch (e) {}
        alert('已应用推荐设置：一次显示 30 层、流畅出字、省电模式开、远处楼层不排版开。');
    });
    smooth.body.appendChild(recBtn);

    root.appendChild(smooth.wrap);

    // ===== 分栏 1：外部存储权限 =====
    var perm = makeFold('__st_perm', '外部存储权限', true);
    var permStatus = document.createElement('div');
    permStatus.id = '__st_perm_status';
    permStatus.style.cssText = 'font-size:12px;margin-bottom:8px;line-height:1.4;text-align:center;';
    perm.body.appendChild(permStatus);

    function refreshPerm() {
        var has = false, rootPath = '/storage/emulated/0';
        try {
            has = !!(window.STLan && window.STLan.hasStoragePermission && window.STLan.hasStoragePermission());
            rootPath = (window.STLan && window.STLan.storageRoot && window.STLan.storageRoot()) || rootPath;
        } catch (e) {}
        permStatus.textContent = has ? ('已开启：可读写 ' + rootPath) : ('未开启：仅能访问本应用专属目录');
        perm.setTitle(has ? '外部存储权限（已开启）' : '外部存储权限（未开启）');
        permBtn.textContent = has ? '前往设置（可关闭）' : '开启外部存储权限';
    }

    var permBtn = document.createElement('button');
    permBtn.type = 'button';
    permBtn.className = 'menu_button';
    permBtn.id = '__st_perm_btn';
    permBtn.style.cssText = 'width:100%;margin-bottom:6px;';
    permBtn.addEventListener('click', function () {
        try {
            if (window.STLan && window.STLan.requestStoragePermission) {
                window.STLan.requestStoragePermission();
            }
        } catch (e) {}
        setTimeout(refreshPerm, 600);
    });
    perm.body.appendChild(permBtn);

    var verifyBtn = document.createElement('button');
    verifyBtn.type = 'button';
    verifyBtn.className = 'menu_button';
    verifyBtn.id = '__st_verify_btn';
    verifyBtn.style.cssText = 'width:100%;margin-bottom:6px;';
    verifyBtn.textContent = '验证读写（实测 /storage/emulated/0）';
    verifyBtn.addEventListener('click', function () {
        var old = verifyBtn.textContent;
        verifyBtn.textContent = '验证中…';
        verifyBtn.disabled = true;
        setTimeout(function () {
            try {
                var raw = window.STLan && window.STLan.verifyStorage && window.STLan.verifyStorage();
                var r = JSON.parse(decodeURIComponent(raw || ''));
                var lines = [
                    r.ok ? '✅ 读写正常' : '❌ 未获得读写权限',
                    '可写：' + (r.canWrite ? '是' : '否'),
                    '可读：' + (r.canRead ? '是' : '否'),
                    '测试文件：' + (r.path || ''),
                    '读回内容：' + (r.sample || ''),
                    '说明：' + (r.msg || '')
                ];
                alert(lines.join('\n'));
                refreshPerm();
            } catch (e) {
                alert('验证失败：' + e);
            }
            verifyBtn.textContent = old;
            verifyBtn.disabled = false;
        }, 50);
    });
    perm.body.appendChild(verifyBtn);

    var permHint = document.createElement('div');
    permHint.style.cssText = 'font-size:11px;opacity:.65;line-height:1.4;';
    permHint.textContent = '开启后可访问公共存储根目录 /storage/emulated/0（Android 11+ 需在此页打开「允许管理所有文件」）。该权限属于特殊权限，不在系统的普通权限列表里显示。不确定是否生效时点「验证读写」实测。';
    perm.body.appendChild(permHint);
    root.appendChild(perm.wrap);
    refreshPerm();

    // ===== 分栏 2：存储瘦身 =====
    var slim = makeFold('__st_slim', '存储瘦身', false);
    var slimBtn = document.createElement('button');
    slimBtn.type = 'button';
    slimBtn.className = 'menu_button';
    slimBtn.id = '__st_slim_btn';
    slimBtn.textContent = '瘦身 node_modules（文档/测试/类型/缓存）';
    slimBtn.style.cssText = 'width:100%;margin-bottom:6px;';
    slimBtn.addEventListener('click', function () {
        if (!confirm('清理 node_modules 里的文档/man/测试/@types/缓存及前端 source map 以释放空间？\n不会删除角色卡、配置、聊天记录、备份、webpack/terser 等程序文件。')) return;
        var old = slimBtn.textContent;
        slimBtn.textContent = '清理中…';
        slimBtn.disabled = true;
        setTimeout(function () {
            try {
                var raw = window.STLan && window.STLan.slim && window.STLan.slim();
                var r = JSON.parse(decodeURIComponent(raw || ''));
                alert('瘦身完成：删除 ' + r.files + ' 个文件，释放 ' + r.freed + '。');
            } catch (e) {
                alert('瘦身失败：' + e);
            }
            slimBtn.textContent = old;
            slimBtn.disabled = false;
        }, 50);
    });
    slim.body.appendChild(slimBtn);
    var slimHint = document.createElement('div');
    slimHint.style.cssText = 'font-size:11px;opacity:.65;line-height:1.4;';
    slimHint.textContent = '删除文档/man/测试/示例/@types/缓存及前端 source map；保留 webpack/terser 等程序文件，不影响运行。可反复点击。';
    slim.body.appendChild(slimHint);
    root.appendChild(slim.wrap);

    // ===== 分栏 2.2：扩展管理（强制删除指定扩展）=====
    var extMgr = makeFold('__st_extmgr', '扩展管理', false);
    var extHint = document.createElement('div');
    extHint.style.cssText = 'font-size:11px;opacity:.72;line-height:1.5;margin-bottom:8px;';
    extHint.textContent = '某个扩展导致闪退/卡死、在扩展页删不掉时，可在此强制删除。删除后需重启应用生效。';
    extMgr.body.appendChild(extHint);

    var extList = document.createElement('div');
    extList.style.cssText = 'font-size:12px;line-height:1.6;max-height:300px;overflow:auto;margin-bottom:8px;';
    extList.textContent = '点击「刷新扩展列表」查看已安装的扩展。';
    extMgr.body.appendChild(extList);

    function renderExtList() {
        var r;
        try { r = parseBridge(window.STBackup.listExtensions()); }
        catch (e) { extList.textContent = '读取扩展失败：' + e; return; }
        if (!r || !Array.isArray(r.items) || r.items.length === 0) {
            extList.textContent = '未发现已安装扩展。';
            return;
        }
        extList.textContent = '';
        r.items.forEach(function (it) {
            var row = document.createElement('div');
            row.style.cssText = 'display:flex;align-items:center;gap:6px;padding:6px 2px;border-bottom:1px solid rgba(128,128,128,.25);';
            var info = document.createElement('div');
            info.style.cssText = 'flex:1;min-width:0;';
            var nm = document.createElement('div');
            nm.textContent = it.label || it.name;
            nm.style.cssText = 'font-weight:600;overflow:hidden;text-overflow:ellipsis;white-space:nowrap;';
            var sub = document.createElement('div');
            sub.textContent = (it.thirdParty ? '第三方插件' : '内置扩展') + '  ·  ' + it.name;
            sub.style.cssText = 'font-size:10px;opacity:.6;';
            info.appendChild(nm);
            info.appendChild(sub);
            var del = document.createElement('button');
            del.type = 'button';
            del.className = 'menu_button';
            del.textContent = '强制删除';
            del.style.cssText = 'min-width:72px;padding:4px 8px;color:#ff6b6b;';
            del.addEventListener('click', function () {
                var tip = '确定强制删除扩展「' + (it.label || it.name) + '」吗？\n\n'
                        + '将删除扩展文件，并从配置里清除其启用状态。\n'
                        + '此操作不可恢复，删除后需重启应用。';
                if (!confirm(tip)) return;
                if (!confirm('再次确认：真的要强制删除「' + it.name + '」？')) return;
                del.textContent = '删除中…';
                del.disabled = true;
                setTimeout(function () {
                    try {
                        var rr = callBackup('forceDeleteExtension', it.name);
                        if (rr && rr.ok) {
                            alert('✓ ' + (rr.msg || '已删除') + '\n重启应用后生效。');
                            renderExtList();
                        } else {
                            alert('删除失败：' + ((rr && rr.msg) || '未知错误'));
                            del.textContent = '强制删除';
                            del.disabled = false;
                        }
                    } catch (e) {
                        alert('删除失败：' + e);
                        del.textContent = '强制删除';
                        del.disabled = false;
                    }
                }, 50);
            });
            row.appendChild(info);
            row.appendChild(del);
            extList.appendChild(row);
        });
    }

    var extRefresh = document.createElement('button');
    extRefresh.type = 'button';
    extRefresh.className = 'menu_button';
    extRefresh.textContent = '刷新扩展列表';
    extRefresh.style.cssText = 'width:100%;';
    extRefresh.addEventListener('click', function () {
        extRefresh.textContent = '读取中…';
        extRefresh.disabled = true;
        setTimeout(function () {
            renderExtList();
            extRefresh.textContent = '刷新扩展列表';
            extRefresh.disabled = false;
        }, 50);
    });
    extMgr.body.appendChild(extRefresh);
    // [已移到原生首页] root.appendChild(extMgr.wrap);

    // ===== 分栏 2.5：图片管理（聊天图片已由酒馆原生按角色分文件夹存 user/images/{角色名}/）=====
    var imgMgr = makeFold('__st_imgmgr', '图片管理', false);
    var imgHint = document.createElement('div');
    imgHint.style.cssText = 'font-size:12px;opacity:.8;line-height:1.5;margin-bottom:8px;';
    imgHint.textContent = '聊天图片按角色卡自动分文件夹保存（位于 user/images/角色名/），图片不会自动清理，仅在此手动管理。';
    imgMgr.body.appendChild(imgHint);

    var imgList = document.createElement('div');
    imgList.style.cssText = 'font-size:12px;line-height:1.6;max-height:260px;overflow:auto;';
    imgList.textContent = '点击「刷新列表」查看各角色的图片文件夹。';
    imgMgr.body.appendChild(imgList);

    var imgBtnRow = document.createElement('div');
    imgBtnRow.style.cssText = 'display:flex;gap:8px;margin-top:8px;';
    var refreshImgBtn = document.createElement('button');
    refreshImgBtn.type = 'button';
    refreshImgBtn.className = 'menu_button';
    refreshImgBtn.textContent = '刷新列表';
    refreshImgBtn.style.cssText = 'flex:1;min-height:42px;';
    imgBtnRow.appendChild(refreshImgBtn);
    var openImgBtn = document.createElement('button');
    openImgBtn.type = 'button';
    openImgBtn.className = 'menu_button';
    openImgBtn.textContent = '打开图库';
    openImgBtn.style.cssText = 'flex:1;min-height:42px;';
    imgBtnRow.appendChild(openImgBtn);
    imgMgr.body.appendChild(imgBtnRow);

    // 用 jQuery $.ajax 调用原生端点，$.ajaxPrefilter 会自动带上 X-CSRF-Token
    function stAjax(url, data) {
        return new Promise(function (resolve, reject) {
            try {
                window.jQuery.ajax({
                    url: url,
                    type: 'POST',
                    contentType: 'application/json',
                    data: JSON.stringify(data || {}),
                    success: function (r) { resolve(r); },
                    error: function (xhr) { reject(new Error((xhr && xhr.responseText) || '请求失败')); },
                });
            } catch (e) { reject(e); }
        });
    }

    function renderImgList() {
        imgList.textContent = '读取中…';
        stAjax('/api/images/folders', {}).then(function (folders) {
            if (!Array.isArray(folders) || folders.length === 0) {
                imgList.textContent = '暂无按角色分类的图片文件夹。给角色发图片后会自动生成。';
                return;
            }
            imgList.textContent = '';
            folders.forEach(function (folder) {
                var row = document.createElement('div');
                row.style.cssText = 'padding:6px 0;border-bottom:1px solid rgba(128,128,128,.25);';
                var name = document.createElement('div');
                name.style.cssText = 'font-weight:600;';
                name.textContent = '\uD83D\uDCC1 ' + folder;
                row.appendChild(name);

                var meta = document.createElement('div');
                meta.style.cssText = 'opacity:.7;font-size:11px;';
                meta.textContent = '统计中…';
                row.appendChild(meta);

                var delBtn = document.createElement('button');
                delBtn.type = 'button';
                delBtn.className = 'menu_button';
                delBtn.textContent = '清空此文件夹';
                delBtn.style.cssText = 'margin-top:4px;min-height:36px;font-size:12px;';
                delBtn.addEventListener('click', function () {
                    if (!confirm('确定清空「' + folder + '」里的所有图片？\n此操作不可恢复，仅手动触发，系统不会自动删除图片。')) return;
                    stAjax('/api/images/list', { folder: folder }).then(function (imgs) {
                        if (!Array.isArray(imgs) || imgs.length === 0) { alert('该文件夹已为空'); return; }
                        var n = 0, done = 0;
                        imgs.forEach(function (fname) {
                            // /api/images/list 返回纯文件名字符串数组
                            var full = 'user/images/' + folder + '/' + fname;
                            stAjax('/api/images/delete', { path: full }).then(function () { done++; }, function () { done++; })
                                .then(function () { n++; if (n === imgs.length) { alert('已清空「' + folder + '」（删除 ' + done + ' 张）'); renderImgList(); } });
                        });
                    }, function (e) { alert('读取图片失败：' + e.message); });
                });
                row.appendChild(delBtn);

                // 拉取该文件夹图片数量（原生 list 端点只返回文件名，不含大小）
                stAjax('/api/images/list', { folder: folder }).then(function (imgs) {
                    if (!Array.isArray(imgs)) { meta.textContent = '无法统计'; return; }
                    meta.textContent = imgs.length + ' 张图片';
                }, function () { meta.textContent = '无法统计'; });

                imgList.appendChild(row);
            });
        }, function (e) { imgList.textContent = '读取失败：' + e.message; });
    }

    refreshImgBtn.addEventListener('click', renderImgList);
    openImgBtn.addEventListener('click', function () {
        // 打开酒馆原生图库面板（侧栏 #gallery 按钮）
        try {
            var g = document.querySelector('#gallery, [data-popup="gallery_popup"], .gallery_button');
            if (g) g.click();
            else if (window.jQuery && window.jQuery('#gallery_popup').length) window.jQuery('#gallery_popup').addClass('shown');
            else alert('请从酒馆侧栏打开「图库」查看图片');
        } catch (e) { alert('请从酒馆侧栏打开「图库」查看图片'); }
    });
    // [已移到原生首页] root.appendChild(imgMgr.wrap);

    // ===== 分栏 3：局域网访问 =====
    var lan = makeFold('__st_lan', '局域网访问 (LAN)', true);

    var swLabel = document.createElement('label');
    swLabel.className = 'checkbox_label justifyCenter';
    swLabel.htmlFor = '__st_lan_enabled';
    var sw = document.createElement('input');
    sw.type = 'checkbox';
    sw.id = '__st_lan_enabled';
    sw.checked = !!info.enabled;
    var swText = document.createElement('span');
    swText.textContent = '开启局域网';
    swLabel.appendChild(sw);
    swLabel.appendChild(swText);
    lan.body.appendChild(swLabel);

    var userInput = textRow(lan.body, '__st_lan_user', '用户名', info.username || 'admin');
    var passInput = textRow(lan.body, '__st_lan_pass', '密码', info.password || '');
    var portInput = textRow(lan.body, '__st_lan_port', '端口（1-65535，留空或0=自动随机）',
        (info.customPort && info.customPort > 0) ? String(info.customPort) : '');

    var url = document.createElement('div');
    url.id = '__st_lan_url';
    url.style.cssText = 'word-break:break-all;background:rgba(128,128,128,.15);padding:7px;border-radius:6px;font-size:12px;margin-top:8px;';
    url.textContent = '当前端口：' + (info.port || '?') + (info.customPort > 0 && info.port && info.port != info.customPort
        ? '（自定义端口被占用，已自动改用随机端口）' : '')
        + '\n' + (info.url ? ('访问地址：' + info.url) : '未获取到局域网 IP（请确认手机已连 WiFi）');
    url.style.whiteSpace = 'pre-line';
    lan.body.appendChild(url);

    var qr = document.createElement('div');
    qr.id = '__st_lan_qr';
    qr.style.cssText = 'background:#fff;padding:5px;border-radius:6px;display:inline-block;margin-top:8px;line-height:0;';
    qr.innerHTML = makeQr(info.url);
    lan.body.appendChild(qr);

    var hint = document.createElement('div');
    hint.style.cssText = 'font-size:11px;opacity:.65;margin-top:8px;line-height:1.4;';
    hint.textContent = '开关/账号/密码保存后即时生效，无需重启。账号和密码都留空即可免密访问局域网；端口改动需重启本应用后生效；若自定义端口被其他程序占用，将自动改用随机端口避免冲突。';
    lan.body.appendChild(hint);
    // [已移到原生首页] root.appendChild(lan.wrap);

    // ===== 分栏 4：导入与导出（整机数据备份 / 恢复）=====
    var bk = makeFold('__st_backup', '导入与导出', true);
    if (!hasBackupBridge()) {
        var bkNa = document.createElement('div');
        bkNa.style.cssText = 'font-size:12px;opacity:.7;line-height:1.5;text-align:center;';
        bkNa.textContent = '当前 APK 未包含备份桥，请升级到带「导入与导出」的版本。';
        bk.body.appendChild(bkNa);
    } else {
        var bkStatus = document.createElement('div');
        bkStatus.id = '__st_bk_status';
        bkStatus.style.cssText = 'font-size:12px;margin-bottom:8px;line-height:1.5;text-align:center;';
        bk.body.appendChild(bkStatus);

        function refreshBkStatus() {
            var s = safeBridgeJson('status');
            var line = '备份 ' + (s.count || 0) + ' 个' + (s.size ? '（' + s.size + '）' : '');
            line += s.sharedWritable ? '\n共享存储可写：' + s.sharedDir : '\n共享存储不可写（去上方开启外部存储权限）';
            bkStatus.textContent = line;
            bkStatus.style.whiteSpace = 'pre-line';
        }

        // 备份按钮：三种模式
        var bkModes = [
            ['backupData', '备份·仅数据', 'data'],
            ['backupCfg', '备份·数据+配置', 'data_config'],
            ['backupFull', '备份·完整(含扩展)', 'full']
        ];
        bkModes.forEach(function (m) {
            var b = document.createElement('button');
            b.type = 'button';
            b.className = 'menu_button';
            b.id = '__st_' + m[0];
            b.textContent = m[1];
            b.style.cssText = 'width:100%;margin-bottom:6px;';
            b.addEventListener('click', function () {
                if (!confirm('创建「' + m[1] + '」备份？\n备份将保存到应用私有目录，并尝试导出到共享存储。')) return;
                var old = b.textContent; b.textContent = '备份中…'; b.disabled = true;
                setTimeout(function () {
                    try {
                        var r = callBackup('backup', m[2]);
                        if (r.ok) {
                            alert('✅ 备份完成：' + r.name + '\n大小：' + r.sizeText
                                + '\n' + (r.exported ? '已导出到共享存储 ST备份/' : '（共享存储导出失败，请检查外部存储权限）'));
                        } else {
                            alert('❌ 备份失败：' + (r.msg || '未知错误'));
                        }
                    } catch (e) { alert('备份失败：' + e); }
                    b.textContent = old; b.disabled = false;
                    refreshBkStatus(); refreshBackupList();
                }, 50);
            });
            bk.body.appendChild(b);
        });

        // 备份列表容器
        var bkList = document.createElement('div');
        bkList.id = '__st_bk_list';
        bkList.style.cssText = 'margin-top:8px;max-height:210px;overflow-y:auto;';
        bk.body.appendChild(bkList);

        function refreshBackupList() {
            var d = safeBridgeJson('listBackups');
            var items = d.items || [];
            bkList.innerHTML = '';
            if (!items.length) {
                var empty = document.createElement('div');
                empty.style.cssText = 'font-size:12px;opacity:.65;text-align:center;padding:8px;';
                empty.textContent = '（暂无备份）';
                bkList.appendChild(empty);
                return;
            }
            items.forEach(function (it) {
                var card = document.createElement('div');
                card.style.cssText = 'border:1px solid rgba(128,128,128,.3);border-radius:6px;padding:7px;margin-bottom:6px;';
                var head = document.createElement('div');
                head.style.cssText = 'font-size:12px;line-height:1.5;word-break:break-all;';
                head.textContent = it.name + '\n' + it.sizeText + ' · ' + it.date
                    + ' · ' + (it.where === 'shared' ? '共享存储' : '私有目录');
                head.style.whiteSpace = 'pre-line';
                card.appendChild(head);

                var row = document.createElement('div');
                row.style.cssText = 'display:flex;gap:6px;margin-top:6px;flex-wrap:wrap;';
                // 恢复
                var restoreBtn = document.createElement('button');
                restoreBtn.type = 'button'; restoreBtn.className = 'menu_button';
                restoreBtn.textContent = '恢复';
                restoreBtn.style.cssText = 'flex:1;min-width:70px;';
                restoreBtn.addEventListener('click', function () {
                    var ins = callBackup('inspect', it.path);
                    var detail = '确认从该备份恢复？\n\n' + (ins.ok ? ('内容：' + (ins.tops || []).join('、') + '（' + ins.items + ' 项）\n') : '')
                        + '备份：' + it.name + '\n\n当前数据会被覆盖，恢复后需重启本应用。';
                    if (!confirm(detail)) return;
                    var auto = confirm('恢复前自动备份当前数据？\n【确定】先自动备份再恢复（推荐）\n【取消】直接覆盖');
                    var old = restoreBtn.textContent; restoreBtn.textContent = '恢复中…'; restoreBtn.disabled = true;
                    setTimeout(function () {
                        try {
                            var r = callBackup('restore', it.path, !!auto);
                            if (r.ok) alert('✅ 恢复完成：写入 ' + r.written + ' 项。\n' + (r.msg || '') + '\n\n请重启本应用使配置生效。');
                            else alert('❌ 恢复失败：' + (r.msg || '未知错误'));
                        } catch (e) { alert('恢复失败：' + e); }
                        restoreBtn.textContent = old; restoreBtn.disabled = false;
                    }, 50);
                });
                row.appendChild(restoreBtn);

                // 删除
                var delBtn = document.createElement('button');
                delBtn.type = 'button'; delBtn.className = 'menu_button';
                delBtn.textContent = '删除';
                delBtn.style.cssText = 'flex:1;min-width:70px;';
                delBtn.addEventListener('click', function () {
                    if (!confirm('删除备份 ' + it.name + '？')) return;
                    var r = callBackup('delete', it.path);
                    alert(r.ok ? '✓ 已删除' : ('删除失败：' + (r.msg || '')));
                    refreshBkStatus(); refreshBackupList();
                });
                row.appendChild(delBtn);
                card.appendChild(row);

                // 共享存储里的备份：加"导入到私有"
                if (it.where === 'shared') {
                    var impBtn = document.createElement('button');
                    impBtn.type = 'button'; impBtn.className = 'menu_button';
                    impBtn.textContent = '导入到应用内';
                    impBtn.style.cssText = 'width:100%;margin-top:6px;';
                    impBtn.addEventListener('click', function () {
                        var r = callBackup('importFromShared', it.name);
                        alert(r.ok ? '✓ 已导入到应用内' : ('导入失败：' + (r.msg || '')));
                        refreshBkStatus(); refreshBackupList();
                    });
                    card.appendChild(impBtn);
                }
                bkList.appendChild(card);
            });
        }

        // 常驻「导入备份」按钮：列出共享存储里的 zip 供选择导入（不依赖备份卡片）
        var bkImport = document.createElement('button');
        bkImport.type = 'button'; bkImport.className = 'menu_button';
        bkImport.id = '__st_bk_import';
        bkImport.textContent = '📥 导入备份（从共享存储）';
        bkImport.style.cssText = 'width:100%;margin-bottom:6px;';
        bkImport.addEventListener('click', function () {
            var d = safeBridgeJson('listBackups');
            var shared = (d.items || []).filter(function (x) { return x.where === 'shared'; });
            if (!shared.length) {
                alert('共享存储 /storage/emulated/0/ST备份/ 中没有备份包。\n\n请先用文件管理器把备份 zip 放入该目录，再点本按钮导入。');
                return;
            }
            var lines = shared.map(function (x, i) { return (i + 1) + '. ' + x.name + '（' + x.sizeText + '）'; });
            var pick = prompt('选择要导入到应用内的备份包（输入序号 1-' + shared.length + '）：\n\n' + lines.join('\n'), '1');
            if (pick === null) return;
            var idx = parseInt(pick, 10) - 1;
            if (isNaN(idx) || idx < 0 || idx >= shared.length) { alert('序号无效'); return; }
            var name = shared[idx].name;
            var r = callBackup('importFromShared', name);
            alert(r.ok ? ('✓ 已导入：' + name + '\n导入后可在下方备份卡片点「恢复」。')
                       : ('导入失败：' + (r.msg || '')));
            refreshBkStatus(); refreshBackupList();
        });
        bk.body.appendChild(bkImport);

        var bkRefresh = document.createElement('button');
        bkRefresh.type = 'button'; bkRefresh.className = 'menu_button';
        bkRefresh.textContent = '刷新备份列表';
        bkRefresh.style.cssText = 'width:100%;margin-bottom:6px;';
        bkRefresh.addEventListener('click', function () { refreshBkStatus(); refreshBackupList(); });
        bk.body.appendChild(bkRefresh);
        bk.body.appendChild(bkList);

        var bkHint = document.createElement('div');
        bkHint.style.cssText = 'font-size:11px;opacity:.65;line-height:1.5;margin-top:6px;';
        bkHint.textContent = '备份为 zip 包：仅数据=角色卡/聊天/世界书；数据+配置 额外含 config.yaml；完整 再含第三方扩展。备份存于应用私有目录，开启外部存储权限后同时导出到 /storage/emulated/0/ST备份/，可用文件管理器取出或转存。恢复会覆盖对应内容，务必先自动备份。';
        bk.body.appendChild(bkHint);

        refreshBkStatus();
        refreshBackupList();
    }
    // [已移到原生首页] root.appendChild(bk.wrap);

    // ===== 分栏 5：性能优化（角色索引并发，对齐 SillyDroid 四选一）=====
    var perf = makeFold('__st_perf', '性能优化', true);
    var perfHint = document.createElement('div');
    perfHint.style.cssText = 'font-size:12px;opacity:.8;line-height:1.5;margin-bottom:8px;';
    perfHint.textContent = '选择首次打开角色列表时同时处理的角色数量。自动=按设备性能选择（推荐，优先稳定）；数值越大索引越快，但更占内存。修改后需重启应用生效。';
    perf.body.appendChild(perfHint);

    var curPerf = 0;
    try { if (hasBackupBridge()) curPerf = (safeBridgeJson('getCharConcurrency').value | 0); } catch (e) {}
    if (curPerf < 0 || curPerf > 12) curPerf = 0;

    // 四选项：自动(0) / 2 / 4 / 8
    var perfOpts = [
        { v: 0, t: '自动', d: '推荐。根据当前设备自动选择，优先保证稳定。' },
        { v: 2, t: '2', d: '更保守，适合低内存或容易闪退的设备。' },
        { v: 4, t: '4', d: '平衡速度和内存，适合大多数中端设备。' },
        { v: 8, t: '8', d: '更激进，适合内存充足、角色很多且想更快完成索引的设备。' }
    ];
    var perfRedraw = [];
    perfOpts.forEach(function (opt) {
        var b = document.createElement('button');
        b.type = 'button';
        b.className = 'menu_button';
        b.style.cssText = 'width:100%;margin-bottom:6px;text-align:left;line-height:1.4;';
        function render() {
            var selected = (curPerf === opt.v);
            b.textContent = (selected ? '\u2714 ' : '') + opt.t + '\uff1a' + opt.d;
            b.style.outline = selected ? '2px solid #a8492e' : '';
        }
        render();
        perfRedraw.push(render);
        b.addEventListener('click', function () {
            if (!hasBackupBridge()) { alert('当前版本不支持性能设置，请升级到最新版'); return; }
            var r = callBackup('setCharConcurrency', opt.v);
            if (r && r.ok) {
                curPerf = opt.v;
                perfRedraw.forEach(function (fn) { fn(); });
                alert('已选择「' + opt.t + '」，重启应用后生效');
            } else {
                alert('设置失败：' + ((r && r.msg) || '未知错误'));
            }
        });
        perf.body.appendChild(b);
    });

    // [已移到原生首页] root.appendChild(perf.wrap);

    // ===== 分栏 6：界面优化（字号 / 动画），实时生效并记忆 =====
    var ui = makeFold('__st_ui', '界面优化', false);
    var uiHint = document.createElement('div');
    uiHint.style.cssText = 'font-size:12px;opacity:.8;line-height:1.5;margin-bottom:10px;';
    uiHint.textContent = '字号与动画调整实时生效并自动记住，无需重启。';
    ui.body.appendChild(uiHint);

    // 字号滑块 80%~130%
    var fr = document.createElement('div');
    fr.style.cssText = 'display:flex;align-items:center;gap:8px;margin-bottom:12px;';
    var frLabel = document.createElement('span');
    frLabel.textContent = '字号';
    frLabel.style.cssText = 'font-size:13px;min-width:32px;';
    var frRange = document.createElement('input');
    frRange.type = 'range'; frRange.min = '0.8'; frRange.max = '1.3'; frRange.step = '0.05';
    frRange.value = String(__stFontScale);
    frRange.style.cssText = 'flex:1;accent-color:#a8492e;';
    var frVal = document.createElement('span');
    frVal.textContent = Math.round(__stFontScale * 100) + '%';
    frVal.style.cssText = 'font-size:13px;min-width:40px;text-align:right;';
    frRange.addEventListener('input', function () {
        __stFontScale = parseFloat(frRange.value);
        frVal.textContent = Math.round(__stFontScale * 100) + '%';
        applyUiOptions();
        try { localStorage.setItem('__st_ui_font_scale', String(__stFontScale)); } catch (e) {}
    });
    fr.appendChild(frLabel); fr.appendChild(frRange); fr.appendChild(frVal);
    ui.body.appendChild(fr);

    // 关闭动画开关
    var animBtn = document.createElement('button');
    animBtn.type = 'button';
    animBtn.className = 'menu_button';
    animBtn.style.cssText = 'width:100%;text-align:left;line-height:1.4;';
    function renderAnim() {
        animBtn.textContent = (__stAnimOff ? '\u2714 ' : '') + '关闭界面动画：'
            + (__stAnimOff ? '已开启（滚动更流畅、更省电）' : '未开启（保留原有动画）');
        animBtn.style.outline = __stAnimOff ? '2px solid #a8492e' : '';
    }
    renderAnim();
    animBtn.addEventListener('click', function () {
        __stAnimOff = !__stAnimOff;
        applyUiOptions();
        try { localStorage.setItem('__st_ui_anim_off', __stAnimOff ? '1' : '0'); } catch (e) {}
        renderAnim();
    });
    ui.body.appendChild(animBtn);

    // 通用开关按钮：on/off 文案 + 记忆 key + 切换回调
    function makeToggle(label, onText, offText, key, getVal, setVal) {
        var b = document.createElement('button');
        b.type = 'button';
        b.className = 'menu_button';
        b.style.cssText = 'width:100%;text-align:left;line-height:1.4;';
        function render() {
            var on = getVal();
            b.textContent = (on ? '\u2714 ' : '') + label + '：' + (on ? onText : offText);
            b.style.outline = on ? '2px solid #a8492e' : '';
        }
        render();
        b.addEventListener('click', function () {
            var nv = !getVal();
            setVal(nv);
            try { localStorage.setItem(key, nv ? '1' : '0'); } catch (e) {}
            render();
        });
        return b;
    }

    // 长对话防卡顿
        // [已移到原生首页] 长对话防卡顿 开关
;

    // 回车发送
        // [已移到原生首页] 回车发送 开关
;

    // 后台省电
        // [已移到原生首页] 后台省电 开关
;

    // 图片懒加载
        // [已移到原生首页] 图片懒加载 开关
;

    // 夜间模式
        // [已移到原生首页] 夜间模式 开关
;

    root.appendChild(ui.wrap);

    inputs.appendChild(root);

    // 劫持「保存」按钮：捕获阶段先写入 LAN 配置，再让酒馆保存原有设置。
    var ok = popup.querySelector('.popup-button-ok');
    if (ok && !ok.__stLanHooked) {
        ok.__stLanHooked = true;
        ok.addEventListener('click', function (e) {
            try {
                var en = sw.checked;
                var u = userInput.value.trim();
                var p = passInput.value;
                var portRaw = portInput.value.trim();
                var port = portRaw === '' ? 0 : parseInt(portRaw, 10);
                // 允许局域网开启但不设账号密码（留空即免密访问）。
                // 仅当用户只填了其中一项时提醒补全，避免半套凭据造成困惑。
                if (en && ((!u && p) || (u && !p))) {
                    alert('账号和密码请都填写，或都留空以免密访问');
                    e.preventDefault();
                    e.stopPropagation();
                    return;
                }
                if (isNaN(port) || port < 0 || port > 65535) {
                    alert('端口必须是 0-65535 之间的数字（0=自动随机）');
                    e.preventDefault();
                    e.stopPropagation();
                    return;
                }
                var portChanged = (port !== (info.customPort || 0));
                window.STLan.setLanConfig(en, u, p);
                window.STLan.setCustomPort(port);
                if (portChanged) {
                    setTimeout(function () {
                        alert('端口已保存，请重启本应用后生效');
                    }, 50);
                }
            } catch (err) {}
        }, true);
    }
}

// =====================================================================
// Foxium V2 维护面板 —— 顶栏欢迎卡片齿轮左边的「fs」按钮
// 原脚本 ffss.sh 是桌面 bash 脚本，App 内已用 STBackup 桥把各功能重写为
// foxXxx() 方法，直接对 runtime 文件做幂等修改。这里只负责 UI 与调用。
// =====================================================================
function foxToast(msg) {
    try {
        if (window.toastr && typeof toastr.info === 'function') { toastr.info(msg); return; }
    } catch (e) {}
    try { alert(msg); } catch (e) {}
}

function foxResult(r, okMsg) {
    if (!r) { foxToast('操作失败：无返回'); return; }
    if (r.ok) foxToast(r.msg || okMsg || '已应用，重启应用后生效');
    else foxToast('失败：' + (r.msg || '未知错误'));
}

function foxRow(parent, label, btnText, onClick) {
    var row = document.createElement('div');
    row.style.cssText = 'display:flex;align-items:center;justify-content:space-between;gap:8px;margin-bottom:8px;';
    var l = document.createElement('span');
    l.textContent = label;
    l.style.cssText = 'font-size:13px;line-height:1.35;flex:1;';
    var b = document.createElement('button');
    b.className = 'menu_button';
    b.textContent = btnText;
    b.style.cssText = 'min-width:88px;white-space:nowrap;';
    b.addEventListener('click', onClick);
    row.appendChild(l);
    row.appendChild(b);
    parent.appendChild(row);
    return b;
}

function foxSection(parent, title) {
    var h = document.createElement('div');
    h.textContent = title;
    h.style.cssText = 'font-weight:600;font-size:14px;margin:12px 0 8px;padding-top:10px;border-top:1px solid rgba(128,128,128,.35);text-align:center;';
    parent.appendChild(h);
}

function openFoxPanel() {
    if (document.getElementById('__fox_overlay')) return;
    var overlay = document.createElement('div');
    overlay.id = '__fox_overlay';
    overlay.style.cssText = 'position:fixed;top:0;left:0;width:100%;height:100%;z-index:99999;background:rgba(0,0,0,.6);';
    // 锁定定位，防止主题 CSS 覆盖（该 WebView 里 top:50% 百分比不可靠）
    overlay.style.setProperty('position', 'fixed', 'important');
    overlay.style.setProperty('top', '0', 'important');
    overlay.style.setProperty('left', '0', 'important');
    overlay.style.setProperty('height', '100%', 'important');

    var card = document.createElement('div');
    // 注意：不要用 --SmartThemeBodyColor 当背景（夜间主题下它是浅色 #e8e8e8），
    // 否则浅底 + 浅字没有对比。这里写死浅底深字，按钮黑底白字，对比清晰。
    // 垂直位置不用 top:50%（此 WebView 解析异常），插入 DOM 后用像素计算。
    card.style.cssText = 'position:absolute;left:50%;top:8px;transform:translateX(-50%);width:calc(100% - 32px);max-width:480px;max-height:80vh;overflow-y:auto;background:#f7f7f7;color:#1a1a1a;border-radius:12px;padding:16px;box-shadow:0 8px 32px rgba(0,0,0,.5);';

    var head = document.createElement('div');
    head.style.cssText = 'display:flex;align-items:center;justify-content:space-between;margin-bottom:6px;';
    var title = document.createElement('div');
    title.textContent = 'Foxium V2 维护工具';
    title.style.cssText = 'font-weight:700;font-size:16px;';
    var close = document.createElement('div');
    close.className = 'fa-solid fa-circle-xmark interactable';
    close.style.cssText = 'font-size:22px;cursor:pointer;opacity:.8;';
    close.addEventListener('click', function () { overlay.remove(); });
    head.appendChild(title);
    head.appendChild(close);
    card.appendChild(head);

    var hint = document.createElement('div');
    hint.textContent = '移植自 ffss.sh，改完后需重启应用生效。修改前会自动备份原文件。';
    hint.style.cssText = 'font-size:11px;opacity:.72;line-height:1.4;margin-bottom:8px;';
    card.appendChild(hint);

    var body = document.createElement('div');
    card.appendChild(body);

    // 状态显示
    var status = document.createElement('div');
    status.style.cssText = 'font-size:12px;opacity:.85;line-height:1.6;background:rgba(128,128,128,.12);border-radius:8px;padding:8px 10px;margin-bottom:4px;';
    status.textContent = '读取当前状态…';
    body.appendChild(status);
    try {
        var st = callBackup('foxStatus');
        var limit = (st.chatLimit || '?') + 'mb';
        status.textContent = '聊天上限 ' + limit + ' ｜ 内存 ' + (st.heap || '?') + 'MB ｜ 缓存修复 ' + (st.expirePatched ? '已装' : '未装') + ' ｜ Gemini3 ' + (st.geminiPatched ? '已装' : '未装');
    } catch (e) { status.textContent = '状态读取失败'; }

    // 优化功能
    foxSection(body, '优化功能');
    foxRow(body, '解除聊天文件大小限制（改为 1024mb，导入大聊天/角色卡用）', '应用', function () {
        foxResult(callBackup('foxChatLimit', 1024));
    });
    foxRow(body, '二合一爆内存修复（缓存过期扫描；1.13.5+ 已内置会自动跳过）', '应用', function () {
        foxResult(callBackup('foxExpireInterval'));
    });

    // 内存档位
    foxSection(body, 'Node 内存上限（移动端建议 512–1024MB，过高会被系统杀进程）');
    var heapRow = document.createElement('div');
    heapRow.style.cssText = 'display:flex;gap:6px;justify-content:center;margin-bottom:8px;';
    [512, 768, 1024, 1536].forEach(function (mb) {
        var b = document.createElement('button');
        b.className = 'menu_button';
        b.textContent = mb + 'MB';
        b.style.cssText = 'flex:1;';
        b.addEventListener('click', function () { foxResult(callBackup('foxHeap', mb)); });
        heapRow.appendChild(b);
    });
    body.appendChild(heapRow);

    // 故障修复
    foxSection(body, '故障修复（settings.json）');
    foxRow(body, '重置主题为 Dark Lite（修复美化卡死）', '应用', function () {
        foxResult(callBackup('foxSettings', 'theme'));
    });
    foxRow(body, '清空自定义 CSS（修复 CSS 导致设置按钮消失）', '应用', function () {
        foxResult(callBackup('foxSettings', 'css'));
    });
    foxRow(body, '关闭自动加载聊天（修复聊天加载卡死）', '应用', function () {
        foxResult(callBackup('foxSettings', 'autoload'));
    });

    // 配置开关
    foxSection(body, '配置开关（config.yaml）');
    foxRow(body, '禁用 CSRF 保护（降低安全性，仅在必要时开启）', '切换', function () {
        foxResult(callBackup('foxConfig', 'csrf', true));
    });
    foxRow(body, '懒加载角色（角色卡多时提速）', '开启', function () {
        foxResult(callBackup('foxConfig', 'lazy', true));
    });
    foxRow(body, '启用服务器插件（插件来源需可信）', '开启', function () {
        foxResult(callBackup('foxConfig', 'plugins', true));
    });
    // 「外置浏览器启动」：点击主按钮直接用系统浏览器打开当前酒馆地址；
    // 齿轮⚙设置目标浏览器包名（默认空＝系统默认），解决包名可见性问题。
    var ebPkg = '';
    try { ebPkg = (callBackup('getBrowserPackage').pkg) || ''; } catch (e) {}

    var ebRow = document.createElement('div');
    ebRow.style.cssText = 'display:flex;align-items:center;gap:8px;margin-bottom:8px;';
    var ebLabel = document.createElement('span');
    ebLabel.textContent = '外置浏览器启动（点击直接跳转）';
    ebLabel.style.cssText = 'font-size:13px;line-height:1.35;flex:1;';
    var ebGo = document.createElement('button');
    ebGo.className = 'menu_button';
    ebGo.textContent = '打开';
    ebGo.style.cssText = 'min-width:64px;white-space:nowrap;';
    var ebCfg = document.createElement('button');
    ebCfg.className = 'menu_button';
    ebCfg.textContent = '⚙';
    ebCfg.title = '设置浏览器包名';
    ebCfg.style.cssText = 'min-width:40px;white-space:nowrap;';
    ebRow.appendChild(ebLabel);
    ebRow.appendChild(ebGo);
    ebRow.appendChild(ebCfg);
    body.appendChild(ebRow);

    // 平时点击：直接跳转外置浏览器（同时把开关打开，保证下次启动也用外置）
    ebGo.addEventListener('click', function () {
        try { callBackup('setExternalBrowser', true); } catch (e) {}
        var url = (window.location && window.location.href) || '';
        foxResult(callBackup('openExternalBrowserNow', url));
    });

    // 齿轮：展开包名设置行（默认空）
    var ebCfgBox = document.createElement('div');
    ebCfgBox.style.cssText = 'display:none;margin:-2px 0 10px;padding:8px;border:1px solid rgba(128,128,128,.35);border-radius:8px;';
    var ebPkgInput = document.createElement('input');
    ebPkgInput.className = 'text_pole result-control';
    ebPkgInput.type = 'text';
    ebPkgInput.placeholder = '浏览器包名，留空=系统默认（如 com.android.chrome）';
    ebPkgInput.value = ebPkg;
    ebPkgInput.autocomplete = 'off';
    ebPkgInput.style.cssText = 'width:100%;margin-bottom:6px;';
    var ebSave = document.createElement('button');
    ebSave.className = 'menu_button';
    ebSave.textContent = '保存包名';
    ebSave.style.cssText = 'min-width:96px;';
    var ebClear = document.createElement('button');
    ebClear.className = 'menu_button';
    ebClear.textContent = '清空';
    ebClear.style.cssText = 'min-width:64px;margin-left:6px;';
    ebCfgBox.appendChild(ebPkgInput);
    ebCfgBox.appendChild(ebSave);
    ebCfgBox.appendChild(ebClear);
    body.appendChild(ebCfgBox);

    ebCfg.addEventListener('click', function () {
        ebCfgBox.style.display = (ebCfgBox.style.display === 'none') ? 'block' : 'none';
    });
    ebSave.addEventListener('click', function () {
        var r = callBackup('setBrowserPackage', ebPkgInput.value);
        foxResult(r);
        if (r && r.ok) ebPkg = ebPkgInput.value.trim();
    });
    ebClear.addEventListener('click', function () {
        ebPkgInput.value = '';
        foxResult(callBackup('setBrowserPackage', ''));
        ebPkg = '';
    });

    // 修复功能
    foxSection(body, '修复功能');
    foxRow(body, '允许给 Gemini 3 系列模型发图（改 openai.js）', '应用', function () {
        foxResult(callBackup('foxGemini'));
    });
    foxRow(body, '强制删除扩展（打开「最近聊天设置」里的扩展管理）', '去删除', function () {
        overlay.remove();
        foxToast('请在「最近聊天设置」→ 扩展管理 中使用');
    });

    var foot = document.createElement('div');
    foot.textContent = 'npm 重装依赖 / 自动备份注入 start.sh 为桌面专属功能，App 无对应环境，未移植。';
    foot.style.cssText = 'font-size:11px;opacity:.6;line-height:1.4;margin-top:12px;text-align:center;';
    card.appendChild(foot);

    overlay.appendChild(card);
    overlay.addEventListener('click', function (e) { if (e.target === overlay) overlay.remove(); });
    (document.body || document.documentElement).appendChild(overlay);

    // 插入 DOM 后按实际渲染高度做像素级垂直居中。
    // 该 WebView 对 top:50% / flex 居中解析异常，故用像素计算绕开。
    function foxCenter() {
        try {
            var vh = window.innerHeight || document.documentElement.clientHeight || 640;
            var ch = card.offsetHeight;
            var top = Math.max(8, Math.floor((vh - ch) / 2));
            card.style.setProperty('top', top + 'px', 'important');
        } catch (e) {}
    }
    foxCenter();
    setTimeout(foxCenter, 60);   // 兜底：内容异步渲染后重算一次
}

function injectFoxButton() {
    var headers = document.querySelectorAll('.welcomeHeaderTitle');
    for (var i = 0; i < headers.length; i++) {
        var h = headers[i];
        if (h.querySelector('.__fox_fs_btn')) continue;      // 幂等
        var gear = h.querySelector('.recentChatsSettings');
        if (!gear) continue;
        var btn = document.createElement('div');
        btn.className = 'mes_button __fox_fs_btn';
        btn.title = 'Foxium V2 维护工具';
        btn.style.cssText = 'cursor:pointer;display:flex;align-items:center;justify-content:center;font-weight:700;font-size:13px;';
        btn.textContent = 'fs';
        btn.addEventListener('click', function (e) { e.stopPropagation(); openFoxPanel(); });
        h.insertBefore(btn, gear);   // 插到齿轮左边
    }
}

// ===== 自动确认「内嵌世界书」导入弹窗（对齐视频2）=====
// SillyTavern 打开带 character_book 的角色卡时，world-info.js 的 checkEmbeddedWorld()
// 会弹确认框："This character has an embedded World/Lorebook. Would you like to import it now?"
// 用户希望自动点「是(Yes)」直接导入世界书，无需每次手动确认。
// 用开关 __st_auto_world 控制（默认开启，置 '0' 可关闭），只命中这条特定文案的
// CONFIRM 弹窗，绝不误伤删除/覆盖等其它确认框。
function __stAutoConfirmWorldPopup() {
    if (!__stFlagOn('__st_auto_world')) return;
    try {
        var pops = document.querySelectorAll('dialog.popup, .popup');
        for (var i = 0; i < pops.length; i++) {
            var p = pops[i];
            if (p.__stWorldAutoDone) continue;              // 幂等：每个弹窗只处理一次
            var content = p.querySelector('.popup-content') || p;
            var txt = content.textContent || '';
            if (txt.indexOf('embedded World/Lorebook') < 0 || txt.indexOf('Would you like to import it now') < 0) continue;
            var ok = p.querySelector('.popup-button-ok');
            if (!ok) continue;
            p.__stWorldAutoDone = true;
            (function (btn) {
                setTimeout(function () { try { btn.click(); } catch (e) {} }, 200);
            })(ok);
        }
    } catch (e) {}
}

function scan() {
    // body 动态就绪后重新应用字号/动画设置（注入时 body 可能还不存在）
    applyUiOptions();
    lazyScanImgs();
    __stAutoConfirmWorldPopup();
    // [已移到原生首页] Foxium 维护面板入口不再显示在齿轮左侧
    // injectFoxButton();
    var popups = document.querySelectorAll('.popup');
    for (var i = 0; i < popups.length; i++) inject(popups[i]);
}

// 快速响应 + 兜底轮询：覆盖弹窗动态创建 / 页面重建等情况。
// 后台时降频到 4 秒一次，减少 JS 唤醒次数以省电；回到前台恢复 800ms。
try {
    var mo = new MutationObserver(function () { if (!__stBgHidden) scan(); });
    mo.observe(document.body, { childList: true, subtree: true });
} catch (e) {}
setInterval(function () { if (!__stBgHidden) scan(); }, 800);
setInterval(function () { if (__stBgHidden) scan(); }, 4000);
scan();

// ===== 酒馆助手脚本队列：通过 TavernHelper 官方 API 安装/删除脚本 =====
// 背景：不能在图1直接改 settings.json——酒馆助手把 extension_settings 读进
// Pinia 内存并 deep watch 自动写回，直接改文件会被内存旧数据覆盖。
// 正解：图1安装器把操作写入待装队列，这里等酒馆助手就绪后调用它自己的
// window.TavernHelper.updateScriptTreesWith 合并脚本，走正规通道立即生效。
var __stHelperQueueDone = false;
function __stConsumeHelperQueue() {
    if (__stHelperQueueDone) return;
    try {
        // 等酒馆助手就绪：TavernHelper 全局对象 + updateScriptTreesWith 方法
        var TH = window.TavernHelper;
        if (!TH || typeof TH.updateScriptTreesWith !== 'function') return;
        if (!window.STLan || typeof window.STLan.consumeHelperScriptQueue !== 'function') return;
        var raw = window.STLan.consumeHelperScriptQueue();
        if (!raw) return;
        var queue;
        try { queue = JSON.parse(raw); } catch (e) { return; }
        var ops = (queue && queue.ops) || [];
        if (!ops.length) return; // 队列为空，停止轮询
        // 一次性把全部 install/uninstall 应用到全局脚本树
        var changed = TH.updateScriptTreesWith(function (trees) {
            var arr = Array.isArray(trees) ? trees.slice() : [];
            ops.forEach(function (op) {
                if (op.op === 'install' && op.script && op.script.id) {
                    arr = arr.filter(function (t) { return t.id !== op.script.id; });
                    arr.push(op.script);
                } else if (op.op === 'uninstall' && op.id) {
                    arr = arr.filter(function (t) { return t.id !== op.id && t.name !== op.id; });
                }
            });
            return arr;
        }, { type: 'global' });
        __stHelperQueueDone = true;
        try { if (window.toastr) toastr.success('酒馆助手脚本已安装，立即生效'); } catch (e) {}
        try { console.log('[SillyBar] 酒馆助手脚本队列已应用，脚本数=', (changed && changed.length) || 0); } catch (e) {}
    } catch (e) {
        try { console.log('[SillyBar] 消费脚本队列异常', e); } catch (ee) {}
    }
}
var __stHelperQueueTimer = setInterval(__stConsumeHelperQueue, 1500);
// 页面加载后也立即尝试一次
setTimeout(__stConsumeHelperQueue, 800);

// ===== 主界面数据就绪信号：通知原生首页放行「进入酒馆」=====
// 背景：原生首页为消除"空框架/黑屏"，需在酒馆前端真正渲染完主界面后才放行。
// 关键：截图"图1黑屏"正是 firstLoadInit 跑到 getCharacters 之后、但欢迎页
// (openWelcomeScreen, 挂在 APP_READY 上) 还没渲染的中间态——此时若放行就是空壳。
// 因此只在 SillyTavern 官方 APP_READY（firstLoadInit 全部完成 + welcome screen
// 已渲染）时才通过 JS 桥写 runtimeBase/data_ready.flag 标记，原生 ReadyDelay
// 检测到它才放行。兜底也改用"#chat 已有实际内容"这一真实渲染标志，
// 绝不再用不存在的 .splash-screen class 判断（那会恒为真导致提前放行）。
var __stDataReadySent = false;
function __stNotifyDataReady() {
    if (__stDataReadySent) return;
    try {
        if (window.STLan && typeof window.STLan.markDataReady === 'function') {
            window.STLan.markDataReady();
            __stDataReadySent = true;
            try { console.log('[SillyBar] 主界面已就绪，已通知原生首页'); } catch (e) {}
        }
    } catch (e) {}
}
try {
    var __stCtx = (window.SillyTavern && window.SillyTavern.getContext && window.SillyTavern.getContext()) || null;
    if (__stCtx && __stCtx.eventSource && __stCtx.eventTypes) {
        __stCtx.eventSource.on(__stCtx.eventTypes.APP_READY, __stNotifyDataReady);
    }
} catch (e) {}
// 兜底：脚本注入可能晚于 APP_READY 事件，用 DOM 实际渲染结果判断。
// 欢迎页渲染后 #chat 下有 .welcomePanel（或最近聊天 .recentChat）；
// 普通聊天则有 .mes。任一存在即说明主界面已真正渲染（图2），才发信号。
var __stReadyTries = 0;
var __stReadyTimer = setInterval(function () {
    if (__stDataReadySent) { clearInterval(__stReadyTimer); return; }
    if (++__stReadyTries > 40) { clearInterval(__stReadyTimer); return; } // 20 秒放弃，交给原生超时兜底
    try {
        var chat = document.querySelector('#chat');
        if (!chat) return;
        var rendered = chat.querySelector('.welcomePanel') || chat.querySelector('.recentChat') || chat.querySelector('.mes');
        if (rendered) __stNotifyDataReady();
    } catch (e) {}
}, 500);
})();
