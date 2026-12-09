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
import java.util.concurrent.Semaphore;
import java.util.concurrent.atomic.AtomicLong;

/**
 * 运行时联网下载器（并发分块 + 双版本）。
 * 支持「精简版(slim)」与「完整版(full)」两种 runtime。
 * 版本由 getFilesDir()/runtime_variant.txt 决定（首页写 "full" 或 "slim"）。
 * 两版都落到固定的 runtime_downloaded.zip，MainActivity 解压逻辑无需改动。
 *
 * 【并发】同时下载 2 个分片；每片 8 个 Range 子线程分块，峰值 16 任务。
 * 【抗断流】全局闸门限制在飞连接数；每块写独立文件、长度即断点（追加写），
 *          杜绝"多块写同一文件 + sidecar 记录"的状态不同步（旧版 MD5 不符根因）；
 *          镜像轮换 + 指数退避应对瞬时故障。所有线程内 Throwable 收敛为 IOException。
 * 【镜像池】只保留实测可用的快源：Gitee(国内) + gh-proxy.com + ghfast.top。
 *          已移除 ghproxy.net(仅89KB/s) 与 GitHub raw 直连(国内502)，避免约半数分块落到慢源/死源。
 */
public final class RuntimeFetcher {
    private static final String GITEE_ROOT = "https://gitee.com/hotulpa/ST-jianjing/raw/master/packs/";
    private static final String GH_ROOT = "https://raw.githubusercontent.com/onoomo/sillybar/main/packs/";
    private static final int PART_COUNT = 49;
    private static final int CONCURRENT_PARTS = 2;
    private static final int CHUNKS_PER_PART = 8;
    private static final int CONNECT_TIMEOUT = 15000;
    private static final int READ_TIMEOUT = 30000;
    /** 同时在飞的 HTTP 连接上限：16 任务经闸门排队，实际并发受控，防源站限流断流。 */
    private static final int MAX_ACTIVE_CONN = 16;
    private static final Semaphore NET_GATE = new Semaphore(MAX_ACTIVE_CONN);
    /** 单块最大尝试轮数（每轮轮换一个镜像）。 */
    private static final int MAX_ATTEMPTS = 6;

    // 版本参数（每次 ensureRuntime 开头按偏好重置）
    private static boolean full = false;
    private static String partPrefix = "runtime-1.19.1-slim.part";
    private static String expectMd5 = "355f709388acce1fbcadf5fe21af5c8e";
    private static long totalSize = 43005668L;
    private static String partsDirName = "runtime_parts";
    private static String variantLabel = "约49MB";
    private static String[] mirrors = null;

    // 进度状态（供首页读取）
    private static final AtomicLong doneBytes = new AtomicLong(0);
    private static volatile File progressFile = null;

    /** 串行化下载：同一进程的 static 版本参数/进度不可被两路并发踩踏。 */
    private static final Object DOWNLOAD_LOCK = new Object();

    private RuntimeFetcher() {}

    /** 读取版本偏好并重置静态参数。 */
    private static void applyVariant(File target) {
        File parent = target.getAbsoluteFile().getParentFile();
        full = false;
        try {
            File vf = new File(parent, "runtime_variant.txt");
            if (vf.isFile()) {
                BufferedReader r = new BufferedReader(new InputStreamReader(new FileInputStream(vf), "UTF-8"));
                String v;
                try { v = r.readLine(); } finally { r.close(); }
                if (v != null && v.trim().equalsIgnoreCase("full")) full = true;
            }
        } catch (Throwable ignored) {}

        if (full) {
            partPrefix = "runtime-1.19.1-full.part";
            expectMd5 = "2cbe6cb4eaa9557bd0109d53ee5cd1f4";
            totalSize = 84956788L;
            partsDirName = "runtime_parts_full";
            variantLabel = "约81MB";
        } else {
            partPrefix = "runtime-1.19.1-slim.part";
            expectMd5 = "355f709388acce1fbcadf5fe21af5c8e";
            totalSize = 43005668L;
            partsDirName = "runtime_parts";
            variantLabel = "约49MB";
        }
        String dir = full ? "runtime-1.19.1-full/" : "runtime-1.19.1-slim/";
        String gitee = GITEE_ROOT + dir;
        String gh = GH_ROOT + dir;
        mirrors = new String[] {
            gitee,
            "https://gh-proxy.com/" + gh,
            "https://ghfast.top/" + gh
        };
    }

