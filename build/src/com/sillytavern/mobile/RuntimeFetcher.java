package com.sillytavern.mobile;

import java.io.*;
import java.net.HttpURLConnection;
import java.net.URL;
import java.security.MessageDigest;

/**
 * 方案A：运行时联网下载器。
 * 从仓库 packs/runtime-1.19.1-slim/ 下载 49 个分片，合并成 runtime.zip 并校验 MD5。
 * 下载策略：优先 Gitee 国内加速源，失败依次回退 ghproxy 镜像 → GitHub raw 原速。
 */
public final class RuntimeFetcher {
    // Gitee 国内加速源（上传后由构建脚本注入真实用户名/仓库名）
    private static final String GITEE_BASE = "https://gitee.com/hotulpa/ST-jianjing/raw/master/packs/runtime-1.19.1-slim/";
    private static final String BASE = "https://raw.githubusercontent.com/onoomo/sillybar/main/packs/runtime-1.19.1-slim/";
    private static final String[] MIRRORS = {
        GITEE_BASE,
        "https://ghproxy.net/" + BASE,
        "https://gh-proxy.com/" + BASE,
        BASE
    };
    private static final int PART_COUNT = 49;
    private static final String EXPECT_MD5 = "2a2287db30b1ffb9bb96794865fc6346";

    private RuntimeFetcher() {}

    /** 确保 target 存在且 MD5 正确；否则下载+合并+校验。线程安全由调用方保证（单线程首次启动）。 */
    public static void ensureRuntime(File target) throws IOException {
        if (target.isFile() && md5Matches(target)) return;
        File tmp = new File(target.getAbsolutePath() + ".download");
        File parent = tmp.getParentFile();
        if (parent != null && !parent.isDirectory()) parent.mkdirs();
        OutputStream out = new BufferedOutputStream(new FileOutputStream(tmp), 1 << 16);
        try {
            byte[] buf = new byte[1 << 16];
            for (int i = 0; i < PART_COUNT; i++) {
                String name = String.format("runtime-1.19.1-slim.part%03d", i);
                downloadPart(name, out, buf, i);
            }
        } finally {
            out.close();
        }
        if (!md5Matches(tmp)) {
            tmp.delete();
            throw new IOException("运行环境下载校验失败(MD5不符)，请检查网络后重试");
        }
        if (target.exists()) target.delete();
        if (!tmp.renameTo(target)) {
            copyFile(tmp, target);
            tmp.delete();
        }
    }

    private static void downloadPart(String name, OutputStream out, byte[] buf, int idx) throws IOException {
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
                    try {
                        int n;
                        while ((n = in.read(buf)) > 0) out.write(buf, 0, n);
                    } finally {
                        in.close();
                    }
                    return; // 成功
                } catch (IOException e) {
                    last = e;
                } finally {
                    if (c != null) c.disconnect();
                }
            }
        }
        throw new IOException("分片 " + idx + " 下载失败: " + (last == null ? "unknown" : last.getMessage()));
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
