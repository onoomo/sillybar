package com.sillytavern.mobile;

import android.content.Context;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.net.Uri;
import android.os.PowerManager;
import android.provider.Settings;
import android.view.View;
import android.widget.ImageView;

/**
 * 首页「后台运行」系统能力桥：WakeLock（熄屏保持运行）、电池优化白名单、图标加载。
 * Android API 调用全部集中在此，用精确签名的最小 stub 编译（D8 不打包 stub，运行时用系统真类）。
 * Kotlin 首页只调用纯 Java 签名的方法（含返回 View），避免在 Kotlin stub 里堆叠 Android 类。
 */
public final class SystemBridge {
    private static PowerManager.WakeLock wakeLock;
    private static final String DEBUG_FILE = "/storage/emulated/0/Android/data/com.sillytavern.mobile/intent_debug.txt";

    /** 诊断日志：所有跳转异常落盘，不再静默吞掉。 */
    private static void dbg(String msg) {
        try {
            java.io.File f = new java.io.File(DEBUG_FILE);
            java.io.File p = f.getParentFile();
            if (p != null) p.mkdirs();
            java.io.FileWriter w = new java.io.FileWriter(f, true);
            w.write(msg + "\n");
            w.close();
        } catch (Throwable ignored) {}
    }

    /** 构造首页 logo View：从 assets 解码 st_logo.png 到 ImageView，失败返回 null。 */
    public static View buildLogoView(Context ctx) {
        try {
            java.io.InputStream in = ctx.getAssets().open("st_logo.png");
            Bitmap bmp;
            try {
                bmp = BitmapFactory.decodeStream(in);
            } finally {
                try { in.close(); } catch (Throwable ignored) {}
            }
            if (bmp == null) return null;
            ImageView iv = new ImageView(ctx);
            iv.setImageBitmap(bmp);
            iv.setScaleType(ImageView.ScaleType.FIT_CENTER);
            iv.setAdjustViewBounds(true);
            return iv;
        } catch (Throwable t) {
            return null;
        }
    }

    /** 申请/释放 PARTIAL_WAKE_LOCK（进程级持有，跨 Activity 生命周期，防止熄屏后 Node 事件循环停住）。 */
    public static void setWakeLock(Context ctx, boolean on) {
        try {
            PowerManager pm = (PowerManager) ctx.getSystemService(Context.POWER_SERVICE);
            if (pm == null) return;
            if (on) {
                if (wakeLock == null) {
                    wakeLock = pm.newWakeLock(PowerManager.PARTIAL_WAKE_LOCK, "XinMengTavern::bg");
                    wakeLock.setReferenceCounted(false);
                }
                if (!wakeLock.isHeld()) wakeLock.acquire();
            } else {
                if (wakeLock != null && wakeLock.isHeld()) wakeLock.release();
            }
        } catch (Throwable t) {
        }
    }

    /** 是否已加入电池优化白名单。 */
    public static boolean isBatteryExempt(Context ctx) {
        try {
            PowerManager pm = (PowerManager) ctx.getSystemService(Context.POWER_SERVICE);
            if (pm == null) return false;
            return pm.isIgnoringBatteryOptimizations(ctx.getPackageName());
        } catch (Throwable t) {
            return false;
        }
    }

    /** 跳转电池优化设置：未豁免时请求定向白名单，已豁免时打开系统设置列表。 */
    public static void openBatterySettings(Context ctx) {
        dbg("[battery] enter");
        PowerManager pm = null;
        try { pm = (PowerManager) ctx.getSystemService(Context.POWER_SERVICE); } catch (Throwable t) { dbg("[battery] getSystemService FAIL " + t); }
        boolean exempt = false;
        try { exempt = pm != null && pm.isIgnoringBatteryOptimizations(ctx.getPackageName()); } catch (Throwable t) { dbg("[battery] isIgnoring FAIL " + t); }
        dbg("[battery] exempt=" + exempt);
        if (exempt) {
            try {
                ctx.startActivity(new Intent(Settings.ACTION_IGNORE_BATTERY_OPTIMIZATION_SETTINGS));
                dbg("[battery] OK list");
            } catch (Throwable t) { dbg("[battery] list FAIL " + t); }
            return;
        }
        // 第一优先：请求定向加入白名单（需 REQUEST_IGNORE_BATTERY_OPTIMIZATIONS 权限，manifest 已补）
        try {
            Intent i = new Intent(Settings.ACTION_REQUEST_IGNORE_BATTERY_OPTIMIZATIONS);
            i.setData(Uri.parse("package:" + ctx.getPackageName()));
            ctx.startActivity(i);
            dbg("[battery] OK request-whitelist");
            return;
        } catch (Throwable t) {
            dbg("[battery] request-whitelist FAIL " + t);
        }
        // 兜底：打开电池优化设置列表
        try {
            ctx.startActivity(new Intent(Settings.ACTION_IGNORE_BATTERY_OPTIMIZATION_SETTINGS));
            dbg("[battery] OK fallback-list");
        } catch (Throwable t) {
            dbg("[battery] fallback-list FAIL " + t);
        }
    }
}
