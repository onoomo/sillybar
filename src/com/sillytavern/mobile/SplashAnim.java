package com.sillytavern.mobile;

import android.os.Handler;
import android.util.DisplayMetrics;
import android.content.res.Resources;
import android.widget.ImageView;

/**
 * 启动页 logo 动画：圆形 logo 从屏幕最左侧完整出现，横穿整屏滚到最右侧完整消失，
 * 并随水平位移同步自转，视觉上像一颗球从左滚到右。到右侧后回到左侧重新滚。
 * 全程 logo 都是完整的圆，不会只露出半个。
 * 只操作传入的 ImageView，不依赖 Activity 上下文；用 Handler 主线程循环驱动。
 * 当 view 不再显示（启动页被 WebView 替换）时自动停止。
 */
public final class SplashAnim {
    private SplashAnim() {}

    /** 在 showLoading 里 logo ImageView addView 之后调用。 */
    public static void animate(final ImageView view) {
        try {
            if (view == null) return;
            final Handler h = new Handler();
            h.postDelayed(new Runnable() {
                boolean inited = false;
                float halfSpan = 0f;
                float progress = 0f; // 0：完整贴左边界；1：完整贴右边界

                @Override public void run() {
                    try {
                        if (!view.isShown()) return;

                        // 第一次运行时 view 已布局完成，此时取宽度才准确
                        if (!inited) {
                            float screenW = 0f, logoW = 0f;
                            try {
                                Resources res = view.getResources();
                                if (res != null) {
                                    DisplayMetrics dm = res.getDisplayMetrics();
                                    if (dm != null) screenW = dm.widthPixels;
                                }
                                logoW = view.getWidth();
                            } catch (Throwable ignored) {}

                            float sw = screenW > 0f ? screenW : 1080f;   // 拿不到按常见宽度兜底
                            float lw = logoW > 0f ? logoW : 200f;
                            if (lw > sw) lw = sw * 0.4f;                 // logo 不该比屏幕还宽
                            // 半程 = (屏宽 - logo 宽)/2：
                            // 起始 logo 左边缘贴屏幕左边(完整可见)，结束右边缘贴屏幕右边(完整可见)
                            halfSpan = (sw - lw) / 2f;
                            inited = true;
                        }

                        float tx = -halfSpan + (2f * halfSpan) * progress;
                        // 自转与位移同步，横穿整屏约转 1.5 圈
                        float rot = 540f * progress;
                        view.setTranslationX(tx);
                        view.setRotation(rot);
                        progress += 0.012f;
                        if (progress > 1f) progress = 0f; // 到右边后从左边重新开始
                    } catch (Throwable ignored) {}
                    h.postDelayed(this, 32);
                }
            }, 60);
        } catch (Throwable ignored) {}
    }
}
