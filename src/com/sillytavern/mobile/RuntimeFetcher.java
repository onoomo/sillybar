package com.sillytavern.mobile;

import java.io.*;
import java.net.HttpURLConnection;
import java.net.URL;
import java.security.MessageDigest;

/**
 * 方案A：运行时联网下载器（单线程稳健版）。
 * 从仓库 packs/runtime-1.19.1-slim/ 顺序下载 49 个分片，按序合并成 runtime.zip 并校验 MD5。
 * 下载策略：优先 Gitee 国内加速源，失败依次回退 ghproxy 镜像 → GitHub raw 原速。
 *
 * 【修复闪退】移除 12 线程并发：并发建立过多 TLS 连接会在部分设备上触发
 * 资源限制/网络异常；改为单线程顺序下载，并支持断点续传（已下载分片跳过）。
 */
public final class RuntimeFetcher {
    private static final String GITEE_BASE = "https://gitee.com/hotulpa/ST-jianjing/raw/master/packs/runtime-1.19.1-slim/";
    private static final String BASE = "https://raw.githubusercontent.com/onoomo/sillybar/main/packs/runtime-1.19.1-slim/";
    private static final String[] MIRRORS = {
        GITEE_BASE,
        "https://ghproxy.net/" + BASE,
        "https://gh-proxy.com/" + BASE,
        BASE
    };
    private static final int PART_COUNT = 49;
    // v1.2.1: 移除内置默认角色 Seraphina 后重新打包的 runtime MD5
    private static final String EXPECT_MD5 = "355f709388acce1fbcadf5fe21af5c8e";
    // v1.2.1 分片为 49 等分，首片约 877667 字节；旧版分片为 1MB，据此识别并作废旧分片
    private static final long EXPECTED_FIRST_PART_SIZE = 877667L;
    private static final int CONNECT_TIMEOUT = 10000;
    private static final int READ_TIMEOUT = 30000;

    private RuntimeFetcher() {}

    /** 确保 target 存在且 MD5 正确；否则单线程顺序下载 + 按序合并 + 校验。 */
    public static void ensureRuntime(File target) throws IOException {
        try {
            doEnsureRuntime(target);
        } catch (IOException e) {
            throw e;
        } catch (Throwable t) {
            // 【修复闪退】把 Error(OOM/NoClassDef 等) 转成 IOException，
            // 交给调用方的 catch(Exception) 兜底，避免后台线程异常逃逸导致进程闪退
            log("致命错误: " + t);
            throw new IOException("运行环境下载失败: " + t.getMessage(), t);
        }
    }

    private static void doEnsureRuntime(File target) throws IOException {
        if (target.isFile() && md5Matches(target)) return;
        File parent = target.getAbsoluteFile().getParentFile();
        if (parent != null && !parent.isDirectory() && !parent.mkdirs()) {
            throw new IOException("无法创建目录: " + parent);
        }
        File partsDir = new File(parent, "runtime_parts");
        if (!partsDir.isDirectory() && !partsDir.mkdirs()) {
            throw new IOException("无法创建分片目录: " + partsDir);
        }

        // 【修复】单线程顺序下载；已存在的分片跳过，实现断点续传。
        // 若首片大小是旧版 1MB(1048576)，说明是旧 runtime 的残留分片，全部作废重下。
        File firstPart = partFile(partsDir, 0);
        if (firstPart.isFile() && firstPart.length() != EXPECTED_FIRST_PART_SIZE) {
            log("检测到旧版分片，清除后重新下载");
            cleanParts(partsDir);
        }
        for (int i = 0; i < PART_COUNT; i++) {
            File pf = partFile(partsDir, i);
            if (pf.isFile() && pf.length() > 0) continue;
            downloadPart(i, partsDir);
            log("分片 " + (i + 1) + "/" + PART_COUNT + " 完成");
        }

        // 按序合并到临时文件（顺序必须与分片序号一致）
        File tmp = new File(target.getAbsolutePath() + ".download");
        OutputStream out = new BufferedOutputStream(new FileOutputStream(tmp), 1 << 16);
        try {
            byte[] buf = new byte[1 << 16];
            for (int i = 0; i < PART_COUNT; i++) {
                File pf = partFile(partsDir, i);
                InputStream in = new BufferedInputStream(new FileInputStream(pf), 1 << 16);
                try {
                    int n;
                    while ((n = in.read(buf)) > 0) out.write(buf, 0, n);
                } finally {
                    in.close();
                }
            }
        } finally {
            out.close();
        }

        // 整体 MD5 校验
        if (!md5Matches(tmp)) {
            tmp.delete();
            cleanParts(partsDir);
            throw new IOException("运行环境下载校验失败(MD5不符)，请检查网络后重试");
        }
        if (target.exists()) target.delete();
        if (!tmp.renameTo(target)) {
            copyFile(tmp, target);
            tmp.delete();
        }
        cleanParts(partsDir);
        log("运行环境下载完成，MD5 校验通过");
    }

