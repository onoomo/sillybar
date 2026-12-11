.class public final Lcom/sillytavern/mobile/EarlyApp$1;
.super Ljava/lang/Object;
.source "EarlyApp.java"

# interfaces
.implements Ljava/lang/Thread$UncaughtExceptionHandler;


# instance fields
.field public final synthetic f$0:Lcom/sillytavern/mobile/EarlyApp;

.field public final synthetic f$1:Ljava/lang/Thread$UncaughtExceptionHandler;


# direct methods
.method public synthetic constructor <init>(Lcom/sillytavern/mobile/EarlyApp;Ljava/lang/Thread$UncaughtExceptionHandler;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/sillytavern/mobile/EarlyApp$1;->f$0:Lcom/sillytavern/mobile/EarlyApp;

    iput-object p2, p0, Lcom/sillytavern/mobile/EarlyApp$1;->f$1:Ljava/lang/Thread$UncaughtExceptionHandler;

    return-void
.end method


# virtual methods
.method public final uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .locals 2

    # 启动独立进程的红屏堆栈显示页
    iget-object v0, p0, Lcom/sillytavern/mobile/EarlyApp$1;->f$0:Lcom/sillytavern/mobile/EarlyApp;

    invoke-static {v0, p2}, Lcom/sillytavern/mobile/CrashScreenLauncher;->launch(Landroid/content/Context;Ljava/lang/Throwable;)V

    # 链式调用原默认处理器(保证系统仍处理崩溃)
    iget-object v0, p0, Lcom/sillytavern/mobile/EarlyApp$1;->f$1:Ljava/lang/Thread$UncaughtExceptionHandler;

    if-eqz v0, :cond_skip

    :try_start_0
    invoke-interface {v0, p1, p2}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_skip
    return-void

    :catchall_0
    move-exception v0

    return-void
.end method
