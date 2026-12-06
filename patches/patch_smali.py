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

def main():
    if len(sys.argv) < 2:
        print("usage: patch_smali.py <MainActivity.smali>"); sys.exit(2)
    path = sys.argv[1]
    s = open(path, encoding='utf-8').read()

    # 每一步各自幂等，保证新增步骤对已 patch 过的文件也能生效
    # 1) 方法开头注入下载调用
    if 'RuntimeFetcher;->ensureRuntime' in s:
        print("[skip] step1 download already injected")
    else:
        assert s.count(OLD1) == 1, "anchor1 count=%d" % s.count(OLD1)
        s = s.replace(OLD1, NEW1)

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
    .locals 2

    .line 149
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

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

    # 4) 缩短启动页停留：showBrowser() 中 loadUrl 后固定延时才把 WebView 切到
    #    前台（隐藏"正在初始化..."启动页）。该延时是纯死等（到期仅 setContentView），
    #    runtime 在此之前的 extractRuntime 阶段已就绪，因此可安全缩短。
    #    6000ms(0x1770) -> 1800ms(0x708) -> 800ms(0x320) -> 400ms(0x190)。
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
    for old_head in ('    const-wide/16 v2, 0x1770\n', '    const-wide/16 v2, 0x708\n', '    const-wide/16 v2, 0x320\n'):
        old_block = old_head + SPLASH_TAIL
        if old_block in s:
            s = s.replace(old_block, SPLASH_NEW_HEAD + SPLASH_TAIL, 1)
            changed = True
            break
    if changed:
        print("[ok] splash delay -> 400ms (0x190)")
    elif 'const-wide/16 v2, 0x190' in s:
        print("[skip] splash delay already 400ms")
    else:
        print("[warn] splash delay anchor not found")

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

    # 3.6) 启动页进度条：showLoading 末尾挂载 SplashProgress（status TextView + handler）
    #      showLoading .locals 5，v1/v2 空闲可用；setContentView 之后 view 已 attach。
    SP_ANCHOR = '''    .line 1026
    invoke-virtual {p0, v0}, Lcom/sillytavern/mobile/MainActivity;->setContentView(Landroid/view/View;)V

    .line 1027
    return-void
.end method

.method private slimMapFiles'''
    SP_NEW = '''    .line 1026
    invoke-virtual {p0, v0}, Lcom/sillytavern/mobile/MainActivity;->setContentView(Landroid/view/View;)V

    # [SPLASH-PROGRESS] 挂载启动页文本进度条
    iget-object v1, p0, Lcom/sillytavern/mobile/MainActivity;->handler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/sillytavern/mobile/MainActivity;->status:Landroid/widget/TextView;

    invoke-static {v1, v2}, Lcom/sillytavern/mobile/SplashProgress;->attach(Landroid/os/Handler;Landroid/widget/TextView;)V

    .line 1027
    return-void
.end method

.method private slimMapFiles'''
    if 'SplashProgress;->attach' in s:
        print("[skip] splash progress already attached")
    elif s.count(SP_ANCHOR) == 1:
        s = s.replace(SP_ANCHOR, SP_NEW, 1)
        print("[ok] splash progress attached in showLoading")
    else:
        print("[warn] splash progress anchor not found (count=%d)" % s.count(SP_ANCHOR))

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

    open(path, 'w', encoding='utf-8').write(s)
    print("[ok] smali patched:", path)

if __name__ == '__main__':
    main()
