package com.sillytavern.mobile;

import java.io.*;
import java.net.URLEncoder;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.zip.*;

/**
 * 首页「高级」功能桥：救援存档 / 修复酒馆 / 完全重置。
 * 纯 Java 文件操作，不依赖任何 Android API（避免 stub 签名坑）。
 * 数据根沿用 BackupBridge：runtimeBase/SillyTavern。
 * 返回值为 URLEncoder 编码的 JSON 字符串，Kotlin 侧 decode 后解析。
 */
public final class HomeBridge {
    private final File runtimeDir;
    private static final String SHARED_DIR = "/storage/emulated/0/ST备份";

    public HomeBridge(File runtimeBase) {
        File base = runtimeBase != null ? runtimeBase
                : new File("/sdcard/Android/data/com.sillytavern.mobile/files");
        this.runtimeDir = RuntimePaths.runtimeDir(base);
    }

    private static String enc(String json) {
        try { return URLEncoder.encode(json, "UTF-8"); }
        catch (Exception e) { return json; }
    }
    private static String jq(String s) {
        if (s == null) return "";
        return s.replace("\\", "\\\\").replace("\"", "\\\"")
                .replace("\n", "\\n").replace("\r", "");
    }
    private static String human(long b) {
        if (b < 1024) return b + " B";
        if (b < 1048576) return String.format(Locale.US, "%.1f KB", b / 1024.0);
        return String.format(Locale.US, "%.2f MB", b / 1048576.0);
    }
    private static String ok(boolean v) { return v ? "true" : "false"; }

    /** 救援存档：把 data/（角色卡/世界书/聊天/设置，不含 config.yaml，故不含 API key）流式打成 zip。
     *  scope: all / cards / worlds / chats / settings —— 对应 data 下子目录筛选；不匹配时退回全部。 */
    public String rescue(String scope) {
        File dataDir = new File(runtimeDir, "data");
        if (!dataDir.isDirectory()) {
            return enc("{\"ok\":false,\"msg\":\"没有找到 data 目录，可能尚未初始化或已被清空。\"}");
        }
        List<File> targets = new ArrayList<>();
        if (scope == null || scope.isEmpty() || "all".equals(scope)) {
            targets.add(dataDir);
        } else {
            // SillyTavern 数据按用户分子目录：data/<user>/{characters,chats,worldinfo*,settings.json...}
            File[] users = dataDir.listFiles();
            if (users != null) for (File u : users) {
                if (!u.isDirectory()) continue;
                File[] kids = u.listFiles();
                if (kids == null) continue;
                for (File k : kids) {
                    String n = k.getName().toLowerCase(Locale.US);
                    boolean hit = ("cards".equals(scope) && (n.contains("character") || n.contains("card")))
                            || ("worlds".equals(scope) && (n.contains("world") || n.contains("lorebook")))
                            || ("chats".equals(scope) && n.contains("chat"))
                            || ("settings".equals(scope) && (n.contains("setting") || n.contains("openai") || n.contains("prompt")));
                    if (hit) targets.add(k);
                }
            }
            if (targets.isEmpty()) targets.add(dataDir); // 没匹配到就兜底全导
        }

        String stamp = new java.text.SimpleDateFormat("yyyyMMdd-HHmmss", Locale.US).format(new java.util.Date());
        String name = "救援存档-" + stamp + ".zip";
        File priv = new File(runtimeDir, "backups");
        try {
            if (!priv.isDirectory() && !priv.mkdirs())
                return enc("{\"ok\":false,\"msg\":\"无法创建备份目录\"}");
            File out = new File(priv, name);
            ZipOutputStream zos = new ZipOutputStream(new BufferedOutputStream(new FileOutputStream(out)));
            zos.setLevel(Deflater.DEFAULT_COMPRESSION);
            try {
                for (File t : targets) zipInto(t, t.getName(), zos);
            } finally {
                zos.close();
            }
            boolean exported = false;
            try {
                File sd = new File(SHARED_DIR);
                if (sd.isDirectory() || sd.mkdirs()) {
                    copyFile(out, new File(sd, name));
                    exported = true;
                }
            } catch (Throwable ignored) {}
            String where = exported ? (SHARED_DIR + "/" + name) : out.getAbsolutePath();
            return enc("{\"ok\":true,\"name\":\"" + jq(name) + "\",\"size\":" + out.length()
                    + ",\"sizeText\":\"" + human(out.length()) + "\",\"where\":\"" + jq(where) + "\"}");
        } catch (Throwable e) {
            return enc("{\"ok\":false,\"msg\":\"" + jq(String.valueOf(e.getMessage())) + "\"}");
        }
    }

