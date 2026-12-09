#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
方案A 联网下载版的 smali 注入脚本（幂等）。
对 apktool 反编译出来的 MainActivity.smali 做三处修改：
  1) extractRuntime 开头插入 RuntimeFetcher.ensureRuntime() 下载调用
  2) 把 getAssets().open("runtime.zip") 换成 FileInputStream(下载文件)
  3) 启动提示文字改为"下载运行环境（约49MB，需联网）"
重复运行安全：检测标记后跳过。
用法: python3 patch_smali.py <MainActivity.smali 路径>
"""
import sys

MARK = "[FIX-A]"

OLD1 = '''.method private extractRuntime(Ljava/io/File;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
'''
NEW1 = '''.method private extractRuntime(Ljava/io/File;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    # [FIX-A] download runtime from network first (ghproxy -> raw fallback)
    invoke-virtual {p0}, Lcom/sillytavern/mobile/MainActivity;->getFilesDir()Ljava/io/File;
    move-result-object v7
    new-instance v0, Ljava/io/File;
    const-string v2, "runtime_downloaded.zip"
    invoke-direct {v0, v7, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-static {v0}, Lcom/sillytavern/mobile/RuntimeFetcher;->ensureRuntime(Ljava/io/File;)V
'''

# 注入点2：从 .line 968 到 getAssets open 的 move-result-object v4 之前
START2 = '''    .line 968
    invoke-virtual {p0}, Lcom/sillytavern/mobile/MainActivity;->getAssets()'''
END2 = '''    invoke-direct {v3, v4}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V'''
NEW2 = '''    .line 968
    # [FIX-A] read from downloaded file instead of assets
    invoke-virtual {p0}, Lcom/sillytavern/mobile/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v4

    new-instance v5, Ljava/io/File;

    const-string v6, "runtime_downloaded.zip"

    invoke-direct {v5, v4, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v4, Ljava/io/FileInputStream;

    invoke-direct {v4, v5}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

'''

def patch_webviewclient(path):
    """[SPLASH-EARLY] WebView 加载完成时立即切到 WebView，提前结束 400ms 保底等待。
    原生 onPageFinished 里先注入 CSS/按钮再 setContentView，注入耗时把提前切换
    拖到 400ms 之后。这里在注入之前插入提前切换块，注入仍在切换后执行（不阻塞）。"""
    try:
        wc = open(path, encoding='utf-8').read()
    except FileNotFoundError:
        print("[warn] WebViewClient smali not found:", path)
        return
    anchor = '''.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 2
'''
    early = '''.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 2

    # [SPLASH-EARLY] WebView 加载完毕 -> 立即切到 WebView，提前结束 400ms 保底等待。
    # 注入 CSS/按钮仍在本方法后面执行，故不再阻塞启动页消失。
    iget-object v1, p0, Lcom/sillytavern/mobile/MainActivity$2;->this$0:Lcom/sillytavern/mobile/MainActivity;
    invoke-static {v1}, Lcom/sillytavern/mobile/MainActivity;->access$1900(Lcom/sillytavern/mobile/MainActivity;)Z
    move-result v1
    if-nez v1, :cond_early_done
    if-eqz p2, :cond_early_done
    const-string v1, "http://127.0.0.1:"
    invoke-virtual {p2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v1
    if-nez v1, :cond_early_done
    iget-object v1, p0, Lcom/sillytavern/mobile/MainActivity$2;->this$0:Lcom/sillytavern/mobile/MainActivity;
    const/4 v0, 0x1
    invoke-static {v1, v0}, Lcom/sillytavern/mobile/MainActivity;->access$1902(Lcom/sillytavern/mobile/MainActivity;Z)Z
    iget-object v1, p0, Lcom/sillytavern/mobile/MainActivity$2;->this$0:Lcom/sillytavern/mobile/MainActivity;
    iget-object v0, p0, Lcom/sillytavern/mobile/MainActivity$2;->this$0:Lcom/sillytavern/mobile/MainActivity;
    invoke-static {v0}, Lcom/sillytavern/mobile/MainActivity;->access$2000(Lcom/sillytavern/mobile/MainActivity;)Landroid/webkit/WebView;
    move-result-object v0
    # [NULL-GUARD] webView 可能为 null（Activity 已销毁），跳过挂载防崩溃
    if-eqz v0, :cond_early_done
    invoke-virtual {v1, v0}, Lcom/sillytavern/mobile/MainActivity;->setContentView(Landroid/view/View;)V
    :cond_early_done
'''
    if '[SPLASH-EARLY]' in wc:
        print("[skip] splash early-finish already patched")
    elif anchor in wc:
        wc = wc.replace(anchor, early, 1)
        open(path, 'w', encoding='utf-8').write(wc)
        print("[ok] splash early-finish patched in WebViewClient")
    else:
        print("[warn] onPageFinished anchor not found")

    # [UI-READY] WebView 首屏完成 -> 写 uiReady=1。
    # 首页“进入酒馆”以 uiReady 为准：后端 HTTP 200（markReady）时 WebView 首屏仍未完成，
    # 此时点击进入会看到加载画面；只有 onPageFinished + setContentView 后才真正可见。
    # 注入在 :cond_early_done 之后（早于 CSS 注入），用 MainActivity 的 access$2000 取 webView，
    # 通过 this$0 取 runtimeBase()/serverPort：runtimeBase 是 private，故用 access 包装。
    ui_ready_block = '''
    # [UI-READY] WebView 首屏加载完成 -> 标记界面就绪供首页判断（进入酒馆立即显示主界面）
    # 用 Context.getExternalFilesDir (public, invoke-virtual 安全)，不用跨类 invoke-direct 私有方法。
    if-eqz p2, :cond_ui_ready_done
    const-string v1, "http://127.0.0.1:"
    invoke-virtual {p2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v1
    if-nez v1, :cond_ui_ready_done
    iget-object v1, p0, Lcom/sillytavern/mobile/MainActivity$2;->this$0:Lcom/sillytavern/mobile/MainActivity;
    const/4 v2, 0x0
    invoke-virtual {v1, v2}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;
    move-result-object v1
    iget-object v2, p0, Lcom/sillytavern/mobile/MainActivity$2;->this$0:Lcom/sillytavern/mobile/MainActivity;
    invoke-static {v2}, Lcom/sillytavern/mobile/MainActivity;->access$100(Lcom/sillytavern/mobile/MainActivity;)I
    move-result v2
    invoke-static {v1, v2}, Lcom/sillytavern/mobile/BootStatus;->markUiReady(Ljava/io/File;I)V
    :cond_ui_ready_done
'''
    if '[UI-READY]' in wc:
        print("[skip] ui-ready mark already injected")
    else:
        # onPageFinished 的 .locals 2 需要扩到 3（用到 v2）
        wc = wc.replace('.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V\n    .locals 2\n',
                        '.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V\n    .locals 3\n', 1)
        # 在 :cond_early_done 之后、CSS 注入之前插入 uiReady 标记
        marker = '    :cond_early_done\n'
        idx = wc.find(marker)
        if idx >= 0:
            insert_at = idx + len(marker)
            wc = wc[:insert_at] + ui_ready_block + wc[insert_at:]
            open(path, 'w', encoding='utf-8').write(wc)
            print("[ok] ui-ready mark injected in onPageFinished")
        else:
            print("[warn] cond_early_done anchor not found for ui-ready")

    # [SILENT-GATE] 统一静默闸门：这是 prev 版一直漏掉的两处 WebView 挂载入口。
    #   onPageFinished 里有【两处】setContentView(webView)：SPLASH-EARLY 一处、原生尾部一处。
    #   它们完全不看 silent_boot.flag，所以后台静默启动时 WebView 首次加载完成就直接把
    #   酒馆挂到前台（视频里的白屏/自动进酒馆就是这里）。
    #   修复：在 onPageFinished 最开头读 silent_boot.flag——存在即后台静默模式，补写 uiReady
    #   信号（首页据此实时结束"正在启动"）后立即 return-void，两处挂载与 CSS 注入一并跳过，
    #   绝不在前台露出 WebView。用户主动点「进入酒馆」时 HomeActivity 删除该标记并 REORDER
    #   MainActivity，由 onResume 的 SILENT-REVEAL 恢复显示（WebView 已在后台 loadUrl 完成）。
    #   【FIX-GATE-DIR】原 if-nez 方向写反：silent(flag存在=1)时反而继续走挂载、非silent时
    #   却 return——正好导致预热自动进酒馆。改为 if-eqz：silent 进入静默分支 return，
    #   非silent(用户进入)跳到 pass 继续原逻辑。
    gate = '''
    # [SILENT-GATE] 后台静默模式：silent_boot.flag 存在 -> 补写 uiReady 后立即返回，绝不挂载 WebView。
    new-instance v0, Ljava/io/File;
    iget-object v1, p0, Lcom/sillytavern/mobile/MainActivity$2;->this$0:Lcom/sillytavern/mobile/MainActivity;
    invoke-virtual {v1}, Lcom/sillytavern/mobile/MainActivity;->getFilesDir()Ljava/io/File;
    move-result-object v1
    const-string v2, "silent_boot.flag"
    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z
    move-result v0
    # [FIX-GATE-DIR] flag存在(silent=1) -> if-eqz 不满足 -> 进入静默分支；
    #   flag不存在(用户进入=0) -> 跳到 pass 继续原挂载逻辑。
    if-eqz v0, :cond_silent_gate_pass
    # ---- 静默分支：写入 uiReady=1（主页 url 才写），让首页实时结束"正在启动" ----
    if-eqz p2, :cond_silent_gate_ret
    const-string v0, "http://127.0.0.1:"
    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :cond_silent_gate_ret
    iget-object v0, p0, Lcom/sillytavern/mobile/MainActivity$2;->this$0:Lcom/sillytavern/mobile/MainActivity;
    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;
    move-result-object v0
    iget-object v1, p0, Lcom/sillytavern/mobile/MainActivity$2;->this$0:Lcom/sillytavern/mobile/MainActivity;
    invoke-static {v1}, Lcom/sillytavern/mobile/MainActivity;->access$100(Lcom/sillytavern/mobile/MainActivity;)I
    move-result v1
    invoke-static {v0, v1}, Lcom/sillytavern/mobile/BootStatus;->markUiReady(Ljava/io/File;I)V
    :cond_silent_gate_ret
    return-void
    :cond_silent_gate_pass
'''
    gate_anchor = '''.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 3
'''
    if '[SILENT-GATE]' in wc:
        print("[skip] onPageFinished silent gate already injected")
    elif gate_anchor in wc:
        wc = wc.replace(gate_anchor, gate_anchor + gate, 1)
        open(path, 'w', encoding='utf-8').write(wc)
        print("[ok] onPageFinished silent gate injected (covers both setContentView sites)")
    else:
        print("[warn] onPageFinished gate anchor not found")

    # [NULL-GUARD-TAIL] 原生尾部 onPageFinished 的第二处 setContentView(webView)。
    #   webView 来自 access$2000 取 MainActivity 字段；若期间 Activity 已 onDestroy
    #   把字段置 null，这里同样会抛 "Cannot add a null child view" 崩溃。
    TAIL_ANCHOR = '''    invoke-static {p2}, Lcom/sillytavern/mobile/MainActivity;->access$2000(Lcom/sillytavern/mobile/MainActivity;)Landroid/webkit/WebView;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/sillytavern/mobile/MainActivity;->setContentView(Landroid/view/View;)V
'''
    TAIL_NEW = '''    invoke-static {p2}, Lcom/sillytavern/mobile/MainActivity;->access$2000(Lcom/sillytavern/mobile/MainActivity;)Landroid/webkit/WebView;

    move-result-object p2

    # [NULL-GUARD-TAIL] webView 可能为 null（Activity 已销毁），跳过挂载防崩溃
    if-eqz p2, :cond_1
    invoke-virtual {p1, p2}, Lcom/sillytavern/mobile/MainActivity;->setContentView(Landroid/view/View;)V
'''
    if '[NULL-GUARD-TAIL]' in wc:
        print("[skip] onPageFinished tail null-guard already injected")
    elif wc.count(TAIL_ANCHOR) == 1:
        wc = wc.replace(TAIL_ANCHOR, TAIL_NEW, 1)
        open(path, 'w', encoding='utf-8').write(wc)
        print("[ok] onPageFinished tail null-guard injected")
    else:
        print("[warn] onPageFinished tail anchor count=%d" % wc.count(TAIL_ANCHOR))


def main():
    if len(sys.argv) < 2:
        print("usage: patch_smali.py <MainActivity.smali> [MainActivity$2.smali]"); sys.exit(2)
    path = sys.argv[1]
    s = open(path, encoding='utf-8').read()

    # 每一步各自幂等，保证新增步骤对已 patch 过的文件也能生效
    # 1) 方法开头注入下载调用
    if 'RuntimeFetcher;->ensureRuntime' in s:
        print("[skip] step1 download already injected")
    else:
        assert s.count(OLD1) == 1, "anchor1 count=%d" % s.count(OLD1)
        s = s.replace(OLD1, NEW1)

    # 1.4) [BOOTSTRAP-NOICU-V3] 升级 bootstrap.cjs 覆盖标记，强制覆盖老用户已装版本。
    #      patchAssetIfNeeded 仅当目标文件「不含」标记串时才从 assets 覆盖。
    #      ST-NOICU-2 已装用户普遍存在；本次新增 BPE 分词正则补丁，升到 ST-NOICU-3
    #      与 patches/bootstrap.cjs 顶部标记一致，触发一次性覆盖，修复完整版 code=0 崩溃。
    #      兼容从原始 "0.0.0.0" 或上一版 "ST-NOICU-2" 升级。
    BSM_BASE = '''    const-string v0, "patch/bootstrap.cjs"

    const-string v1, "__MARK__"

    const-string v2, "bootstrap.cjs"'''
    BSM_NEW = BSM_BASE.replace('__MARK__', 'ST-NOICU-3')
    if 'ST-NOICU-3' in s:
        print("[skip] bootstrap no-icu marker already ST-NOICU-3")
    elif s.count(BSM_BASE.replace('__MARK__', '0.0.0.0')) == 1 or s.count(BSM_BASE.replace('__MARK__', 'ST-NOICU-2')) == 1:
        s = s.replace(BSM_BASE.replace('__MARK__', '0.0.0.0'), BSM_NEW, 1)
        s = s.replace(BSM_BASE.replace('__MARK__', 'ST-NOICU-2'), BSM_NEW, 1)
        print("[ok] bootstrap no-icu marker upgraded to ST-NOICU-3")
    else:
        print("[warn] bootstrap marker anchor not found")

    # 1.5) [RUNTIME-SPLIT] 运行目录按版本解析：slim=SillyTavern / full=SillyTavernFull。
    #      原本写死 new File(runtimeBase(), "SillyTavern")。改为调用 RuntimePaths.runtimeDir，
    #      它读 runtimeBase/runtime_variant.txt 决定目录名。由于解压目标、bootstrap.cjs、
    #      Node 工作目录、tidy、备份桥全部从 v0(=runtimeDir) 派生，改这一处即可整体切分。
    RSPLIT_OLD = '''    new-instance v0, Ljava/io/File;

    invoke-direct {p0}, Lcom/sillytavern/mobile/MainActivity;->runtimeBase()Ljava/io/File;

    move-result-object v1

    const-string v2, "SillyTavern"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
'''
    RSPLIT_NEW = '''    # [RUNTIME-SPLIT] 按版本选择独立运行时目录（slim=SillyTavern / full=SillyTavernFull）
    invoke-direct {p0}, Lcom/sillytavern/mobile/MainActivity;->runtimeBase()Ljava/io/File;

    move-result-object v1

    invoke-static {v1}, Lcom/sillytavern/mobile/RuntimePaths;->runtimeDir(Ljava/io/File;)Ljava/io/File;

    move-result-object v0
'''
    if 'RuntimePaths;->runtimeDir' in s:
        print("[skip] runtime-dir split already injected")
    elif s.count(RSPLIT_OLD) == 1:
        s = s.replace(RSPLIT_OLD, RSPLIT_NEW, 1)
        print("[ok] runtime-dir split injected (slim/full independent dirs)")
    else:
        print("[warn] runtime-dir split anchor not found (count=%d)" % s.count(RSPLIT_OLD))

    # 2) 输入源替换（assets -> 下载文件）
    start = s.find(START2)
    if start < 0:
        print("[skip] step2 input source already replaced")
    else:
        end = s.find(END2, start)
        assert end > start, "anchor2 end not found"
        s = s[:start] + NEW2 + s[end:]

    # 2.5) onCreate 开头注入 CrashLogger.install()（诊断版：崩溃写日志到 Download）
    oc_anchor = '''.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 149
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V
'''
    oc_new = '''.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    .line 149
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    # [SILENT-BOOT] 静默判定：Intent extra 或标记文件任一为真即静默。
    #   标记文件解决"杀进程后系统从任务栈恢复MainActivity用旧Intent(无extra)导致logo黑屏/两次初始化"：
    #   切换/重启前由首页写 silent_boot.flag，系统恢复的MainActivity读到它也静默，不再显示logo。
    invoke-virtual {p0}, Lcom/sillytavern/mobile/MainActivity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string v1, "silent_boot"
    const/4 v2, 0x0
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z
    move-result v0
    invoke-virtual {p0}, Lcom/sillytavern/mobile/MainActivity;->getFilesDir()Ljava/io/File;
    move-result-object v1
    new-instance v2, Ljava/io/File;
    const-string v3, "silent_boot.flag"
    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z
    move-result v1
    or-int v0, v0, v1
    iput-boolean v0, p0, Lcom/sillytavern/mobile/MainActivity;->silentBoot:Z

    # [FIX-A] install crash logger (writes stack trace to /sdcard/Download/sillybar_crash.txt)
    invoke-static {}, Lcom/sillytavern/mobile/CrashLogger;->install()V
'''
    if oc_anchor in s and 'CrashLogger;->install' not in s:
        s = s.replace(oc_anchor, oc_new, 1)
        print("[ok] crash logger installed in onCreate")
    elif 'CrashLogger;->install' in s:
        print("[skip] crash logger already installed")
    else:
        print("[warn] onCreate anchor not found for crash logger")

    # 2.6) [SILENT-BOOT] 声明 silentBoot 字段：后台静默启动（跑 Node 不显示 UI）。
    if '.field private silentBoot:Z' not in s:
        FIELD_ANCHOR = '.field private volatile browserAttached:Z'
        if FIELD_ANCHOR in s:
            s = s.replace(FIELD_ANCHOR,
                          FIELD_ANCHOR + '\n.field private silentBoot:Z', 1)
            print("[ok] silentBoot field declared")
        else:
            print("[warn] silentBoot field anchor not found")
    else:
        print("[skip] silentBoot field already declared")

    # 2.7) [SILENT-BOOT] Node 就绪、即将显示 WebView 时恢复窗口背景为不透明。
    #   静默启动把窗口设成了透明（用户看不到它），但用户点「进入酒馆」复用同一
    #   MainActivity 时必须恢复正常背景，否则 WebView 加载期间会透出桌面/首页。
    SHOWBROWSER_HEAD = '''.method private showBrowser()V
    .locals 7

    .line 1177
    new-instance v0, Landroid/webkit/WebView;'''
    SHOWBROWSER_HEAD_NEW = '''.method private showBrowser()V
    .locals 7

    # [SILENT-BOOT] 显示 WebView 前恢复不透明窗口背景（撤销静默透明）。
    invoke-virtual {p0}, Lcom/sillytavern/mobile/MainActivity;->getWindow()Landroid/view/Window;
    move-result-object v5
    const/4 v6, 0x0
    invoke-virtual {v5, v6}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1177
    new-instance v0, Landroid/webkit/WebView;'''
    if 'setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V' in s:
        print("[skip] showBrowser window restore already injected")
    elif s.count(SHOWBROWSER_HEAD) == 1:
        s = s.replace(SHOWBROWSER_HEAD, SHOWBROWSER_HEAD_NEW, 1)
        print("[ok] showBrowser window restore injected")
    else:
        print("[warn] showBrowser head anchor not found (count=%d)" % s.count(SHOWBROWSER_HEAD))

    # 3.8) [BOOT-STATUS] 首页后台自动启动状态桥：
    #      onCreate 里 showLoading 之后标记启动时刻；HTTP 200 就绪时标记就绪。
    #      首页读 boot_status.json 取代 socket 探测，并精确显示「启动用时」。
    BS_START_ANCHOR = '''    const-string p1, "\\u6b63\\u5728\\u521d\\u59cb\\u5316..."

    invoke-direct {p0, p1}, Lcom/sillytavern/mobile/MainActivity;->showLoading(Ljava/lang/String;)V
'''
    BS_START_NEW = '''    const-string p1, "\\u6b63\\u5728\\u521d\\u59cb\\u5316..."

    # [NO-SPLASH] 无条件跳过 ST logo 启动页（图1）：任何进入路径都不显示。
    #   原因：extra/flag 信号在"进程被杀后系统从任务栈恢复"时会丢失旧 Intent，不可靠；
    #   靠 doOpenTavern 传 extra 无法根治"点进入还闪 logo"。
    #   Node 在独立 ST-Bootstrap 线程启动，不依赖启动页 UI；透明主题下窗口透出首页，
    #   用户点「进入酒馆」不再看到图1，直到 WebView 首屏就绪直接显示酒馆（图2）。
    #   status 字段保持 null 安全：setStatusStatic 已判空，下载进度在首页完成。
    invoke-virtual {p0}, Lcom/sillytavern/mobile/MainActivity;->getWindow()Landroid/view/Window;
    move-result-object v0
    new-instance v1, Landroid/graphics/drawable/ColorDrawable;
    const/4 v2, 0x0
    invoke-direct {v1, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V
    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    # [BOOT-STATUS] 标记启动时刻（供首页计算启动用时）
    invoke-direct {p0}, Lcom/sillytavern/mobile/MainActivity;->runtimeBase()Ljava/io/File;
    move-result-object v0
    invoke-static {v0}, Lcom/sillytavern/mobile/BootStatus;->markStart(Ljava/io/File;)V
'''
    if 'BootStatus;->markStart' in s:
        print("[skip] boot-status markStart already injected")
    elif s.count(BS_START_ANCHOR) == 1:
        s = s.replace(BS_START_ANCHOR, BS_START_NEW, 1)
        print("[ok] boot-status markStart injected in onCreate")
    else:
        print("[warn] boot-status markStart anchor count=%d" % s.count(BS_START_ANCHOR))

    BS_READY_ANCHOR = '''    .line 244
    invoke-direct {p0}, Lcom/sillytavern/mobile/MainActivity;->syncKeepAliveWithConfig()V
'''
    BS_READY_NEW = '''    .line 244
    # [BOOT-STATUS] Node 服务 HTTP 200 就绪，写状态文件供首页读取
    invoke-direct {p0}, Lcom/sillytavern/mobile/MainActivity;->runtimeBase()Ljava/io/File;
    move-result-object v4
    iget v5, p0, Lcom/sillytavern/mobile/MainActivity;->serverPort:I
    invoke-static {v4, v5}, Lcom/sillytavern/mobile/BootStatus;->markReady(Ljava/io/File;I)V
    invoke-direct {p0}, Lcom/sillytavern/mobile/MainActivity;->syncKeepAliveWithConfig()V
'''
    if 'BootStatus;->markReady' in s:
        print("[skip] boot-status markReady already injected")
    elif s.count(BS_READY_ANCHOR) == 1:
        s = s.replace(BS_READY_ANCHOR, BS_READY_NEW, 1)
        print("[ok] boot-status markReady injected at HTTP 200")
    else:
        print("[warn] boot-status markReady anchor count=%d" % s.count(BS_READY_ANCHOR))

    # 3.9) [SILENT-BACKGROUND] 后台预热"无痕"：silent 时 MainActivity 退到后台。
    #   现象：切换版本/冷启动后台预热时，silent MainActivity(:node 独立进程/独立 task)
    #   被 REORDER_TO_FRONT 拉到前台，透明窗口下没有 HomeActivity(主进程另一 task)，
    #   于是透出黑色 → 用户看到约 4 秒黑屏，误以为"自动进酒馆"。
    #   正解：silent 时把 MainActivity 移到后台，让首页 task 露出；为确保 :node 进程
    #   退后台后 Node 不被冻结，先把前台保活服务提前到此处(startKeepAliveServiceInternal)，
    #   它 startForeground 后 :node 即前台服务进程，Node 照常启动。
    #   非 silent(用户主动点进入)不注入退后台，正常显示酒馆。
    SILENT_BG_ANCHOR = '''    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 261
    return-void
.end method
'''
    SILENT_BG_NEW = '''    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    # [SILENT-HOME-FRONT] silent 预热：提前拉起前台保活服务撑住 :node，然后把【首页 Activity】
    #   REORDER_TO_FRONT 提到栈顶盖住本 MainActivity —— 因为两者同 task(均无独立 taskAffinity)，
    #   moveTaskToBack 会把首页一起退到后台反而露出桌面，故必须显式 REORDER 首页回栈顶。
    #   MainActivity 留在 task 内后台：Node 线程照常跑、WebView 离屏 loadUrl 预热、
    #   onPageFinished 照常写 uiReady；用户视觉上始终是首页，杜绝黑屏/自动进入酒馆。
    #   判定必须用【纯 flag 文件】而非 silentBoot 字段：doOpenTavern 用户主动进入时
    #   传 extra silent_boot=true（只为跳过 logo），但已删除 flag 文件；用 extra 会误判为
    #   silent 而把用户进入也盖回首页。flag 存在=后台预热，flag 已删=用户主动进入。
    new-instance v0, Ljava/io/File;
    invoke-virtual {p0}, Lcom/sillytavern/mobile/MainActivity;->getFilesDir()Ljava/io/File;
    move-result-object v1
    const-string v2, "silent_boot.flag"
    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z
    move-result v0
    if-eqz v0, :cond_silent_bg_done
    invoke-direct {p0}, Lcom/sillytavern/mobile/MainActivity;->startKeepAliveServiceInternal()V
    new-instance v0, Landroid/content/Intent;
    const-class v1, Lcom/sillytavern/mobile/HomeActivity;
    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    const/high16 v1, 0x20000
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
    invoke-virtual {p0, v0}, Lcom/sillytavern/mobile/MainActivity;->startActivity(Landroid/content/Intent;)V
    :cond_silent_bg_done
    .line 261
    return-void
.end method
'''
    if 'SILENT-HOME-FRONT' in s:
        print("[skip] silent home-front already injected")
    elif s.count(SILENT_BG_ANCHOR) == 1:
        s = s.replace(SILENT_BG_ANCHOR, SILENT_BG_NEW, 1)
        print("[ok] silent home-front (keepalive early + REORDER HomeActivity to top) injected in onCreate")
    else:
        print("[warn] silent home-front anchor count=%d" % s.count(SILENT_BG_ANCHOR))

    # 4) 缩短启动页停留：showBrowser() 中 loadUrl 后固定延时才把 WebView 切到
    #    前台（隐藏"正在初始化..."启动页）。该延时是纯死等（到期仅 setContentView），
    #    runtime 在此之前的 extractRuntime 阶段已就绪，因此可安全缩短。
    #    6000ms(0x1770) -> 1800ms(0x708) -> 800ms(0x320) -> 400ms(0x190) -> 0ms(0x0)
    #    -> 400ms(0x190)。0ms 太激进易白屏，回到 400ms 给 WebView 首帧渲染留时间。
    #    幂等：把任意旧值统一替换为 0x190。
    SPLASH_TAIL = '''
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1268
    return-void
.end method

.method private showError'''
    SPLASH_NEW_HEAD = '''    const-wide/16 v2, 0x190
'''
    changed = False
    for old_head in ('    const-wide/16 v2, 0x1770\n', '    const-wide/16 v2, 0x708\n', '    const-wide/16 v2, 0x320\n', '    const-wide/16 v2, 0x0\n'):
        old_block = old_head + SPLASH_TAIL
        if old_block in s:
            s = s.replace(old_block, SPLASH_NEW_HEAD + SPLASH_TAIL, 1)
            changed = True
            break
    if changed:
        print("[ok] splash delay -> 400ms (0x190)")
    elif SPLASH_NEW_HEAD + SPLASH_TAIL in s:
        print("[skip] splash delay already 400ms")
    else:
        print("[warn] splash delay anchor not found")

    # [PERF-BOOT] 缩短 Node HTTP 就绪轮询间隔：250ms(0xfa) -> 120ms(0x78)。
    #   这是 lambda$onCreate$2 里 startNode 后等 HTTP 200 的 Thread.sleep，
    #   锚点唯一（全文件仅 1 处 const-wide/16 v2, 0xfa）。缩短后 Node 一起来
    #   更快探测到就绪、更早进入 WebView 前端加载，减少后台预热总时长约 0.1-0.2s。
    #   幂等：0xfa/0x78 都归一到 0x78。
    HTTP_SLEEP_OLD = '''    const-wide/16 v2, 0xfa

    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V'''
    HTTP_SLEEP_NEW = '''    const-wide/16 v2, 0x78

    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V'''
    if HTTP_SLEEP_OLD in s:
        s = s.replace(HTTP_SLEEP_OLD, HTTP_SLEEP_NEW, 1)
        print("[ok] node HTTP poll 250ms(0xfa) -> 120ms(0x78)")
    elif HTTP_SLEEP_NEW in s:
        print("[skip] node HTTP poll already 120ms")
    else:
        print("[warn] node HTTP poll anchor not found")

    # 4) [启动图动画] 恢复 showLoading 启动页（每次从原始 APK 反编译，调用天然存在），
    #    并在 logo ImageView addView 之后挂 SplashAnim.animate(v2)，让新启动图
    #    做呼吸+浮动+摆动动画。st_logo.png 由 build.sh 用 patches/启动图 覆盖。
    SHOWLOADING_CALL = '    invoke-direct {p0, p1}, Lcom/sillytavern/mobile/MainActivity;->showLoading(Ljava/lang/String;)V'
    if s.count(SHOWLOADING_CALL) == 1:
        print("[ok] splash screen kept (showLoading present)")
    elif s.count(SHOWLOADING_CALL) == 0:
        print("[warn] showLoading call missing - splash may not show")
    else:
        print("[warn] showLoading call count=%d" % s.count(SHOWLOADING_CALL))

    # 注入点：showLoading 里 logo 的 addView（line 1007）之后、齿轮 new-instance 之前。
    # 此处 v2 仍指向 logo ImageView（4473 addView 之后、4476 new-instance v2 之前）。
    LOGO_ANIM_ANCHOR = '''    .line 1007
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1009
    new-instance v2, Landroid/widget/ImageView;'''
    LOGO_ANIM_NEW = '''    .line 1007
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    # [SPLASH-ANIM] 给启动 logo 挂左右滚动动画
    invoke-static {v2}, Lcom/sillytavern/mobile/SplashAnim;->animate(Landroid/widget/ImageView;)V

    .line 1009
    new-instance v2, Landroid/widget/ImageView;'''
    if 'SplashAnim;->animate' in s:
        print("[skip] splash anim already attached")
    elif s.count(LOGO_ANIM_ANCHOR) == 1:
        s = s.replace(LOGO_ANIM_ANCHOR, LOGO_ANIM_NEW, 1)
        print("[ok] splash anim attached to logo")
    else:
        print("[warn] logo anim anchor not found (count=%d)" % s.count(LOGO_ANIM_ANCHOR))

    # 4.1) [精简启动页] 去掉齿轮图片与"正在初始化"文字/方块进度条，只留圆形 logo。
    #      nop 掉齿轮 ImageView 的 addView 与 status TextView 的 addView；
    #      status 字段本身保留（setStatusStatic 已判空），但不再显示。
    GEAR_ADD = '''    .line 1019
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V'''
    if s.count(GEAR_ADD) == 1:
        s = s.replace(GEAR_ADD, '''    .line 1019
    nop''', 1)
        print("[ok] splash gear addView nop'd")
    else:
        print("[skip/warn] gear addView count=%d" % s.count(GEAR_ADD))

    STATUS_ADD = '''    .line 1025
    iget-object p1, p0, Lcom/sillytavern/mobile/MainActivity;->status:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V'''
    # [DL-PROGRESS] 保留 status 视图并在其后挂载下载进度条。
    # 进度条只在下载阶段显示（SplashProgress 内部控制），初始化/加载阶段为空白。
    STATUS_ATTACH = '''    .line 1025
    iget-object p1, p0, Lcom/sillytavern/mobile/MainActivity;->status:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    # [DL-PROGRESS] 挂载下载进度条（仅下载阶段显示）
    iget-object v1, p0, Lcom/sillytavern/mobile/MainActivity;->handler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/sillytavern/mobile/MainActivity;->status:Landroid/widget/TextView;

    invoke-static {v1, v2}, Lcom/sillytavern/mobile/SplashProgress;->attach(Landroid/os/Handler;Landroid/widget/TextView;)V'''
    if 'SplashProgress;->attach' in s:
        print("[skip] download progress attach present")
    elif s.count(STATUS_ADD) == 1:
        s = s.replace(STATUS_ADD, STATUS_ATTACH, 1)
        print("[ok] status view kept + download progress attached")
    else:
        print("[skip/warn] status addView count=%d" % s.count(STATUS_ADD))

    # 3.5) 注册 STBackup 备份桥：在 STLan 桥注册之后追加。
    #      BackupBridge 为顶层类，构造接收 runtimeBase()（File），内部定位 SillyTavern 数据根。
    BK_ANCHOR = '''    const-string v2, "STLan"

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V
'''
    BK_NEW = '''    const-string v2, "STLan"

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    # [STBackup] register整机数据备份桥（导入与导出）
    iget-object v0, p0, Lcom/sillytavern/mobile/MainActivity;->webView:Landroid/webkit/WebView;

    invoke-direct {p0}, Lcom/sillytavern/mobile/MainActivity;->runtimeBase()Ljava/io/File;

    move-result-object v3

    new-instance v4, Lcom/sillytavern/mobile/BackupBridge;

    invoke-direct {v4, v3}, Lcom/sillytavern/mobile/BackupBridge;-><init>(Ljava/io/File;)V

    const-string v5, "STBackup"

    invoke-virtual {v0, v4, v5}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V
'''
    if 'STBackup' in s:
        print("[skip] STBackup bridge already registered")
    elif s.count(BK_ANCHOR) == 1:
        s = s.replace(BK_ANCHOR, BK_NEW, 1)
        print("[ok] STBackup bridge registered")
    else:
        print("[warn] STBackup anchor not found (count=%d)" % s.count(BK_ANCHOR))

    # 3.6) [下载进度条] attach 已在 status addView 之后注入（见 4.1），
    #      这里仅做幂等确认，不再移除。进度条只在下载阶段显示。
    if 'SplashProgress;->attach' in s:
        print("[ok] download progress attach confirmed")
    else:
        print("[warn] download progress attach missing")

    # 3.7) 启动 Node 前清空旧 node-startup.log（在 native 打开句柄之前截断，避免空洞）
    #      锚点：nodeLogPath 赋值之后、构造 Thread 之前。此时 v4 = 日志绝对路径，
    #      紧随其后 v4 被 new-instance Thread 覆盖，故直接用 v4 传参，零寄存器冲突。
    LC_ANCHOR = '''    iput-object v4, p0, Lcom/sillytavern/mobile/MainActivity;->nodeLogPath:Ljava/lang/String;

    .line 221
    new-instance v4, Ljava/lang/Thread;'''
    LC_NEW = '''    iput-object v4, p0, Lcom/sillytavern/mobile/MainActivity;->nodeLogPath:Ljava/lang/String;

    # [LOG-CLEANER] 启动 Node 前清空旧日志（native 句柄打开之前）
    invoke-static {v4}, Lcom/sillytavern/mobile/LogCleaner;->clear(Ljava/lang/String;)V

    .line 221
    new-instance v4, Ljava/lang/Thread;'''
    if 'LogCleaner;->clear' in s:
        print("[skip] log cleaner already injected")
    elif s.count(LC_ANCHOR) == 1:
        s = s.replace(LC_ANCHOR, LC_NEW, 1)
        print("[ok] log cleaner injected before Node thread")
    else:
        print("[warn] log cleaner anchor not found (count=%d)" % s.count(LC_ANCHOR))

    # 3) 提示文字（可选）：解压 -> 下载
    esc_old = ''.join('\\u%04x' % ord(c) if ord(c) > 127 else c
                      for c in '首次启动，正在解压运行环境（约 130MB，仅需一次）…')
    esc_new = ''.join('\\u%04x' % ord(c) if ord(c) > 127 else c
                      for c in '首次启动，正在下载运行环境（约 49MB，需联网，仅一次）…')
    if esc_old in s:
        s = s.replace(esc_old, esc_new)
        print("[ok] status text updated")
    else:
        print("[warn] status text anchor not found (optional)")

    # 4.2) [EXT-BROWSER] 「启动时打开外置浏览器」开关：在 showBrowser 的
    #      loadUrl(appUrl) 之后读标记，开启则用 ACTION_VIEW 拉起系统浏览器。
    #      注入点：loadUrl 之后、handler 延时之前。此段 v4/v5/v6 空闲。
    EXT_ANCHOR = '''    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 1262
    iget-object v0, p0, Lcom/sillytavern/mobile/MainActivity;->handler:Landroid/os/Handler;
'''
    EXT_NEW = '''    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    # [EXT-BROWSER] 若「启动时打开外置浏览器」开关开启，用系统浏览器打开酒馆
    invoke-direct {p0}, Lcom/sillytavern/mobile/MainActivity;->runtimeBase()Ljava/io/File;
    move-result-object v4
    iget-object v5, p0, Lcom/sillytavern/mobile/MainActivity;->appUrl:Ljava/lang/String;
    invoke-static {p0, v4, v5}, Lcom/sillytavern/mobile/ExternalBrowser;->maybeLaunch(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)V

    .line 1262
    iget-object v0, p0, Lcom/sillytavern/mobile/MainActivity;->handler:Landroid/os/Handler;
'''
    if 'ExternalBrowser;->maybeLaunch' in s:
        print("[skip] external browser launch already injected")
    elif s.count(EXT_ANCHOR) == 1:
        s = s.replace(EXT_ANCHOR, EXT_NEW, 1)
        print("[ok] external browser launch injected after loadUrl")
    else:
        print("[warn] external browser anchor not found (count=%d)" % s.count(EXT_ANCHOR))

    # 4.3) [EXT-KEEP] 修复「完整版扩展少」：
    #      上游 removeObsoleteExtensions 会无条件删除 6 个扩展目录
    #      (stable-diffusion/caption/expressions/tts/vectors/translate)，恰是完整版独有扩展，
    #      导致完整版启动后面板只剩精简版那几个。这里做两件事：
    #      a) 在该方法开头强制 return-void，彻底禁用误删（精简版 zip 本就不含这6个，删了也无意义）；
    #      b) 在调用点后调用 ExtensionRestore.restore(runtimeDir, filesDir)，
    #         从 filesDir/runtime_full.zip 缓存把已中招用户被删的扩展补齐（不联网、不覆盖已有）。
    REMOVE_HEAD = '''.method private removeObsoleteExtensions(Ljava/io/File;)V
    .locals 8

    .line 306
    new-instance v0, Ljava/io/File;'''
    REMOVE_HEAD_NEW = '''.method private removeObsoleteExtensions(Ljava/io/File;)V
    .locals 8

    # [EXT-KEEP] 禁用上游无条件删除6个扩展的逻辑（完整版独有扩展被误删）
    return-void

    .line 306
    new-instance v0, Ljava/io/File;'''
    if '# [EXT-KEEP] 禁用上游无条件删除' in s:
        print("[skip] removeObsoleteExtensions already disabled")
    elif s.count(REMOVE_HEAD) == 1:
        s = s.replace(REMOVE_HEAD, REMOVE_HEAD_NEW, 1)
        print("[ok] removeObsoleteExtensions disabled (return-void)")
    else:
        print("[warn] removeObsoleteExtensions head anchor not found (count=%d)" % s.count(REMOVE_HEAD))

    OC_CALL = '''    .line 184
    invoke-direct {p0, v0}, Lcom/sillytavern/mobile/MainActivity;->removeObsoleteExtensions(Ljava/io/File;)V
'''
    OC_CALL_NEW = '''    .line 184
    invoke-direct {p0, v0}, Lcom/sillytavern/mobile/MainActivity;->removeObsoleteExtensions(Ljava/io/File;)V

    # [EXT-KEEP] 完整版启动：从缓存 zip 补齐被误删的6个扩展（已装用户免重新下载）
    invoke-virtual {p0}, Lcom/sillytavern/mobile/MainActivity;->getFilesDir()Ljava/io/File;
    move-result-object v5
    invoke-static {v0, v5}, Lcom/sillytavern/mobile/ExtensionRestore;->restore(Ljava/io/File;Ljava/io/File;)V
'''
    if 'ExtensionRestore;->restore' in s:
        print("[skip] ExtensionRestore call already injected")
    elif s.count(OC_CALL) == 1:
        s = s.replace(OC_CALL, OC_CALL_NEW, 1)
        print("[ok] ExtensionRestore.restore injected after cleanup")
    else:
        print("[warn] removeObsoleteExtensions call anchor not found (count=%d)" % s.count(OC_CALL))

    # 4.35) [SILENT-HOLD] 静默后台启动时不要把 WebView 挂到窗口（否则 MainActivity
    #   在前台就直接看到酒馆 = 用户反馈"点停止服务后还是进了酒馆"）。
    #   判定：silent_boot.flag 存在 → 本次是后台静默跑 Node，showBrowser 只建 WebView、
    #   loadUrl 在后台加载，不 setContentView。用户点「进入酒馆」时 HomeActivity 删掉
    #   silent_boot.flag 并再次拉起 MainActivity，onResume 检测到标记已删且 WebView 已就绪
    #   但未挂载 → 此时才 setContentView 显示酒馆。
    #   (A) showBrowser 末尾的 lambda$showBrowser$10（真正 setContentView 处）加标记判断。
    SB_ATTACH_METHOD = '''.method synthetic lambda$showBrowser$10$com-sillytavern-mobile-MainActivity()V
    .locals 1

    .line 1263
    iget-boolean v0, p0, Lcom/sillytavern/mobile/MainActivity;->browserAttached:Z

    if-nez v0, :cond_0

    .line 1264
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sillytavern/mobile/MainActivity;->browserAttached:Z

    .line 1265
    iget-object v0, p0, Lcom/sillytavern/mobile/MainActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {p0, v0}, Lcom/sillytavern/mobile/MainActivity;->setContentView(Landroid/view/View;)V

    .line 1267
    :cond_0
    return-void
.end method
'''
    SB_ATTACH_METHOD_NEW = '''.method synthetic lambda$showBrowser$10$com-sillytavern-mobile-MainActivity()V
    .locals 4

    # [SILENT-HOLD-V2] silent 预热：silent_boot.flag 存在 = 后台跑 Node + WebView 离屏预热。
    #   绝不把 WebView 挂到窗口——物理上杜绝"不点进入就自动露出酒馆"。
    #   WebView 不 attach 到 View 层级时 loadUrl / 前端 JS 依然全速执行，
    #   onPageFinished 照常触发并写 uiReady=1（见 MainActivity$2 的 SILENT-GATE 分支），
    #   故后台预热效果保留；用户点「进入酒馆」删 flag 后由 onResume 挂载已渲染好的页面。
    new-instance v0, Ljava/io/File;
    invoke-virtual {p0}, Lcom/sillytavern/mobile/MainActivity;->getFilesDir()Ljava/io/File;
    move-result-object v1
    const-string v2, "silent_boot.flag"
    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z
    move-result v0
    if-nez v0, :cond_mount        # flag 不存在(用户已点进入) -> 挂载 WebView
    return-void                   # flag 存在(silent 预热) -> 不挂载，直接返回
    :cond_mount

    .line 1263
    iget-boolean v0, p0, Lcom/sillytavern/mobile/MainActivity;->browserAttached:Z

    if-nez v0, :cond_do_mount

    return-void

    :cond_do_mount
    .line 1264
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sillytavern/mobile/MainActivity;->browserAttached:Z

    .line 1265
    iget-object v0, p0, Lcom/sillytavern/mobile/MainActivity;->webView:Landroid/webkit/WebView;

    # [NULL-GUARD] 400ms 到点时若 Activity 已 onDestroy（webView 被置 null），
    #   setContentView(null) 会抛 "Cannot add a null child view" 崩溃。
    if-eqz v0, :cond_null_skip

    const/high16 v1, 0x3f800000
    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V
    invoke-virtual {p0, v0}, Lcom/sillytavern/mobile/MainActivity;->setContentView(Landroid/view/View;)V

    :cond_null_skip
    .line 1267
    return-void
.end method
'''
    if 'SILENT-HOLD-V2' in s:
        print("[skip] showBrowser attach hold-v2 already injected")
    elif s.count(SB_ATTACH_METHOD) == 1:
        s = s.replace(SB_ATTACH_METHOD, SB_ATTACH_METHOD_NEW, 1)
        print("[ok] showBrowser attach hold-v2 injected (silent never attaches WebView)")
    else:
        print("[warn] lambda$showBrowser$10 anchor not found (count=%d)" % s.count(SB_ATTACH_METHOD))

    # (B) onResume：用户点「进入酒馆」删掉 silent_boot.flag 后重新拉起 MainActivity，
    #   此时补一次挂载——若 WebView 已就绪、尚未挂到窗口、且静默标记已删，setContentView 显示。
    ONRESUME_ANCHOR = '''.method protected onResume()V
    .locals 3

    .line 1451
    invoke-super {p0}, Landroid/app/Activity;->onResume()V
'''
    ONRESUME_NEW = '''.method protected onResume()V
    .locals 3

    .line 1451
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    # [SILENT-REVEAL] 用户主动进入：静默标记已删 → 显示已就绪的 WebView。
    new-instance v0, Ljava/io/File;
    invoke-virtual {p0}, Lcom/sillytavern/mobile/MainActivity;->getFilesDir()Ljava/io/File;
    move-result-object v1
    const-string v2, "silent_boot.flag"
    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z
    move-result v0
    if-nez v0, :cond_rv_skip
    iget-object v0, p0, Lcom/sillytavern/mobile/MainActivity;->webView:Landroid/webkit/WebView;
    if-eqz v0, :cond_rv_skip
    # [SILENT-PRELOAD] 后台预热时 WebView 已挂载但 alpha=0，这里必须先恢复 alpha=1。
    #   放在 browserAttached 判断之前，确保"已挂载"的情况也能恢复显示。
    const/high16 v1, 0x3f800000
    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V
    iget-boolean v1, p0, Lcom/sillytavern/mobile/MainActivity;->browserAttached:Z
    if-nez v1, :cond_rv_skip
    const/4 v1, 0x1
    iput-boolean v1, p0, Lcom/sillytavern/mobile/MainActivity;->browserAttached:Z
    invoke-virtual {p0}, Lcom/sillytavern/mobile/MainActivity;->getWindow()Landroid/view/Window;
    move-result-object v1
    const/4 v2, 0x0
    invoke-virtual {v1, v2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
    invoke-virtual {p0, v0}, Lcom/sillytavern/mobile/MainActivity;->setContentView(Landroid/view/View;)V
    :cond_rv_skip
'''
    if 'SILENT-REVEAL' in s:
        print("[skip] onResume reveal already injected")
    elif s.count(ONRESUME_ANCHOR) == 1:
        s = s.replace(ONRESUME_ANCHOR, ONRESUME_NEW, 1)
        print("[ok] onResume reveal injected")
    else:
        print("[warn] onResume anchor not found (count=%d)" % s.count(ONRESUME_ANCHOR))

    # 4.4) [NO-FINISH-BACK] 注入 onBackPressed：返回键切到首页，但不 finish MainActivity。
    #      根因：MainActivity 原本没有覆写 onBackPressed，用户从酒馆按系统返回键时
    #      只能重新 onCreate -> 又显示启动 splash（用户反馈"第二次进入就加载"）。
    #      改为 REORDER_TO_FRONT 把 HomeActivity 切到前台，MainActivity 保留在栈中、
    #      WebView 存活，第二次进入直接复用，不再重新走 splash。
    BACK_METHOD = '''
.method public onBackPressed()V
    .locals 2
    # [NO-FINISH-BACK] 返回键回首页但不销毁 MainActivity，保持 WebView 存活
    new-instance v0, Landroid/content/Intent;
    const-class v1, Lcom/sillytavern/mobile/HomeActivity;
    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    const/high16 v1, 0x20000
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
    invoke-virtual {p0, v0}, Lcom/sillytavern/mobile/MainActivity;->startActivity(Landroid/content/Intent;)V
    return-void
.end method
'''
    if 'onBackPressed()V' in s:
        print("[skip] onBackPressed already injected")
    else:
        s = s.rstrip() + '\n\n' + BACK_METHOD.strip() + '\n'
        print("[ok] onBackPressed injected (back -> HomeActivity, no finish)")

    # 注意：所有注入完成后再统一写回磁盘（EXT-BROWSER 注入必须在写盘之前）
    open(path, 'w', encoding='utf-8').write(s)
    print("[ok] smali patched:", path)

    # 5) [SPLASH-EARLY] WebViewClient.onPageFinished 提前结束等待
    if len(sys.argv) >= 3:
        patch_webviewclient(sys.argv[2])

if __name__ == '__main__':
    main()
