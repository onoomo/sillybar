.class public final Lcom/sillytavern/mobile/RecommendedExtDialog$Listener;
.super Ljava/lang/Object;
.source "RecommendedExtDialog.java"

# interfaces
.implements Landroid/content/DialogInterface$OnMultiChoiceClickListener;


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
.method public onClick(Landroid/content/DialogInterface;IZ)V
    .locals 4
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "which"    # I
    .param p3, "isChecked"    # Z

    # 该项正在下载中, 忽略重复点击
    sget-object v0, Lcom/sillytavern/mobile/RecommendedExtDialog;->INSTALLING:[Z

    aget-boolean v0, v0, p2

    if-eqz v0, :cond_go

    iget-object v0, p0, Lcom/sillytavern/mobile/RecommendedExtDialog$Listener;->activity:Lcom/sillytavern/mobile/HomeActivity;

    const-string v1, "\u8be5\u9879\u6b63\u5728\u4e0b\u8f7d\u4e2d\uff0c\u8bf7\u7a0d\u5019"

    invoke-static {v0, v1}, Lcom/sillytavern/mobile/HomeActivity;->access$toast(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;)V

    return-void

    :cond_go
    const/4 v0, 0x1

    sget-object v1, Lcom/sillytavern/mobile/RecommendedExtDialog;->INSTALLING:[Z

    aput-boolean v0, v1, p2

    new-instance v0, Lcom/sillytavern/mobile/RecommendedExtDialog$Worker;

    iget-object v1, p0, Lcom/sillytavern/mobile/RecommendedExtDialog$Listener;->activity:Lcom/sillytavern/mobile/HomeActivity;

    invoke-direct {v0, v1, p2, p3}, Lcom/sillytavern/mobile/RecommendedExtDialog$Worker;-><init>(Lcom/sillytavern/mobile/HomeActivity;IZ)V

    new-instance v1, Ljava/lang/Thread;

    invoke-direct {v1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method
