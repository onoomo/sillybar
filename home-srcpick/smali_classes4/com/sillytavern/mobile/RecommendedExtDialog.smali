.class public final Lcom/sillytavern/mobile/RecommendedExtDialog;
.super Ljava/lang/Object;
.source "RecommendedExtDialog.java"


# static fields
.field public static final NAMES:[Ljava/lang/String;

.field public static final URLS:[Ljava/lang/String;

.field public static final DIRS:[Ljava/lang/String;

.field public static final INSTALLING:[Z

# 各项目前是否已安装（点一下即据此判断安装/删除）
.field public static final INSTALLED:[Z

# 当前下载进度对话框（下载结束时 dismiss）
.field public static PROGRESS:Landroid/app/ProgressDialog;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    # [v1.9.44] 推荐扩展从 7 项扩到 9 项，新增 hide(Gitee) 与 better-tavern-ui 标准zip扩展
    const/16 v0, 0x9

    # ---- NAMES ----
    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0
    const-string v3, "\u9152\u9986\u52a9\u624b (JS-Slash-Runner)"
    aput-object v3, v1, v2

    const/4 v2, 0x1
    const-string v3, "\u5c0f\u767d\u76d2 (LittleWhiteBox)"
    aput-object v3, v1, v2

    const/4 v2, 0x2
    const-string v3, "\u63d0\u793a\u8bcd\u6a21\u677f (ST-Prompt-Template)"
    aput-object v3, v1, v2

    const/4 v2, 0x3
    const-string v3, "\u9ab0\u5b50 (Extension-Dice)"
    aput-object v3, v1, v2

    const/4 v2, 0x4
    const-string v3, "qr\u7ba1\u7406\u5668 (QR Manager)"
    aput-object v3, v1, v2

    const/4 v2, 0x5
    const-string v3, "\u9c7c\u5fc6 (fish-memory)"
    aput-object v3, v1, v2

    const/4 v2, 0x6
    const-string v3, "\u547d\u8fd0\u5bfc\u6f14 (Fate-Director)"
    aput-object v3, v1, v2

    const/4 v2, 0x7
    const-string v3, "hide \u9690\u85cf\u5668 (Gitee)"
    aput-object v3, v1, v2

    const/16 v2, 0x8
    const-string v3, "better-tavern-ui"
    aput-object v3, v1, v2

    sput-object v1, Lcom/sillytavern/mobile/RecommendedExtDialog;->NAMES:[Ljava/lang/String;

    # ---- URLS ----
    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0
    const-string v3, "https://github.com/N0VI028/JS-Slash-Runner/archive/refs/heads/main.zip"
    aput-object v3, v1, v2

    const/4 v2, 0x1
    const-string v3, "https://github.com/RT15548/LittleWhiteBox/archive/refs/heads/main.zip"
    aput-object v3, v1, v2

    const/4 v2, 0x2
    const-string v3, "https://github.com/zonde306/ST-Prompt-Template/archive/refs/heads/main.zip"
    aput-object v3, v1, v2

    const/4 v2, 0x3
    const-string v3, "https://github.com/SillyTavern/Extension-Dice/archive/refs/heads/main.zip"
    aput-object v3, v1, v2

    const/4 v2, 0x4
    const-string v3, "https://raw.githubusercontent.com/onoomo/sillybar/main/plugins/qr-manager-1.5.1.tavern-helper.json"
    aput-object v3, v1, v2

    const/4 v2, 0x5
    const-string v3, "https://github.com/shrink1024/fish-memory/archive/refs/heads/main.zip"
    aput-object v3, v1, v2

    const/4 v2, 0x6
    const-string v3, "https://github.com/hhergg1/Fate-Director/archive/refs/heads/main.zip"
    aput-object v3, v1, v2

    const/4 v2, 0x7
    const-string v3, "https://gitee.com/dahe-kan/hide/repository/archive/master.zip"
    aput-object v3, v1, v2

    const/16 v2, 0x8
    const-string v3, "https://github.com/sjuasie/better-tavern-ui/archive/refs/heads/master.zip"
    aput-object v3, v1, v2

    sput-object v1, Lcom/sillytavern/mobile/RecommendedExtDialog;->URLS:[Ljava/lang/String;

    # ---- DIRS ----
    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0
    const-string v3, "JS-Slash-Runner"
    aput-object v3, v1, v2

    const/4 v2, 0x1
    const-string v3, "LittleWhiteBox"
    aput-object v3, v1, v2

    const/4 v2, 0x2
    const-string v3, "ST-Prompt-Template"
    aput-object v3, v1, v2

    const/4 v2, 0x3
    const-string v3, "Extension-Dice"
    aput-object v3, v1, v2

    # 第5项用脚本 id 作标识（酒馆助手脚本按 id 检测/安装/删除）
    const/4 v2, 0x4
    const-string v3, "c3f1a2d4-9b7e-4e21-8a55-2f6d1c0b7e90"
    aput-object v3, v1, v2

    # 第6项 鱼忆：标准扩展目录名
    const/4 v2, 0x5
    const-string v3, "fish-memory"
    aput-object v3, v1, v2

    # 第7项 命运导演：标准扩展目录名
    const/4 v2, 0x6
    const-string v3, "Fate-Director"
    aput-object v3, v1, v2

    # 第8、9项：标准扩展目录名
    const/4 v2, 0x7
    const-string v3, "hide"
    aput-object v3, v1, v2

    const/16 v2, 0x8
    const-string v3, "better-tavern-ui"
    aput-object v3, v1, v2

    sput-object v1, Lcom/sillytavern/mobile/RecommendedExtDialog;->DIRS:[Ljava/lang/String;

    # ---- INSTALLING (下载中标记) ----
    new-array v1, v0, [Z

    sput-object v1, Lcom/sillytavern/mobile/RecommendedExtDialog;->INSTALLING:[Z

    # ---- INSTALLED (各项安装状态, 点一下即据此切换) ----
    new-array v1, v0, [Z

    sput-object v1, Lcom/sillytavern/mobile/RecommendedExtDialog;->INSTALLED:[Z

    # ---- PROGRESS = null ----
    const/4 v1, 0x0

    sput-object v1, Lcom/sillytavern/mobile/RecommendedExtDialog;->PROGRESS:Landroid/app/ProgressDialog;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static show(Lcom/sillytavern/mobile/HomeActivity;)V
    .locals 12
    .param p0, "activity"    # Lcom/sillytavern/mobile/HomeActivity;

    # [v1.9.44] 9 项
    const/16 v0, 0x9

    # v1 = 勾选状态
    new-array v1, v0, [Z

    # v2 = 带状态前缀的标题
    new-array v2, v0, [Ljava/lang/CharSequence;

    # v3 = 指向当前激活目录的 bridge
    new-instance v3, Lcom/sillytavern/mobile/BackupBridge;

    invoke-static {p0}, Lcom/sillytavern/mobile/HomeActivity;->access$getRuntimeBase$p(Lcom/sillytavern/mobile/HomeActivity;)Ljava/io/File;

    move-result-object v4

    invoke-direct {v3, v4}, Lcom/sillytavern/mobile/BackupBridge;-><init>(Ljava/io/File;)V

    const/4 v4, 0x0

    :goto_loop
    if-ge v4, v0, :goto_scan_done

    sget-object v5, Lcom/sillytavern/mobile/RecommendedExtDialog;->DIRS:[Ljava/lang/String;

    aget-object v5, v5, v4

    # [v1.9.32] 第 5 项(index=4)是酒馆助手脚本，走 HelperScriptInstaller.isInstalled
    const/4 v8, 0x4

    if-ne v4, v8, :cond_ext_check

    # ---- 脚本类检测：HelperScriptInstaller.isInstalled(runtimeBase, id) ----
    invoke-static {p0}, Lcom/sillytavern/mobile/HomeActivity;->access$getRuntimeBase$p(Lcom/sillytavern/mobile/HomeActivity;)Ljava/io/File;

    move-result-object v8

    invoke-static {v8, v5}, Lcom/sillytavern/mobile/HelperScriptInstaller;->isInstalled(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {p0, v8}, Lcom/sillytavern/mobile/HomeActivity;->access$parse(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v8

    const/4 v9, 0x0

    const-string v10, "installed"

    invoke-virtual {v8, v10, v9}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v6

    goto :goto_got_installed

    :cond_ext_check
    # ---- 标准扩展检测：bridge.isExtensionInstalled(dir) ----
    invoke-virtual {v3, v5}, Lcom/sillytavern/mobile/BackupBridge;->isExtensionInstalled(Ljava/lang/String;)Z

    move-result v6

    :goto_got_installed
    aput-boolean v6, v1, v4

    sget-object v5, Lcom/sillytavern/mobile/RecommendedExtDialog;->INSTALLING:[Z

    aget-boolean v5, v5, v4

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v5, :cond_not_busy

    const-string v5, "\u23f3 \u4e0b\u8f7d\u4e2d \u00b7 "

    goto :goto_prefix

    :cond_not_busy
    if-eqz v6, :cond_not_installed

    const-string v5, "\u2705 \u5df2\u4e0b\u8f7d \u00b7 "

    goto :goto_prefix

    :cond_not_installed
    const-string v5, "\u25cb \u672a\u4e0b\u8f7d \u00b7 "

    :goto_prefix
    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    sget-object v5, Lcom/sillytavern/mobile/RecommendedExtDialog;->NAMES:[Ljava/lang/String;

    aget-object v5, v5, v4

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v2, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_loop

    :goto_scan_done
    # 保存安装状态供点击时判断
    sput-object v1, Lcom/sillytavern/mobile/RecommendedExtDialog;->INSTALLED:[Z

    new-instance v4, Landroid/app/AlertDialog$Builder;

    invoke-direct {v4, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v5, "\u63a8\u8350\u6269\u5c55\uff08\u70b9\u4e00\u4e0b\u5373\u4e0b\u8f7d/\u5220\u9664\uff09"

    invoke-virtual {v4, v5}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    new-instance v5, Lcom/sillytavern/mobile/RecommendedExtDialog$Listener;

    invoke-direct {v5, p0}, Lcom/sillytavern/mobile/RecommendedExtDialog$Listener;-><init>(Lcom/sillytavern/mobile/HomeActivity;)V

    # setItems: 单击某一项立即回调, 对话框随后关闭
    invoke-virtual {v4, v2, v5}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const-string v5, "\u5173\u95ed"

    const/4 v6, 0x0

    invoke-virtual {v4, v5, v6}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v4}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method
