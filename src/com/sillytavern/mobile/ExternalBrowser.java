package com.sillytavern.mobile;

import android.content.Context;
import android.content.Intent;
import android.net.Uri;

import java.io.File;
import java.io.FileWriter;

/**
 * 「启动时打开外置浏览器」开关。
 *
 * 开关状态存成一个标记文件（放在 runtimeBase 下），由 Foxium 面板的
 * setExternalBrowser(boolean) 写入；App 启动时 showBrowser() 里调用
 * maybeLaunch(activity, runtimeBase, appUrl) 读取开关，开启则用系统浏览器
 * 以 ACTION_VIEW 打开酒馆地址。
 *
 * 另外：点击开关「开启」时，面板调用 launchNow(url) 立即用系统浏览器打开
 * 当前地址，无需等待下次启动。为拿到 Context，启动时先缓存一份到 sContext。
 *
 * 包名定向：面板「设置」按钮可写入目标浏览器包名（默认空）。若已设置，
 * 用 Intent.setPackage(pkg) 定向启动，规避 targetSdk 37 的包可见性问题。
 * 平时点击那一行则直接跳转外置浏览器。
 *
 * 所有异常写入 intent_debug.txt，绝不影响 App 正常启动/运行。
 */
public final class ExternalBrowser {
    private static final String FLAG = "launch_external_browser.on";
    private static final String PKG_FLAG = "launch_external_browser.pkg";
    private static final String DEBUG_FILE = "/storage/emulated/0/Android/data/com.sillytavern.mobile/intent_debug.txt";

    // 启动时缓存的 Context，供 JS 桥点击时立即拉起浏览器使用
    private static Context sContext;

    /** 诊断日志：所有跳转的异常都落盘，不再静默吞掉，便于真机定位。 */
    private static void dbg(String msg) {
        try {
            File f = new File(DEBUG_FILE);
            File p = f.getParentFile();
            if (p != null) p.mkdirs();
            FileWriter w = new FileWriter(f, true);
            w.write(msg + "\n");
            w.close();
        } catch (Throwable ignored) {}
    }

    private static File flagFile(File runtimeBase) {
        File base = runtimeBase != null ? runtimeBase : new File("/sdcard");
        return new File(base, FLAG);
    }

    private static File pkgFile(File runtimeBase) {
        File base = runtimeBase != null ? runtimeBase : new File("/sdcard");
        return new File(base, PKG_FLAG);
    }

    /** 由 BackupBridge 的 JS 桥调用，写/删标记文件。 */
    public static void setEnabled(File runtimeBase, boolean on) {
        try {
            File f = flagFile(runtimeBase);
            if (on) {
                File parent = f.getParentFile();
                if (parent != null) parent.mkdirs();
                if (!f.exists()) f.createNewFile();
            } else {
                if (f.exists()) f.delete();
            }
        } catch (Throwable ignored) {}
    }

    public static boolean isEnabled(File runtimeBase) {
        try {
            return flagFile(runtimeBase).exists();
        } catch (Throwable t) {
            return false;
        }
    }

    /** 设置/读取目标浏览器包名（默认空字符串＝不指定，走系统默认 handling）。 */
    public static void setBrowserPackage(File runtimeBase, String pkg) {
        try {
            File f = pkgFile(runtimeBase);
            File parent = f.getParentFile();
            if (parent != null) parent.mkdirs();
            if (pkg == null || pkg.trim().length() == 0) {
                if (f.exists()) f.delete();
            } else {
                FileWriter w = new FileWriter(f, false);
                w.write(pkg.trim());
                w.close();
            }
            dbg("[setPkg] '" + pkg + "'");
        } catch (Throwable t) {
            dbg("[setPkg] FAIL " + t);
        }
    }

    public static String getBrowserPackage(File runtimeBase) {
        try {
            File f = pkgFile(runtimeBase);
            if (!f.isFile()) return "";
            byte[] b = new byte[(int) f.length()];
            java.io.FileInputStream in = new java.io.FileInputStream(f);
            int n = in.read(b);
            in.close();
            return n > 0 ? new String(b, 0, n, "UTF-8").trim() : "";
        } catch (Throwable t) {
            return "";
        }
    }

    /**
     * App 启动时调用：先缓存 Context，开关开启且 url 合法时用系统浏览器打开。
     * 加 NEW_TASK flag，避免把浏览器塞进本任务栈。
     */
    public static void maybeLaunch(Context ctx, File runtimeBase, String url) {
        // 无论开关是否开启，都先缓存 Context 供点击时立即拉起使用
        try { if (ctx != null) sContext = ctx; } catch (Throwable ignored) {}
        try {
            if (!isEnabled(runtimeBase)) return;
            launch(ctx, url, getBrowserPackage(runtimeBase));
        } catch (Throwable ignored) {}
    }

    /** 供 JS 桥在点击开关时调用：用已缓存的 Context 立即拉起系统浏览器。 */
    public static boolean launchNow(String url, String pkg) {
        dbg("[launchNow] ctx=" + (sContext != null) + " url=" + url + " pkg=" + pkg);
        return launch(sContext, url, pkg);
    }

    private static boolean launch(Context ctx, String url, String pkg) {
        try {
            if (ctx == null) { dbg("[launch] NO_CONTEXT"); return false; }
            if (url == null || url.length() == 0) { dbg("[launch] EMPTY_URL"); return false; }
            if (!url.startsWith("http://") && !url.startsWith("https://")) {
                dbg("[launch] BAD_SCHEME " + url);
                return false;
            }
            Intent i = new Intent(Intent.ACTION_VIEW);
            i.setData(Uri.parse(url));
            i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            if (pkg != null && pkg.trim().length() > 0) {
                i.setPackage(pkg.trim());
            }
            ctx.startActivity(i);
            dbg("[launch] OK pkg=" + (pkg == null ? "(default)" : pkg));
            return true;
        } catch (Throwable t) {
            dbg("[launch] FAIL " + t);
            return false;
        }
    }
}