    /** 确保 target 存在且 MD5 正确；否则并发下载 + 按序合并 + 校验。
     *  【串行】整个流程持 DOWNLOAD_LOCK：static 版本参数(doneBytes/totalSize/full/partPrefix)
     *          只能被一路下载占用。历史 bug：首页后台拉起 MainActivity 触发下载 + 切换重启
     *          再次触发，两路并发共享 static 状态 → 进度把两版字节累加(124.5/81.0)、
     *          两路抢写同一 runtime_downloaded.zip → MD5 不符。加锁后并发调用排队，彻底根治。
     *          另外：即便串行，doEnsureRuntime 开头会按目标 zip 的 MD5 判定版本是否已就绪，
     *          已就绪直接返回，不会重复下载。 */
    public static void ensureRuntime(File target) throws IOException {
        synchronized (DOWNLOAD_LOCK) {
            try {
                applyVariant(target);
                doEnsureRuntime(target);
            } catch (IOException e) {
                writeProgress("error", -1, "下载失败: " + safeMsg(e));
                throw e;
            } catch (Throwable t) {
                log("致命错误: " + t);
                writeProgress("error", -1, "下载失败: " + safeMsg(t));
                throw new IOException("运行环境下载失败: " + safeMsg(t), t);
            }
        }
    }

