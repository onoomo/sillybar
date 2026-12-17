.class public final Lcom/sillytavern/mobile/RecommendedExtDialog$Worker;
.super Ljava/lang/Object;
.source "RecommendedExtDialog.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic activity:Lcom/sillytavern/mobile/HomeActivity;

.field private final synthetic checked:Z

.field private final synthetic which:I


# direct methods
.method public constructor <init>(Lcom/sillytavern/mobile/HomeActivity;IZ)V
    .locals 0
    .param p1, "activity"    # Lcom/sillytavern/mobile/HomeActivity;
    .param p2, "which"    # I
    .param p3, "checked"    # Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/sillytavern/mobile/RecommendedExtDialog$Worker;->activity:Lcom/sillytavern/mobile/HomeActivity;

    iput p2, p0, Lcom/sillytavern/mobile/RecommendedExtDialog$Worker;->which:I

    iput-boolean p3, p0, Lcom/sillytavern/mobile/RecommendedExtDialog$Worker;->checked:Z

    return-void
.end method

# 回主线程 toast
.method private final postToast(Ljava/lang/String;)V
    .locals 3
    .param p1, "msg"    # Ljava/lang/String;

    new-instance v0, Lcom/sillytavern/mobile/RecommendedExtDialog$ToastRun;

    iget-object v1, p0, Lcom/sillytavern/mobile/RecommendedExtDialog$Worker;->activity:Lcom/sillytavern/mobile/HomeActivity;

    invoke-direct {v0, v1, p1}, Lcom/sillytavern/mobile/RecommendedExtDialog$ToastRun;-><init>(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/sillytavern/mobile/RecommendedExtDialog$Worker;->activity:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v1}, Lcom/sillytavern/mobile/HomeActivity;->access$getUi$p(Lcom/sillytavern/mobile/HomeActivity;)Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    :try_start_0
    iget-object v0, p0, Lcom/sillytavern/mobile/RecommendedExtDialog$Worker;->activity:Lcom/sillytavern/mobile/HomeActivity;

    # 用当前激活版本目录重建 bridge, 避免切换版本后仍作用于旧目录
    new-instance v2, Lcom/sillytavern/mobile/BackupBridge;

    invoke-static {v0}, Lcom/sillytavern/mobile/HomeActivity;->access$getRuntimeBase$p(Lcom/sillytavern/mobile/HomeActivity;)Ljava/io/File;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/sillytavern/mobile/BackupBridge;-><init>(Ljava/io/File;)V

    move-object v0, v2

    # which 索引
    iget v1, p0, Lcom/sillytavern/mobile/RecommendedExtDialog$Worker;->which:I

    # ---- checked ? 安装 : 删除 ----
    iget-boolean v2, p0, Lcom/sillytavern/mobile/RecommendedExtDialog$Worker;->checked:Z

    if-eqz v2, :cond_del

    # ============ 安装 ============
    # 进度对话框已在点击时显示, 此处不再 toast 开始提示(避免提前 dismiss 进度框)
    sget-object v2, Lcom/sillytavern/mobile/RecommendedExtDialog;->URLS:[Ljava/lang/String;

    aget-object v2, v2, v1

    sget-object v3, Lcom/sillytavern/mobile/RecommendedExtDialog;->DIRS:[Ljava/lang/String;

    aget-object v3, v3, v1

    iget-object v4, p0, Lcom/sillytavern/mobile/RecommendedExtDialog$Worker;->activity:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v4}, Lcom/sillytavern/mobile/HomeActivity;->access$getRuntimeBase$p(Lcom/sillytavern/mobile/HomeActivity;)Ljava/io/File;

    move-result-object v4

    # [v1.9.32] 第 5 项(index=4)=酒馆助手脚本，走 HelperScriptInstaller.install(runtimeBase, url)
    const/16 v8, 0x4

    if-ne v1, v8, :cond_ext_install

    invoke-static {v4, v2}, Lcom/sillytavern/mobile/HelperScriptInstaller;->install(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_install_done

    :cond_ext_install
    invoke-static {v0, v2, v3, v4}, Lcom/sillytavern/mobile/ExtInstaller;->install(Lcom/sillytavern/mobile/BackupBridge;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/lang/String;

    move-result-object v2

    :goto_install_done

    iget-object v3, p0, Lcom/sillytavern/mobile/RecommendedExtDialog$Worker;->activity:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v3, v2}, Lcom/sillytavern/mobile/HomeActivity;->access$parse(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    const-string v3, "ok"

    const/4 v4, 0x0

    invoke-virtual {v5, v3, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_fail

    const-string v2, "\u5b89\u88c5\u6210\u529f\uff0c\u91cd\u542f\u9152\u9986\u751f\u6548"

    goto :goto_toast

    :cond_fail
    const-string v3, "msg"

    const-string v4, "\u5b89\u88c5\u5931\u8d25"

    invoke-virtual {v5, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    # [v1.9.38] 英文 timeout 转中文友好提示
    const-string v6, "timeout"

    invoke-virtual {v6, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :goto_keep_msg

    const-string v2, "\u7f51\u7edc\u8d85\u65f6\uff0c\u8bf7\u68c0\u67e5\u7f51\u7edc\u540e\u91cd\u8bd5"

    :goto_keep_msg
    goto :goto_toast

    :cond_del
    # ============ 删除 ============
    sget-object v2, Lcom/sillytavern/mobile/RecommendedExtDialog;->DIRS:[Ljava/lang/String;

    aget-object v2, v2, v1

    # [v1.9.32] 第 5 项(index=4)=酒馆助手脚本，走 HelperScriptInstaller.uninstall
    const/16 v8, 0x4

    if-ne v1, v8, :cond_ext_del

    iget-object v4, p0, Lcom/sillytavern/mobile/RecommendedExtDialog$Worker;->activity:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v4}, Lcom/sillytavern/mobile/HomeActivity;->access$getRuntimeBase$p(Lcom/sillytavern/mobile/HomeActivity;)Ljava/io/File;

    move-result-object v4

    invoke-static {v4, v2}, Lcom/sillytavern/mobile/HelperScriptInstaller;->uninstall(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_del_done

    :cond_ext_del
    invoke-virtual {v0, v2}, Lcom/sillytavern/mobile/BackupBridge;->forceDeleteExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_del_done
    const-string v2, "\u5df2\u5220\u9664\uff0c\u91cd\u542f\u9152\u9986\u751f\u6548"

    :goto_toast
    invoke-direct {p0, v2}, Lcom/sillytavern/mobile/RecommendedExtDialog$Worker;->postToast(Ljava/lang/String;)V

    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_done

    :catchall_0
    move-exception v0

    const-string v2, "\u64cd\u4f5c\u5931\u8d25"

    invoke-direct {p0, v2}, Lcom/sillytavern/mobile/RecommendedExtDialog$Worker;->postToast(Ljava/lang/String;)V

    :goto_done
    # 清除下载中标记
    const/4 v0, 0x0

    sget-object v1, Lcom/sillytavern/mobile/RecommendedExtDialog;->INSTALLING:[Z

    iget v2, p0, Lcom/sillytavern/mobile/RecommendedExtDialog$Worker;->which:I

    aput-boolean v0, v1, v2

    return-void
.end method
