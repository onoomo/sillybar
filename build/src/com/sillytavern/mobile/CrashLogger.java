package com.sillytavern.mobile;

import java.io.File;
import java.io.FileWriter;
import java.io.PrintWriter;
import java.io.StringWriter;

/** 诊断版：捕获未处理异常，把完整堆栈写到 /sdcard/Download/sillybar_crash.txt。 */
public final class CrashLogger implements Thread.UncaughtExceptionHandler {
    private static final Thread.UncaughtExceptionHandler PREVIOUS =
            Thread.getDefaultUncaughtExceptionHandler();

    private CrashLogger() {}

    public static void install() {
        Thread.UncaughtExceptionHandler cur = Thread.getDefaultUncaughtExceptionHandler();
        if (cur instanceof CrashLogger) return;
        Thread.setDefaultUncaughtExceptionHandler(new CrashLogger());
    }

    @Override
    public void uncaughtException(Thread thread, Throwable ex) {
        try {
            StringWriter sw = new StringWriter();
            PrintWriter pw = new PrintWriter(sw);
            pw.println("=== SILLYBAR CRASH ===");
            pw.println("Thread: " + thread.getName());
            pw.println("Time: " + new java.util.Date().toString());
            pw.println();
            ex.printStackTrace(pw);
            Throwable cause = ex.getCause();
            while (cause != null) {
                pw.println("--- Caused by ---");
                cause.printStackTrace(pw);
                cause = cause.getCause();
            }
            pw.flush();

            String[] candidates = {
                "/sdcard/Download/sillybar_crash.txt",
                "/storage/emulated/0/Download/sillybar_crash.txt",
                "/data/local/tmp/sillybar_crash.txt"
            };
            for (String path : candidates) {
                try {
                    File f = new File(path);
                    File parent = f.getParentFile();
                    if (parent != null && !parent.exists()) parent.mkdirs();
                    FileWriter fw = new FileWriter(f, false);
                    fw.write(sw.toString());
                    fw.flush();
                    fw.close();
                    break;
                } catch (Throwable ignored) {
                    // 换下一个候选路径
                }
            }
        } catch (Throwable ignored) {
            // 写日志失败也不能影响原崩溃流程
        }
        if (PREVIOUS != null) {
            PREVIOUS.uncaughtException(thread, ex);
        } else {
            System.exit(1);
        }
    }
}