    private static void doEnsureRuntime(File target) throws IOException {
        File parent = target.getAbsoluteFile().getParentFile();
        if (parent != null && !parent.isDirectory() && !parent.mkdirs()) {
            throw new IOException("无法创建目录: " + parent);
        }
        // 版本专属缓存包：两版各自保留，切换版本时直接复用、无需重新下载
        File cache = new File(parent, full ? "runtime_full.zip" : "runtime_slim.zip");
        progressFile = new File(parent, "download_status.json");

        // 1) 目标包已是本版本 → 直接用
        if (target.isFile() && md5Matches(target)) {
            writeProgress("done", 100, "运行环境已就绪");
            return;
        }
        // 2) 本版本缓存包完好 → 复制到目标，免下载（两版共存秒切的关键）
        if (cache.isFile() && md5Matches(cache)) {
            log("命中" + (full ? "完整" : "精简") + "版缓存，直接复用");
            copyFile(cache, target);
            writeProgress("done", 100, "运行环境已就绪（缓存复用）");
            return;
        }
        doneBytes.set(0);
        writeProgress("downloading", 0, "准备下载运行环境" + variantLabel);

        File partsDir = new File(parent, partsDirName);
        if (!partsDir.isDirectory() && !partsDir.mkdirs()) {
            throw new IOException("无法创建分片目录: " + partsDir);
        }
        // 清理上一版遗留的 sidecar（.pos），避免新旧机制混用
        File[] leftovers = partsDir.listFiles();
        if (leftovers != null) for (File lf : leftovers) {
            if (lf.isFile() && lf.getName().endsWith(".pos")) lf.delete();
        }

        // 断点续传：逐片校验精确大小，正确的计入已完成字节，不符的删掉重下。
        // 注意：块文件 partNNN.cK 独立于分片文件，此处删分片不删块文件，块仍可续传。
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
        publishProgress("下载运行环境" + variantLabel);
        log("分片校验完成: 复用 " + reused + " 片, 版本=" + (full ? "full" : "slim"));

        ExecutorService pool = Executors.newFixedThreadPool(CONCURRENT_PARTS * CHUNKS_PER_PART);
        try {
            int part = 0;
            while (part < PART_COUNT) {
                List<Integer> batch = new ArrayList<Integer>();
                while (part < PART_COUNT && batch.size() < CONCURRENT_PARTS) {
                    File pf = partFile(partsDir, part);
                    long expect = expectedPartSize(part);
                    if (!pf.isFile() || pf.length() != expect) batch.add(part);
                    part++;
                }
                if (batch.isEmpty()) continue;
                if (batch.size() == 1) {
                    downloadPartWhole(batch.get(0), partsDir);
                    continue;
                }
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
                for (int i = 0; i < futures.size(); i++) {
                    try {
                        futures.get(i).get();
                    } catch (Throwable e) {
                        log("分块任务异常(交由拼接/单流兜底): " + safeMsg(e));
                    }
                }
                // 按序拼接块文件成分片；任何块不完整则清块走单流整片重下
                for (Integer idx : batch) {
                    File pf = partFile(partsDir, idx);
                    long expect = expectedPartSize(idx);
                    if (pf.isFile() && pf.length() == expect) continue;
                    try {
                        assemblePart(idx, partsDir);
                        log("分片 " + (idx + 1) + "/" + PART_COUNT + " 拼接完成");
                    } catch (IOException ae) {
                        log("分片 " + idx + " 拼接失败(" + safeMsg(ae) + ")，改单流重下");
                        cleanBlockFiles(partsDir, String.format(partPrefix + "%03d", idx));
                        if (pf.isFile()) pf.delete();
                        downloadPartWhole(idx, partsDir);
                    }
                }
            }
        } finally {
            pool.shutdownNow();
        }

        for (int i = 0; i < PART_COUNT; i++) {
            File pf = partFile(partsDir, i);
            long expect = expectedPartSize(i);
            if (!pf.isFile() || pf.length() != expect) {
                throw new IOException("分片 " + i + " 大小异常(" +
                    (pf.isFile() ? pf.length() : -1) + "!=" + expect + ")");
            }
        }
        writeProgress("merging", 92, "合并与校验中…");

        File tmp = new File(target.getAbsolutePath() + ".download");
        OutputStream out = new BufferedOutputStream(new FileOutputStream(tmp), 1 << 16);
        try {
            byte[] buf = new byte[1 << 16];
            for (int i = 0; i < PART_COUNT; i++) {
                InputStream in = new BufferedInputStream(new FileInputStream(partFile(partsDir, i)), 1 << 16);
                try {
                    int n;
                    while ((n = in.read(buf)) > 0) out.write(buf, 0, n);
                } finally { in.close(); }
            }
        } finally { out.close(); }

        String actualMd5 = md5Of(tmp);
        if (!expectMd5.equals(actualMd5)) {
            log("MD5不符! 实际=" + actualMd5 + " 期望=" + expectMd5 +
                " 合并大小=" + tmp.length() + "(期望" + totalSize + ")");
            tmp.delete();
            cleanParts(partsDir);
            throw new IOException("运行环境下载校验失败(MD5不符)，请检查网络后重试");
        }
        if (target.exists()) target.delete();
        if (!tmp.renameTo(target)) { copyFile(tmp, target); tmp.delete(); }
        cleanParts(partsDir);
        log("运行环境下载完成，MD5 校验通过, 版本=" + (full ? "full" : "slim"));
        // 保存版本专属缓存包（两版共存，切换免重下）；缓存损坏时重建
        try {
            if (!cache.isFile() || !md5Matches(cache)) copyFile(target, cache);
        } catch (Throwable e) { log("写缓存失败(不影响本次): " + safeMsg(e)); }
        // 写版本标记供首页/后续启动读取
        try {
            FileOutputStream vf = new FileOutputStream(new File(parent, "runtime_variant_done.txt"), false);
            try { vf.write((full ? "full" : "slim").getBytes("UTF-8")); } finally { vf.close(); }
        } catch (Throwable ignored) {}
        writeProgress("done", 100, "下载完成");
        SplashProgress.done();
    }

    private static File partFile(File dir, int idx) {
        return new File(dir, String.format(partPrefix + "%03d", idx));
    }

