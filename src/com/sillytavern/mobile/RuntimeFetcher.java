package com.sillytavern.mobile;

import java.io.*;
import java.net.HttpURLConnection;
import java.net.URL;
import java.security.MessageDigest;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.Callable;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;
import java.util.concurrent.atomic.AtomicLong;

/**
 * 方案A：运行时联网下载器（并发分块版）。
 * 从仓库 packs/runtime-1.19.1-slim/ 下载 49 个分片，按序合并成 runtime.zip 并校验 MD5。
 * 下载策略：优先 Gitee 国内加速源，失败依次回退 ghproxy 镜像 → GitHub raw 原速。
 *
 * 【并发】同时下载 2 个分片；每个分片再用 5 个线程通过 HTTP Range 分块并行抓，
 *         峰值 10 个连接。镜像源均已验证支持 206 Partial Content。
 *         为防资源限制闪退：固定线程池（上限 10）、每片独立 RandomAccessFile 写不同区间、
 *         任一块失败在该分片内重试/回退镜像；线程内 Throwable 一律转成 IOException，
 *         绝不让 Error 逃逸出后台线程。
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
    private static final int CONCURRENT_PARTS = 2;   // 同时下载的分片数
    private static final int CHUNKS_PER_PART = 5;    // 每分片并行块数 => 峰值 2*5=10 线程
    // v1.2.1: 移除内置默认角色 Seraphina 后重新打包的 runtime MD5
    private static final String EXPECT_MD5 = "355f709388acce1fbcadf5fe21af5c8e";
    // v1.2.1 分片为 49 等分：总大小 43005668 字节
    //   base=877666, remainder=34 → 前34片 877667，后15片 877666
    private static final long TOTAL_SIZE = 43005668L;
    private static final int CONNECT_TIMEOUT = 12000;
    private static final int READ_TIMEOUT = 30000;

    // 进度状态（供首页读取）：写在 getFilesDir()/download_status.json
    private static final AtomicLong doneBytes = new AtomicLong(0);
    private static volatile File progressFile = null;

    private RuntimeFetcher() {}

    /** 确保 target 存在且 MD5 正确；否则并发下载 + 按序合并 + 校验。 */
    public static void ensureRuntime(File target) throws IOException {
        try {
            doEnsureRuntime(target);
        } catch (IOException e) {
            writeProgress("error", -1, "下载失败: " + safeMsg(e));
            throw e;
        } catch (Throwable t) {
            // 【修复闪退】把 Error(OOM/NoClassDef 等) 转成 IOException，
            // 交给调用方的 catch(Exception) 兜底，避免后台线程异常逃逸导致进程闪退
            log("致命错误: " + t);
            writeProgress("error", -1, "下载失败: " + safeMsg(t));
            throw new IOException("运行环境下载失败: " + safeMsg(t), t);
        }
    }

    private static void doEnsureRuntime(File target) throws IOException {
        if (target.isFile() && md5Matches(target)) {
            writeProgress("done", 100, "运行环境已就绪");
            return;
        }
        File parent = target.getAbsoluteFile().getParentFile();
        if (parent != null && !parent.isDirectory() && !parent.mkdirs()) {
            throw new IOException("无法创建目录: " + parent);
        }
        progressFile = new File(parent, "download_status.json");
        doneBytes.set(0);
        writeProgress("downloading", 0, "准备下载运行环境");

        File partsDir = new File(parent, "runtime_parts");
        if (!partsDir.isDirectory() && !partsDir.mkdirs()) {
            throw new IOException("无法创建分片目录: " + partsDir);
        }

        // 断点续传：逐片校验精确大小，正确的计入已完成字节，不符的删掉重下。
        int reused = 0;
        for (int i = 0; i < PART_COUNT; i++) {
            File pf = partFile(partsDir, i);
            long expect = expectedPartSize(i);
            if (pf.isFile() && pf.length() == expect) {
                reused++;
                doneBytes.addAndGet(expect);
            } else if (pf.isFile()) {
                log("分片 " + i + " 大小不符(" + pf.length() + "!=" + expect + ")，重新下载");
                pf.delete();
            }
        }
        publishProgress("下载运行环境（约49MB）");
        log("分片校验完成: 复用 " + reused + " 片");

        // 并发下载缺失分片：外池 2 个分片并行，每片内 5 个 Range 块并行，峰值 10 线程。
        ExecutorService pool = Executors.newFixedThreadPool(CONCURRENT_PARTS * CHUNKS_PER_PART);
        try {
            int part = 0;
            while (part < PART_COUNT) {
                // 收集本轮最多 CONCURRENT_PARTS 个待下载分片
                List<Integer> batch = new ArrayList<Integer>();
                while (part < PART_COUNT && batch.size() < CONCURRENT_PARTS) {
                    File pf = partFile(partsDir, part);
                    long expect = expectedPartSize(part);
                    if (!pf.isFile() || pf.length() != expect) batch.add(part);
                    part++;
                }
                if (batch.isEmpty()) continue;
                if (batch.size() == 1) {
                    // 只剩 1 片：整片走单流下载，避免半线程空转
                    int idx = batch.get(0);
                    downloadPartWhole(idx, partsDir);
                    continue;
                }
                // 提交本轮所有 (分片×块) 任务
                List<Future<Void>> futures = new ArrayList<Future<Void>>();
                for (final Integer idx : batch) {
                    for (int c = 0; c < CHUNKS_PER_PART; c++) {
                        final int chunk = c;
                        futures.add(pool.submit(new Callable<Void>() {
                            @Override public Void call() throws Exception {
                                downloadChunk(idx, chunk, partsDir);
                                return null;
                            }
                        }));
                    }
                }
                // 等待本轮全部完成；异常在此收敛，不让其逃逸出线程池
                for (int i = 0; i < futures.size(); i++) {
                    try {
                        futures.get(i).get();
                    } catch (Throwable e) {
                        log("分块任务异常(已由分片级重试兜底): " + safeMsg(e));
                    }
                }
                // 逐片校验：任一分片大小不符 → 删除后用单流整片重下（镜像回退）
                for (Integer idx : batch) {
                    File pf = partFile(partsDir, idx);
                    long expect = expectedPartSize(idx);
                    if (!pf.isFile() || pf.length() != expect) {
                        log("分片 " + idx + " 分块下载不完整(" +
                            (pf.isFile() ? pf.length() : -1) + ")，改单流重下");
                        if (pf.isFile()) pf.delete();
                        downloadPartWhole(idx, partsDir);
                    }
                }
            }
        } finally {
            pool.shutdownNow();
        }

        // 最终逐片大小校验
        for (int i = 0; i < PART_COUNT; i++) {
            File pf = partFile(partsDir, i);
            long expect = expectedPartSize(i);
            if (!pf.isFile() || pf.length() != expect) {
                throw new IOException("分片 " + i + " 大小异常(" +
                    (pf.isFile() ? pf.length() : -1) + "!=" + expect + ")");
            }
        }
        writeProgress("merging", 92, "合并与校验中…");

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
        String actualMd5 = md5Of(tmp);
        if (!EXPECT_MD5.equals(actualMd5)) {
            log("MD5不符! 实际=" + actualMd5 + " 期望=" + EXPECT_MD5 +
                " 合并大小=" + tmp.length() + "(期望" + TOTAL_SIZE + ")");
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
        writeProgress("done", 100, "下载完成");
        SplashProgress.done();
    }

    private static File partFile(File dir, int idx) {
        return new File(dir, String.format("runtime-1.19.1-slim.part%03d", idx));
    }

    /** 第 i 片的精确大小：49 等分，余数分摊到前 remainder 片。 */
    private static long expectedPartSize(int idx) {
        long base = TOTAL_SIZE / PART_COUNT;      // 877666
        long remainder = TOTAL_SIZE % PART_COUNT; // 42
        return base + (idx < remainder ? 1 : 0);
    }

    /**
     * 并行下载一个分片的一个 Range 块，写入该分片文件的指定区间。
     * chunk 把 [0, expect) 均分成 CHUNKS_PER_PART 段，每段一个线程。
     */
    private static void downloadChunk(int idx, int chunk, File partsDir) throws IOException {
        String name = String.format("runtime-1.19.1-slim.part%03d", idx);
        File dst = new File(partsDir, name);
        long expect = expectedPartSize(idx);
        long start = expect * chunk / CHUNKS_PER_PART;
        long end;
        if (chunk == CHUNKS_PER_PART - 1) end = expect - 1;
        else end = expect * (chunk + 1) / CHUNKS_PER_PART - 1;
        final long need = end - start + 1;

        IOException last = null;
        for (String mirror : MIRRORS) {
            String url = mirror + name;
            for (int attempt = 0; attempt < 2; attempt++) {
                HttpURLConnection c = null;
                RandomAccessFile raf = null;
                try {
                    c = (HttpURLConnection) new URL(url).openConnection();
                    c.setConnectTimeout(CONNECT_TIMEOUT);
                    c.setReadTimeout(READ_TIMEOUT);
                    c.setInstanceFollowRedirects(true);
                    c.setRequestProperty("Range", "bytes=" + start + "-" + end);
                    int code = c.getResponseCode();
                    // 必须返回 206 才是真分块；200 表示镜像忽略了 Range，放弃该镜像
                    if (code != 206) throw new IOException("HTTP " + code + " (Range不支持)");
                    String cr = c.getHeaderField("Content-Range");
                    if (cr != null && cr.startsWith("bytes ")) {
                        // 校验服务器返回区间与请求一致（防代理乱返回）
                        long s = 0, e = 0;
                        try {
                            int dash = cr.indexOf('-');
                            int slash = cr.indexOf('/');
                            s = Long.parseLong(cr.substring(6, dash).trim());
                            e = Long.parseLong(cr.substring(dash + 1, slash).trim());
                        } catch (Throwable ignored) {}
                        if (s != start || e != end) throw new IOException("Content-Range不符: " + cr);
                    }
                    InputStream in = new BufferedInputStream(c.getInputStream(), 1 << 16);
                    raf = new RandomAccessFile(dst, "rw");
                    raf.seek(start);
                    byte[] buf = new byte[1 << 16];
                    long written = 0;
                    int n;
                    while (written < need && (n = in.read(buf)) > 0) {
                        int take = (int) Math.min(n, need - written);
                        raf.write(buf, 0, take);
                        written += take;
                    }
                    if (written != need) throw new IOException("分块字节不足 " + written + "/" + need);
                    doneBytes.addAndGet(need);
                    publishProgress("下载运行环境（约49MB）");
                    return; // 该块成功
                } catch (IOException e) {
                    last = e;
                } catch (Throwable t) {
                    // 线程内 Error 不外泄，转成 IOException 由上层收敛
                    last = new IOException("分块异常: " + safeMsg(t), t);
                } finally {
                    if (raf != null) try { raf.close(); } catch (Throwable ignored) {}
                    if (c != null) c.disconnect();
                }
            }
        }
        throw new IOException("分片 " + idx + " 块 " + chunk + " 下载失败: " +
            (last == null ? "unknown" : last.getMessage()));
    }

    /** 单流整片下载（兜底：只剩 1 片 或 分块不完整时）。镜像间回退，每镜像 2 次重试。 */
    private static void downloadPartWhole(int idx, File partsDir) throws IOException {
        String name = String.format("runtime-1.19.1-slim.part%03d", idx);
        File dst = new File(partsDir, name);
        long expect = expectedPartSize(idx);
        long before = dst.isFile() ? dst.length() : 0;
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
                    if (dst.length() != expect) throw new IOException("分片大小异常(" + dst.length() + "!=" + expect + ")");
                    doneBytes.addAndGet(expect - before);
                    publishProgress("下载运行环境（约49MB）");
                    log("分片 " + (idx + 1) + "/" + PART_COUNT + " 完成(单流)");
                    return;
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

    /** 发布进度：既更新启动页进度条，也写状态文件供首页读取。 */
    private static void publishProgress(String label) {
        long done = doneBytes.get();
        int pct = (int) (done * 100 / TOTAL_SIZE);
        if (pct > 100) pct = 100;
        SplashProgress.setProgress(pct, label);
        writeProgress("downloading", pct, label);
    }

    /** 写进度状态文件（纯 IO，失败不影响下载主流程）。 */
    private static void writeProgress(String state, int pct, String label) {
        File f = progressFile;
        if (f == null) return;
        try {
            if (f.getParentFile() != null) f.getParentFile().mkdirs();
            String json = "{\"state\":\"" + state + "\",\"pct\":" + pct
                    + ",\"done\":" + doneBytes.get() + ",\"total\":" + TOTAL_SIZE
                    + ",\"label\":\"" + escape(label) + "\",\"ts\":" + System.currentTimeMillis() + "}";
            FileOutputStream out = new FileOutputStream(f, false);
            try { out.write(json.getBytes("UTF-8")); } finally { out.close(); }
        } catch (Throwable ignored) {}
    }

    private static String escape(String s) {
        if (s == null) return "";
        return s.replace("\\", "\\\\").replace("\"", "\\\"");
    }

    private static String safeMsg(Throwable t) {
        String m = t == null ? null : t.getMessage();
        return m == null ? (t == null ? "unknown" : t.getClass().getSimpleName()) : m;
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

    /** 计算文件 MD5 十六进制字符串 */
    private static String md5Of(File f) throws IOException {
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
            return sb.toString();
        } catch (Exception e) {
            throw new IOException(e);
        }
    }

    private static boolean md5Matches(File f) throws IOException {
        return EXPECT_MD5.equals(md5Of(f));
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
