package com.sillytavern.mobile;

import java.io.*;
import java.net.HttpURLConnection;
import java.net.URL;
import java.security.MessageDigest;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.*;

/**
 * 方案A：运行时联网下载器（12 线程并发版）。
 * 从仓库 packs/runtime-1.19.1-slim/ 并发下载 49 个分片，按序合并成 runtime.zip 并校验 MD5。
 * 下载策略：优先 Gitee 国内加速源，失败依次回退 ghproxy 镜像 → GitHub raw 原速。
 */
public final class RuntimeFetcher {
    // Gitee 国内加速源
    private static final String GITEE_BASE = "https://gitee.com/hotulpa/ST-jianjing/raw/master/packs/runtime-1.19.1-slim/";
    private static final String BASE = "https://raw.githubusercontent.com/onoomo/sillybar/main/packs/runtime-1.19.1-slim/";
    private static final String[] MIRRORS = {
        GITEE_BASE,
        "https://ghproxy.net/" + BASE,
        "https://gh-proxy.com/" + BASE,
        BASE
    };
    private static final int PART_COUNT = 49;
    private static final int THREADS = 12;
    private static final String EXPECT_MD5 = "2a2287db30b1ffb9bb96794865fc6346";

    private RuntimeFetcher() {}

    /** 确保 target 存在且 MD5 正确；否则 12 线程下载 + 按序合并 + 校验。 */
    public static void ensureRuntime(File target) throws IOException {
        if (target.isFile() && md5Matches(target)) return;
        File parent = target.getAbsoluteFile().getParentFile();
        if (parent != null && !parent.isDirectory() && !parent.mkdirs()) {
            throw new IOException("无法创建目录: " + parent);
        }

        // 分片暂存目录：每个线程写自己的文件，避免并发写同一流
        File partsDir = new File(parent, "runtime_parts");
        if (!partsDir.isDirectory() && !partsDir.mkdirs()) {
            throw new IOException("无法创建分片目录: " + partsDir);
        }

        // ---- 1. 12 线程并发下载 49 个分片 ----
        ExecutorService pool = Executors.newFixedThreadPool(THREADS);
        List<Future<Void>> futures = new ArrayList<Future<Void>>(PART_COUNT);
        try {
            for (int i = 0; i < PART_COUNT; i++) {
                final int idx = i;
                futures.add(pool.submit(new Callable<Void>() {
                    public Void call() throws Exception {
                        downloadPart(idx, partsDir);
                        return null;
                    }
                }));
            }
            // 汇总所有线程的异常，任一失败即整体失败
            Throwable firstErr = null;
            for (Future<Void> f : futures) {
                try {
                    f.get();
                } catch (InterruptedException e) {
                    Thread.currentThread().interrupt();
                    throw new IOException("下载被中断", e);
                } catch (ExecutionException e) {
                    if (firstErr == null) firstErr = e.getCause();
                }
            }
            if (firstErr != null) {
                throw new IOException("分片下载失败: " + firstErr.getMessage(), firstErr);
            }
        } finally {
            pool.shutdownNow();
        }

        // ---- 2. 按序合并到临时文件（顺序必须与分片序号一致）----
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

        // ---- 3. 整体 MD5 校验 ----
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
    }

    private static File partFile(File dir, int idx) {
        return new File(dir, String.format("runtime-1.19.1-slim.part%03d", idx));
    }

    /** 单片下载：镜像间回退，每镜像 3 次重试。线程安全（只写自己的目标文件）。 */
    private static void downloadPart(int idx, File partsDir) throws IOException {
        String name = String.format("runtime-1.19.1-slim.part%03d", idx);
        File dst = new File(partsDir, name);
        IOException last = null;
        for (String mirror : MIRRORS) {
            String url = mirror + name;
            for (int attempt = 0; attempt < 3; attempt++) {
                HttpURLConnection c = null;
                try {
                    c = (HttpURLConnection) new URL(url).openConnection();
                    c.setConnectTimeout(15000);
                    c.setReadTimeout(30000);
                    c.setInstanceFollowRedirects(true);
                    int code = c.getResponseCode();
                    if (code != 200) throw new IOException("HTTP " + code);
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