    private static long expectedPartSize(int idx) {
        long base = totalSize / PART_COUNT;
        long remainder = totalSize % PART_COUNT;
        return base + (idx < remainder ? 1 : 0);
    }

    /**
     * 下载单个分块到独立块文件 partNNN.cK。
     * 【抗断流核心】块文件长度天然就是断点（0..need），每次从 blockFile.length() 续传、追加写，
     * 杜绝"多块并发写同一文件 + sidecar 记录"的状态不同步（旧版 MD5 不符根因）。
     */
    private static void downloadChunk(int idx, int chunk, File partsDir) throws IOException {
        String name = String.format(partPrefix + "%03d", idx);
        long expect = expectedPartSize(idx);
        long start = expect * chunk / CHUNKS_PER_PART;
        long end;
        if (chunk == CHUNKS_PER_PART - 1) end = expect - 1;
        else end = expect * (chunk + 1) / CHUNKS_PER_PART - 1;
        final long need = end - start + 1;

        File blockFile = new File(partsDir, name + ".c" + chunk);
        long baseDone = blockFile.isFile() ? blockFile.length() : 0;
        if (baseDone < 0 || baseDone > need) { blockFile.delete(); baseDone = 0; }

        IOException last = null;
        int mirrorCount = mirrors.length;
        int startMirror = (idx * CHUNKS_PER_PART + chunk) % mirrorCount;
        for (int attempt = 0; attempt < MAX_ATTEMPTS; attempt++) {
            long have = blockFile.isFile() ? blockFile.length() : 0;
            if (have > need) { blockFile.delete(); have = 0; }
            if (have == need) { doneBytes.addAndGet(need - baseDone); return; } // 上次已下完
            long curStart = start + have;
            long remain = need - have;
            String mirror = mirrors[(startMirror + attempt) % mirrorCount];
            String url = mirror + name;
            HttpURLConnection c = null;
            OutputStream out = null;
            boolean acquired = false;
            try {
                NET_GATE.acquire();              // 闸门：限制在飞连接数，防源站限流断流
                acquired = true;
                c = (HttpURLConnection) new URL(url).openConnection();
                c.setConnectTimeout(CONNECT_TIMEOUT);
                c.setReadTimeout(READ_TIMEOUT);
                c.setInstanceFollowRedirects(true);
                c.setRequestProperty("Range", "bytes=" + curStart + "-" + end);
                c.setRequestProperty("User-Agent", "Mozilla/5.0 (Linux; Android) SillyTavernMobile");
                int code = c.getResponseCode();
                if (code != 206 && code != 200) throw new IOException("HTTP " + code);
                InputStream in = new BufferedInputStream(c.getInputStream(), 1 << 16);
                long skip = 0;
                if (code == 206) {
                    String cr = c.getHeaderField("Content-Range");
                    if (cr != null && cr.startsWith("bytes ")) {
                        int dash = cr.indexOf('-');
                        long s = -1;
                        try { s = Long.parseLong(cr.substring(6, dash).trim()); } catch (Throwable ignored) {}
                        if (s >= 0 && s != curStart) throw new IOException("断点校验失败: " + cr);
                    }
                } else {
                    skip = curStart; // 源站忽略 Range 返回 200 整包：丢弃前缀到本块起点
                }
                while (skip > 0) {
                    long s = in.skip(skip);
                    if (s <= 0) { if (in.read() < 0) break; s = 1; }
                    skip -= s;
                }
                out = new BufferedOutputStream(new FileOutputStream(blockFile, true), 1 << 16); // 追加，保留断点
                byte[] buf = new byte[1 << 16];
                int n;
                long got = 0;
                while (got < remain && (n = in.read(buf)) > 0) {
                    out.write(buf, 0, n);
                    got += n;
                }
                out.flush();
                if (got != remain) throw new IOException("分块连接中断 " + got + "/" + remain + "，已从断点续存");
                doneBytes.addAndGet(need - baseDone);
                publishProgress("下载运行环境" + variantLabel);
                return;
            } catch (IOException e) {
                last = e;
            } catch (Throwable t) {
                last = new IOException("分块异常: " + safeMsg(t), t);
            } finally {
                if (out != null) try { out.close(); } catch (Throwable ignored) {}
                if (c != null) c.disconnect();
                if (acquired) NET_GATE.release();
            }
            if (attempt < MAX_ATTEMPTS - 1) {
                long backoffMs = Math.min(150L * (1L << attempt), 2400L) + (long) (Math.random() * 120L);
                try { Thread.sleep(backoffMs); } catch (InterruptedException ie) { Thread.currentThread().interrupt(); break; }
            }
        }
        throw new IOException("分片 " + idx + " 块 " + chunk + " 下载失败(断点 " +
            (blockFile.isFile() ? blockFile.length() : 0) + "/" + need + "): " +
            (last == null ? "unknown" : last.getMessage()));
    }

