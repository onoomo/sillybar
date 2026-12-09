package com.sillytavern.mobile;

import java.io.BufferedInputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.util.zip.ZipEntry;
import java.util.zip.ZipInputStream;

/**
 * 修复「完整版扩展少」：
 * 上游遗留的 removeObsoleteExtensions 会在首次启动时强制删除 6 个扩展目录
 * （stable-diffusion/caption/expressions/tts/vectors/translate），且不分版本，
 * 导致完整版这 6 个独有扩展被误删，酒馆「扩展程序」面板只剩精简版那几个。
 *
 * 本类在每次启动、清理逻辑之后调用：
 *  - 仅当 filesDir/runtime_full.zip 缓存存在（即完整版用户）时生效；
 *  - 逐检查 6 个扩展目录，缺失的从缓存 zip 原样解压补齐；
 *  - 已存在的扩展（用户可能自定义过）绝不覆盖、不删除。
 * 缓存 zip 是下载原包，含完整 6 个扩展，且 MD5 已由 RuntimeFetcher 校验过。
 */
public final class ExtensionRestore {
    private static final String[] EXTENSIONS = {
        "stable-diffusion", "caption", "expressions", "tts", "vectors", "translate"
    };
    private static final String PREFIX = "public/scripts/extensions/";

    private ExtensionRestore() {}

    /** runtimeDir=解压运行目录, filesDir=内部 files（缓存 zip 所在）。 */
    public static void restore(File runtimeDir, File filesDir) {
        try {
            if (runtimeDir == null || filesDir == null) return;
            // 【关键】只给"完整版实例"补这 6 个扩展。以前只判断 runtime_full.zip 缓存是否存在，
            // 双版本用户缓存一直在，切到精简版后仍会从完整版缓存把这 6 个扩展塞进精简版目录，
            // 导致精简版扩展面板出现完整版专属扩展（图像生成/TTS/翻译/向量存储等）。
            // runtimeDir 的父目录即 runtimeBase，按当前激活实例解析版本，非 full 一律跳过。
            File base = runtimeDir.getParentFile();
            String variant = RuntimePaths.activeVariant(base);
            if (!"full".equalsIgnoreCase(variant)) {
                // 精简版实例：清掉历史上被本逻辑误补进来的 6 个完整版专属内置扩展。
                // 这些是内置扩展（extensions/<name>/，非 third-party），由 zip 决定，用户不会手动装，
                // 因此精简版目录里出现它们必是误补，删除安全。
                File extRootSlim = new File(runtimeDir, "public/scripts/extensions");
                if (extRootSlim.isDirectory()) {
                    for (String e : EXTENSIONS) {
                        File d = new File(extRootSlim, e);
                        if (d.isDirectory()) {
                            deleteQuiet(d);
                            log("removed full-only extension from slim: " + e);
                        }
                    }
                }
                return;
            }

            File cache = new File(filesDir, "runtime_full.zip");
            if (!cache.isFile()) return;              // 精简版用户没有完整版缓存 -> 跳过
            File extRoot = new File(runtimeDir, "public/scripts/extensions");
            if (!extRoot.isDirectory()) return;

            // 统计缺失数量，全在则无需解压
            int missing = 0;
            for (String e : EXTENSIONS) {
                File d = new File(extRoot, e);
                if (!d.isDirectory() || d.list() == null || d.list().length == 0) missing++;
            }
            if (missing == 0) return;

            log("restoring " + missing + " extension(s) from full cache");
            ZipInputStream zis = null;
            try {
                zis = new ZipInputStream(new BufferedInputStream(new FileInputStream(cache)));
                ZipEntry entry;
                byte[] buf = new byte[8192];
                String canonicalRoot = extRoot.getCanonicalPath();
                while ((entry = zis.getNextEntry()) != null) {
                    String name = entry.getName().replace('\\', '/');
                    if (!name.startsWith(PREFIX)) continue;
                    String rel = name.substring(PREFIX.length());
                    if (rel.length() == 0) continue;
                    String ext = rel.indexOf('/') > 0 ? rel.substring(0, rel.indexOf('/')) : rel;
                    boolean want = false;
                    for (String e : EXTENSIONS) if (e.equals(ext)) { want = true; break; }
                    if (!want) continue;

                    File target = new File(extRoot, rel);
                    String cp = target.getCanonicalPath();
                    if (!cp.startsWith(canonicalRoot)) continue;   // 防目录穿越
                    if (entry.isDirectory()) {
                        if (!target.isDirectory()) target.mkdirs();
                        continue;
                    }
                    // 已存在文件不覆盖（保护用户改动）
                    if (target.isFile() && target.length() > 0) continue;
                    File parent = target.getParentFile();
                    if (parent != null && !parent.isDirectory()) parent.mkdirs();

                    FileOutputStream fos = null;
                    try {
                        fos = new FileOutputStream(target);
                        int n;
                        while ((n = zis.read(buf)) > 0) fos.write(buf, 0, n);
                    } finally {
                        if (fos != null) try { fos.close(); } catch (Throwable ignored) {}
                    }
                }
            } finally {
                if (zis != null) try { zis.close(); } catch (Throwable ignored) {}
            }
            log("restore done");
        } catch (Throwable t) {
            log("restore failed: " + (t != null ? t.getMessage() : String.valueOf(t)));
        }
    }

    /** 递归静默删除目录/文件，失败不影响主流程。 */
    private static void deleteQuiet(File f) {
        try {
            if (f.isDirectory()) {
                File[] children = f.listFiles();
                if (children != null) {
                    for (File c : children) deleteQuiet(c);
                }
            }
            f.delete();
        } catch (Throwable ignored) {}
    }

    private static void log(String msg) {
        // 复用已编译进 classes3 的 RuntimeFetcher 日志通道，避免新增 android.util.Log stub。
        try {
            RuntimeFetcher.log("[ExtRestore] " + msg);
        } catch (Throwable ignored) {}
    }
}
