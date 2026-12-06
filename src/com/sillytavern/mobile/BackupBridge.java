package com.sillytavern.mobile;

import java.io.*;
import java.net.URLEncoder;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.zip.*;

/**
 * 整机数据备份桥（方案：参考 Txst 模块6，但用 java.util.zip 适配 APK，无 bash/tar）。
 * 通过 addJavascriptInterface 注册为 window.STBackup，供「导入与导出」分栏调用。
 *
 * 备份内容（mode）：
 *   data        -> data/
 *   data_config -> data/ + config.yaml（或 config/config.yaml）
 *   full        -> data/ + config.yaml + public/scripts/extensions/third-party/
 *
 * 备份文件同时写两份：
 *   - 应用私有 backups/  （保证一定能存）
 *   - 共享存储 /storage/emulated/0/ST备份/（有外部存储权限时导出）
 * 所有返回值为 URLEncoder.encode(JSON) 字符串，前端 decodeURIComponent + JSON.parse。
 */
public final class BackupBridge {
    private final File runtimeDir;      // .../SillyTavern（酒馆数据根）
    private final File privateBackupDir;
    private static final String SHARED_DIR = "/storage/emulated/0/ST备份";

    /** 传入 runtimeBase（getExternalFilesDir），内部定位到 SillyTavern 数据根。 */
    public BackupBridge(File runtimeBase) {
        File base = runtimeBase != null ? runtimeBase : new File("/sdcard/Android/data/com.sillytavern.mobile/files");
        this.runtimeDir = new File(base, "SillyTavern");
        this.privateBackupDir = new File(this.runtimeDir, "backups");
    }

    // ---------- 工具 ----------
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

    private File configFile() {
        File a = new File(runtimeDir, "config.yaml");
        if (a.isFile()) return a;
        return new File(runtimeDir, "config/config.yaml");
    }

    /** 是否已安装（runtimeDir 存在且有 data 目录） */
    @android.webkit.JavascriptInterface
    public String status() {
        boolean installed = runtimeDir.isDirectory();
        boolean data = new File(runtimeDir, "data").isDirectory();
        boolean cfg = configFile().isFile();
        boolean sharedWritable = false;
        try {
            File d = new File(SHARED_DIR);
            if (!d.isDirectory()) d.mkdirs();
            sharedWritable = d.isDirectory() && d.canWrite();
        } catch (Throwable ignored) {}
        int cnt = 0; long bytes = 0;
        File[] fs = privateBackupDir.listFiles();
        if (fs != null) for (File f : fs) {
            if (f.isFile() && f.getName().endsWith(".zip")) { cnt++; bytes += f.length(); }
        }
        String json = "{\"installed\":" + ok(installed) + ",\"data\":" + ok(data)
                + ",\"config\":" + ok(cfg) + ",\"sharedWritable\":" + ok(sharedWritable)
                + ",\"count\":" + cnt + ",\"bytes\":" + bytes
                + ",\"size\":\"" + human(bytes) + "\""
                + ",\"sharedDir\":\"" + jq(SHARED_DIR) + "\"}";
        return enc(json);
    }

    /** 列出备份（私有 + 共享目录合并，名字去重） */
    @android.webkit.JavascriptInterface
    public String listBackups() {
        List<File> files = new ArrayList<>();
        File[] a = privateBackupDir.listFiles();
        if (a != null) for (File f : a) if (f.isFile() && f.getName().endsWith(".zip")) files.add(f);
        File sd = new File(SHARED_DIR);
        File[] b = sd.listFiles();
        if (b != null) for (File f : b) if (f.isFile() && f.getName().endsWith(".zip")) files.add(f);
        // 按最后修改时间倒序（用朴素冒泡，避免 Java8 lambda/List.sort 在低版本 ART 的类验证问题）
        for (int i = 0; i < files.size(); i++) {
            for (int j = i + 1; j < files.size(); j++) {
                if (files.get(i).lastModified() < files.get(j).lastModified()) {
                    File tmp = files.get(i); files.set(i, files.get(j)); files.set(j, tmp);
                }
            }
        }
        StringBuilder sb = new StringBuilder("{\"items\":[");
        boolean first = true;
        for (File f : files) {
            if (!first) sb.append(',');
            first = false;
            String where = f.getAbsolutePath().startsWith(SHARED_DIR) ? "shared" : "private";
            sb.append("{\"name\":\"").append(jq(f.getName())).append('"')
              .append(",\"path\":\"").append(jq(f.getAbsolutePath())).append('"')
              .append(",\"size\":").append(f.length())
              .append(",\"sizeText\":\"").append(human(f.length())).append('"')
              .append(",\"where\":\"").append(where).append('"')
              .append(",\"date\":\"").append(jq(new java.text.SimpleDateFormat("yyyy-MM-dd HH:mm", Locale.US).format(new java.util.Date(f.lastModified())))).append('"')
              .append('}');
        }
        sb.append("],\"count\":").append(files.size()).append('}');
        return enc(sb.toString());
    }