    /** 单块应有字节数。 */
    private static long chunkNeed(long expect, int chunk) {
        long start = expect * chunk / CHUNKS_PER_PART;
        long end = (chunk == CHUNKS_PER_PART - 1) ? expect - 1 : expect * (chunk + 1) / CHUNKS_PER_PART - 1;
        return end - start + 1;
    }

    /** 清理某分片的所有块文件及旧版 sidecar 残留。 */
    private static void cleanBlockFiles(File dir, String name) {
        for (int c = 0; c < CHUNKS_PER_PART; c++) {
            File bf = new File(dir, name + ".c" + c);
            if (bf.isFile()) bf.delete();
            File old = new File(dir, name + ".c" + c + ".pos"); // 旧版 sidecar，兼容清理
            if (old.isFile()) old.delete();
        }
    }

    /** 按序拼接块文件成分片文件，校验大小，成功后清理块文件。 */
    private static void assemblePart(int idx, File partsDir) throws IOException {
        String name = String.format(partPrefix + "%03d", idx);
        File dst = new File(partsDir, name);
        long expect = expectedPartSize(idx);
        OutputStream out = new BufferedOutputStream(new FileOutputStream(dst), 1 << 16);
        try {
            byte[] buf = new byte[1 << 16];
            for (int c = 0; c < CHUNKS_PER_PART; c++) {
                File bf = new File(partsDir, name + ".c" + c);
                long need = chunkNeed(expect, c);
                if (!bf.isFile() || bf.length() != need) {
                    throw new IOException("块 " + c + " 不完整(" +
                        (bf.isFile() ? bf.length() : -1) + "!=" + need + ")");
                }
                InputStream in = new BufferedInputStream(new FileInputStream(bf), 1 << 16);
                try { int n; while ((n = in.read(buf)) > 0) out.write(buf, 0, n); }
                finally { in.close(); }
            }
        } finally { out.close(); }
        if (dst.length() != expect) {
            throw new IOException("分片拼接大小异常(" + dst.length() + "!=" + expect + ")");
        }
        cleanBlockFiles(partsDir, name);
    }

