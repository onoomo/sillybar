.class public final Lcom/sillytavern/mobile/RecommendedExtDialog$Listener;
.super Ljava/lang/Object;
.source "RecommendedExtDialog.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field private final synthetic activity:Lcom/sillytavern/mobile/HomeActivity;


# direct methods
.method public constructor <init>(Lcom/sillytavern/mobile/HomeActivity;)V
    .locals 0
    .param p1, "activity"    # Lcom/sillytavern/mobile/HomeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/sillytavern/mobile/RecommendedExtDialog$Listener;->activity:Lcom/sillytavern/mobile/HomeActivity;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 6
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "which"    # I

    # 该项正在下载中, 忽略重复点击
    sget-object v0, Lcom/sillytavern/mobile/RecommendedExtDialog;->INSTALLING:[Z

    aget-boolean v0, v0, p2

    if-eqz v0, :cond_go

    iget-object v0, p0, Lcom/sillytavern/mobile/RecommendedExtDialog$Listener;->activity:Lcom/sillytavern/mobile/HomeActivity;

    const-string v1, "\u8be5\u9879\u6b63\u5728\u4e0b\u8f7d\u4e2d\uff0c\u8bf7\u7a0d\u5019"

    invoke-static {v0, v1}, Lcom/sillytavern/mobile/HomeActivity;->access$toast(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;)V

    return-void

    :cond_go
    # v3 = 当前是否已安装
    sget-object v3, Lcom/sillytavern/mobile/RecommendedExtDialog;->INSTALLED:[Z

    aget-boolean v3, v3, p2

    # v4 = 目标动作: 已安装(0=删除) / 未安装(1=安装)
    const/4 v4, 0x1

    if-eqz v3, :cond_install

    const/4 v4, 0x0

    :cond_install
    # 标记下载中
    const/4 v0, 0x1

    sget-object v1, Lcom/sillytavern/mobile/RecommendedExtDialog;->INSTALLING:[Z

    aput-boolean v0, v1, p2

    # ---- 弹出进度对话框(转圈) ----
    # v0 = activity
    iget-object v0, p0, Lcom/sillytavern/mobile/RecommendedExtDialog$Listener;->activity:Lcom/sillytavern/mobile/HomeActivity;

    # v1 = 标题: 安装中为"正在下载", 删除中为"正在删除"
    if-eqz v4, :cond_del_title

    const-string v1, "\u6b63\u5728\u4e0b\u8f7d"

    goto :goto_title

    :cond_del_title
    const-string v1, "\u6b63\u5728\u5220\u9664"

    :goto_title
    # v2 = 提示: 名称
    sget-object v2, Lcom/sillytavern/mobile/RecommendedExtDialog;->NAMES:[Ljava/lang/String;

    aget-object v2, v2, p2

    # ProgressDialog.show(ctx, title, msg, indeterminate=true, cancelable=false)
    const/4 v3, 0x1

    const/4 v5, 0x0

    invoke-static {v0, v1, v2, v3, v5}, Landroid/app/ProgressDialog;->show(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZZ)Landroid/app/ProgressDialog;

    move-result-object v0

    sput-object v0, Lcom/sillytavern/mobile/RecommendedExtDialog;->PROGRESS:Landroid/app/ProgressDialog;

    # ---- 后台执行安装/删除 ----
    new-instance v0, Lcom/sillytavern/mobile/RecommendedExtDialog$Worker;

    iget-object v1, p0, Lcom/sillytavern/mobile/RecommendedExtDialog$Listener;->activity:Lcom/sillytavern/mobile/HomeActivity;

    invoke-direct {v0, v1, p2, v4}, Lcom/sillytavern/mobile/RecommendedExtDialog$Worker;-><init>(Lcom/sillytavern/mobile/HomeActivity;IZ)V

    new-instance v1, Ljava/lang/Thread;

    invoke-direct {v1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    # 同步更新内存安装状态
    sget-object v1, Lcom/sillytavern/mobile/RecommendedExtDialog;->INSTALLED:[Z

    aput-boolean v4, v1, p2

    return-void
.end method
