package com.sillytavern.mobile;

import java.io.File;
import java.io.RandomAccessFile;

/**
 * 启动时清空旧的 node-startup.log。
 *
 * 必须在 native 层（libst-node.so）启动 Node 进程【之前】调用——
 * 若在 Node 启动后清空，native 持有的文件句柄会在原 offset 继续写，
 * 导致文件开头出现 NUL 空洞。Java 层在构造 Thread 前调用本类最安全。
 *
 * 这里做成独立静态类（不依赖 MainActivity、无内部类），编进 classes3.dex，
 * smali 只需一行 invoke-static，不碰任何 private 方法，规避此前的闪退坑。
 */
public final class LogCleaner {
    private LogCleaner() {}

    /**
     * 把指定路径的文件截断为 0 字节。任何异常都静默忽略，绝不影响启动。
     * @param path 日志文件绝对路径（MainActivity.nodeLogPath）
     */
    public static void clear(String path) {
        if (path == null || path.length() == 0) return;
        try {
            File f = new File(path);
            if (f.isFile()) {
                RandomAccessFile raf = new RandomAccessFile(f, "rw");
                try {
                    raf.setLength(0L);
                } finally {
                    raf.close();
                }
            }
        } catch (Throwable ignored) {
        }
    }
}