    private static File partFile(File dir, int idx) {
        return new File(dir, String.format("runtime-1.19.1-slim.part%03d", idx));
    }

    /** 单片下载：镜像间回退，每镜像 2 次重试；校验内容非 HTML 错误页。 */
    private static void downloadPart(int idx, File partsDir) throws IOException {
        String name = String.format("runtime-1.19.1-slim.part%03d", idx);
        File dst = new File(partsDir, name);
        IOException last = null;
        for (String mirror : MIRRORS) {
            String url = mirror + name;
            for (int attempt = 0; attempt < 2; attempt++) {
                HttpURLConnection c = null;
                try {
                    c = (HttpURLConnection) new URL(url).openConnection();
                    c.setConnectTimeout(CONNECT_TIMEOUT);
                    c.setReadTimeout(READ_TIMEOUT);
                    c.setInstanceFollowRedirects(true);
                    int code = c.getResponseCode();
                    if (code != 200) throw new IOException("HTTP " + code);
                    // 防止把 HTML 错误页当作分片内容
                    int len = c.getContentLength();
                    if (len > 0 && len < 1024) throw new IOException("分片内容异常(len=" + len + ")");
                    InputStream in = new BufferedInputStream(c.getInputStream(), 1 << 16);
                    OutputStream fo = new BufferedOutputStream(new FileOutputStream(dst), 1 << 16);
                    try {
                        byte[] buf = new byte[1 << 16];
                        int n;
                        while ((n = in.read(buf)) > 0) fo.write(buf, 0, n);
                    } finally {
                        in.close();
                        fo.close();
                    }
                    if (dst.length() == 0) throw new IOException("分片为空");
                    return; // 该分片成功
                } catch (IOException e) {
                    last = e;
                    if (dst.exists()) dst.delete();
                } finally {
                    if (c != null) c.disconnect();
                }
            }
        }
        throw new IOException("分片 " + idx + " 下载失败: " + (last == null ? "unknown" : last.getMessage()));
    }

    /** 写下载日志，便于诊断（失败也不影响主流程） */
    private static void log(String msg) {
        try {
            FileWriter fw = new FileWriter("/sdcard/Download/sillybar_download.log", true);
            fw.write(new java.util.Date().toString() + " " + msg + "\n");
            fw.flush();
            fw.close();
        } catch (Throwable ignored) {
        }
    }

    private static void cleanParts(File dir) {
        File[] fs = dir.listFiles();
        if (fs != null) {
            for (File f : fs) if (f.isFile()) f.delete();
        }
    }

    private static boolean md5Matches(File f) throws IOException {
        try {
            MessageDigest md = MessageDigest.getInstance("MD5");
            InputStream in = new BufferedInputStream(new FileInputStream(f), 1 << 16);
            try {
                byte[] buf = new byte[1 << 16];
                int n;
                while ((n = in.read(buf)) > 0) md.update(buf, 0, n);
            } finally {
                in.close();
            }
            byte[] d = md.digest();
            StringBuilder sb = new StringBuilder();
            for (byte b : d) sb.append(String.format("%02x", b & 0xff));
            return sb.toString().equals(EXPECT_MD5);
        } catch (Exception e) {
            throw new IOException(e);
        }
    }

    private static void copyFile(File from, File to) throws IOException {
        InputStream in = new BufferedInputStream(new FileInputStream(from));
        OutputStream out = new BufferedOutputStream(new FileOutputStream(to));
        try {
            byte[] buf = new byte[1 << 16];
            int n;
            while ((n = in.read(buf)) > 0) out.write(buf, 0, n);
        } finally {
            in.close();
            out.close();
        }
    }
}
