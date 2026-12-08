package com.sillytavern.mobile;

import java.io.BufferedReader;
import java.io.BufferedWriter;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStreamReader;
import java.io.OutputStreamWriter;
import java.util.ArrayList;
import java.util.List;

/**
 * 运行时目录解析 + 多实例（多开）注册表（纯 Java，无 Android API 依赖，签名零风险）。
 *
 * 历史目录（老用户数据无缝保留）：
 *   精简版 -> <runtimeBase>/SillyTavern
 *   完整版 -> <runtimeBase>/SillyTavernFull
 *
 * 多开：每个实例 = 一个独立目录 + 自己的 variant + 自己的 .ready/data。
 * 注册表 instances.txt（每行 id<TAB>名字<TAB>variant<TAB>目录名，UTF-8），
 * 当前激活实例存 active_instance.txt（仅 id）。
 * runtimeDir(base) 优先按激活实例解析目录；无注册表/无激活实例时回退到 variant 逻辑，
 * 保证老版本升级后数据与行为完全不变。
 *
 * 因为运行时的解压目标、bootstrap.cjs、Node 工作目录、备份桥、首页开关
 * 全部从 runtimeDir 派生，所以让 runtimeDir 按实例解析即可实现 N 开整体隔离。
 * 同 variant 的多个实例共享 filesDir 下的缓存包（runtime_slim.zip / runtime_full.zip），
 * 新实例首次进入从缓存包直接解压，无需重复下载。
 */
public final class RuntimePaths {
    public static final String SLIM_DIR = "SillyTavern";
    public static final String FULL_DIR = "SillyTavernFull";
    private static final String MARK = "runtime_variant.txt";
    private static final String REG = "instances.txt";
    private static final String ACTIVE = "active_instance.txt";
    private static final String SEP = "\t";
    private static final String DEFAULT_BASE = "/sdcard/Android/data/com.sillytavern.mobile/files";

    private RuntimePaths() {}

    // ---------------- 原有接口（签名不变，smali 直接调用） ----------------

    /** 该 base 下标记的完整版与否。 */
    public static boolean isFull(File base) {
        String v = readTrim(new File(base, MARK));
        return v != null && "full".equalsIgnoreCase(v);
    }

    /** 版本字符串 -> 目录名。 */
    public static String dirNameFor(String variant) {
        return "full".equalsIgnoreCase(variant) ? FULL_DIR : SLIM_DIR;
    }

    /** 按 base 下标记返回目录名（不含多实例，供回退/兼容）。 */
    public static String dirName(File base) {
        return isFull(base) ? FULL_DIR : SLIM_DIR;
    }

    /** 按当前激活实例（或回退 variant）返回实际运行时目录。 */
    public static File runtimeDir(File base) {
        File b = base != null ? base : new File(DEFAULT_BASE);
        String d = activeDirName(b);
        if (d == null || d.length() == 0) d = dirName(b);
        return new File(b, d);
    }

    // ---------------- 多实例注册表 ----------------

    /** 确保注册表初始化：建默认两条（复用现有目录）+ 激活实例标记。幂等。 */
    public static void ensureRegistry(File base) {
        if (base == null) return;
        List<String[]> list = readRegistry(base);
        if (list.isEmpty()) {
            list.add(new String[]{"slim", "默认精简版", "slim", SLIM_DIR});
            list.add(new String[]{"full", "默认完整版", "full", FULL_DIR});
            writeRegistry(base, list);
        }
        if (!new File(base, ACTIVE).isFile()) {
            writeTrim(new File(base, ACTIVE), isFull(base) ? "full" : "slim");
        }
    }

    /** 当前激活实例 id。 */
    public static String activeId(File base) {
        return readTrim(new File(base, ACTIVE));
    }

    /** 当前激活实例的目录名；查不到返回 null（由调用方回退到 variant）。 */
    public static String activeDirName(File base) {
        String id = activeId(base);
        if (id != null) {
            for (String[] p : readRegistry(base)) {
                if (p[0].equals(id)) return p[3];
            }
        }
        return null;
    }

    /** 当前激活实例的 variant（slim/full）；查不到回退 base 的 variant 标记。 */
    public static String activeVariant(File base) {
        String id = activeId(base);
        if (id != null) {
            for (String[] p : readRegistry(base)) {
                if (p[0].equals(id)) return p[2];
            }
        }
        return isFull(base) ? "full" : "slim";
    }

