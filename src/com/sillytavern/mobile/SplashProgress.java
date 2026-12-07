package com.sillytavern.mobile;

import android.os.Handler;
import android.widget.TextView;

/**
 * 下载进度条显示：只在「联网下载运行环境」阶段显示真实百分比进度条。
 * 初始化阶段与 WebView 加载阶段保持空白（不显示任何进度条 / 状态文字）。
 * 只写 volatile 字段 + Handler 定时刷新（主线程），后台线程调用 setProgress 安全。
 */
public final class SplashProgress {
    private static volatile TextView statusView = null;
    private static volatile Handler uiHandler = null;
    private static volatile int progress = 0;
    private static volatile String label = "";
    private static volatile boolean running = false;
    private static volatile boolean visible = false;   // 仅下载阶段为 true
    private static final int CELLS = 16;

    private SplashProgress() {}

    /** 在 showLoading 创建 status 后调用：保存引用，但初始化阶段保持空白。 */
    public static void attach(Handler h, TextView tv) {
        uiHandler = h;
        statusView = tv;
        progress = 0;
        label = "";
        visible = false;
        if (tv != null) {
            try { tv.setText(""); } catch (Throwable ignored) {}
        }
    }

    /** 下载器更新进度（后台线程安全）：首次调用时开始显示进度条。 */
    public static void setProgress(int pct, String text) {
        progress = pct;
        if (text != null) label = text;
        visible = true;
        Handler h = uiHandler;
        if (!running && h != null) {
            running = true;
            h.postDelayed(LOOP, 60);
        }
    }

    /** 下载完成：隐藏进度条并清空（进入 WebView 加载阶段不再显示）。 */
    public static void done() {
        visible = false;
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
            if (!visible) {
                // 非下载阶段：保持空白，不显示进度条
                try { tv.setText(""); } catch (Throwable ignored) {}
                h.postDelayed(this, 120);
                return;
            }
            int p = progress;
            if (p > 100) p = 100;
            if (p < 0) p = 0;
            int filled = p * CELLS / 100;
            StringBuilder sb = new StringBuilder();
            sb.append(label).append('\n');
            for (int i = 0; i < CELLS; i++) {
                sb.append(i < filled ? '\u25a0' : '\u25a1'); // ■ □
            }
            sb.append(' ').append(p).append('%');
            try { tv.setText(sb.toString()); } catch (Throwable ignored) {}
            h.postDelayed(this, 90);
        }
    };
}