    /** 创建备份。mode: data / data_config / full */
    @android.webkit.JavascriptInterface
    public String backup(String mode) {
        File dataDir = new File(runtimeDir, "data");
        List<File> targets = new ArrayList<>();
        if ("data".equals(mode)) {
            if (dataDir.isDirectory()) targets.add(dataDir);
        } else if ("full".equals(mode)) {
            if (dataDir.isDirectory()) targets.add(dataDir);
            File cfg = configFile(); if (cfg.isFile()) targets.add(cfg);
            File tp = new File(runtimeDir, "public/scripts/extensions/third-party");
            if (tp.isDirectory()) targets.add(tp);
        } else { // data_config 默认
            if (dataDir.isDirectory()) targets.add(dataDir);
            File cfg = configFile(); if (cfg.isFile()) targets.add(cfg);
        }
        if (targets.isEmpty()) return enc("{\"ok\":false,\"msg\":\"没有可备份的内容\"}");

        String tag = "data".equals(mode) ? "仅数据" : ("full".equals(mode) ? "完整" : "数据配置");
        String name = "ST-" + new java.text.SimpleDateFormat("yyyyMMdd_HHmmss", Locale.US).format(new java.util.Date()) + "-" + tag + ".zip";
        try {
            if (!privateBackupDir.isDirectory() && !privateBackupDir.mkdirs())
                return enc("{\"ok\":false,\"msg\":\"无法创建备份目录\"}");
            File out = new File(privateBackupDir, name);
            ZipOutputStream zos = new ZipOutputStream(new BufferedOutputStream(new FileOutputStream(out)));
            zos.setLevel(Deflater.DEFAULT_COMPRESSION);
            try {
                for (File t : targets) zipInto(t, t.getName(), zos);
            } finally {
                zos.close();
            }
            // 尝试导出到共享存储
            boolean exported = false;
            try {
                File sd = new File(SHARED_DIR);
                if (sd.isDirectory() || sd.mkdirs()) {
                    copyFile(out, new File(sd, name));
                    exported = true;
                }
            } catch (Throwable ignored) {}
            String json = "{\"ok\":true,\"name\":\"" + jq(name) + "\",\"size\":" + out.length()
                    + ",\"sizeText\":\"" + human(out.length()) + "\",\"exported\":" + ok(exported) + "}";
            return enc(json);
        } catch (Throwable e) {
            return enc("{\"ok\":false,\"msg\":\"" + jq(String.valueOf(e.getMessage())) + "\"}");
        }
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

    /** 列出备份包内的顶层条目 */
    @android.webkit.JavascriptInterface
    public String inspect(String path) {
        try {
            File f = new File(path);
            if (!f.isFile()) return enc("{\"ok\":false,\"msg\":\"文件不存在\"}");
            ZipInputStream zis = new ZipInputStream(new BufferedInputStream(new FileInputStream(f)));
            List<String> tops = new ArrayList<>();
            int items = 0;
            try {
                ZipEntry e;
                while ((e = zis.getNextEntry()) != null) {
                    items++;
                    String n = e.getName();
                    int idx = n.indexOf('/');
                    String top = idx > 0 ? n.substring(0, idx) : n;
                    if (!tops.contains(top)) tops.add(top);
                }
            } finally { zis.close(); }
            StringBuilder sb = new StringBuilder("{\"ok\":true,\"name\":\"").append(jq(f.getName()))
                    .append("\",\"size\":").append(f.length()).append(",\"items\":").append(items)
                    .append(",\"tops\":[");
            for (int i = 0; i < tops.size(); i++) {
                if (i > 0) sb.append(',');
                sb.append('"').append(jq(tops.get(i))).append('"');
            }
            sb.append("]}");
            return enc(sb.toString());
        } catch (Throwable e) {
            return enc("{\"ok\":false,\"msg\":\"" + jq(String.valueOf(e.getMessage())) + "\"}");
        }
    }

    /** 恢复备份。path=备份zip绝对路径，autoBackup=是否先自动备份当前数据 */
    @android.webkit.JavascriptInterface
    public String restore(String path, boolean autoBackup) {
        try {
            File f = new File(path);
            if (!f.isFile()) return enc("{\"ok\":false,\"msg\":\"备份文件不存在\"}");
            // 校验 zip 可读取
            ZipInputStream test = new ZipInputStream(new BufferedInputStream(new FileInputStream(f)));
            int entries = 0;
            try { while (test.getNextEntry() != null) entries++; } finally { test.close(); }
            if (entries == 0) return enc("{\"ok\":false,\"msg\":\"备份包无法读取或已损坏\"}");

            if (autoBackup) backup("data_config");

            // 解析顶层，决定覆盖哪些
            ZipInputStream zis2 = new ZipInputStream(new BufferedInputStream(new FileInputStream(f)));
            boolean hasData = false, hasCfg = false, hasThird = false;
            try {
                ZipEntry e;
                while ((e = zis2.getNextEntry()) != null) {
                    String n = e.getName();
                    if (n.startsWith("data/") || n.equals("data")) hasData = true;
                    if (n.equals("config.yaml")) hasCfg = true;
                    if (n.startsWith("third-party/")) hasThird = true;
                }
            } finally { zis2.close(); }

            if (hasData) deleteQuiet(new File(runtimeDir, "data"));
            if (hasCfg) { File c = configFile(); if (c != null && c.isFile()) c.delete(); }
            if (hasThird) deleteQuiet(new File(runtimeDir, "public/scripts/extensions/third-party"));

            // 解压
            ZipInputStream zis = new ZipInputStream(new BufferedInputStream(new FileInputStream(f)));
            int written = 0;
            try {
                ZipEntry e;
                byte[] buf = new byte[1 << 16];
                while ((e = zis.getNextEntry()) != null) {
                    File dest = new File(runtimeDir, e.getName());
                    // 防目录穿越
                    if (!dest.getCanonicalPath().startsWith(runtimeDir.getCanonicalPath())) continue;
                    if (e.isDirectory()) { dest.mkdirs(); continue; }
                    File parent = dest.getParentFile();
                    if (parent != null && !parent.isDirectory()) parent.mkdirs();
                    FileOutputStream fo = new FileOutputStream(dest);
                    try {
                        int n;
                        while ((n = zis.read(buf)) > 0) fo.write(buf, 0, n);
                    } finally { fo.close(); }
                    written++;
                }
            } finally { zis.close(); }

            String json = "{\"ok\":true,\"written\":" + written
                    + ",\"data\":" + ok(hasData) + ",\"config\":" + ok(hasCfg)
                    + ",\"thirdParty\":" + ok(hasThird)
                    + ",\"msg\":\"恢复完成，请重启本应用使配置生效\"}";
            return enc(json);
        } catch (Throwable e) {
            return enc("{\"ok\":false,\"msg\":\"" + jq(String.valueOf(e.getMessage())) + "\"}");
        }
    }

    /** 删除一个备份（按路径） */
    @android.webkit.JavascriptInterface
    public String delete(String path) {
        try {
            File f = new File(path);
            if (f.isFile() && f.delete()) return enc("{\"ok\":true}");
            return enc("{\"ok\":false,\"msg\":\"删除失败或文件不存在\"}");
        } catch (Throwable e) {
            return enc("{\"ok\":false,\"msg\":\"" + jq(String.valueOf(e.getMessage())) + "\"}");
        }
    }

    /** 从共享存储导入一个备份包到私有 backups 目录（返回新路径） */
    @android.webkit.JavascriptInterface
    public String importFromShared(String name) {
        try {
            File src = new File(SHARED_DIR, name);
            if (!src.isFile()) return enc("{\"ok\":false,\"msg\":\"共享存储中未找到该备份\"}");
            if (!privateBackupDir.isDirectory()) privateBackupDir.mkdirs();
            File dst = new File(privateBackupDir, name);
            copyFile(src, dst);
            return enc("{\"ok\":true,\"path\":\"" + jq(dst.getAbsolutePath()) + "\"}");
        } catch (Throwable e) {
            return enc("{\"ok\":false,\"msg\":\"" + jq(String.valueOf(e.getMessage())) + "\"}");
        }
    }

    // ---------- 角色索引并发（性能优化，对齐图2「酒馆优化 Patch」四选一）----------
    // 原理：Node 启动脚本 bootstrap.cjs 在 chars 端点加载前运行。
    // 这里幂等地在 bootstrap.cjs 顶部写入/移除一行
    //   process.env.SILLYDROID_CHARACTER_ALL_CONCURRENCY = 'N';
    // characters.js 里已注入的 stLimitedMap 会读该环境变量决定并发数。
    // n=0 表示「自动」(不写死，走 CPU 核数逻辑)。
    private static final String CC_TAG = "ST_CHAR_CONCURRENCY_CFG";

    /** 读取当前并发设置：0=自动，2/4/8=并发数 */
    @android.webkit.JavascriptInterface
    public String getCharConcurrency() {
        int n = 0;
        try {
            File boot = new File(runtimeDir, "bootstrap.cjs");
            if (boot.isFile()) {
                String src = readAllText(boot);
                java.util.regex.Matcher m = java.util.regex.Pattern
                        .compile("SILLYDROID_CHARACTER_ALL_CONCURRENCY\\s*=\\s*'(\\d+)'")
                        .matcher(src);
                if (m.find()) n = Integer.parseInt(m.group(1));
            }
        } catch (Throwable ignored) {}
        return enc("{\"value\":" + n + "}");
    }

    /** 设置并发数：0=自动，2/4/8=固定并发。需重启应用生效。 */
    @android.webkit.JavascriptInterface
    public String setCharConcurrency(int n) {
        try {
            if (n < 0 || n > 12) n = 0;
            File boot = new File(runtimeDir, "bootstrap.cjs");
            if (!boot.isFile()) return enc("{\"ok\":false,\"msg\":\"运行环境未就绪，请先启动一次酒馆\"}");
            String src = readAllText(boot);
            // 先移除旧的注入行（幂等，避免重复叠加）
            src = src.replaceAll("(?m)^.*" + CC_TAG + ".*\\r?\\n?", "");
            String inject;
            if (n == 0) {
                inject = "// " + CC_TAG + " auto\n";
            } else {
                inject = "process.env.SILLYDROID_CHARACTER_ALL_CONCURRENCY = '" + n
                        + "'; // " + CC_TAG + "\n";
            }
            // 插到 'use strict'; 之后，避免破坏严格模式指令位置
            String marker = "'use strict';";
            int p = src.indexOf(marker);
            if (p >= 0) {
                int after = p + marker.length();
                src = src.substring(0, after) + "\n" + inject.trim() + src.substring(after);
            } else {
                src = inject + src;
            }
            writeAllText(boot, src);
            return enc("{\"ok\":true,\"value\":" + n
                    + ",\"msg\":\"已设置，重启应用后生效\"}");
        } catch (Throwable e) {
            return enc("{\"ok\":false,\"msg\":\"" + jq(String.valueOf(e.getMessage())) + "\"}");
        }
    }

    private static String readAllText(File file) throws IOException {
        BufferedReader br = new BufferedReader(new InputStreamReader(new FileInputStream(file), "UTF-8"));
        StringBuilder sb = new StringBuilder();
        try {
            String line;
            while ((line = br.readLine()) != null) sb.append(line).append('\n');
        } finally { br.close(); }
        return sb.toString();
    }

    private static void writeAllText(File file, String text) throws IOException {
        FileOutputStream fo = new FileOutputStream(file);
        try { fo.write(text.getBytes("UTF-8")); }
        finally { fo.close(); }
    }

    private static void copyFile(File from, File to) throws IOException {
        FileInputStream in = new FileInputStream(from);
        FileOutputStream out = new FileOutputStream(to);
        try {
            byte[] buf = new byte[1 << 16];
            int n;
            while ((n = in.read(buf)) > 0) out.write(buf, 0, n);
        } finally { in.close(); out.close(); }
    }

    private static void deleteQuiet(File f) {
        if (f == null || !f.exists()) return;
        if (f.isFile()) { f.delete(); return; }
        File[] kids = f.listFiles();
        if (kids != null) for (File k : kids) deleteQuiet(k);
        f.delete();
    }
}