    /** 所有实例：每行 "id<TAB>名字<TAB>variant<TAB>目录名"。 */
    public static String[] listInstances(File base) {
        List<String[]> list = readRegistry(base);
        String[] out = new String[list.size()];
        for (int i = 0; i < list.size(); i++) {
            String[] p = list.get(i);
            out[i] = p[0] + SEP + p[1] + SEP + p[2] + SEP + p[3];
        }
        return out;
    }

    /** 新建实例，返回 id；variant 传 "slim"/"full"。名字自动清洗。 */
    public static String createInstance(File base, String name, String variant) {
        if (base == null) return null;
        String v = "full".equalsIgnoreCase(variant) ? "full" : "slim";
        String clean = sanitize(name);
        if (clean.length() == 0) clean = "新实例";
        String id = "u" + System.currentTimeMillis();
        String dir = "XinMeng_" + id;
        List<String[]> list = readRegistry(base);
        list.add(new String[]{id, clean, v, dir});
        writeRegistry(base, list);
        return id;
    }

    /** 切换实例：写激活标记 + base 的 variant 标记；返回该实例 variant 供调用方同步 filesDir。 */
    public static String switchInstance(File base, String id) {
        if (base == null || id == null) return null;
        String variant = null;
        for (String[] p : readRegistry(base)) {
            if (p[0].equals(id)) { variant = p[2]; break; }
        }
        if (variant == null) return null;
        writeTrim(new File(base, ACTIVE), id);
        writeTrim(new File(base, MARK), variant);
        return variant;
    }

    /** 删除实例（默认实例与当前激活实例不可删）。同时递归删除其独立目录。 */
    public static boolean deleteInstance(File base, String id) {
        if (base == null || id == null) return false;
        if ("slim".equals(id) || "full".equals(id)) return false;
        String active = activeId(base);
        if (id.equals(active)) return false;
        List<String[]> keep = new ArrayList<String[]>();
        String dir = null;
        for (String[] p : readRegistry(base)) {
            if (p[0].equals(id)) dir = p[3]; else keep.add(p);
        }
        if (dir == null) return false;
        writeRegistry(base, keep);
        if (dir.indexOf('/') < 0 && dir.indexOf('\\') < 0 && !dir.contains("..")) {
            deleteQuiet(new File(base, dir));
        }
        return true;
    }

    // ---------------- 内部工具 ----------------

    private static List<String[]> readRegistry(File base) {
        List<String[]> out = new ArrayList<String[]>();
        File f = new File(base, REG);
        BufferedReader r = null;
        try {
            r = new BufferedReader(new InputStreamReader(new FileInputStream(f), "UTF-8"));
            String line;
            while ((line = r.readLine()) != null) {
                line = line.trim();
                if (line.length() == 0 || line.startsWith("#")) continue;
                String[] p = line.split(SEP, -1);
                if (p.length >= 4) out.add(new String[]{p[0], p[1], p[2], p[3]});
            }
        } catch (Throwable ignored) {
        } finally {
            if (r != null) try { r.close(); } catch (Throwable ignored) {}
        }
        return out;
    }

    private static void writeRegistry(File base, List<String[]> list) {
        File f = new File(base, REG);
        BufferedWriter w = null;
        try {
            w = new BufferedWriter(new OutputStreamWriter(new FileOutputStream(f, false), "UTF-8"));
            for (String[] p : list) {
                w.write(p[0] + SEP + p[1] + SEP + p[2] + SEP + p[3]);
                w.newLine();
            }
        } catch (Throwable ignored) {
        } finally {
            if (w != null) try { w.close(); } catch (Throwable ignored) {}
        }
    }

    private static String readTrim(File f) {
        try {
            if (!f.isFile()) return null;
            BufferedReader r = new BufferedReader(new InputStreamReader(new FileInputStream(f), "UTF-8"));
            String v;
            try { v = r.readLine(); } finally { r.close(); }
            return v == null ? null : v.trim();
        } catch (Throwable ignored) { return null; }
    }

    private static void writeTrim(File f, String value) {
        try {
            BufferedWriter w = new BufferedWriter(new OutputStreamWriter(new FileOutputStream(f, false), "UTF-8"));
            try { w.write(value); } finally { w.close(); }
        } catch (Throwable ignored) {}
    }

    private static String sanitize(String name) {
        if (name == null) return "";
        String s = name.replace("\t", " ").replace("\n", " ").replace("\r", " ").trim();
        if (s.length() > 24) s = s.substring(0, 24);
        return s;
    }

    private static void deleteQuiet(File f) {
        try {
            if (f.isDirectory()) {
                File[] children = f.listFiles();
                if (children != null) for (File c : children) deleteQuiet(c);
            }
            f.delete();
        } catch (Throwable ignored) {}
    }
}
