package com.sillytavern.mobile;

import java.io.File;
import java.io.FileOutputStream;

/**
 * 首页后台自动启动的状态桥（纯 Java 文件 IO，不依赖任何 Android API，零签名风险）。
 *
 * 由 MainActivity 在两个时机调用：
 *  - markStart(base)：onCreate 里 Node 开始启动前，记录启动时刻；
 *  - markReady(base, port)：Node 服务 HTTP 200 就绪时，写就绪状态。
 *
 * 首页 HomeActivity 读 boot_status.json 判断服务是否真正就绪，取代不可靠的
 * socket 端口探测，并把「启动用时」精确呈现（与 dsh-tavern 同源口径）。
 */
public final class BootStatus {
    private BootStatus() {}

    private static File statusFile(File base) {
        return new File(base, "boot_status.json");
    }

    /** 记录启动时刻（毫秒），每次冷启动覆盖。 */
    public static void markStart(File base) {
        try {
            File f = statusFile(base);
            if (f.getParentFile() != null) f.getParentFile().mkdirs();
            String json = "{\"ready\":0,\"start\":" + System.currentTimeMillis() + "}";
            FileOutputStream out = new FileOutputStream(f, false);
            try { out.write(json.getBytes("UTF-8")); } finally { out.close(); }
        } catch (Throwable ignored) {}
    }

    /** Node 服务就绪时写状态：ready=1、就绪时间戳、实际端口。 */
    public static void markReady(File base, int port) {
        try {
            File f = statusFile(base);
            if (f.getParentFile() != null) f.getParentFile().mkdirs();
            long now = System.currentTimeMillis();
            // 读取之前记录的 start；若缺失则以 now 兜底（启动用时显示 0）
            long start = now;
            try {
                byte[] b = new byte[(int) f.length()];
                java.io.FileInputStream in = new java.io.FileInputStream(f);
                int n = 0, r;
                while ((r = in.read(b, n, b.length - n)) > 0) n += r;
                in.close();
                String old = new String(b, 0, n, "UTF-8");
                int p = old.indexOf("\"start\":");
                if (p >= 0) {
                    int s = p + 8;
                    int e = s;
                    while (e < old.length() && Character.isDigit(old.charAt(e))) e++;
                    if (e > s) start = Long.parseLong(old.substring(s, e));
                }
            } catch (Throwable ignored) {}
            String json = "{\"ready\":1,\"start\":" + start + ",\"at\":" + now
                    + ",\"bootMs\":" + (now - start) + ",\"port\":" + port + "}";
            FileOutputStream out = new FileOutputStream(f, false);
            try { out.write(json.getBytes("UTF-8")); } finally { out.close(); }
        } catch (Throwable ignored) {}
    }

    /**
     * WebView 首屏完成（onPageFinished）时写 uiReady=1：表示界面真正可见。
     * 首页“进入酒馆”必须以 uiReady 为准，否则后端 HTTP 200 时点进去仍是加载画面。
     * 保留 markReady 写入的 start/bootMs/port 字段，仅追加 uiReady/uiAt。
     */
    public static void markUiReady(File base, int port) {
        try {
            File f = statusFile(base);
            if (f.getParentFile() != null) f.getParentFile().mkdirs();
            long now = System.currentTimeMillis();
            long start = now;
            int usePort = port > 0 ? port : 8190;
            try {
                byte[] b = new byte[(int) f.length()];
                java.io.FileInputStream in = new java.io.FileInputStream(f);
                int n = 0, r;
                while ((r = in.read(b, n, b.length - n)) > 0) n += r;
                in.close();
                String old = new String(b, 0, n, "UTF-8");
                int p = old.indexOf("\"start\":");
                if (p >= 0) {
                    int s = p + 8;
                    int e = s;
                    while (e < old.length() && Character.isDigit(old.charAt(e))) e++;
                    if (e > s) start = Long.parseLong(old.substring(s, e));
                }
                int pp = old.indexOf("\"port\":");
                if (pp >= 0) {
                    int s = pp + 7;
                    int e = s;
                    while (e < old.length() && Character.isDigit(old.charAt(e))) e++;
                    if (e > s) usePort = Integer.parseInt(old.substring(s, e));
                }
            } catch (Throwable ignored) {}
            String json = "{\"ready\":1,\"start\":" + start + ",\"at\":" + now
                    + ",\"bootMs\":" + (now - start) + ",\"port\":" + usePort
                    + ",\"uiReady\":1,\"uiAt\":" + now + "}";
            FileOutputStream out = new FileOutputStream(f, false);
            try { out.write(json.getBytes("UTF-8")); } finally { out.close(); }
        } catch (Throwable ignored) {}
    }
}
