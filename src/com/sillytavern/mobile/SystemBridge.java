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

import java.lang.reflect.InvocationHandler;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;

/**
 * 首页「后台运行」系统能力桥：WakeLock（熄屏保持运行）、电池优化白名单、图标加载。
 * Android API 调用全部集中在此，用精确签名的最小 stub 编译（D8 不打包 stub，运行时用系统真类）。
 * Kotlin 首页只调用纯 Java 签名的方法（含返回 View），避免在 Kotlin stub 里堆叠 Android 类。
 */
public final class SystemBridge {
    private static PowerManager.WakeLock wakeLock;
    private static final String DEBUG_FILE = "/storage/emulated/0/Android/data/com.sillytavern.mobile/intent_debug.txt";

    /**
     * 安卓 13+ 挖孔屏适配：在不牺牲沉浸式（主题 fullscreen + shortEdges，背景延伸到挖孔）
     * 的前提下，读取 DisplayCutout 安全区高度，叠加到目标 View 的顶部 padding，避免
     * logo/标题/状态卡被前置摄像头挖孔遮挡。
     *
     * 全部走反射：WindowInsets / DisplayCutout / OnApplyWindowInsetsListener 都不进编译 stub，
     * 老系统（无这些类）或 ROM 差异一律静默降级为原 padding，绝不启动崩溃。
     *
     * @param target    需要下移内容的根布局
     * @param baseTopPx 原有顶部 padding（像素），会在其上叠加挖孔安全高度
     */
    public static void applyCutoutInset(final View target, final int baseTopPx) {
        try {
            final Class<?> listenerCls = Class.forName("android.view.View$OnApplyWindowInsetsListener");
            InvocationHandler handler = new InvocationHandler() {
                @Override
                public Object invoke(Object proxy, Method method, Object[] args) throws Throwable {
                    String name = method.getName();
                    // Proxy 可能收到 Object 基础方法，给出安全返回值，绝不返回 null 触发 NPE
                    if ("toString".equals(name)) return "CutoutInsetListener";
                    if ("hashCode".equals(name)) return System.identityHashCode(proxy);
                    if ("equals".equals(name)) return proxy == (args != null ? args[0] : null);
                    if (args == null || args.length < 2 || !"onApplyWindowInsets".equals(name)) {
                        return null;
                    }
                    final Object insets = args[1];
                    int safeTop = 0;
                    try {
                        Method gdc = insets.getClass().getMethod("getDisplayCutout");
                        Object cutout = gdc.invoke(insets);
                        if (cutout != null) {
                            Method gsi = cutout.getClass().getMethod("getSafeInsetTop");
                            Object r = gsi.invoke(cutout);
                            if (r instanceof Integer) safeTop = (Integer) r;
                        }
                    } catch (Throwable ignore) {}
                    // 部分早期挖孔 ROM 不上报 DisplayCutout，只上报 systemWindowInsetTop，兜底取较大者
                    try {
                        Method gsw = insets.getClass().getMethod("getSystemWindowInsetTop");
                        Object r = gsw.invoke(insets);
                        if (r instanceof Integer) safeTop = Math.max(safeTop, (Integer) r);
                    } catch (Throwable ignore) {}

                    final int addTop = Math.max(0, safeTop);
                    try {
                        Method gl = View.class.getMethod("getPaddingLeft");
                        Method gr = View.class.getMethod("getPaddingRight");
                        Method gb = View.class.getMethod("getPaddingBottom");
                        Method sp = View.class.getMethod("setPadding",
                                int.class, int.class, int.class, int.class);
                        int l = (Integer) gl.invoke(target);
                        int r = (Integer) gr.invoke(target);
                        int b = (Integer) gb.invoke(target);
                        sp.invoke(target, l, baseTopPx + addTop, r, b);
                    } catch (Throwable ignore) {}
                    return insets;
                }
            };
            Object listener = Proxy.newProxyInstance(
                    listenerCls.getClassLoader(), new Class<?>[]{listenerCls}, handler);
            Method setListener = View.class.getMethod("setOnApplyWindowInsetsListener", listenerCls);
            setListener.invoke(target, listener);
            // 立即请求一次分发，避免首帧内容仍压在挖孔下
            try {
                Method request = View.class.getMethod("requestApplyInsets");
                request.invoke(target);
            } catch (Throwable ignore) {}
        } catch (Throwable t) {
            // 老系统 / ROM 无相关类：保持原 padding，沉浸主题照常工作
        }
    }

    /**
     * 让窗口背景色跟随首页明暗，消除 fullscreen/挖孔区透出的黑色顶栏。
     * ctx 运行时是 Activity，反射取 getWindow().setBackgroundDrawable(new ColorDrawable(color))。
     * 全部反射：不依赖具体 stub 类，老系统/ROM 差异静默降级。
     */
    public static void setWindowBgColor(Context ctx, int color) {
        try {
            if (ctx == null) return;
            Method getWindow = ctx.getClass().getMethod("getWindow");
            Object win = getWindow.invoke(ctx);
            if (win == null) return;
            Class<?> drawableCls = Class.forName("android.graphics.drawable.Drawable");
            Class<?> colorDrawableCls = Class.forName("android.graphics.drawable.ColorDrawable");
            Object cd = colorDrawableCls.getConstructor(int.class).newInstance(color);
            Method setBg = win.getClass().getMethod("setBackgroundDrawable", drawableCls);
            setBg.invoke(win, cd);
        } catch (Throwable ignored) {}
    }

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
