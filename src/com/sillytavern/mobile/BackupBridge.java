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

    /** 传入 runtimeBase（getExternalFilesDir），按版本定位到独立的数据根。 */
    public BackupBridge(File runtimeBase) {
        File base = runtimeBase != null ? runtimeBase : new File("/sdcard/Android/data/com.sillytavern.mobile/files");
        this.runtimeDir = RuntimePaths.runtimeDir(base);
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

    /**
     * 实时探测酒馆 Node 服务是否真正就绪（HTTP 200）。
     * 纯 java.net 实现，无 Android API 依赖，签名零风险。
     * 供首页判断"服务是否已在后台运行"，不依赖可能被删除/未重写的 boot_status.json。
     * @param port 监听端口，<=0 时用 8190
     * @return true = 服务返回 2xx/3xx（已就绪）
     */
    private volatile boolean probeBusy = false;
    private volatile boolean probeReady = false;

    /** 后台异步探测酒馆端口，结果由 probeReady() 读取（避免主线程网络异常）。 */
    public void probeAsync(final int port) {
        if (probeBusy) return;
        probeBusy = true;
        new Thread(new Runnable() {
            public void run() {
                try { probeReady = probe(port); }
                catch (Throwable t) { probeReady = false; }
                finally { probeBusy = false; }
            }
        }, "ST-Probe").start();
    }

    /** 读取最近一次异步探测结果。 */
    public boolean probeReady() { return probeReady; }

    public boolean probe(int port) {
        if (port <= 0) port = 8190;
        java.net.HttpURLConnection c = null;
        try {
            java.net.URL u = new java.net.URL("http://127.0.0.1:" + port + "/");
            c = (java.net.HttpURLConnection) u.openConnection();
            c.setConnectTimeout(700);
            c.setReadTimeout(1200);
            c.setRequestMethod("GET");
            c.setInstanceFollowRedirects(true);
            int code = c.getResponseCode();
            return code >= 200 && code < 400;
        } catch (Throwable t) {
            return false;
        } finally {
            if (c != null) try { c.disconnect(); } catch (Throwable ignored) {}
        }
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

    // ---------- 扩展管理（强制删除指定扩展）----------
    // 扩展文件位置：
    //   内置扩展  public/scripts/extensions/<name>/
    //   第三方插件 public/scripts/extensions/third-party/<name>/
    // 启用状态：data/<用户>/settings.json 里 extension_settings.disabledExtensions 数组；
    // 扩展配置：extension_settings 下与扩展同名的对象键。
    // 强制删除 = 递归删目录（含只读文件）+ 从所有用户的 settings.json 清掉启用/配置残留，
    // 不依赖前端扩展管理 UI，适合某个扩展导致界面卡死时从「最近聊天设置」里直接删。

    private File extensionsRoot() {
        return new File(runtimeDir, "public/scripts/extensions");
    }

    /** 列出所有扩展（内置 + 第三方）。name 为目录名，thirdParty 标记来源，label 取 manifest 显示名。 */
    @android.webkit.JavascriptInterface
    public String listExtensions() {
        StringBuilder items = new StringBuilder();
        int count = 0;
        File root = extensionsRoot();
        File[] groups = root.listFiles();
        if (groups != null) {
            // 第一段：内置扩展（root 直属目录，排除 third-party 和 shared.js）
            for (File g : groups) {
                if (!g.isDirectory() || g.getName().equals("third-party")) continue;
                String name = g.getName();
                if (count > 0) items.append(',');
                count++;
                items.append("{\"name\":\"").append(jq(name)).append('"')
                     .append(",\"label\":\"").append(jq(cnExtensionLabel(name))).append('"')
                     .append(",\"thirdParty\":false")
                     .append(",\"dir\":\"").append(jq(g.getAbsolutePath())).append('"')
                     .append('}');
            }
            // 第二段：第三方扩展（third-party 下的每个目录）
            File tp = new File(root, "third-party");
            File[] tps = tp.listFiles();
            if (tps != null) {
                for (File d : tps) {
                    if (!d.isDirectory() || d.getName().startsWith(".")) continue;
                    String name = d.getName();
                    String label = manifestName(d, name);
                    if (count > 0) items.append(',');
                    count++;
                    items.append("{\"name\":\"").append(jq(name)).append('"')
                         .append(",\"label\":\"").append(jq(label)).append('"')
                         .append(",\"thirdParty\":true")
                         .append(",\"dir\":\"").append(jq(d.getAbsolutePath())).append('"')
                         .append('}');
                }
            }
        }
        return enc("{\"items\":[" + items + "],\"count\":" + count + "}");
    }

    /** 内置扩展目录名 -> 中文名（与酒馆「扩展程序」面板用语一致），未收录则回退目录名。 */
    private static String cnExtensionLabel(String dirName) {
        if (dirName == null) return "";
        switch (dirName) {
            case "quick-reply":        return "快速回复";
            case "memory":             return "总结（记忆）";
            case "regex":              return "正则";
            case "connection-manager": return "连接管理器";
            case "attachments":        return "数据银行（聊天附件）";
            case "token-counter":      return "Token 计数";
            case "gallery":            return "画廊";
            case "assets":             return "资源管理";
            case "caption":            return "图片描述";
            case "expressions":        return "表情";
            case "stable-diffusion":   return "Stable Diffusion 绘图";
            case "translate":          return "翻译";
            case "tts":                return "文字转语音（TTS）";
            case "vectors":            return "向量记忆";
            default:                   return dirName;
        }
    }

    /** 读取扩展 manifest.json 的显示名（name / display_name / 回退目录名） */
    private static String manifestName(File dir, String fallback) {
        try {
            File m = new File(dir, "manifest.json");
            if (m.isFile()) {
                String text = readAllText(m);
                java.util.regex.Matcher mm = java.util.regex.Pattern
                        .compile("\"(?:display_name|name|title)\"\\s*:\\s*\"([^\"]+)\"")
                        .matcher(text);
                if (mm.find()) return mm.group(1);
            }
        } catch (Throwable ignored) {}
        return fallback;
    }

    /** 强制删除指定扩展：删目录 + 清所有用户 settings.json 的启用状态与配置。name 为目录名。 */
    @android.webkit.JavascriptInterface
    public String forceDeleteExtension(String name) {
        if (name == null || name.trim().isEmpty())
            return enc("{\"ok\":false,\"msg\":\"扩展名不能为空\"}");
        String nm = name.trim();
        // 防目录穿越：只接受简单目录名
        if (nm.contains("/") || nm.contains("\\") || nm.equals("..") || nm.equals("."))
            return enc("{\"ok\":false,\"msg\":\"非法扩展名\"}");

        int deleted = 0;
        File root = extensionsRoot();
        File[] candidates = new File[]{
                new File(root, "third-party/" + nm),
                new File(root, nm)
        };
        for (File d : candidates) {
            if (d.isDirectory()) {
                forceDeleteDir(d);
                if (!d.exists()) deleted++;
            }
        }
        if (deleted == 0)
            return enc("{\"ok\":false,\"msg\":\"未找到扩展目录：" + jq(nm) + "\"}");

        int cleaned = cleanSettingsForExtension(nm);
        return enc("{\"ok\":true,\"deleted\":" + deleted
                + ",\"cleanedSettings\":" + cleaned
                + ",\"msg\":\"已强制删除「" + jq(nm) + "」，请重启应用生效\"}");
    }

    /**
     * 添加第三方扩展：从 zip 直链下载并解压到 third-party/<name>/。
     * 兼容 GitHub 仓库 zip（顶层为 repo-<branch>/ 一层包裹，会自动剥离）。
     * name 为合法目录名；返回 ok/written/label/msg。
     */
    @android.webkit.JavascriptInterface
    public String installExtension(String url, String name) {
        if (url == null || url.trim().isEmpty())
            return enc("{\"ok\":false,\"msg\":\"下载地址不能为空\"}");
        if (name == null || name.trim().isEmpty())
            return enc("{\"ok\":false,\"msg\":\"扩展名不能为空\"}");
        String nm = name.trim();
        if (nm.contains("/") || nm.contains("\\") || nm.equals("..") || nm.equals(".")
                || nm.contains(".."))
            return enc("{\"ok\":false,\"msg\":\"非法扩展名（不能含路径分隔符）\"}");
        String u = url.trim();
        if (!(u.startsWith("http://") || u.startsWith("https://")))
            return enc("{\"ok\":false,\"msg\":\"地址需以 http:// 或 https:// 开头\"}");

        File tmp = null;
        try {
            tmp = File.createTempFile("stext_", ".zip", runtimeDir);
            java.net.HttpURLConnection c = (java.net.HttpURLConnection) new java.net.URL(u).openConnection();
            c.setConnectTimeout(15000);
            c.setReadTimeout(30000);
            c.setInstanceFollowRedirects(true);
            c.setRequestProperty("User-Agent", "Mozilla/5.0 (Linux; Android) SillyTavernMobile");
            int code = c.getResponseCode();
            if (code < 200 || code >= 300) {
                c.disconnect();
                return enc("{\"ok\":false,\"msg\":\"下载失败，HTTP " + code + "\"}");
            }
            java.io.InputStream is = c.getInputStream();
            java.io.BufferedOutputStream bos = new java.io.BufferedOutputStream(new java.io.FileOutputStream(tmp));
            byte[] buf = new byte[1 << 16];
            int n; long total = 0;
            try {
                while ((n = is.read(buf)) > 0) { bos.write(buf, 0, n); total += n; }
            } finally { bos.close(); try { is.close(); } catch (Throwable ignored) {} c.disconnect(); }
            if (total < 30) return enc("{\"ok\":false,\"msg\":\"下载内容为空或过小\"}");

            // 预扫描：判断是否是「单一顶层目录」包裹（GitHub zip 常见），是则剥离该层
            String singleTop = null; boolean multiTop = false; int entries = 0;
            ZipInputStream probe = new ZipInputStream(new BufferedInputStream(new FileInputStream(tmp)));
            try {
                ZipEntry e;
                while ((e = probe.getNextEntry()) != null) {
                    entries++;
                    String fn = e.getName();
                    int i = fn.indexOf('/');
                    String top = (i > 0) ? fn.substring(0, i) : null;
                    if (top == null) { multiTop = true; continue; }
                    if (singleTop == null) singleTop = top;
                    else if (!singleTop.equals(top)) multiTop = true;
                }
            } finally { probe.close(); }
            if (entries == 0) return enc("{\"ok\":false,\"msg\":\"zip 内无有效文件\"}");
            final String strip = (!multiTop && singleTop != null) ? (singleTop + "/") : null;

            File dest = new File(extensionsRoot(), "third-party/" + nm);
            if (dest.exists()) forceDeleteDir(dest);
            if (!dest.mkdirs()) return enc("{\"ok\":false,\"msg\":\"无法创建扩展目录\"}");

            ZipInputStream zis = new ZipInputStream(new BufferedInputStream(new FileInputStream(tmp)));
            int written = 0;
            try {
                ZipEntry e;
                byte[] b2 = new byte[1 << 16];
                String destCanon = dest.getCanonicalPath();
                while ((e = zis.getNextEntry()) != null) {
                    String fn = e.getName();
                    if (strip != null) {
                        if (fn.startsWith(strip)) fn = fn.substring(strip.length());
                        else continue;
                    }
                    if (fn.isEmpty() || fn.equals("./")) continue;
                    File out = new File(dest, fn);
                    if (!out.getCanonicalPath().startsWith(destCanon)) continue;  // 防目录穿越
                    if (e.isDirectory()) { out.mkdirs(); continue; }
                    File parent = out.getParentFile();
                    if (parent != null && !parent.isDirectory()) parent.mkdirs();
                    FileOutputStream fo = new FileOutputStream(out);
                    try {
                        int m;
                        while ((m = zis.read(b2)) > 0) fo.write(b2, 0, m);
                    } finally { fo.close(); }
                    written++;
                }
            } finally { zis.close(); }

            if (written == 0) {
                forceDeleteDir(dest);
                return enc("{\"ok\":false,\"msg\":\"zip 解压后无文件（可能是空包或路径异常）\"}");
            }
            String label = manifestName(dest, nm);
            return enc("{\"ok\":true,\"written\":" + written
                    + ",\"label\":\"" + jq(label) + "\",\"msg\":\"已安装「" + jq(label)
                    + "」，请重启应用生效\"}");
        } catch (Throwable e) {
            return enc("{\"ok\":false,\"msg\":\"" + jq(String.valueOf(e.getMessage())) + "\"}");
        } finally {
            if (tmp != null) try { tmp.delete(); } catch (Throwable ignored) {}
        }
    }

    /** 强制递归删除：先清只读位再删，最后兜底 chmod。 */
    private static void forceDeleteDir(File f) {
        if (f == null || !f.exists()) return;
        try { f.setWritable(true, false); } catch (Throwable ignored) {}
        if (f.isFile()) { f.delete(); return; }
        File[] kids = f.listFiles();
        if (kids != null) for (File k : kids) forceDeleteDir(k);
        try { f.delete(); } catch (Throwable ignored) {}
    }

    /** 从 data/<用户>/settings.json 清掉扩展的启用状态与配置键。返回处理的文件数。 */
    private int cleanSettingsForExtension(String nm) {
        int done = 0;
        File dataDir = new File(runtimeDir, "data");
        File[] users = dataDir.listFiles();
        if (users == null) return 0;
        for (File u : users) {
            if (!u.isDirectory()) continue;
            File s = new File(u, "settings.json");
            if (!s.isFile()) continue;
            try {
                String src = readAllText(s);
                String out = src;
                // 1) 从 disabledExtensions 数组移除该名称（含 "third-party/" 前缀形式）
                out = stripFromArray(out, "disabledExtensions", nm);
                // 2) 移除 extension_settings 下与扩展同名的配置键（对象或任意值）
                out = removeJsonKey(out, "extension_settings", nm);
                if (!out.equals(src)) { writeAllText(s, out); done++; }
            } catch (Throwable ignored) {}
        }
        return done;
    }

    /** 在指定数组里移除等于 nm / third-party/nm 的字符串元素，返回整段 JSON。 */
    private static String stripFromArray(String json, String arrayKey, String nm) {
        java.util.regex.Matcher m = java.util.regex.Pattern
                .compile("(?s)(\"" + java.util.regex.Pattern.quote(arrayKey) + "\"\\s*:\\s*\\[)([^\\]]*)(\\])")
                .matcher(json);
        if (!m.find()) return json;
        String body = m.group(2);
        java.util.List<String> keep = new ArrayList<>();
        java.util.regex.Matcher im = java.util.regex.Pattern.compile("\"([^\"]*)\"").matcher(body);
        while (im.find()) {
            String v = im.group(1);
            if (v.equals(nm) || v.equals("third-party/" + nm)) continue;
            keep.add("\"" + v + "\"");
        }
        StringBuilder nb = new StringBuilder();
        for (int i = 0; i < keep.size(); i++) { if (i > 0) nb.append(','); nb.append(keep.get(i)); }
        return json.substring(0, (int) m.start(2)) + nb + json.substring((int) m.end(2));
    }

    /** 移除对象里指定键（含其值，支持对象/数组/标量），只在简单场景使用。 */
    private static String removeJsonKey(String json, String parentKey, String childKey) {
        // 定位父对象起始
        int p = json.indexOf("\"" + parentKey + "\"");
        if (p < 0) return json;
        int brace = json.indexOf('{', p);
        if (brace < 0) return json;
        int depth = 0, end = -1;
        for (int i = brace; i < json.length(); i++) {
            char c = json.charAt(i);
            if (c == '{') depth++;
            else if (c == '}') { depth--; if (depth == 0) { end = i; break; } }
        }
        if (end < 0) return json;
        String obj = json.substring(brace, end + 1);
        String newObj = removeTopLevelKey(obj, childKey);
        return json.substring(0, brace) + newObj + json.substring(end + 1);
    }

    /** 在 {..} 文本里移除顶层 key（及其值），返回新文本。 */
    private static String removeTopLevelKey(String obj, String key) {
        String needle = "\"" + java.util.regex.Pattern.quote(key) + "\"\\s*:";
        java.util.regex.Matcher m = java.util.regex.Pattern.compile(needle).matcher(obj);
        if (!m.find()) return obj;
        int vs = m.end();
        while (vs < obj.length() && Character.isWhitespace(obj.charAt(vs))) vs++;
        if (vs >= obj.length()) return obj;
        char c = obj.charAt(vs);
        int ve;
        if (c == '{' || c == '[') {
            char open = c, close = (c == '{') ? '}' : ']';
            int d = 0; ve = -1;
            for (int i = vs; i < obj.length(); i++) {
                char x = obj.charAt(i);
                if (x == open) d++;
                else if (x == close) { d--; if (d == 0) { ve = i + 1; break; } }
            }
            if (ve < 0) return obj;
        } else if (c == '"') {
            ve = vs + 1;
            while (ve < obj.length()) {
                if (obj.charAt(ve) == '\\') { ve += 2; continue; }
                if (obj.charAt(ve) == '"') { ve++; break; }
                ve++;
            }
        } else {
            ve = vs;
            while (ve < obj.length() && obj.charAt(ve) != ',' && obj.charAt(ve) != '}') ve++;
        }
        // 吞掉紧随其后的逗号（若存在）
        int cut = ve;
        while (cut < obj.length() && Character.isWhitespace(obj.charAt(cut))) cut++;
        if (cut < obj.length() && obj.charAt(cut) == ',') cut++;
        return obj.substring(0, m.start()) + obj.substring(cut);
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

    // =====================================================================
    // Foxium V2 维护工具（整包移植自 ffss.sh）
    // 原脚本是桌面/Termux 的 bash 脚本，App 无 bash/jq/yq/终端，
    // 这里把这些「改源码文件」的动作全部用 Java 重写，直接对 runtimeDir 下的
    // 真实文件做幂等修改，效果与脚本一致，且不依赖任何外部命令。
    // =====================================================================

    /** 修改前先备份单文件到 backups/foxium_<原名>_<时间戳>（保留原件，可回滚）。 */
    private File foxBackup(File target) {
        try {
            if (!target.isFile()) return null;
            File dir = new File(privateBackupDir, "foxium");
            if (!dir.isDirectory()) dir.mkdirs();
            String ts = String.valueOf(System.currentTimeMillis());
            File dst = new File(dir, ts + "_" + target.getName());
            copyFile(target, dst);
            return dst;
        } catch (Throwable ignored) { return null; }
    }

    private static String readOrEmpty(File f) {
        try { return f.isFile() ? readAllText(f) : ""; }
        catch (Throwable e) { return ""; }
    }

    /** 设置「启动时打开外置浏览器」开关（写标记文件，立即对下次启动生效）。 */
    @android.webkit.JavascriptInterface
    public String setExternalBrowser(boolean on) {
        try {
            ExternalBrowser.setEnabled(runtimeDir.getParentFile(), on);
            return enc("{\"ok\":true,\"on\":" + ok(on) + ",\"msg\":\""
                    + (on ? "已开启：下次启动 App 将用系统浏览器打开酒馆" : "已关闭：恢复 App 内置浏览器") + "\"}");
        } catch (Throwable e) {
            return enc("{\"ok\":false,\"msg\":\"" + jq(String.valueOf(e.getMessage())) + "\"}");
        }
    }

    /** 读取「启动时打开外置浏览器」开关当前状态。 */
    @android.webkit.JavascriptInterface
    public String getExternalBrowser() {
        return enc("{\"on\":" + ok(ExternalBrowser.isEnabled(runtimeDir.getParentFile())) + "}");
    }

    /** 点击开关时立即用系统浏览器打开指定地址（无需等下次启动）。使用已设置的包名定向启动。 */
    @android.webkit.JavascriptInterface
    public String openExternalBrowserNow(String url) {
        boolean launched = false;
        String pkg = "";
        try { pkg = ExternalBrowser.getBrowserPackage(runtimeDir.getParentFile()); } catch (Throwable ignored) {}
        try { launched = ExternalBrowser.launchNow(url, pkg); } catch (Throwable ignored) {}
        return enc("{\"ok\":" + ok(launched) + ",\"msg\":\""
                + (launched ? "已用系统浏览器打开" : "打开失败，请确认浏览器已安装，或到设置里填写浏览器包名") + "\"}");
    }

    /** 设置外置浏览器包名（默认空＝系统默认）。 */
    @android.webkit.JavascriptInterface
    public String setBrowserPackage(String pkg) {
        try {
            ExternalBrowser.setBrowserPackage(runtimeDir.getParentFile(), pkg);
            return enc("{\"ok\":true,\"pkg\":\"" + jq(pkg == null ? "" : pkg.trim()) + "\",\"msg\":\""
                    + (pkg == null || pkg.trim().length() == 0 ? "已清除包名，使用系统默认浏览器" : "已设置包名：" + jq(pkg.trim())) + "\"}");
        } catch (Throwable e) {
            return enc("{\"ok\":false,\"msg\":\"" + jq(String.valueOf(e.getMessage())) + "\"}");
        }
    }

    /** 读取当前外置浏览器包名。 */
    @android.webkit.JavascriptInterface
    public String getBrowserPackage() {
        String pkg = "";
        try { pkg = ExternalBrowser.getBrowserPackage(runtimeDir.getParentFile()); } catch (Throwable ignored) {}
        return enc("{\"pkg\":\"" + jq(pkg) + "\"}");
    }

    /** 汇总 Foxium 各项当前状态，供面板显示开关状态。 */
    @android.webkit.JavascriptInterface
    public String foxStatus() {
        int chatLimit = 0;      // 0=未知
        try {
            String s = readOrEmpty(new File(runtimeDir, "src/server-main.js"));
            java.util.regex.Matcher m = java.util.regex.Pattern
                    .compile("bodyParser\\.json\\(\\{\\s*limit:\\s*'([^']+)'").matcher(s);
            if (m.find()) {
                String v = m.group(1);
                if (v.toLowerCase().endsWith("mb")) chatLimit = parseIntSafe(v.substring(0, v.length() - 2));
            }
        } catch (Throwable ignored) {}

        int heap = 0;
        try {
            String s = readOrEmpty(new File(runtimeDir, "bootstrap.cjs"));
            java.util.regex.Matcher m = java.util.regex.Pattern
                    .compile("--max-old-space-size=(\\d+)").matcher(s);
            if (m.find()) heap = parseIntSafe(m.group(1));
        } catch (Throwable ignored) {}

        boolean expirePatched;
        try {
            String u = readOrEmpty(new File(runtimeDir, "src/users.js"));
            expirePatched = u.contains("expiredInterval: 0");
        } catch (Throwable e) { expirePatched = false; }

        boolean geminiPatched;
        try {
            String o = readOrEmpty(new File(runtimeDir, "public/scripts/openai.js"));
            geminiPatched = o.contains("'gemini-3'");
        } catch (Throwable e) { geminiPatched = false; }

        String cfg = readOrEmpty(configFile());
        String st = readOrEmpty(new File(runtimeDir, "data/default-user/settings.json"));

        String json = "{\"ready\":" + ok(new File(runtimeDir, "src/server-main.js").isFile())
                + ",\"chatLimit\":" + chatLimit
                + ",\"heap\":" + heap
                + ",\"expirePatched\":" + ok(expirePatched)
                + ",\"geminiPatched\":" + ok(geminiPatched)
                + ",\"csrf\":" + ok(yamlBool(cfg, "disableCsrfProtection"))
                + ",\"lazyLoad\":" + ok(yamlBool(cfg, "lazyLoadCharacters"))
                + ",\"serverPlugins\":" + ok(yamlBool(cfg, "enableServerPlugins"))
                + ",\"themeDarkLite\":" + ok(st.contains("\"theme\":\"Dark Lite\"") || st.contains("\"theme\": \"Dark Lite\""))
                + ",\"cssEmpty\":" + ok(st.contains("\"custom_css\":\"\"") || st.contains("\"custom_css\": \"\""))
                + "}";
        return enc(json);
    }

    private static int parseIntSafe(String s) {
        try { return Integer.parseInt(s.trim()); } catch (Throwable e) { return 0; }
    }

    /** 读 yaml 里某个布尔键当前值（含缩进，取第一个匹配）。 */
    private static boolean yamlBool(String cfg, String key) {
        java.util.regex.Matcher m = java.util.regex.Pattern
                .compile("(?m)^\\s*" + java.util.regex.Pattern.quote(key) + "\\s*:\\s*true\\s*$")
                .matcher(cfg);
        return m.find();
    }

    /** 解除聊天大小限制：server-main.js 两处 bodyParser limit 改为指定 MB。 */
    @android.webkit.JavascriptInterface
    public String foxChatLimit(int mb) {
        if (mb < 1 || mb > 4096) mb = 1024;
        try {
            File f = new File(runtimeDir, "src/server-main.js");
            if (!f.isFile()) return enc("{\"ok\":false,\"msg\":\"运行环境未就绪\"}");
            String s = readAllText(f);
            String before = s;
            s = s.replaceAll("(bodyParser\\.json\\(\\{\\s*limit:\\s*')[^']+(')", "$1" + mb + "mb$2");
            s = s.replaceAll("(bodyParser\\.urlencoded\\(\\{[^}]*?limit:\\s*')[^']+(')", "$1" + mb + "mb$2");
            if (s.equals(before)) {
                // 值没变：要么本来就是目标值（幂等成功），要么找不到配置
                if (s.contains("limit: '" + mb + "mb'"))
                    return enc("{\"ok\":true,\"value\":" + mb + ",\"msg\":\"当前已是 " + mb + "mb，无需修改\"}");
                return enc("{\"ok\":false,\"msg\":\"未找到限制配置\"}");
            }
            foxBackup(f);
            writeAllText(f, s);
            return enc("{\"ok\":true,\"value\":" + mb + ",\"msg\":\"聊天大小限制已设为 " + mb + "mb，重启生效\"}");
        } catch (Throwable e) {
            return enc("{\"ok\":false,\"msg\":\"" + jq(String.valueOf(e.getMessage())) + "\"}");
        }
    }

    /** 爆内存修复第一步：给 users.js / characters.js 加 expiredInterval: 0。1.13.5+ 已自带会跳过。 */
    @android.webkit.JavascriptInterface
    public String foxExpireInterval() {
        try {
            String vtx = readOrEmpty(new File(runtimeDir, "package.json"));
            // 1.13.5+ 官方已含该修复，跳过以免破坏新代码
            java.util.regex.Matcher vm = java.util.regex.Pattern.compile("\"version\"\\s*:\\s*\"([0-9.]+)\"").matcher(vtx);
            if (vm.find()) {
                String[] p = vm.group(1).split("\\.");
                int maj = p.length > 0 ? parseIntSafe(p[0]) : 0;
                int min = p.length > 1 ? parseIntSafe(p[1]) : 0;
                if (maj > 1 || (maj == 1 && min >= 13)) {
                    return enc("{\"ok\":true,\"skipped\":true,\"msg\":\"当前版本已内置该修复，无需修改\"}");
                }
            }
            int n = 0;
            n += patchInterval(new File(runtimeDir, "src/users.js"), "ttl: false, // Never expire", "        expiredInterval: 0,") ? 1 : 0;
            n += patchInterval(new File(runtimeDir, "src/endpoints/characters.js"), "forgiveParseErrors: true,", "            expiredInterval: 0,") ? 1 : 0;
            return enc("{\"ok\":true,\"count\":" + n + ",\"msg\":\"已处理 " + n + " 个文件，重启生效\"}");
        } catch (Throwable e) {
            return enc("{\"ok\":false,\"msg\":\"" + jq(String.valueOf(e.getMessage())) + "\"}");
        }
    }

    private boolean patchInterval(File f, String anchor, String line) {
        try {
            if (!f.isFile()) return false;
            String s = readAllText(f);
            if (s.contains("expiredInterval: 0")) return false;
            int p = s.indexOf(anchor);
            if (p < 0) return false;
            int eol = s.indexOf('\n', p);
            if (eol < 0) eol = s.length();
            s = s.substring(0, eol + 1) + line + "\n" + s.substring(eol + 1);
            foxBackup(f);
            writeAllText(f, s);
            return true;
        } catch (Throwable e) { return false; }
    }

    /** 内存上限：改 bootstrap.cjs 的 --max-old-space-size。移动端建议 512/768/1024，过高会被系统杀。 */
    @android.webkit.JavascriptInterface
    public String foxHeap(int mb) {
        if (mb < 256 || mb > 2048) mb = 512;
        try {
            File f = new File(runtimeDir, "bootstrap.cjs");
            if (!f.isFile()) return enc("{\"ok\":false,\"msg\":\"运行环境未就绪\"}");
            String s = readAllText(f);
            String before = s;
            if (s.contains("--max-old-space-size=")) {
                s = s.replaceAll("--max-old-space-size=\\d+", "--max-old-space-size=" + mb);
            } else {
                // 没有则注入到 'use strict'; 之后
                String marker = "'use strict';";
                int p = s.indexOf(marker);
                String inject = "try { require('node:v8').setFlagsFromString('--max-old-space-size=" + mb + "'); } catch(e) {}";
                if (p >= 0) {
                    int after = p + marker.length();
                    s = s.substring(0, after) + "\n" + inject + s.substring(after);
                } else s = inject + "\n" + s;
            }
            if (!s.equals(before)) { foxBackup(f); writeAllText(f, s); }
            return enc("{\"ok\":true,\"value\":" + mb + ",\"msg\":\"内存上限已设为 " + mb + "MB，重启生效\"}");
        } catch (Throwable e) {
            return enc("{\"ok\":false,\"msg\":\"" + jq(String.valueOf(e.getMessage())) + "\"}");
        }
    }

    /** settings.json 修复：theme=Dark Lite / custom_css 清空 / auto_load_chat 关闭。 */
    @android.webkit.JavascriptInterface
    public String foxSettings(String action) {
        try {
            File f = new File(runtimeDir, "data/default-user/settings.json");
            if (!f.isFile()) return enc("{\"ok\":false,\"msg\":\"未找到 settings.json\"}");
            String s = readAllText(f);
            String before = s;
            if ("theme".equals(action)) {
                s = s.replaceAll("(\"theme\"\\s*:\\s*\")[^\"]*(\")", "$1Dark Lite$2");
            } else if ("css".equals(action)) {
                s = s.replaceAll("(\"custom_css\"\\s*:\\s*\")[^\"]*(\")", "$1$2");
            } else if ("autoload".equals(action)) {
                s = s.replaceAll("(\"auto_load_chat\"\\s*:\\s*)true", "$1false");
            } else return enc("{\"ok\":false,\"msg\":\"未知操作\"}");
            if (s.equals(before)) return enc("{\"ok\":true,\"msg\":\"已是目标状态\"}");
            foxBackup(f);
            writeAllText(f, s);
            return enc("{\"ok\":true,\"msg\":\"已应用，重启生效\"}");
        } catch (Throwable e) {
            return enc("{\"ok\":false,\"msg\":\"" + jq(String.valueOf(e.getMessage())) + "\"}");
        }
    }

    /**
     * 首页「API管理」原生读写。不启动酒馆，直接改配置文件。
     * action:
     *   "get"         -> 返回 {ok,main_api,source,url,model,key,sourceLabel}
     *   "set_main"    -> 设 main_api = value (固定 openai)
     *   "set_source"  -> 设 oai_settings.chat_completion_source = value (固定 custom)
     *   "set_url"     -> 设 oai_settings.custom_url = value
     *   "set_model"   -> 设 oai_settings.custom_model = value
     *   "set_key"     -> 设 secrets.json 的 api_key_custom = value
     * 写回前自动备份。
     */
    public String apiSettings(String action, String value) {
        try {
            File sf = new File(runtimeDir, "data/default-user/settings.json");
            File kf = new File(runtimeDir, "secrets.json");
            if ("get".equals(action)) {
                String s = readOrEmpty(sf);
                String k = readOrEmpty(kf);
                String mainApi = extractJsonString(s, "\"main_api\"\\s*:\\s*\"([^\"]*)\"");
                String source = extractJsonString(s, "\"chat_completion_source\"\\s*:\\s*\"([^\"]*)\"");
                String url = extractJsonString(s, "\"custom_url\"\\s*:\\s*\"([^\"]*)\"");
                String model = extractJsonString(s, "\"custom_model\"\\s*:\\s*\"([^\"]*)\"");
                String key = extractJsonString(k, "\"api_key_custom\"\\s*:\\s*\"([^\"]*)\"");
                return enc("{\"ok\":true,\"main_api\":\"" + jq(mainApi) + "\",\"source\":\""
                        + jq(source) + "\",\"url\":\"" + jq(url) + "\",\"model\":\"" + jq(model)
                        + "\",\"key\":\"" + jq(key) + "\"}");
            }
            String esc = jq(value);
            String s;
            File target = sf;
            String regex;
            String repl;
            if ("set_main".equals(action)) {
                s = readAllText(sf);
                regex = "(\"main_api\"\\s*:\\s*\")[^\"]*(\")";
                repl = "$1" + esc + "$2";
            } else if ("set_source".equals(action)) {
                s = readAllText(sf);
                regex = "(\"chat_completion_source\"\\s*:\\s*\")[^\"]*(\")";
                repl = "$1" + esc + "$2";
            } else if ("set_url".equals(action)) {
                s = readAllText(sf);
                regex = "(\"custom_url\"\\s*:\\s*\")[^\"]*(\")";
                repl = "$1" + esc + "$2";
            } else if ("set_model".equals(action)) {
                s = readAllText(sf);
                regex = "(\"custom_model\"\\s*:\\s*\")[^\"]*(\")";
                repl = "$1" + esc + "$2";
            } else if ("set_key".equals(action)) {
                s = readAllText(kf);
                target = kf;
                regex = "(\"api_key_custom\"\\s*:\\s*\")[^\"]*(\")";
                repl = "$1" + esc + "$2";
            } else {
                return enc("{\"ok\":false,\"msg\":\"未知操作\"}");
            }
            String out = s.replaceAll(regex, repl);
            if (out.equals(s)) return enc("{\"ok\":true,\"msg\":\"无变化\"}");
            foxBackup(target);
            writeAllText(target, out);
            return enc("{\"ok\":true,\"msg\":\"已保存，重启酒馆生效\"}");
        } catch (Throwable e) {
            return enc("{\"ok\":false,\"msg\":\"" + jq(String.valueOf(e.getMessage())) + "\"}");
        }
    }

    /**
     * 酒馆连接配置（Connection Profiles, 1.12.6+）读取。
     * settings.json -> extension_settings.connectionManager.profiles : [ {id,name,mode,api,"api-url",model,preset,proxy,"secret-id",exclude} ]
     * secrets.json  -> api_key_custom : [ {id,value,label,active} ]
     * 返回 enc({"ok":true,"items":[{"name":..,"url":..,"model":..,"key":..}],"selected":"名字"})
     * key 取 profile.secret-id 对应 secret 的 value；找不到则空串。
     */
    @android.webkit.JavascriptInterface
    public String listProfiles() {
        try {
            File sf = new File(runtimeDir, "data/default-user/settings.json");
            File kf = new File(runtimeDir, "secrets.json");
            String s = readOrEmpty(sf);
            String k = readOrEmpty(kf);
            org.json.JSONObject settings = new org.json.JSONObject(s);
            org.json.JSONObject ext = settings.optJSONObject("extension_settings");
            org.json.JSONObject cm = (ext == null) ? null : ext.optJSONObject("connectionManager");
            org.json.JSONArray profiles = (cm == null) ? null : cm.optJSONArray("profiles");
            // key 表: secret.value by id
            org.json.JSONObject keyById = new org.json.JSONObject();
            org.json.JSONObject secrets = new org.json.JSONObject(k);
            org.json.JSONArray cust = secrets.optJSONArray("api_key_custom");
            if (cust != null) {
                for (int i = 0; i < cust.length(); i++) {
                    org.json.JSONObject e = cust.optJSONObject(i);
                    if (e == null) continue;
                    String id = e.optString("id", "");
                    String val = e.optString("value", "");
                    if (id.length() > 0) keyById.put(id, val);
                }
            }
            String selectedId = (cm == null) ? "" : cm.optString("selectedProfile", "");
            String selectedName = "";
            org.json.JSONArray items = new org.json.JSONArray();
            if (profiles != null) {
                for (int i = 0; i < profiles.length(); i++) {
                    org.json.JSONObject p = profiles.optJSONObject(i);
                    if (p == null) continue;
                    String name = p.optString("name", "");
                    String url = p.optString("api-url", "");
                    String model = p.optString("model", "");
                    String sid = p.optString("secret-id", "");
                    String key = keyById.optString(sid, "");
                    org.json.JSONObject it = new org.json.JSONObject();
                    it.put("name", name);
                    it.put("url", url);
                    it.put("model", model);
                    it.put("key", key);
                    items.put(it);
                    String pid = p.optString("id", "");
                    if (pid.length() > 0 && pid.equals(selectedId)) selectedName = name;
                }
            }
            org.json.JSONObject out = new org.json.JSONObject();
            out.put("ok", true);
            out.put("items", items);
            out.put("selected", selectedName);
            return enc(out.toString());
        } catch (Throwable e) {
            return enc("{\"ok\":false,\"items\":[],\"selected\":\"\",\"msg\":" + jq(String.valueOf(e.getMessage())) + "}");
        }
    }

    /**
     * 新建一个酒馆连接配置（带名字）。name/url/model/key 均由 UI 传入。
     * 1) secrets.json: 往 api_key_custom 数组 push {id:uuid,value:key,label:name,active:true}，取该 id 作为 secret-id
     * 2) settings.json: 往 connectionManager.profiles 数组 push 一个 profile；selectedProfile=新 id
     * 写回前自动备份。返回 enc({"ok":true,"msg":..})。
     */
    @android.webkit.JavascriptInterface
    public String saveProfile(String name, String url, String model, String key) {
        try {
            File sf = new File(runtimeDir, "data/default-user/settings.json");
            File kf = new File(runtimeDir, "secrets.json");
            String s = readOrEmpty(sf);
            String k = readOrEmpty(kf);
            String newId = java.util.UUID.randomUUID().toString();
            // --- secrets.json ---
            org.json.JSONObject secrets = new org.json.JSONObject(k);
            org.json.JSONArray cust = secrets.optJSONArray("api_key_custom");
            if (cust == null) { cust = new org.json.JSONArray(); secrets.put("api_key_custom", cust); }
            org.json.JSONObject secret = new org.json.JSONObject();
            secret.put("id", newId);
            secret.put("value", key);
            secret.put("label", name);
            secret.put("active", true);
            cust.put(secret);
            foxBackup(kf);
            writeAllText(kf, secrets.toString(2));
            // --- settings.json ---
            org.json.JSONObject settings = new org.json.JSONObject(s);
            org.json.JSONObject ext = settings.optJSONObject("extension_settings");
            if (ext == null) { ext = new org.json.JSONObject(); settings.put("extension_settings", ext); }
            org.json.JSONObject cm = ext.optJSONObject("connectionManager");
            if (cm == null) {
                cm = new org.json.JSONObject();
                cm.put("profiles", new org.json.JSONArray());
                cm.put("selectedProfile", "");
                ext.put("connectionManager", cm);
            }
            org.json.JSONArray profiles = cm.optJSONArray("profiles");
            if (profiles == null) { profiles = new org.json.JSONArray(); cm.put("profiles", profiles); }
            org.json.JSONObject p = new org.json.JSONObject();
            p.put("id", java.util.UUID.randomUUID().toString());
            p.put("mode", "cc");
            p.put("api", "custom");
            p.put("api-url", url);
            p.put("model", model);
            p.put("preset", "Default");
            p.put("proxy", "None");
            p.put("secret-id", newId);
            p.put("exclude", new org.json.JSONArray());
            p.put("name", name);
            profiles.put(p);
            cm.put("selectedProfile", p.optString("id"));
            // 顶层也同步为 custom/openai，确保当前即生效
            settings.put("main_api", "openai");
            org.json.JSONObject oai = settings.optJSONObject("oai_settings");
            if (oai == null) { oai = new org.json.JSONObject(); settings.put("oai_settings", oai); }
            oai.put("chat_completion_source", "custom");
            oai.put("custom_url", url);
            if (model.length() > 0) oai.put("custom_model", model);
            foxBackup(sf);
            writeAllText(sf, settings.toString(2));
            return enc("{\"ok\":true,\"msg\":\"已保存连接配置：“" + jq(name) + "”，重启酒馆生效\"}");
        } catch (Throwable e) {
            return enc("{\"ok\":false,\"msg\":" + jq(String.valueOf(e.getMessage())) + "}");
        }
    }

    /** 正则提取 JSON 字符串字段的 group(1)，找不到返回空串。 */
    private static String extractJsonString(String json, String regex) {
        try {
            java.util.regex.Matcher m = java.util.regex.Pattern.compile(regex).matcher(json);
            return m.find() ? m.group(1) : "";
        } catch (Throwable e) {
            return "";
        }
    }

    /** config.yaml 布尔开关：csrf / lazy / plugins / browser（对应脚本 config 编辑器的安全项）。 */
    @android.webkit.JavascriptInterface
    public String foxConfig(String key, boolean on) {
        String yamlKey;
        if ("csrf".equals(key)) yamlKey = "disableCsrfProtection";
        else if ("lazy".equals(key)) yamlKey = "lazyLoadCharacters";
        else if ("plugins".equals(key)) yamlKey = "enableServerPlugins";
        else if ("browser".equals(key)) yamlKey = "enabled";
        else return enc("{\"ok\":false,\"msg\":\"未知配置项\"}");
        try {
            File f = configFile();
            if (!f.isFile()) return enc("{\"ok\":false,\"msg\":\"未找到 config.yaml\"}");
            String s = readAllText(f);
            String val = on ? "true" : "false";
            String[] lines = s.split("\\n", -1);
            String section = "";
            boolean changed = false;
            for (int i = 0; i < lines.length; i++) {
                String line = lines[i];
                // 顶级键（无缩进）开启一个新段，用于定位 browserLaunch.enabled
                if (line.matches("^[^\\s#][^:]*:\\s*$")) {
                    section = line.substring(0, line.indexOf(':')).trim();
                }
                java.util.regex.Matcher km = java.util.regex.Pattern
                        .compile("^(\\s*" + java.util.regex.Pattern.quote(yamlKey) + "\\s*:\\s*)(true|false)(\\s*)$")
                        .matcher(line);
                if (km.matches()) {
                    if ("browser".equals(key) && !"browserLaunch".equals(section)) continue;
                    lines[i] = km.group(1) + val + km.group(3);
                    changed = true;
                    break;
                }
            }
            if (!changed) return enc("{\"ok\":false,\"msg\":\"未找到配置项\"}");
            foxBackup(f);
            writeAllText(f, String.join("\n", lines));
            return enc("{\"ok\":true,\"key\":\"" + key + "\",\"value\":" + ok(on) + ",\"msg\":\"已保存，重启生效\"}");
        } catch (Throwable e) {
            return enc("{\"ok\":false,\"msg\":\"" + jq(String.valueOf(e.getMessage())) + "\"}");
        }
    }

    /** Gemini 3 发图：openai.js 的 vision/video 支持数组加 'gemini-3'。 */
    @android.webkit.JavascriptInterface
    public String foxGemini() {
        try {
            File f = new File(runtimeDir, "public/scripts/openai.js");
            if (!f.isFile()) return enc("{\"ok\":false,\"msg\":\"未找到 openai.js\"}");
            String s = readAllText(f);
            if (s.contains("'gemini-3'")) return enc("{\"ok\":true,\"msg\":\"已包含 gemini-3，无需修改\"}");
            String before = s;
            s = insertAfterAnchor(s, "const visionSupportedModels = [", "        'gemini-3',");
            s = insertAfterAnchor(s, "const videoSupportedModels = [", "        'gemini-3',");
            if (s.equals(before)) return enc("{\"ok\":false,\"msg\":\"未找到支持模型数组\"}");
            foxBackup(f);
            writeAllText(f, s);
            return enc("{\"ok\":true,\"msg\":\"Gemini 3 媒体支持已启用，重启生效\"}");
        } catch (Throwable e) {
            return enc("{\"ok\":false,\"msg\":\"" + jq(String.valueOf(e.getMessage())) + "\"}");
        }
    }

    private static String insertAfterAnchor(String src, String anchor, String line) {
        int p = src.indexOf(anchor);
        if (p < 0) return src;
        int eol = src.indexOf('\n', p);
        if (eol < 0) eol = src.length();
        return src.substring(0, eol + 1) + line + "\n" + src.substring(eol + 1);
    }

    // =====================================================================
    // 图片管理（App 内直接管理，无需进入酒馆）
    // 聊天图片由酒馆按角色存到 data/<用户>/images/<角色名>/，这里汇总所有用户的
    // images 目录，按角色名合并统计，并支持清空某角色文件夹。
    // =====================================================================

    /** 列出所有按角色分类的图片文件夹：{items:[{name,count,sizeText}]}。 */
    @android.webkit.JavascriptInterface
    public String listImageFolders() {
        java.util.Map<String, long[]> agg = new java.util.LinkedHashMap<String, long[]>();
        try {
            File dataDir = new File(runtimeDir, "data");
            File[] users = dataDir.isDirectory() ? dataDir.listFiles() : null;
            if (users != null) {
                for (File u : users) {
                    if (!u.isDirectory()) continue;
                    File imgRoot = new File(u, "images");
                    if (!imgRoot.isDirectory()) continue;
                    File[] folders = imgRoot.listFiles();
                    if (folders == null) continue;
                    for (File folder : folders) {
                        if (!folder.isDirectory()) continue;
                        long[] acc = agg.get(folder.getName());
                        if (acc == null) { acc = new long[2]; agg.put(folder.getName(), acc); }
                        File[] files = folder.listFiles();
                        if (files == null) continue;
                        for (File f : files) {
                            if (!f.isFile()) continue;
                            acc[0] += 1;
                            acc[1] += f.length();
                        }
                    }
                }
            }
        } catch (Throwable ignored) {}
        StringBuilder sb = new StringBuilder("{\"items\":[");
        boolean first = true;
        for (java.util.Map.Entry<String, long[]> e : agg.entrySet()) {
            if (!first) sb.append(',');
            first = false;
            sb.append("{\"name\":\"").append(jq(e.getKey())).append('"')
              .append(",\"count\":").append(e.getValue()[0])
              .append(",\"sizeText\":\"").append(human(e.getValue()[1])).append("\"}");
        }
        sb.append("]}");
        return enc(sb.toString());
    }

    /** 清空指定角色（可跨用户）的所有图片。folder 仅允许简单目录名，防路径穿越。 */
    @android.webkit.JavascriptInterface
    public String clearImageFolder(String folder) {
        if (folder == null || folder.trim().length() == 0)
            return enc("{\"ok\":false,\"msg\":\"角色名为空\"}");
        String name = folder.trim();
        if (name.equals(".") || name.equals("..") || name.contains("/") || name.contains("\\"))
            return enc("{\"ok\":false,\"msg\":\"非法角色名\"}");
        int deleted = 0;
        try {
            File dataDir = new File(runtimeDir, "data");
            File[] users = dataDir.isDirectory() ? dataDir.listFiles() : null;
            if (users != null) {
                for (File u : users) {
                    if (!u.isDirectory()) continue;
                    File target = new File(new File(u, "images"), name);
                    if (!target.isDirectory()) continue;
                    File[] files = target.listFiles();
                    if (files != null) for (File f : files) if (f.isFile()) { if (f.delete()) deleted++; }
                }
            }
        } catch (Throwable e) {
            return enc("{\"ok\":false,\"msg\":\"" + jq(String.valueOf(e.getMessage())) + "\"}");
        }
        return enc("{\"ok\":true,\"deleted\":" + deleted + ",\"msg\":\"已清空「"
                + jq(name) + "」，删除 " + deleted + " 张图片\"}");
    }
}
