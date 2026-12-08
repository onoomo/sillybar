package com.sillytavern.mobile;

import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.InputStreamReader;

/**
 * 双版本运行时目录解析（纯 Java，无 Android API 依赖，签名零风险）。
 *
 * 精简版(slim) 沿用历史目录 <runtimeBase>/SillyTavern —— 老用户数据无缝保留；
 * 完整版(full) 使用独立目录   <runtimeBase>/SillyTavernFull —— 角色卡/聊天记录/设置互不干扰。
 *
 * 因为运行时的解压目标、bootstrap.cjs、Node 工作目录、备份桥、首页开关
 * 全部从 runtimeDir 派生，所以只要让 runtimeDir 按版本解析，即可实现
 * 两套环境整体隔离，而不必改动散落各处的路径。
 *
 * 版本标记：runtimeBase/runtime_variant.txt（值 full 或 slim）。
 * 首页切换时同时写：
 *   - filesDir/runtime_variant.txt    供 RuntimeFetcher 选包下载（保持原逻辑）
 *   - runtimeBase/runtime_variant.txt 供所有从 runtimeBase 派生的组件选目录
 * 标记缺失一律按 slim 处理，保证老版本升级后数据不丢。
 */
public final class RuntimePaths {
    public static final String SLIM_DIR = "SillyTavern";
    public static final String FULL_DIR = "SillyTavernFull";
    private static final String MARK = "runtime_variant.txt";

    private RuntimePaths() {}

    /** 该 base 下标记的完整版与否。 */
    public static boolean isFull(File base) {
        try {
            File f = new File(base, MARK);
            if (f.isFile()) {
                BufferedReader r = new BufferedReader(
                        new InputStreamReader(new FileInputStream(f), "UTF-8"));
                String v;
                try { v = r.readLine(); } finally { r.close(); }
                return v != null && "full".equalsIgnoreCase(v.trim());
            }
        } catch (Throwable ignored) {}
        return false;
    }

    /** 版本字符串 -> 目录名。 */
    public static String dirNameFor(String variant) {
        return "full".equalsIgnoreCase(variant) ? FULL_DIR : SLIM_DIR;
    }

    /** 按 base 下标记返回目录名。 */
    public static String dirName(File base) {
        return isFull(base) ? FULL_DIR : SLIM_DIR;
    }

    /** 按 base 下标记返回实际运行时目录。 */
    public static File runtimeDir(File base) {
        File b = base != null ? base
                : new File("/sdcard/Android/data/com.sillytavern.mobile/files");
        return new File(b, dirName(b));
    }
}
