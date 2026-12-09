.class public Lcom/sillytavern/mobile/NodeStopReceiver;
.super Landroid/content/BroadcastReceiver;
.source "NodeStopReceiver.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    # 【进程隔离】只杀本进程（:node 进程）：MainActivity + Node 一起停。
    # 主进程（HomeActivity 首页）不在此进程，完全不受影响，不会闪退、不会恢复 task 栈。
    # 静态 receiver 声明在 android:process=":node"，故 myPid() 就是 :node 进程。
    invoke-static {}, Landroid/os/Process;->myPid()I
    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V

    return-void
.end method
