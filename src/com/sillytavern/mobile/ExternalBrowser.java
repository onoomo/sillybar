package com.sillytavern.mobile;

import android.content.Context;
import android.content.Intent;
import android.net.Uri;

import java.io.File;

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
 * 所有操作都吞掉异常，绝不影响 App 正常启动/运行。
 */
public final class ExternalBrowser {
    private static final String FLAG = "launch_external_browser.on";

    // 启动时缓存的 Context，供 JS 桥点击时立即拉起浏览器使用
    private static Context sContext;

    private static File flagFile(File runtimeBase) {
        File base = runtimeBase != null ? runtimeBase : new File("/sdcard");
        return new File(base, FLAG);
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

    /**
     * App 启动时调用：先缓存 Context，开关开启且 url 合法时用系统浏览器打开。
     * 加 NEW_TASK flag，避免把浏览器塞进本任务栈。
     */
    public static void maybeLaunch(Context ctx, File runtimeBase, String url) {
        // 无论开关是否开启，都先缓存 Context 供点击时立即拉起使用
        try { if (ctx != null) sContext = ctx; } catch (Throwable ignored) {}
        try {
            if (!isEnabled(runtimeBase)) return;
            launch(ctx, url);
        } catch (Throwable ignored) {}
    }

    /** 供 JS 桥在点击开关时调用：用已缓存的 Context 立即拉起系统浏览器。 */
    public static boolean launchNow(String url) {
        return launch(sContext, url);
    }

    private static boolean launch(Context ctx, String url) {
        try {
            if (ctx == null || url == null || url.length() == 0) return false;
            if (!url.startsWith("http://") && !url.startsWith("https://")) return false;
            Intent i = new Intent(Intent.ACTION_VIEW);
            i.setData(Uri.parse(url));
            i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            ctx.startActivity(i);
            return true;
        } catch (Throwable ignored) {
            return false;
        }
    }
}