    /** 修复酒馆：清理下载残留 + 体检 data 下 json（损坏的移到隔离目录，不删除）+ 检查关键文件。 */
    public String repair() {
        List<String> lines = new ArrayList<>();
        int cleaned = 0, quarantined = 0, okFiles = 0;
        // 1) 清理明确的残留：*.download 临时文件
        File[] leftovers = runtimeDir.listFiles(new FilenameFilter() {
            public boolean accept(File dir, String n) { return n.endsWith(".download"); }
        });
        if (leftovers != null) for (File f : leftovers) {
            if (deleteQuiet(f)) cleaned++;
        }
        // 2) JSON 体检：data 下所有 .json，空/截断/括号不配平的移隔离
        File dataDir = new File(runtimeDir, "data");
        File q = new File(runtimeDir, "repair-quarantine-" +
                new java.text.SimpleDateFormat("yyyyMMdd-HHmmss", Locale.US).format(new java.util.Date()));
        if (dataDir.isDirectory()) {
            List<File> jsons = new ArrayList<>();
            collectJson(dataDir, jsons);
            for (File j : jsons) {
                if (jsonLooksBroken(j)) {
                    try {
                        if (!q.isDirectory()) q.mkdirs();
                        File dest = new File(q, j.getName() + "." + System.currentTimeMillis());
                        copyFile(j, dest);
                        j.delete();
                        quarantined++;
                    } catch (Throwable ignored) {}
                } else okFiles++;
            }
        }
        // 3) 关键文件检查
        boolean cfg = new File(runtimeDir, "config.yaml").isFile()
                || new File(runtimeDir, "config/config.yaml").isFile();
        boolean main = new File(runtimeDir, "src/server-main.js").isFile();
        lines.add("清理残留 " + cleaned + " 项");
        lines.add("JSON 体检正常 " + okFiles + " 个，损坏隔离 " + quarantined + " 个" + (quarantined > 0 ? "（目录 " + q.getName() + "）" : ""));
        lines.add("程序文件 " + (main ? "完整" : "缺失（建议进入酒馆触发重新下载）"));
        lines.add("配置文件 " + (cfg ? "存在" : "缺失（首次进入会自动生成）"));
        boolean good = main && quarantined == 0;
        StringBuilder msg = new StringBuilder();
        for (String s : lines) msg.append("· ").append(s).append("\n");
        return enc("{\"ok\":" + ok(good) + ",\"cleaned\":" + cleaned
                + ",\"quarantined\":" + quarantined + ",\"msg\":\"" + jq(msg.toString()) + "\"}");
    }

    /** 完全重置：删除全部用户数据（data/config/扩展/备份/引导配置），保留程序文件与 runtime，
     *  下次进入酒馆会像首次安装一样重新初始化。 */
    public String factoryReset() {
        int removed = 0;
        String[] paths = {
                "data", "config.yaml", "config", "backups",
                "public/scripts/extensions/third-party",
                "repair-quarantine", "bootstrap.cjs"
        };
        for (String p : paths) {
            File f = new File(runtimeDir, p);
            if (f.exists()) { if (deleteQuiet(f)) removed++; }
        }
        // 隔离目录（带时间戳）
        File[] qs = runtimeDir.listFiles(new FilenameFilter() {
            public boolean accept(File dir, String n) { return n.startsWith("repair-quarantine-"); }
        });
        if (qs != null) for (File f : qs) if (deleteQuiet(f)) removed++;
        return enc("{\"ok\":true,\"removed\":" + removed
                + ",\"msg\":\"已清除 " + removed + " 项用户数据，程序文件保留。下次进入酒馆将重新初始化。\"}");
    }

    // ---------- 工具 ----------
    private void collectJson(File dir, List<File> out) {
        File[] fs = dir.listFiles();
        if (fs == null) return;
        for (File f : fs) {
            if (f.isDirectory()) {
                if (f.getName().equals("backups")) continue;
                collectJson(f, out);
            } else if (f.isFile() && f.getName().toLowerCase(Locale.US).endsWith(".json")) {
                out.add(f);
            }
        }
    }

    /** 简单启发式判坏：空文件、或首尾大括号/中括号不配平、或长度过小。 */
    private boolean jsonLooksBroken(File f) {
        try {
            long len = f.length();
            if (len < 2) return true;
            String s = readHeadTail(f);
            s = s.trim();
            if (s.isEmpty()) return true;
            char first = s.charAt(0), last = s.charAt(s.length() - 1);
            if (!((first == '{' && last == '}') || (first == '[' && last == ']'))) return true;
            return false;
        } catch (Throwable t) { return true; }
    }

    private String readHeadTail(File f) throws IOException {
        long len = f.length();
        RandomAccessFile raf = new RandomAccessFile(f, "r");
        try {
            int headN = (int) Math.min(len, 64);
            byte[] head = new byte[headN];
            raf.readFully(head);
            int tailN = (int) Math.min(len - headN, 64);
            byte[] tail = new byte[tailN < 0 ? 0 : tailN];
            if (tailN > 0) { raf.seek(len - tailN); raf.readFully(tail); }
            return new String(head, "UTF-8") + new String(tail, "UTF-8");
        } finally { raf.close(); }
    }

    private void zipInto(File file, String entry, ZipOutputStream zos) throws IOException {
        if (file.isDirectory()) {
            String e = entry.endsWith("/") ? entry : entry + "/";
            zos.putNextEntry(new ZipEntry(e));
            zos.closeEntry();
            File[] kids = file.listFiles();
            if (kids != null) for (File k : kids) zipInto(k, e + k.getName(), zos);
        } else if (file.isFile()) {
            zos.putNextEntry(new ZipEntry(entry));
            FileInputStream in = new FileInputStream(file);
            try {
                byte[] buf = new byte[1 << 16];
                int n;
                while ((n = in.read(buf)) > 0) zos.write(buf, 0, n);
            } finally { in.close(); }
            zos.closeEntry();
        }
    }

    private static void copyFile(File src, File dst) throws IOException {
        FileInputStream in = new FileInputStream(src);
        FileOutputStream out = new FileOutputStream(dst);
        try {
            byte[] buf = new byte[1 << 16];
            int n;
            while ((n = in.read(buf)) > 0) out.write(buf, 0, n);
        } finally { in.close(); out.close(); }
    }

    private static boolean deleteQuiet(File f) {
        try {
            if (f.isDirectory()) {
                File[] kids = f.listFiles();
                if (kids != null) for (File k : kids) deleteQuiet(k);
            }
            return f.delete();
        } catch (Throwable t) { return false; }
    }
}
