package com.sillytavern.mobile;

import android.os.Handler;
import android.widget.TextView;

/**
 * 启动页进度条显示：把 status TextView 的文字替换成「文本进度条」。
 * 初始化阶段显示滚动光点（不确定进度），下载阶段显示真实百分比。
 * 只写 volatile 字段 + Handler 定时刷新（主线程），后台线程调用 setProgress 安全。
 */
public final class SplashProgress {
    private static volatile TextView statusView = null;
    private static volatile Handler uiHandler = null;
    private static volatile int progress = -1;   // -1 = 不确定(初始化), 0..100
    private static volatile String label = "\u6b63\u5728\u521d\u59cb\u5316"; // 正在初始化
    private static volatile boolean running = false;
    private static volatile int tick = 0;
    private static final int CELLS = 16;

    private SplashProgress() {}

    /** 在 showLoading 创建 status 后调用：挂载并启动定时刷新。 */
    public static void attach(Handler h, TextView tv) {
        uiHandler = h;
        statusView = tv;
        progress = -1;
        label = "\u6b63\u5728\u521d\u59cb\u5316";
        if (!running && h != null) {
            running = true;
            h.postDelayed(LOOP, 100);
        }
    }

    /** 下载器更新进度（后台线程安全）。 */
    public static void setProgress(int pct, String text) {
        progress = pct;
        if (text != null) label = text;
    }

    /** 下载完成：满格。 */
    public static void done() {
        progress = 100;
    }

    private static final Runnable LOOP = new Runnable() {
        @Override public void run() {
            if (!running) return;
            TextView tv = statusView;
            Handler h = uiHandler;
            // 启动页被 WebView 替换后 view 不再显示，自动停止，避免空转/报错
            if (tv == null || h == null || !tv.isShown()) {
                running = false;
                return;
            }
            tick++;
            int p = progress;
            StringBuilder sb = new StringBuilder();
            sb.append(label).append('\n');
            if (p < 0) {
                // 不确定进度：4 格光点循环滚动
                int pos = tick % (CELLS + 4);
                for (int i = 0; i < CELLS; i++) {
                    sb.append((i >= pos && i < pos + 4) ? '\u25a0' : '\u25a1'); // ■ □
                }
            } else {
                if (p > 100) p = 100;
                if (p < 0) p = 0;
                int filled = p * CELLS / 100;
                for (int i = 0; i < CELLS; i++) {
                    sb.append(i < filled ? '\u25a0' : '\u25a1');
                }
                sb.append(' ').append(p).append('%');
            }
            try { tv.setText(sb.toString()); } catch (Throwable ignored) {}
            h.postDelayed(this, 90);
        }
    };
}