    private static void downloadPartWhole(int idx, File partsDir) throws IOException {
        String name = String.format(partPrefix + "%03d", idx);
        File dst = new File(partsDir, name);
        long expect = expectedPartSize(idx);
        long before = dst.isFile() ? dst.length() : 0;
        IOException last = null;
        int mirrorCount = mirrors.length;
        int startMirror = idx % mirrorCount;
        for (int attempt = 0; attempt < MAX_ATTEMPTS; attempt++) {
            String url = mirrors[(startMirror + attempt) % mirrorCount] + name;
            HttpURLConnection c = null;
            boolean acquired = false;
            try {
                NET_GATE.acquire();
                acquired = true;
                c = (HttpURLConnection) new URL(url).openConnection();
                c.setConnectTimeout(CONNECT_TIMEOUT);
                c.setReadTimeout(READ_TIMEOUT);
                c.setInstanceFollowRedirects(true);
                c.setRequestProperty("User-Agent", "Mozilla/5.0 (Linux; Android) SillyTavernMobile");
                int code = c.getResponseCode();
                if (code != 200) throw new IOException("HTTP " + code);
                InputStream in = new BufferedInputStream(c.getInputStream(), 1 << 16);
                OutputStream fo = new BufferedOutputStream(new FileOutputStream(dst), 1 << 16);
                try {
                    byte[] buf = new byte[1 << 16];
                    int n;
                    while ((n = in.read(buf)) > 0) fo.write(buf, 0, n);
                } finally { in.close(); fo.close(); }
                if (dst.length() != expect) throw new IOException("分片大小异常(" + dst.length() + "!=" + expect + ")");
                cleanBlockFiles(partsDir, name);   // 单流整片重下成功：清除该片所有块文件
                doneBytes.addAndGet(expect - before);
                publishProgress("下载运行环境" + variantLabel);
                log("分片 " + (idx + 1) + "/" + PART_COUNT + " 完成(单流)");
                return;
            } catch (IOException e) {
                last = e;
                if (dst.exists()) dst.delete();
            } catch (Throwable t) {
                last = new IOException("单流异常: " + safeMsg(t), t);
                if (dst.exists()) dst.delete();
            } finally {
                if (c != null) c.disconnect();
                if (acquired) NET_GATE.release();
            }
            if (attempt < MAX_ATTEMPTS - 1) {
                long backoffMs = Math.min(150L * (1L << attempt), 2400L) + (long) (Math.random() * 120L);
                try { Thread.sleep(backoffMs); } catch (InterruptedException ie) { Thread.currentThread().interrupt(); break; }
            }
        }
        throw new IOException("分片 " + idx + " 下载失败: " + (last == null ? "unknown" : last.getMessage()));
    }

    private static void publishProgress(String label) {
        long done = doneBytes.get();
        int pct = (int) (done * 100 / totalSize);
        if (pct > 100) pct = 100;
        SplashProgress.setProgress(pct, label);
        writeProgress("downloading", pct, label);
    }

    private static void writeProgress(String state, int pct, String label) {
        File f = progressFile;
        if (f == null) return;
        try {
            if (f.getParentFile() != null) f.getParentFile().mkdirs();
            String json = "{\"state\":\"" + state + "\",\"pct\":" + pct
                    + ",\"done\":" + doneBytes.get() + ",\"total\":" + totalSize
                    + ",\"variant\":\"" + (full ? "full" : "slim") + "\""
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

    private static void log(String msg) {
        try {
            FileWriter fw = new FileWriter("/sdcard/Download/sillybar_download.log", true);
            fw.write(new java.util.Date().toString() + " " + msg + "\n");
            fw.flush();
            fw.close();
        } catch (Throwable ignored) {}
    }

    private static void cleanParts(File dir) {
        File[] fs = dir.listFiles();
        if (fs != null) for (File f : fs) if (f.isFile()) f.delete();
    }

    private static String md5Of(File f) throws IOException {
        try {
            MessageDigest md = MessageDigest.getInstance("MD5");
            InputStream in = new BufferedInputStream(new FileInputStream(f), 1 << 16);
            try {
                byte[] buf = new byte[1 << 16];
                int n;
                while ((n = in.read(buf)) > 0) md.update(buf, 0, n);
            } finally { in.close(); }
            byte[] d = md.digest();
            StringBuilder sb = new StringBuilder();
            for (byte b : d) sb.append(String.format("%02x", b & 0xff));
            return sb.toString();
        } catch (Exception e) { throw new IOException(e); }
    }

    private static boolean md5Matches(File f) throws IOException {
        return expectMd5.equals(md5Of(f));
    }

    private static void copyFile(File from, File to) throws IOException {
        InputStream in = new BufferedInputStream(new FileInputStream(from));
        OutputStream out = new BufferedOutputStream(new FileOutputStream(to));
        try {
            byte[] buf = new byte[1 << 16];
            int n;
            while ((n = in.read(buf)) > 0) out.write(buf, 0, n);
        } finally { in.close(); out.close(); }
    }
}
