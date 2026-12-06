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

    # 4) 缩短启动页停留：showBrowser() 中 loadUrl 后固定延时 6000ms(0x1770)
    #    才把 WebView 切到前台（隐藏"正在初始化..."启动页）。
    #    改为 1800ms(0x708)：明显加快，仍给 WebView 首帧渲染留时间。
    #    幂等：检测 0x708 已存在则跳过。
    SPLASH_OLD = '''    const-wide/16 v2, 0x1770

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1268
    return-void
.end method

.method private showError'''
    SPLASH_NEW = '''    const-wide/16 v2, 0x708

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1268
    return-void
.end method

.method private showError'''
    if SPLASH_OLD in s:
        s = s.replace(SPLASH_OLD, SPLASH_NEW, 1)
        print("[ok] splash delay 6000ms -> 1800ms")
    elif 'const-wide/16 v2, 0x708' in s:
        print("[skip] splash delay already shortened")
    else:
        print("[warn] splash delay anchor not found")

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
