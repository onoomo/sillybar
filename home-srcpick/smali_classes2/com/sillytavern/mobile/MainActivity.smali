.class public Lcom/sillytavern/mobile/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sillytavern/mobile/MainActivity$LanBridge;
    }
.end annotation


# static fields
.field private static final CC_HELPER:Ljava/lang/String; = "\n// ===== [ST patch] \u89d2\u8272\u7d22\u5f15\u5e76\u53d1\u9650\u5236\uff08\u5bf9\u9f50 SillyDroid\uff0c\u9632\u5927\u91cf\u89d2\u8272\u5361\u5185\u5b58\u5cf0\u503c\uff09=====\nconst ST_CHAR_CONCURRENCY = (() => {\n    const clamp = v => Math.min(12, Math.max(1, v));\n    const raw = Number.parseInt(process.env.SILLYDROID_CHARACTER_ALL_CONCURRENCY || \'\', 10);\n    if (Number.isFinite(raw)) return clamp(raw);\n    let threads = 0;\n    try { threads = typeof os.availableParallelism === \'function\' ? os.availableParallelism() : os.cpus().length; } catch (e) { threads = 0; }\n    return Number.isFinite(threads) && threads > 0 ? clamp(threads) : 4;\n})();\nasync function stLimitedMap(items, worker) {\n    const results = new Array(items.length);\n    let next = 0;\n    const runners = Array.from({ length: Math.min(ST_CHAR_CONCURRENCY, items.length) }, async () => {\n        while (next < items.length) {\n            const i = next++;\n            results[i] = await worker(items[i], i);\n        }\n    });\n    await Promise.all(runners);\n    return results;\n}\n// ===== [/ST patch] =====\n"

.field private static final CC_NEW_MAP:Ljava/lang/String; = "const processingPromises = await stLimitedMap(pngFiles, file => processCharacter(file, request.user.directories, { shallow: useShallowCharacters }));"

.field private static final CC_OLD_MAP:Ljava/lang/String; = "const processingPromises = pngFiles.map(file => processCharacter(file, request.user.directories, { shallow: useShallowCharacters }));"

.field private static final FILE_CHOOSER:I = 0x1

.field private static final IMPORT_ZIP:I = 0x2

.field private static final REQ_POST_NOTIFICATIONS:I = 0x7d1

.field private static final REQ_STORAGE:I = 0x7d2


# instance fields
.field private appUrl:Ljava/lang/String;

.field public volatile browserAttached:Z

# [闪屏修复] 显示策略当前态：0=未初始化 1=隐藏已应用 2=显示已应用
.field public volatile displayPolicyState:I

# [就绪驱动] 页面真正加载完成(onPageFinished)后才允许attach显示，消除进入酒馆闪屏
.field public volatile pageFinished:Z

.field private filePathCallback:Landroid/webkit/ValueCallback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/webkit/ValueCallback<",
            "[",
            "Landroid/net/Uri;",
            ">;"
        }
    .end annotation
.end field

.field private final handler:Landroid/os/Handler;

.field private importCallback:Landroid/webkit/ValueCallback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/webkit/ValueCallback<",
            "[",
            "Landroid/net/Uri;",
            ">;"
        }
    .end annotation
.end field

.field private volatile nodeLogPath:Ljava/lang/String;

.field private volatile runtimeDir:Ljava/io/File;

.field private volatile runtimeError:Ljava/lang/String;

.field private serverPort:I

# [根治广播拉起自杀] 动态注册的 STOP_NODE 接收器
.field private stopReceiver:Landroid/content/BroadcastReceiver;

.field private lanSyncReceiver:Landroid/content/BroadcastReceiver;

.field private silentBoot:Z

.field private status:Landroid/widget/TextView;

.field public webView:Landroid/webkit/WebView;


# direct methods
.method public static synthetic $r8$lambda$0PS6Om4v8M-SkP_Xleod6WidqXU(Lcom/sillytavern/mobile/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/sillytavern/mobile/MainActivity;->showBrowser()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 77
    const-string v0, "node"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 78
    const-string v0, "st-node"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 79
    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 75
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 82
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/sillytavern/mobile/MainActivity;->handler:Landroid/os/Handler;

    .line 86
    const/16 v0, 0x1f40

    iput v0, p0, Lcom/sillytavern/mobile/MainActivity;->serverPort:I

    .line 87
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sillytavern/mobile/MainActivity;->runtimeError:Ljava/lang/String;

    .line 88
    iput-object v0, p0, Lcom/sillytavern/mobile/MainActivity;->nodeLogPath:Ljava/lang/String;

    .line 97
    iput-object v0, p0, Lcom/sillytavern/mobile/MainActivity;->runtimeDir:Ljava/io/File;

    .line 99
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/sillytavern/mobile/MainActivity;->browserAttached:Z

    .line 101
    iput-object v0, p0, Lcom/sillytavern/mobile/MainActivity;->importCallback:Landroid/webkit/ValueCallback;

    return-void
.end method

.method static synthetic access$000(Lcom/sillytavern/mobile/MainActivity;)Ljava/lang/String;
    .locals 0

    .line 75
    invoke-direct {p0}, Lcom/sillytavern/mobile/MainActivity;->getLanIp()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Lcom/sillytavern/mobile/MainActivity;)I
    .locals 0

    .line 75
    iget p0, p0, Lcom/sillytavern/mobile/MainActivity;->serverPort:I

    return p0
.end method

.method static synthetic access$1000(Lcom/sillytavern/mobile/MainActivity;)Landroid/os/Handler;
    .locals 0

    .line 75
    iget-object p0, p0, Lcom/sillytavern/mobile/MainActivity;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$1100(Lcom/sillytavern/mobile/MainActivity;Ljava/io/File;[J[II)V
    .locals 0

    .line 75
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/sillytavern/mobile/MainActivity;->slimWalk(Ljava/io/File;[J[II)V

    return-void
.end method

.method static synthetic access$1200(Lcom/sillytavern/mobile/MainActivity;Ljava/io/File;[J[I)V
    .locals 0

    .line 75
    invoke-direct {p0, p1, p2, p3}, Lcom/sillytavern/mobile/MainActivity;->deleteTreeQuiet(Ljava/io/File;[J[I)V

    return-void
.end method

.method static synthetic access$1300(Lcom/sillytavern/mobile/MainActivity;Ljava/io/File;[J[I)V
    .locals 0

    .line 75
    invoke-direct {p0, p1, p2, p3}, Lcom/sillytavern/mobile/MainActivity;->slimMapFiles(Ljava/io/File;[J[I)V

    return-void
.end method

.method static synthetic access$1400(Lcom/sillytavern/mobile/MainActivity;)V
    .locals 0

    .line 75
    invoke-direct {p0}, Lcom/sillytavern/mobile/MainActivity;->requestExternalStorageAccess()V

    return-void
.end method

.method static synthetic access$1502(Lcom/sillytavern/mobile/MainActivity;Landroid/webkit/ValueCallback;)Landroid/webkit/ValueCallback;
    .locals 0

    .line 75
    iput-object p1, p0, Lcom/sillytavern/mobile/MainActivity;->filePathCallback:Landroid/webkit/ValueCallback;

    return-object p1
.end method

.method static synthetic access$1700(Lcom/sillytavern/mobile/MainActivity;Landroid/webkit/WebView;)V
    .locals 0

    .line 75
    invoke-direct {p0, p1}, Lcom/sillytavern/mobile/MainActivity;->injectPerfCss(Landroid/webkit/WebView;)V

    return-void
.end method

.method static synthetic access$1800(Lcom/sillytavern/mobile/MainActivity;Landroid/webkit/WebView;)V
    .locals 0

    .line 75
    invoke-direct {p0, p1}, Lcom/sillytavern/mobile/MainActivity;->injectLanButton(Landroid/webkit/WebView;)V

    return-void
.end method

.method static synthetic access$1900(Lcom/sillytavern/mobile/MainActivity;)Z
    .locals 0

    .line 75
    iget-boolean p0, p0, Lcom/sillytavern/mobile/MainActivity;->browserAttached:Z

    return p0
.end method

.method static synthetic access$1902(Lcom/sillytavern/mobile/MainActivity;Z)Z
    .locals 0

    .line 75
    iput-boolean p1, p0, Lcom/sillytavern/mobile/MainActivity;->browserAttached:Z

    return p1
.end method

.method static synthetic access$200(Lcom/sillytavern/mobile/MainActivity;)Ljava/io/File;
    .locals 0

    .line 75
    iget-object p0, p0, Lcom/sillytavern/mobile/MainActivity;->runtimeDir:Ljava/io/File;

    return-object p0
.end method

.method static synthetic access$2000(Lcom/sillytavern/mobile/MainActivity;)Landroid/webkit/WebView;
    .locals 0

    .line 75
    iget-object p0, p0, Lcom/sillytavern/mobile/MainActivity;->webView:Landroid/webkit/WebView;

    return-object p0
.end method

.method static synthetic access$300(Lcom/sillytavern/mobile/MainActivity;)Ljava/io/File;
    .locals 0

    .line 75
    invoke-direct {p0}, Lcom/sillytavern/mobile/MainActivity;->runtimeBase()Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$400(Ljava/io/File;)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 75
    invoke-static {p0}, Lcom/sillytavern/mobile/MainActivity;->readAllText(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$500(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 75
    invoke-static {p0, p1, p2}, Lcom/sillytavern/mobile/MainActivity;->extractJsonString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$600(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 75
    invoke-static {p0}, Lcom/sillytavern/mobile/MainActivity;->jsEscape(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$700(Ljava/io/File;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 75
    invoke-static {p0, p1}, Lcom/sillytavern/mobile/MainActivity;->writeAllText(Ljava/io/File;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$800(Lcom/sillytavern/mobile/MainActivity;)V
    .locals 0

    .line 75
    invoke-direct {p0}, Lcom/sillytavern/mobile/MainActivity;->syncKeepAliveWithConfig()V

    return-void
.end method

.method static synthetic access$900(Lcom/sillytavern/mobile/MainActivity;)Z
    .locals 0

    .line 75
    invoke-direct {p0}, Lcom/sillytavern/mobile/MainActivity;->hasExternalStorageAccess()Z

    move-result p0

    return p0
.end method

.method private applyCharConcurrencyPatch(Ljava/io/File;)V
    .locals 7

    .line 398
    const-string v0, "(await Promise.all(processingPromises)).filter(c => c.name)"

    const-string v1, "const processingPromises = pngFiles.map(file => processCharacter(file, request.user.directories, { shallow: useShallowCharacters }));"

    new-instance v2, Ljava/io/File;

    const-string v3, ".char-concurrency-patched"

    invoke-direct {v2, p1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 399
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_0

    return-void

    .line 400
    :cond_0
    new-instance v3, Ljava/io/File;

    const-string v4, "src/endpoints/characters.js"

    invoke-direct {v3, p1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 401
    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result p1

    if-nez p1, :cond_1

    return-void

    .line 403
    :cond_1
    :try_start_0
    invoke-static {v3}, Lcom/sillytavern/mobile/MainActivity;->readAllText(Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    .line 404
    const-string v4, "ST_CHAR_CONCURRENCY"

    invoke-virtual {p1, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    .line 405
    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    .line 406
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    .line 407
    if-nez v4, :cond_4

    if-eqz v5, :cond_4

    if-eqz v6, :cond_4

    .line 409
    const-string v4, "import fs from \'node:fs\';\n"

    .line 410
    invoke-virtual {p1, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_2

    const-string v5, "import os from \'node:os\';"

    invoke-virtual {p1, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_2

    .line 411
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "import os from \'node:os\';\n"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v4, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 414
    :cond_2
    const-string v4, "const isAndroid = process.platform === \'android\';\n"

    .line 415
    invoke-virtual {p1, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_3

    const-string v5, "async function stLimitedMap"

    invoke-virtual {p1, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_3

    .line 416
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "\n// ===== [ST patch] \u89d2\u8272\u7d22\u5f15\u5e76\u53d1\u9650\u5236\uff08\u5bf9\u9f50 SillyDroid\uff0c\u9632\u5927\u91cf\u89d2\u8272\u5361\u5185\u5b58\u5cf0\u503c\uff09=====\nconst ST_CHAR_CONCURRENCY = (() => {\n    const clamp = v => Math.min(12, Math.max(1, v));\n    const raw = Number.parseInt(process.env.SILLYDROID_CHARACTER_ALL_CONCURRENCY || \'\', 10);\n    if (Number.isFinite(raw)) return clamp(raw);\n    let threads = 0;\n    try { threads = typeof os.availableParallelism === \'function\' ? os.availableParallelism() : os.cpus().length; } catch (e) { threads = 0; }\n    return Number.isFinite(threads) && threads > 0 ? clamp(threads) : 4;\n})();\nasync function stLimitedMap(items, worker) {\n    const results = new Array(items.length);\n    let next = 0;\n    const runners = Array.from({ length: Math.min(ST_CHAR_CONCURRENCY, items.length) }, async () => {\n        while (next < items.length) {\n            const i = next++;\n            results[i] = await worker(items[i], i);\n        }\n    });\n    await Promise.all(runners);\n    return results;\n}\n// ===== [/ST patch] =====\n"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v4, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 419
    :cond_3
    const-string v4, "const processingPromises = await stLimitedMap(pngFiles, file => processCharacter(file, request.user.directories, { shallow: useShallowCharacters }));"

    invoke-virtual {p1, v1, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 420
    const-string v1, "processingPromises.filter(c => c.name)"

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 422
    invoke-static {v3, p1}, Lcom/sillytavern/mobile/MainActivity;->writeAllText(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 426
    :cond_4
    :try_start_1
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 427
    const-string v0, "1"

    const-string v1, "UTF-8"

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/FileOutputStream;->write([B)V

    .line 428
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    .line 429
    :catch_0
    move-exception p1

    :goto_0
    nop

    .line 432
    goto :goto_1

    .line 430
    :catch_1
    move-exception p1

    .line 433
    :goto_1
    return-void
.end method

.method private applyFullscreen()V
    .locals 3

    .line 113
    :try_start_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_1

    .line 115
    invoke-virtual {p0}, Lcom/sillytavern/mobile/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/Window;->setDecorFitsSystemWindows(Z)V

    .line 116
    invoke-virtual {p0}, Lcom/sillytavern/mobile/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    .line 117
    invoke-virtual {v0}, Landroid/view/View;->getWindowInsetsController()Landroid/view/WindowInsetsController;

    move-result-object v0

    .line 118
    if-eqz v0, :cond_0

    .line 119
    invoke-static {}, Landroid/view/WindowInsets$Type;->statusBars()I

    move-result v1

    .line 120
    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result v2

    or-int/2addr v1, v2

    .line 119
    invoke-interface {v0, v1}, Landroid/view/WindowInsetsController;->hide(I)V

    .line 121
    const/4 v1, 0x2

    invoke-interface {v0, v1}, Landroid/view/WindowInsetsController;->setSystemBarsBehavior(I)V

    .line 124
    :cond_0
    goto :goto_0

    .line 125
    :cond_1
    nop

    .line 131
    invoke-virtual {p0}, Lcom/sillytavern/mobile/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x1706

    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 132
    invoke-virtual {p0}, Lcom/sillytavern/mobile/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x400

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 133
    invoke-virtual {p0}, Lcom/sillytavern/mobile/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x800

    invoke-virtual {v0, v1}, Landroid/view/Window;->clearFlags(I)V

    .line 136
    :goto_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_2

    .line 137
    invoke-virtual {p0}, Lcom/sillytavern/mobile/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 138
    const/4 v1, 0x1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    .line 140
    invoke-virtual {p0}, Lcom/sillytavern/mobile/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 144
    :cond_2
    goto :goto_1

    .line 142
    :catchall_0
    move-exception v0

    .line 145
    :goto_1
    return-void
.end method

.method private applyLanRuntimePatch(Ljava/io/File;)V
    .locals 3

    .line 477
    const-string v0, "patch/bootstrap.cjs"

    const-string v1, "ST-NOICU-3"

    const-string v2, "bootstrap.cjs"

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/sillytavern/mobile/MainActivity;->patchAssetIfNeeded(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 479
    const-string v0, "patch/whitelist.js"

    const-string v1, "ST-LAN-V3"

    const-string v2, "src/middleware/whitelist.js"

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/sillytavern/mobile/MainActivity;->patchAssetIfNeeded(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 483
    const-string v0, "patch/i18n.js"

    const-string v1, "uiLanguageSelects.empty()"

    const-string v2, "public/scripts/i18n.js"

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/sillytavern/mobile/MainActivity;->patchAssetIfNeeded(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 484
    return-void
.end method

.method private static b64(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 1296
    :try_start_0
    const-string v0, "UTF-8"

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    const/4 v0, 0x2

    invoke-static {p0, v0}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 1297
    :catch_0
    move-exception p0

    const-string p0, ""

    return-object p0
.end method

.method private configFile()Ljava/io/File;
    .locals 3

    .line 1279
    iget-object v0, p0, Lcom/sillytavern/mobile/MainActivity;->runtimeDir:Ljava/io/File;

    .line 1280
    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 1281
    :cond_0
    new-instance v1, Ljava/io/File;

    const-string v2, "config/config.yaml"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1282
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_0

    :cond_1
    new-instance v1, Ljava/io/File;

    const-string v2, "config.yaml"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :goto_0
    return-object v1
.end method

.method private static copyFile(Ljava/io/File;Ljava/io/File;)V
    .locals 3

    .line 945
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    .line 946
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 947
    :cond_0
    :try_start_0
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 948
    :try_start_1
    new-instance p0, Ljava/io/FileOutputStream;

    invoke-direct {p0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 949
    const/high16 p1, 0x10000

    :try_start_2
    new-array p1, p1, [B

    .line 951
    :goto_0
    invoke-virtual {v0, p1}, Ljava/io/InputStream;->read([B)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_1

    const/4 v2, 0x0

    invoke-virtual {p0, p1, v2, v1}, Ljava/io/OutputStream;->write([BII)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 952
    :cond_1
    :try_start_3
    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :try_start_4
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    goto :goto_3

    .line 947
    :catchall_0
    move-exception p1

    :try_start_5
    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p0

    :try_start_6
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception p0

    :try_start_7
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception p1

    :try_start_8
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p0
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_0

    .line 952
    :catch_0
    move-exception p0

    .line 953
    :goto_3
    return-void
.end method

.method private static copyRecursive(Ljava/io/File;Ljava/io/File;Z)V
    .locals 5

    .line 934
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Ljava/io/File;->mkdirs()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 935
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    .line 936
    if-nez p0, :cond_1

    return-void

    .line 937
    :cond_1
    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_5

    aget-object v2, p0, v1

    .line 938
    new-instance v3, Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, p1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 939
    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-static {v2, v3, p2}, Lcom/sillytavern/mobile/MainActivity;->copyRecursive(Ljava/io/File;Ljava/io/File;Z)V

    goto :goto_1

    .line 940
    :cond_2
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_4

    if-nez p2, :cond_3

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_4

    :cond_3
    invoke-static {v2, v3}, Lcom/sillytavern/mobile/MainActivity;->copyFile(Ljava/io/File;Ljava/io/File;)V

    .line 937
    :cond_4
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 942
    :cond_5
    return-void
.end method

.method private static deleteRecursively(Ljava/io/File;)V
    .locals 4

    .line 956
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 957
    if-eqz v0, :cond_0

    .line 958
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    invoke-static {v3}, Lcom/sillytavern/mobile/MainActivity;->deleteRecursively(Ljava/io/File;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 960
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 961
    return-void
.end method

.method private deleteTreeQuiet(Ljava/io/File;[J[I)V
    .locals 6

    .line 891
    if-eqz p1, :cond_4

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_2

    .line 892
    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 893
    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 894
    array-length v2, v0

    move v3, v1

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, v0, v3

    invoke-direct {p0, v4, p2, p3}, Lcom/sillytavern/mobile/MainActivity;->deleteTreeQuiet(Ljava/io/File;[J[I)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 896
    :cond_1
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v2

    goto :goto_1

    :cond_2
    const-wide/16 v2, 0x0

    .line 897
    :goto_1
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 898
    aget-wide v4, p2, v1

    add-long/2addr v4, v2

    aput-wide v4, p2, v1

    .line 899
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result p1

    if-eqz p1, :cond_3

    aget p1, p3, v1

    add-int/lit8 p1, p1, 0x1

    aput p1, p3, v1

    .line 901
    :cond_3
    return-void

    .line 891
    :cond_4
    :goto_2
    return-void
.end method

.method private static dirSize(Ljava/io/File;)J
    .locals 4

    .line 1318
    const/4 v0, 0x1

    new-array v0, v0, [J

    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    aput-wide v2, v0, v1

    .line 1319
    invoke-static {p0, v0}, Lcom/sillytavern/mobile/MainActivity;->sumSize(Ljava/io/File;[J)V

    .line 1320
    aget-wide v1, v0, v1

    return-wide v1
.end method

.method private emitEvent(Ljava/lang/String;)V
    .locals 2

    .line 1389
    invoke-static {p1}, Lcom/sillytavern/mobile/MainActivity;->b64(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1390
    iget-object v0, p0, Lcom/sillytavern/mobile/MainActivity;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/sillytavern/mobile/MainActivity$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0, p1}, Lcom/sillytavern/mobile/MainActivity$$ExternalSyntheticLambda8;-><init>(Lcom/sillytavern/mobile/MainActivity;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1396
    return-void
.end method

.method private extensionsDir()Ljava/io/File;
    .locals 3

    .line 1290
    iget-object v0, p0, Lcom/sillytavern/mobile/MainActivity;->runtimeDir:Ljava/io/File;

    .line 1291
    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 1292
    :cond_0
    new-instance v1, Ljava/io/File;

    const-string v2, "public/scripts/extensions"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v1
.end method

.method private static extractJsonString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 905
    const-string v0, "\""

    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 906
    invoke-virtual {p0, p1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    .line 907
    if-gez v0, :cond_0

    return-object p2

    .line 908
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    add-int/2addr v0, p1

    const/16 p1, 0x3a

    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->indexOf(II)I

    move-result p1

    .line 909
    if-gez p1, :cond_1

    return-object p2

    .line 910
    :cond_1
    add-int/lit8 p1, p1, 0x1

    const/16 v0, 0x22

    invoke-virtual {p0, v0, p1}, Ljava/lang/String;->indexOf(II)I

    move-result p1

    .line 911
    if-gez p1, :cond_2

    return-object p2

    .line 912
    :cond_2
    add-int/lit8 p1, p1, 0x1

    invoke-virtual {p0, v0, p1}, Ljava/lang/String;->indexOf(II)I

    move-result v0

    .line 913
    if-gez v0, :cond_3

    return-object p2

    .line 914
    :cond_3
    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 915
    :catch_0
    move-exception p0

    .line 916
    return-object p2
.end method

.method private extractRuntime(Ljava/io/File;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/sillytavern/mobile/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v7

    new-instance v0, Ljava/io/File;

    const-string v2, "runtime_downloaded.zip"

    invoke-direct {v0, v7, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/sillytavern/mobile/RuntimeFetcher;->ensureRuntime(Ljava/io/File;)V

    .line 964
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p1}, Ljava/io/File;->mkdirs()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string v0, "\u65e0\u6cd5\u521b\u5efa\u6570\u636e\u76ee\u5f55"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 965
    :cond_1
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 966
    const/high16 v1, 0x10000

    new-array v1, v1, [B

    .line 967
    new-instance v2, Ljava/util/zip/ZipInputStream;

    new-instance v3, Ljava/io/BufferedInputStream;

    .line 968
    invoke-virtual {p0}, Lcom/sillytavern/mobile/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v4

    new-instance v5, Ljava/io/File;

    const-string v6, "runtime_downloaded.zip"

    invoke-direct {v5, v4, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v4, Ljava/io/FileInputStream;

    invoke-direct {v4, v5}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v3, v4}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v2, v3}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V

    .line 970
    :goto_1
    :try_start_0
    invoke-virtual {v2}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v3

    if-eqz v3, :cond_7

    .line 971
    new-instance v4, Ljava/io/File;

    invoke-virtual {v3}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v5

    const/16 v6, 0x5c

    const/16 v7, 0x2f

    invoke-virtual {v5, v6, v7}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, p1, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 972
    invoke-virtual {v4}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_6

    .line 973
    invoke-virtual {v3}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 974
    invoke-virtual {v4}, Ljava/io/File;->mkdirs()Z

    .line 975
    goto :goto_1

    .line 978
    :cond_2
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_3

    goto :goto_1

    .line 979
    :cond_3
    invoke-virtual {v4}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v3

    .line 980
    if-eqz v3, :cond_4

    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-nez v5, :cond_4

    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    .line 981
    :cond_4
    new-instance v3, Ljava/io/BufferedOutputStream;

    new-instance v5, Ljava/io/FileOutputStream;

    invoke-direct {v5, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v3, v5}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 983
    :goto_2
    :try_start_1
    invoke-virtual {v2, v1}, Ljava/util/zip/ZipInputStream;->read([B)I

    move-result v4

    const/4 v5, -0x1

    if-eq v4, v5, :cond_5

    const/4 v5, 0x0

    invoke-virtual {v3, v1, v5, v4}, Ljava/io/OutputStream;->write([BII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    .line 984
    :cond_5
    :try_start_2
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 985
    goto :goto_1

    .line 981
    :catchall_0
    move-exception p1

    :try_start_3
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw p1

    .line 972
    :cond_6
    new-instance p1, Ljava/io/IOException;

    const-string v0, "\u975e\u6cd5\u538b\u7f29\u5305\u8def\u5f84"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 986
    :cond_7
    invoke-virtual {v2}, Ljava/util/zip/ZipInputStream;->close()V

    .line 987
    return-void

    .line 967
    :catchall_2
    move-exception p1

    :try_start_5
    invoke-virtual {v2}, Ljava/util/zip/ZipInputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_4

    :catchall_3
    move-exception v0

    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_4
    throw p1
.end method

.method private getLanIp()Ljava/lang/String;
    .locals 8

    .line 512
    const-string v0, "wlan"

    const-string v1, ""

    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 514
    :try_start_0
    invoke-static {}, Ljava/net/NetworkInterface;->getNetworkInterfaces()Ljava/util/Enumeration;

    move-result-object v3

    .line 515
    :cond_0
    :goto_0
    if-eqz v3, :cond_8

    invoke-interface {v3}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v4

    if-eqz v4, :cond_8

    .line 516
    invoke-interface {v3}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/net/NetworkInterface;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 518
    :try_start_1
    invoke-virtual {v4}, Ljava/net/NetworkInterface;->isLoopback()Z

    move-result v5

    if-nez v5, :cond_0

    invoke-virtual {v4}, Ljava/net/NetworkInterface;->isUp()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-virtual {v4}, Ljava/net/NetworkInterface;->isVirtual()Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_0

    .line 519
    :cond_1
    invoke-virtual {v4}, Ljava/net/NetworkInterface;->getName()Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_2

    move-object v5, v1

    goto :goto_1

    :cond_2
    invoke-virtual {v4}, Ljava/net/NetworkInterface;->getName()Ljava/lang/String;

    move-result-object v5

    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v5, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    .line 521
    :goto_1
    invoke-virtual {v5, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_4

    const-string v6, "eth"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_4

    .line 522
    invoke-virtual {v5, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_4

    const-string v6, "eth0"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_3

    goto :goto_2

    :cond_3
    const/4 v5, 0x0

    goto :goto_3

    :cond_4
    :goto_2
    const/4 v5, 0x1

    .line 523
    :goto_3
    invoke-virtual {v4}, Ljava/net/NetworkInterface;->getInetAddresses()Ljava/util/Enumeration;

    move-result-object v4

    .line 524
    :goto_4
    invoke-interface {v4}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v6

    if-eqz v6, :cond_7

    .line 525
    invoke-interface {v4}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/net/InetAddress;

    .line 526
    instance-of v7, v6, Ljava/net/Inet4Address;

    if-eqz v7, :cond_6

    invoke-virtual {v6}, Ljava/net/InetAddress;->isLoopbackAddress()Z

    move-result v7

    if-nez v7, :cond_6

    .line 527
    invoke-virtual {v6}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v6

    .line 528
    invoke-static {v6}, Lcom/sillytavern/mobile/MainActivity;->isLanAddress(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_6

    .line 529
    if-eqz v5, :cond_5

    return-object v6

    .line 530
    :cond_5
    invoke-interface {v2, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 533
    :cond_6
    goto :goto_4

    .line 534
    :catch_0
    move-exception v4

    :cond_7
    nop

    .line 535
    goto/16 :goto_0

    .line 536
    :catch_1
    move-exception v0

    :cond_8
    nop

    .line 537
    invoke-interface {v2}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_5

    :cond_9
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/lang/String;

    :goto_5
    return-object v1
.end method

.method private handleImport(Landroid/net/Uri;)V
    .locals 2

    .line 1350
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/sillytavern/mobile/MainActivity$$ExternalSyntheticLambda12;

    invoke-direct {v1, p0, p1}, Lcom/sillytavern/mobile/MainActivity$$ExternalSyntheticLambda12;-><init>(Lcom/sillytavern/mobile/MainActivity;Landroid/net/Uri;)V

    const-string p1, "ST-Import"

    invoke-direct {v0, v1, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1384
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 1385
    return-void
.end method

.method private hasExternalStorageAccess()Z
    .locals 3

    .line 630
    const/4 v0, 0x0

    :try_start_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1e

    if-lt v1, v2, :cond_0

    .line 632
    invoke-static {}, Landroid/os/Environment;->isExternalStorageManager()Z

    move-result v0

    return v0

    .line 635
    :cond_0
    const-string v1, "android.permission.WRITE_EXTERNAL_STORAGE"

    invoke-virtual {p0, v1}, Lcom/sillytavern/mobile/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_1

    const/4 v0, 0x1

    :cond_1
    return v0

    .line 637
    :catchall_0
    move-exception v1

    .line 638
    return v0
.end method

.method private injectLanButton(Landroid/webkit/WebView;)V
    .locals 2

    .line 1139
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "patch/qrcode-lib.js"

    invoke-direct {p0, v1}, Lcom/sillytavern/mobile/MainActivity;->readAssetText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1140
    const-string v1, "patch/lan_button.js"

    invoke-direct {p0, v1}, Lcom/sillytavern/mobile/MainActivity;->readAssetText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1141
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 1142
    :cond_0
    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    .line 1143
    return-void
.end method

.method private injectPerfCss(Landroid/webkit/WebView;)V
    .locals 2

    .line 1158
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "(function(){if(document.getElementById(\'__st_perf_css\'))return;var s=document.createElement(\'style\');s.id=\'__st_perf_css\';s.textContent="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1163
    const-string v1, "#chat{transform:translateZ(0);-webkit-overflow-scrolling:touch;}*{ -webkit-tap-highlight-color:transparent;}#chat img{image-rendering:auto;}#preloader{opacity:0!important;visibility:hidden!important;pointer-events:none!important;}#loader.splash-screen{display:none!important;}.splash-logo,.splash-message{display:none!important;}"

    invoke-static {v1}, Lcom/sillytavern/mobile/MainActivity;->jsStringLiteral(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ";(document.head||document.documentElement).appendChild(s);})();"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1166
    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    .line 1167
    return-void
.end method

.method private static isLanAddress(Ljava/lang/String;)Z
    .locals 5

    .line 541
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 542
    :cond_0
    const-string v1, "192.168."

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_5

    const-string v1, "10."

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    .line 543
    :cond_1
    const-string v1, "172."

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 545
    :try_start_0
    const-string v1, "\\."

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 546
    array-length v3, v1

    const/4 v4, 0x4

    if-ne v3, v4, :cond_3

    .line 547
    aget-object v1, v1, v2

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 548
    const/16 v1, 0x10

    if-lt p0, v1, :cond_2

    const/16 v1, 0x1f

    if-gt p0, v1, :cond_2

    move v0, v2

    :cond_2
    return v0

    .line 550
    :catch_0
    move-exception v0

    :cond_3
    nop

    .line 553
    :cond_4
    const-string v0, "169.254."

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 542
    :cond_5
    :goto_0
    return v2
.end method

.method private isLanEnabled()Z
    .locals 4

    .line 559
    const/4 v0, 0x0

    :try_start_0
    # [LAN通知修复] 统一读 runtimeBase 根目录的 lan-access.json，
    # 与首页 dialog 写入路径、LanBridge/whitelist.js 读取路径一致。
    # 原读 runtimeDir 子目录导致通知判定永远读不到首页写入的配置。
    invoke-direct {p0}, Lcom/sillytavern/mobile/MainActivity;->runtimeBase()Ljava/io/File;

    move-result-object v1

    .line 560
    :goto_0
    new-instance v2, Ljava/io/File;

    const-string v3, "lan-access.json"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 561
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_1

    return v0

    .line 562
    :cond_1
    invoke-static {v2}, Lcom/sillytavern/mobile/MainActivity;->readAllText(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    .line 563
    const-string v2, "\"enabled\":true"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2

    const-string v2, "\"enabled\": true"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v1, :cond_3

    :cond_2
    const/4 v0, 0x1

    :cond_3
    return v0

    .line 564
    :catch_0
    move-exception v1

    .line 565
    return v0
.end method

.method private static jsEscape(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 1312
    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    .line 1313
    :cond_0
    const-string v0, "\\"

    const-string v1, "\\\\"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\""

    const-string v1, "\\\""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 1314
    const-string v0, "\n"

    const-string v1, "\\n"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\r"

    const-string v1, "\\r"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 1313
    return-object p0
.end method

.method private static jsStringLiteral(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 1171
    if-nez p0, :cond_0

    const-string p0, "\'\'"

    return-object p0

    .line 1172
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\\"

    const-string v3, "\\\\"

    invoke-virtual {p0, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v2, "\\\'"

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 1173
    const-string v2, "\n"

    const-string v3, "\\n"

    invoke-virtual {p0, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v2, "\r"

    const-string v3, "\\r"

    invoke-virtual {p0, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1172
    return-object p0
.end method

.method static synthetic lambda$migrateOldRuntimes$3(Ljava/io/File;Ljava/lang/String;)Z
    .locals 0

    .line 271
    const-string p0, "runtime-"

    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p0

    const/16 p1, 0x8

    if-le p0, p1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static synthetic lambda$migrateOldRuntimes$4(Ljava/io/File;Ljava/lang/String;)Z
    .locals 0

    .line 276
    const-string p0, "runtime-"

    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p0

    const/16 p1, 0x8

    if-le p0, p1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static synthetic lambda$migrateOldRuntimes$5(Ljava/io/File;Ljava/io/File;)I
    .locals 0

    .line 282
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sillytavern/mobile/MainActivity;->parseNum(Ljava/lang/String;)I

    move-result p0

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/sillytavern/mobile/MainActivity;->parseNum(Ljava/lang/String;)I

    move-result p1

    sub-int/2addr p0, p1

    return p0
.end method

.method private static mergeUserData(Ljava/io/File;Ljava/io/File;)V
    .locals 6

    .line 923
    const-string v0, "public/uploads"

    const-string v1, "settings.json"

    const-string v2, "config.yaml"

    const-string v3, "data"

    const-string v4, "plugins"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 924
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x5

    if-ge v2, v3, :cond_3

    aget-object v3, v0, v2

    .line 925
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 926
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v5

    if-nez v5, :cond_0

    goto :goto_1

    .line 927
    :cond_0
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, p1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 928
    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-static {v4, v5, v1}, Lcom/sillytavern/mobile/MainActivity;->copyRecursive(Ljava/io/File;Ljava/io/File;Z)V

    goto :goto_1

    .line 929
    :cond_1
    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_2

    invoke-static {v4, v5}, Lcom/sillytavern/mobile/MainActivity;->copyFile(Ljava/io/File;Ljava/io/File;)V

    .line 924
    :cond_2
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 931
    :cond_3
    return-void
.end method

.method private migrateOldRuntimes(Ljava/io/File;)V
    .locals 7

    .line 269
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 270
    invoke-virtual {p0}, Lcom/sillytavern/mobile/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v1

    new-instance v2, Lcom/sillytavern/mobile/MainActivity$$ExternalSyntheticLambda9;

    invoke-direct {v2}, Lcom/sillytavern/mobile/MainActivity$$ExternalSyntheticLambda9;-><init>()V

    invoke-virtual {v1, v2}, Ljava/io/File;->listFiles(Ljava/io/FilenameFilter;)[Ljava/io/File;

    move-result-object v1

    .line 272
    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 273
    array-length v3, v1

    move v4, v2

    :goto_0
    if-ge v4, v3, :cond_1

    aget-object v5, v1, v4

    invoke-virtual {v5}, Ljava/io/File;->isDirectory()Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 275
    :cond_1
    invoke-direct {p0}, Lcom/sillytavern/mobile/MainActivity;->runtimeBase()Ljava/io/File;

    move-result-object v1

    new-instance v3, Lcom/sillytavern/mobile/MainActivity$$ExternalSyntheticLambda10;

    invoke-direct {v3}, Lcom/sillytavern/mobile/MainActivity$$ExternalSyntheticLambda10;-><init>()V

    invoke-virtual {v1, v3}, Ljava/io/File;->listFiles(Ljava/io/FilenameFilter;)[Ljava/io/File;

    move-result-object v1

    .line 277
    if-eqz v1, :cond_3

    .line 278
    array-length v3, v1

    :goto_1
    if-ge v2, v3, :cond_3

    aget-object v4, v1, v2

    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 280
    :cond_3
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_4

    return-void

    .line 282
    :cond_4
    new-instance v1, Lcom/sillytavern/mobile/MainActivity$$ExternalSyntheticLambda11;

    invoke-direct {v1}, Lcom/sillytavern/mobile/MainActivity$$ExternalSyntheticLambda11;-><init>()V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 283
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    .line 284
    new-instance v2, Ljava/io/File;

    const-string v3, ".ready"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v2

    if-nez v2, :cond_5

    goto :goto_2

    .line 285
    :cond_5
    const-string v2, "\u6b63\u5728\u8fc1\u79fb\u65e7\u7248\u6570\u636e\u5230 SillyTavern\uff0c\u8bf7\u7a0d\u5019\u2026"

    invoke-direct {p0, v2}, Lcom/sillytavern/mobile/MainActivity;->setStatus(Ljava/lang/String;)V

    .line 287
    :try_start_0
    invoke-static {v1, p1}, Lcom/sillytavern/mobile/MainActivity;->mergeUserData(Ljava/io/File;Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 288
    :goto_3
    goto :goto_4

    :catch_0
    move-exception v2

    goto :goto_3

    .line 289
    :goto_4
    new-instance v2, Ljava/io/File;

    const-string v3, "sillybar-prefs.json"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 290
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_6

    new-instance v4, Ljava/io/File;

    invoke-direct {p0}, Lcom/sillytavern/mobile/MainActivity;->runtimeBase()Ljava/io/File;

    move-result-object v5

    invoke-direct {v4, v5, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v2, v4}, Lcom/sillytavern/mobile/MainActivity;->copyFile(Ljava/io/File;Ljava/io/File;)V

    .line 291
    :cond_6
    invoke-static {v1}, Lcom/sillytavern/mobile/MainActivity;->deleteRecursively(Ljava/io/File;)V

    .line 292
    goto :goto_2

    .line 293
    :cond_7
    return-void
.end method

.method private static moveFile(Ljava/io/File;Ljava/io/File;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 368
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    .line 369
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p1}, Ljava/io/File;->mkdirs()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/io/IOException;

    const-string p1, "\u65e0\u6cd5\u521b\u5efa\u76ee\u6807\u76ee\u5f55"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 370
    :cond_1
    :goto_0
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 371
    if-eqz v0, :cond_2

    .line 372
    array-length v2, v0

    :goto_1
    if-ge v1, v2, :cond_2

    aget-object v3, v0, v1

    new-instance v4, Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, p1, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v3, v4}, Lcom/sillytavern/mobile/MainActivity;->moveFile(Ljava/io/File;Ljava/io/File;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 374
    :cond_2
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 375
    goto :goto_3

    .line 376
    :cond_3
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 377
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 379
    const/high16 p1, 0x10000

    :try_start_0
    new-array p1, p1, [B

    .line 381
    :goto_2
    invoke-virtual {v0, p1}, Ljava/io/FileInputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_4

    invoke-virtual {v2, p1, v1, v3}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    .line 383
    :cond_4
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    .line 384
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 385
    nop

    .line 386
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 388
    :goto_3
    return-void

    .line 383
    :catchall_0
    move-exception p0

    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    .line 384
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 385
    throw p0
.end method

.method private static parseNum(Ljava/lang/String;)I
    .locals 1

    .line 296
    const-string v0, "runtime-"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 297
    :cond_0
    :try_start_0
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    move-exception p0

    const/4 p0, 0x0

    return p0
.end method

.method private patchAssetIfNeeded(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 488
    :try_start_0
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 489
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 490
    invoke-static {v0}, Lcom/sillytavern/mobile/MainActivity;->readAllText(Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    .line 491
    invoke-virtual {p1, p4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    .line 495
    :cond_0
    invoke-virtual {p0}, Lcom/sillytavern/mobile/MainActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    invoke-virtual {p1, p3}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 496
    :try_start_1
    new-instance p2, Ljava/io/BufferedReader;

    new-instance p3, Ljava/io/InputStreamReader;

    const-string p4, "UTF-8"

    invoke-direct {p3, p1, p4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {p2, p3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 497
    :try_start_2
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    .line 499
    :goto_0
    invoke-virtual {p2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p4

    if-eqz p4, :cond_1

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    const/16 v1, 0xa

    invoke-virtual {p4, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 500
    :cond_1
    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 501
    :try_start_3
    invoke-virtual {p2}, Ljava/io/BufferedReader;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eqz p1, :cond_2

    :try_start_4
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 502
    :cond_2
    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p1

    .line 503
    if-eqz p1, :cond_3

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result p2

    if-nez p2, :cond_3

    invoke-virtual {p1}, Ljava/io/File;->mkdirs()Z

    .line 504
    :cond_3
    invoke-static {v0, p3}, Lcom/sillytavern/mobile/MainActivity;->writeAllText(Ljava/io/File;Ljava/lang/String;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 507
    goto :goto_3

    .line 495
    :catchall_0
    move-exception p3

    :try_start_5
    invoke-virtual {p2}, Ljava/io/BufferedReader;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p2

    :try_start_6
    invoke-virtual {p3, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p3
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception p2

    if-eqz p1, :cond_4

    :try_start_7
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception p1

    :try_start_8
    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4
    :goto_2
    throw p2
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_0

    .line 505
    :catch_0
    move-exception p1

    .line 508
    :goto_3
    return-void
.end method

.method private prefsFile()Ljava/io/File;
    .locals 3

    .line 1286
    new-instance v0, Ljava/io/File;

    invoke-direct {p0}, Lcom/sillytavern/mobile/MainActivity;->runtimeBase()Ljava/io/File;

    move-result-object v1

    const-string v2, "sillybar-prefs.json"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private static readAllText(Ljava/io/File;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 459
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 460
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const-string p0, "UTF-8"

    invoke-direct {v2, v3, p0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 462
    :goto_0
    :try_start_0
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 v2, 0xa

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 463
    :cond_0
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    .line 464
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 460
    :catchall_0
    move-exception p0

    :try_start_1
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p0
.end method

.method private readAssetText(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 1124
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1125
    :try_start_0
    invoke-virtual {p0}, Lcom/sillytavern/mobile/MainActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1126
    :try_start_1
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    const-string v3, "UTF-8"

    invoke-direct {v2, p1, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 1128
    :goto_0
    :try_start_2
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0xa

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 1129
    :cond_0
    :try_start_3
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eqz p1, :cond_2

    :try_start_4
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    goto :goto_3

    .line 1125
    :catchall_0
    move-exception v2

    :try_start_5
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v1

    :try_start_6
    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception v1

    if-eqz p1, :cond_1

    :try_start_7
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception p1

    :try_start_8
    invoke-virtual {v1, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_2
    throw v1
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_0

    .line 1129
    :catch_0
    move-exception p1

    .line 1130
    :cond_2
    :goto_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private static readFileB64(Ljava/io/File;)Ljava/lang/String;
    .locals 4

    .line 1301
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1302
    :try_start_0
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const-string p0, "UTF-8"

    invoke-direct {v2, v3, p0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1304
    :goto_0
    :try_start_1
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 v2, 0xa

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 1305
    :cond_0
    :try_start_2
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 1307
    nop

    .line 1308
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sillytavern/mobile/MainActivity;->b64(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1302
    :catchall_0
    move-exception p0

    :try_start_3
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 1305
    :catch_0
    move-exception p0

    .line 1306
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "(\u8bfb\u53d6\u5931\u8d25: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sillytavern/mobile/MainActivity;->b64(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private readNodeLog()Ljava/lang/String;
    .locals 8

    .line 1103
    iget-object v0, p0, Lcom/sillytavern/mobile/MainActivity;->nodeLogPath:Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, "\uff08\u65e5\u5fd7\u8def\u5f84\u672a\u521d\u59cb\u5316\uff09"

    return-object v0

    .line 1104
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1105
    :try_start_0
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/FileReader;

    iget-object v3, p0, Lcom/sillytavern/mobile/MainActivity;->nodeLogPath:Ljava/lang/String;

    invoke-direct {v2, v3}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1107
    nop

    .line 1108
    :try_start_1
    new-instance v2, Ljava/util/LinkedList;

    invoke-direct {v2}, Ljava/util/LinkedList;-><init>()V

    const/4 v3, 0x0

    move v4, v3

    .line 1109
    :goto_0
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v5

    const/16 v6, 0x190

    if-eqz v5, :cond_2

    .line 1110
    invoke-virtual {v2, v5}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 1111
    invoke-virtual {v2}, Ljava/util/LinkedList;->size()I

    move-result v5

    if-le v5, v6, :cond_1

    invoke-virtual {v2}, Ljava/util/LinkedList;->removeFirst()Ljava/lang/Object;

    .line 1112
    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 1114
    :cond_2
    invoke-virtual {v2}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const/16 v7, 0xa

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 1115
    :cond_3
    if-le v4, v6, :cond_4

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\uff08\u4ec5\u663e\u793a\u6700\u540e 400 \u884c\uff0c\u5171 "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " \u884c\uff09\n"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v3, v2}, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1116
    :cond_4
    :try_start_2
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 1118
    goto :goto_3

    .line 1105
    :catchall_0
    move-exception v2

    :try_start_3
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v1

    :try_start_4
    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw v2
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 1116
    :catch_0
    move-exception v1

    .line 1117
    const-string v2, "\uff08\u8bfb\u53d6\u65e5\u5fd7\u5931\u8d25\uff1a"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\uff09"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1119
    :goto_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private removeObsoleteExtensions(Ljava/io/File;)V
    .locals 8

    return-void

    .line 306
    new-instance v0, Ljava/io/File;

    const-string v1, ".obsolete-extensions-cleaned"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 307
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 308
    :cond_0
    new-instance v1, Ljava/io/File;

    const-string v2, "public/scripts/extensions"

    invoke-direct {v1, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 309
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 310
    const-string v6, "vectors"

    const-string v7, "translate"

    const-string v2, "stable-diffusion"

    const-string v3, "caption"

    const-string v4, "expressions"

    const-string v5, "tts"

    filled-new-array/range {v2 .. v7}, [Ljava/lang/String;

    move-result-object p1

    .line 312
    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x6

    if-ge v2, v3, :cond_2

    aget-object v3, p1, v2

    .line 313
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 314
    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-static {v4}, Lcom/sillytavern/mobile/MainActivity;->deleteRecursively(Ljava/io/File;)V

    .line 312
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 318
    :cond_2
    :try_start_0
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 319
    const-string v0, "1"

    const-string v1, "UTF-8"

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/FileOutputStream;->write([B)V

    .line 320
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 321
    :catch_0
    move-exception p1

    :goto_1
    nop

    .line 322
    return-void
.end method

.method private requestExternalStorageAccess()V
    .locals 3

    .line 645
    :try_start_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_0

    .line 646
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.MANAGE_APP_ALL_FILES_ACCESS_PERMISSION"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 647
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "package:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/sillytavern/mobile/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 649
    :try_start_1
    invoke-virtual {p0, v0}, Lcom/sillytavern/mobile/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 655
    goto :goto_0

    .line 650
    :catchall_0
    move-exception v0

    .line 652
    :try_start_2
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.MANAGE_ALL_FILES_ACCESS_PERMISSION"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 653
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 654
    invoke-virtual {p0, v0}, Lcom/sillytavern/mobile/MainActivity;->startActivity(Landroid/content/Intent;)V

    .line 656
    :goto_0
    goto :goto_1

    .line 657
    :cond_0
    const-string v0, "android.permission.READ_EXTERNAL_STORAGE"

    const-string v1, "android.permission.WRITE_EXTERNAL_STORAGE"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x7d2

    invoke-virtual {p0, v0, v1}, Lcom/sillytavern/mobile/MainActivity;->requestPermissions([Ljava/lang/String;I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_1

    .line 662
    :catchall_1
    move-exception v0

    :goto_1
    nop

    .line 663
    return-void
.end method

.method private runtimeBase()Ljava/io/File;
    .locals 1

    .line 1274
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/sillytavern/mobile/MainActivity;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 1275
    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/sillytavern/mobile/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method private setStatus(Ljava/lang/String;)V
    .locals 2

    .line 1030
    iget-object v0, p0, Lcom/sillytavern/mobile/MainActivity;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/sillytavern/mobile/MainActivity$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1}, Lcom/sillytavern/mobile/MainActivity$$ExternalSyntheticLambda3;-><init>(Lcom/sillytavern/mobile/MainActivity;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1031
    return-void
.end method

.method private setStatusStatic(Ljava/lang/String;)V
    .locals 1

    .line 1034
    iget-object v0, p0, Lcom/sillytavern/mobile/MainActivity;->status:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sillytavern/mobile/MainActivity;->status:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1035
    :cond_0
    return-void
.end method

.method private showBrowser()V
    .locals 7

    # [闪屏修复] 原此处调用 window.setBackgroundDrawable(null)：窗口已可见时修改背景
    # 会触发窗口 relayout / Surface 重建，表现为首页被黑屏遮挡约 0.4 秒
    # （预热流程中 showBrowser 恰在服务就绪时执行，与录屏 3.3s 处黑屏时间点吻合）。
    # 主题本身即全透明（windowBackground=transparent），该调用纯冗余，删除。

    .line 1177
    new-instance v0, Landroid/webkit/WebView;

    invoke-direct {v0, p0}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/sillytavern/mobile/MainActivity;->webView:Landroid/webkit/WebView;

    # [消除进入酒馆白屏] WebView 背景设为透明，与主窗口 TransparentTheme 一致：
    # attach 首帧不闪白、不闪黑，前端 loader 就绪后立即显示（无需制作图片）
    const v3, 0x0

    invoke-virtual {v0, v3}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    .line 1178
    iget-object v0, p0, Lcom/sillytavern/mobile/MainActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    .line 1179
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 1180
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 1181
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setDatabaseEnabled(Z)V

    .line 1182
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setAllowFileAccess(Z)V

    .line 1183
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setMediaPlaybackRequiresUserGesture(Z)V

    .line 1184
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setLoadWithOverviewMode(Z)V

    .line 1185
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setUseWideViewPort(Z)V

    .line 1186
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setBuiltInZoomControls(Z)V

    .line 1187
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setDisplayZoomControls(Z)V

    .line 1190
    sget-object v3, Landroid/webkit/WebSettings$RenderPriority;->HIGH:Landroid/webkit/WebSettings$RenderPriority;

    invoke-virtual {v0, v3}, Landroid/webkit/WebSettings;->setRenderPriority(Landroid/webkit/WebSettings$RenderPriority;)V

    .line 1192
    const/4 v3, -0x1

    invoke-virtual {v0, v3}, Landroid/webkit/WebSettings;->setCacheMode(I)V

    .line 1194
    iget-object v0, p0, Lcom/sillytavern/mobile/MainActivity;->webView:Landroid/webkit/WebView;

    const/4 v3, 0x2

    invoke-virtual {v0, v3}, Landroid/webkit/WebView;->setOverScrollMode(I)V

    .line 1195
    nop

    .line 1197
    :try_start_0
    invoke-direct {p0}, Lcom/sillytavern/mobile/MainActivity;->prefsFile()Ljava/io/File;

    move-result-object v0

    .line 1198
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 1199
    new-instance v4, Ljava/io/BufferedReader;

    new-instance v5, Ljava/io/InputStreamReader;

    new-instance v6, Ljava/io/FileInputStream;

    invoke-direct {v6, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const-string v0, "UTF-8"

    invoke-direct {v5, v6, v0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v4, v5}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 1201
    const-string v0, ""

    .line 1202
    :goto_0
    invoke-virtual {v4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_0

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 1203
    :cond_0
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V

    .line 1204
    const-string v4, "\"debugEnabled\":true"

    invoke-virtual {v0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 1198
    :cond_1
    move v0, v2

    .line 1206
    :goto_1
    goto :goto_2

    :catch_0
    move-exception v0

    move v0, v2

    .line 1207
    :goto_2
    if-nez v0, :cond_3

    .line 1208
    invoke-virtual {p0}, Lcom/sillytavern/mobile/MainActivity;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/2addr v0, v3

    if-eqz v0, :cond_2

    goto :goto_3

    :cond_2
    move v1, v2

    goto :goto_4

    :cond_3
    :goto_3
    nop

    .line 1207
    :goto_4
    invoke-static {v1}, Landroid/webkit/WebView;->setWebContentsDebuggingEnabled(Z)V

    .line 1210
    iget-object v0, p0, Lcom/sillytavern/mobile/MainActivity;->webView:Landroid/webkit/WebView;

    new-instance v1, Lcom/sillytavern/mobile/MainActivity$1;

    invoke-direct {v1, p0}, Lcom/sillytavern/mobile/MainActivity$1;-><init>(Lcom/sillytavern/mobile/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 1228
    iget-object v0, p0, Lcom/sillytavern/mobile/MainActivity;->webView:Landroid/webkit/WebView;

    new-instance v1, Lcom/sillytavern/mobile/MainActivity$LanBridge;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/sillytavern/mobile/MainActivity$LanBridge;-><init>(Lcom/sillytavern/mobile/MainActivity;Lcom/sillytavern/mobile/MainActivity$1;)V

    const-string v2, "STLan"

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/sillytavern/mobile/MainActivity;->webView:Landroid/webkit/WebView;

    invoke-direct {p0}, Lcom/sillytavern/mobile/MainActivity;->runtimeBase()Ljava/io/File;

    move-result-object v3

    new-instance v4, Lcom/sillytavern/mobile/BackupBridge;

    invoke-direct {v4, v3}, Lcom/sillytavern/mobile/BackupBridge;-><init>(Ljava/io/File;)V

    const-string v5, "STBackup"

    invoke-virtual {v0, v4, v5}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1230
    iget-object v0, p0, Lcom/sillytavern/mobile/MainActivity;->webView:Landroid/webkit/WebView;

    new-instance v1, Lcom/sillytavern/mobile/MainActivity$2;

    invoke-direct {v1, p0}, Lcom/sillytavern/mobile/MainActivity$2;-><init>(Lcom/sillytavern/mobile/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 1260
    iget-object v0, p0, Lcom/sillytavern/mobile/MainActivity;->webView:Landroid/webkit/WebView;

    iget-object v1, p0, Lcom/sillytavern/mobile/MainActivity;->appUrl:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/sillytavern/mobile/MainActivity;->runtimeBase()Ljava/io/File;

    move-result-object v4

    iget-object v5, p0, Lcom/sillytavern/mobile/MainActivity;->appUrl:Ljava/lang/String;

    invoke-static {p0, v4, v5}, Lcom/sillytavern/mobile/ExternalBrowser;->maybeLaunch(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)V

    .line 1262
    iget-object v0, p0, Lcom/sillytavern/mobile/MainActivity;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/sillytavern/mobile/MainActivity$$ExternalSyntheticLambda14;

    invoke-direct {v1, p0}, Lcom/sillytavern/mobile/MainActivity$$ExternalSyntheticLambda14;-><init>(Lcom/sillytavern/mobile/MainActivity;)V

    const-wide/16 v2, 0x190

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1268
    return-void
.end method

.method private showError(Ljava/lang/String;)V
    .locals 9

    .line 1042
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1043
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1044
    const/16 v2, 0x12

    const/16 v3, 0x18

    invoke-static {v2, v2, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 1045
    const/16 v2, 0x1c

    const/16 v3, 0x30

    invoke-virtual {v0, v2, v3, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1047
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1048
    const-string v3, "\u9152\u9986\u542f\u52a8\u5931\u8d25"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1049
    const/16 v3, 0xff

    const/16 v4, 0x98

    const/4 v5, 0x0

    invoke-static {v3, v4, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1050
    const/high16 v3, 0x41a00000    # 20.0f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1051
    const/16 v3, 0xc

    invoke-virtual {v2, v5, v5, v5, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1052
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1054
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1055
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1056
    const/4 v3, -0x1

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1057
    const/high16 v4, 0x41600000    # 14.0f

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1058
    const/16 v4, 0x10

    invoke-virtual {v2, v5, v5, v5, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1059
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1061
    invoke-direct {p0}, Lcom/sillytavern/mobile/MainActivity;->readNodeLog()Ljava/lang/String;

    move-result-object v2

    .line 1062
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1063
    if-eqz v2, :cond_1

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_0

    goto :goto_0

    :cond_0
    move-object v7, v2

    goto :goto_1

    :cond_1
    :goto_0
    const-string v7, "\uff08\u542f\u52a8\u65e5\u5fd7\u4e3a\u7a7a\uff09"

    :goto_1
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1064
    const/16 v7, 0xd2

    const/16 v8, 0xc8

    invoke-static {v8, v8, v7}, Landroid/graphics/Color;->rgb(III)I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1065
    const/high16 v7, 0x41300000    # 11.0f

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1066
    invoke-virtual {v6, v1}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 1067
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 1068
    invoke-virtual {v1, v6}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 1069
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v6, v3, v5, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1071
    invoke-virtual {v1, v6}, Landroid/widget/ScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1072
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1074
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1075
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1076
    invoke-virtual {v1, v5, v4, v5, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1077
    new-instance v3, Landroid/widget/Button;

    invoke-direct {v3, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 1078
    const-string v4, "\u590d\u5236\u65e5\u5fd7"

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 1079
    new-instance v4, Lcom/sillytavern/mobile/MainActivity$$ExternalSyntheticLambda4;

    invoke-direct {v4, p0, p1, v2}, Lcom/sillytavern/mobile/MainActivity$$ExternalSyntheticLambda4;-><init>(Lcom/sillytavern/mobile/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1087
    new-instance p1, Landroid/widget/Button;

    invoke-direct {p1, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 1088
    const-string v2, "\u91cd\u8bd5"

    invoke-virtual {p1, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 1089
    new-instance v2, Lcom/sillytavern/mobile/MainActivity$$ExternalSyntheticLambda5;

    invoke-direct {v2, p0}, Lcom/sillytavern/mobile/MainActivity$$ExternalSyntheticLambda5;-><init>(Lcom/sillytavern/mobile/MainActivity;)V

    invoke-virtual {p1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1090
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v2, v5, v4, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1092
    invoke-virtual {v3, v2}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1093
    invoke-virtual {p1, v2}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1094
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1095
    invoke-virtual {v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1096
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1098
    invoke-virtual {p0, v0}, Lcom/sillytavern/mobile/MainActivity;->setContentView(Landroid/view/View;)V

    .line 1099
    return-void
.end method

.method private showLoading(Ljava/lang/String;)V
    .locals 5

    .line 990
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 991
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 992
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 993
    const/16 v2, 0x20

    invoke-virtual {v0, v2, v2, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 994
    invoke-static {v1, v1, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 997
    invoke-virtual {p0}, Lcom/sillytavern/mobile/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    .line 998
    new-instance v2, Landroid/widget/ImageView;

    invoke-direct {v2, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 1000
    :try_start_0
    invoke-virtual {p0}, Lcom/sillytavern/mobile/MainActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v3

    const-string v4, "st_logo.png"

    invoke-virtual {v3, v4}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v3

    invoke-static {v3}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 1001
    if-eqz v3, :cond_0

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 1002
    :catch_0
    move-exception v3

    :cond_0
    :goto_0
    nop

    .line 1003
    const/high16 v3, 0x432a0000    # 170.0f

    mul-float/2addr v3, v1

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 1004
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1005
    const/high16 v3, 0x42600000    # 56.0f

    mul-float/2addr v3, v1

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    iput v3, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 1006
    invoke-virtual {v2, v4}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1007
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {v2}, Lcom/sillytavern/mobile/SplashAnim;->animate(Landroid/widget/ImageView;)V

    .line 1009
    new-instance v2, Landroid/widget/ImageView;

    invoke-direct {v2, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 1011
    :try_start_1
    invoke-virtual {p0}, Lcom/sillytavern/mobile/MainActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v3

    const-string v4, "st_gear.png"

    invoke-virtual {v3, v4}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v3

    invoke-static {v3}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 1012
    if-eqz v3, :cond_1

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    .line 1013
    :catch_1
    move-exception v3

    :cond_1
    :goto_1
    nop

    .line 1014
    const/high16 v3, 0x42380000    # 46.0f

    mul-float/2addr v3, v1

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 1015
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1016
    const/high16 v3, 0x41f00000    # 30.0f

    mul-float/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    iput v1, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 1017
    invoke-virtual {v2, v4}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1019
    nop

    .line 1021
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/sillytavern/mobile/MainActivity;->status:Landroid/widget/TextView;

    .line 1022
    iget-object v1, p0, Lcom/sillytavern/mobile/MainActivity;->status:Landroid/widget/TextView;

    const/16 v2, 0xc8

    invoke-static {v2, v2, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1023
    iget-object v1, p0, Lcom/sillytavern/mobile/MainActivity;->status:Landroid/widget/TextView;

    const/high16 v2, 0x41800000    # 16.0f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1024
    iget-object v1, p0, Lcom/sillytavern/mobile/MainActivity;->status:Landroid/widget/TextView;

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1025
    iget-object p1, p0, Lcom/sillytavern/mobile/MainActivity;->status:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v1, p0, Lcom/sillytavern/mobile/MainActivity;->handler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/sillytavern/mobile/MainActivity;->status:Landroid/widget/TextView;

    invoke-static {v1, v2}, Lcom/sillytavern/mobile/SplashProgress;->attach(Landroid/os/Handler;Landroid/widget/TextView;)V

    .line 1026
    invoke-virtual {p0, v0}, Lcom/sillytavern/mobile/MainActivity;->setContentView(Landroid/view/View;)V

    .line 1027
    return-void
.end method

.method private slimMapFiles(Ljava/io/File;[J[I)V
    .locals 8

    .line 878
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    .line 879
    if-nez p1, :cond_0

    return-void

    .line 880
    :cond_0
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_3

    aget-object v3, p1, v2

    .line 881
    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-direct {p0, v3, p2, p3}, Lcom/sillytavern/mobile/MainActivity;->slimMapFiles(Ljava/io/File;[J[I)V

    goto :goto_1

    .line 882
    :cond_1
    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    const-string v5, ".map"

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 883
    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v4

    .line 884
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    move-result v3

    if-eqz v3, :cond_2

    aget-wide v6, p2, v1

    add-long/2addr v6, v4

    aput-wide v6, p2, v1

    aget v3, p3, v1

    add-int/lit8 v3, v3, 0x1

    aput v3, p3, v1

    .line 880
    :cond_2
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 887
    :cond_3
    return-void
.end method

.method private slimWalk(Ljava/io/File;[J[II)V
    .locals 7

    .line 837
    if-eqz p1, :cond_a

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_a

    const/16 v0, 0xe

    if-le p4, v0, :cond_0

    goto/16 :goto_6

    .line 838
    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    .line 839
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p4

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p4, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p4

    .line 840
    const-string v0, "readme"

    invoke-virtual {p4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x1

    if-nez v0, :cond_2

    const-string v0, "readme."

    invoke-virtual {p4, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 841
    const-string v0, "changelog"

    invoke-virtual {p4, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "history"

    invoke-virtual {p4, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 842
    const-string v0, "contributing"

    invoke-virtual {p4, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "authors"

    invoke-virtual {p4, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 843
    const-string v0, ".md"

    invoke-virtual {p4, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, ".markdown"

    invoke-virtual {p4, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, ".mkd"

    invoke-virtual {p4, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 844
    const-string v0, ".map"

    invoke-virtual {p4, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 845
    const-string v0, ".d.ts"

    invoke-virtual {p4, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, ".d.mts"

    invoke-virtual {p4, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, ".d.cts"

    invoke-virtual {p4, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 846
    const-string v0, ".travis.yml"

    invoke-virtual {p4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, ".eslintrc"

    invoke-virtual {p4, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 847
    const-string v0, ".prettierrc"

    invoke-virtual {p4, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, ".editorconfig"

    invoke-virtual {p4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_1

    goto :goto_0

    :cond_1
    move p4, v1

    goto :goto_1

    :cond_2
    :goto_0
    move p4, v2

    .line 848
    :goto_1
    if-eqz p4, :cond_3

    .line 849
    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v3

    .line 850
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    move-result p1

    if-eqz p1, :cond_3

    aget-wide v5, p2, v1

    add-long/2addr v5, v3

    aput-wide v5, p2, v1

    aget p1, p3, v1

    add-int/2addr p1, v2

    aput p1, p3, v1

    .line 852
    :cond_3
    return-void

    .line 854
    :cond_4
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    .line 855
    if-nez p1, :cond_5

    return-void

    .line 856
    :cond_5
    array-length v0, p1

    :goto_2
    if-ge v1, v0, :cond_9

    aget-object v2, p1, v1

    .line 857
    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_8

    .line 858
    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    .line 859
    const-string v4, "docs"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_7

    const-string v4, "doc"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_7

    const-string v4, "man"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_7

    .line 860
    const-string v4, "html"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_7

    const-string v4, "coverage"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_7

    .line 861
    const-string v4, ".github"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_7

    const-string v4, ".circleci"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_7

    .line 862
    const-string v4, ".vscode"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_7

    const-string v4, ".idea"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_7

    .line 863
    const-string v4, "examples"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_7

    const-string v4, "example"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_7

    .line 864
    const-string v4, "benchmark"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_7

    const-string v4, "__tests__"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_7

    .line 865
    const-string v4, "@types"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    goto :goto_3

    .line 868
    :cond_6
    add-int/lit8 v3, p4, 0x1

    invoke-direct {p0, v2, p2, p3, v3}, Lcom/sillytavern/mobile/MainActivity;->slimWalk(Ljava/io/File;[J[II)V

    goto :goto_4

    .line 866
    :cond_7
    :goto_3
    invoke-direct {p0, v2, p2, p3}, Lcom/sillytavern/mobile/MainActivity;->deleteTreeQuiet(Ljava/io/File;[J[I)V

    .line 870
    :goto_4
    goto :goto_5

    .line 871
    :cond_8
    add-int/lit8 v3, p4, 0x1

    invoke-direct {p0, v2, p2, p3, v3}, Lcom/sillytavern/mobile/MainActivity;->slimWalk(Ljava/io/File;[J[II)V

    .line 856
    :goto_5
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_2

    .line 874
    :cond_9
    return-void

    .line 837
    :cond_a
    :goto_6
    return-void
.end method

.method private startKeepAliveServiceInternal()V
    .locals 4

    .line 607
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/sillytavern/mobile/KeepAliveService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    # [LAN地址] 把当前局域网访问地址随 Intent 传给通知服务显示
    invoke-static {p0}, Lcom/sillytavern/mobile/LanAddr;->buildUrl(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    const-string v2, "lan_url"

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 608
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-lt v1, v2, :cond_0

    .line 609
    invoke-virtual {p0, v0}, Lcom/sillytavern/mobile/MainActivity;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto :goto_0

    .line 611
    :cond_0
    invoke-virtual {p0, v0}, Lcom/sillytavern/mobile/MainActivity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 613
    :catchall_0
    move-exception v0

    :goto_0
    nop

    .line 614
    return-void
.end method

.method private static native startNode(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)I
.end method

.method private static sumSize(Ljava/io/File;[J)V
    .locals 6

    .line 1324
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    aget-wide v2, p1, v1

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v4

    add-long/2addr v2, v4

    aput-wide v2, p1, v1

    return-void

    .line 1325
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    .line 1326
    if-eqz p0, :cond_1

    array-length v0, p0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p0, v1

    invoke-static {v2, p1}, Lcom/sillytavern/mobile/MainActivity;->sumSize(Ljava/io/File;[J)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1327
    :cond_1
    return-void
.end method

.method private syncKeepAliveWithConfig()V
    .locals 2

    .line 577
    :try_start_0
    iget-object v0, p0, Lcom/sillytavern/mobile/MainActivity;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/sillytavern/mobile/MainActivity$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lcom/sillytavern/mobile/MainActivity$$ExternalSyntheticLambda6;-><init>(Lcom/sillytavern/mobile/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 601
    :catchall_0
    move-exception v0

    :goto_0
    nop

    .line 602
    return-void
.end method

.method private tidySillyTavernDir(Ljava/io/File;)V
    .locals 20

    .line 331
    new-instance v1, Ljava/io/File;

    const-string v0, ".dir-tidied"

    move-object/from16 v2, p1

    invoke-direct {v1, v2, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 332
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 333
    :cond_0
    new-instance v3, Ljava/io/File;

    invoke-direct/range {p0 .. p0}, Lcom/sillytavern/mobile/MainActivity;->runtimeBase()Ljava/io/File;

    move-result-object v0

    const-string v4, "_legacy_junk"

    invoke-direct {v3, v0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 334
    const-string v13, "public"

    const-string v14, "src"

    const-string v5, "backups"

    const-string v6, "config"

    const-string v7, "data"

    const-string v8, "default"

    const-string v9, "dist"

    const-string v10, "extensions"

    const-string v11, "node_modules"

    const-string v12, "plugins"

    filled-new-array/range {v5 .. v14}, [Ljava/lang/String;

    move-result-object v0

    .line 336
    const-string v18, ".lan-runtime-patched-v2"

    const-string v19, ".dir-tidied"

    const-string v4, "bootstrap.cjs"

    const-string v5, "package.json"

    const-string v6, "package-lock.json"

    const-string v7, "plugins.js"

    const-string v8, "recover.js"

    const-string v9, "server.js"

    const-string v10, "webpack.config.js"

    const-string v11, "config.yaml"

    const-string v12, "node-startup.log"

    const-string v13, "lan-access.json"

    const-string v14, ".ready"

    const-string v15, ".obsolete-extensions-cleaned"

    const-string v16, ".char-concurrency-patched"

    const-string v17, ".lan-runtime-patched"

    filled-new-array/range {v4 .. v19}, [Ljava/lang/String;

    move-result-object v4

    .line 341
    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    .line 342
    const/4 v6, 0x0

    move v7, v6

    :goto_0
    const/16 v8, 0xa

    if-ge v7, v8, :cond_1

    aget-object v8, v0, v7

    invoke-interface {v5, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 343
    :cond_1
    move v0, v6

    :goto_1
    const/16 v7, 0x10

    if-ge v0, v7, :cond_2

    aget-object v7, v4, v0

    invoke-interface {v5, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 344
    :cond_2
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v2

    .line 345
    if-eqz v2, :cond_7

    .line 346
    array-length v4, v2

    :goto_2
    if-ge v6, v4, :cond_7

    aget-object v0, v2, v6

    .line 347
    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v5, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3

    goto :goto_4

    .line 349
    :cond_3
    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    const-string v8, "."

    invoke-virtual {v7, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_4

    goto :goto_4

    .line 351
    :cond_4
    :try_start_0
    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v7

    if-nez v7, :cond_5

    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    move-result v7

    if-nez v7, :cond_5

    goto :goto_4

    .line 352
    :cond_5
    new-instance v7, Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v7, v3, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 354
    invoke-virtual {v7}, Ljava/io/File;->exists()Z

    move-result v9

    if-eqz v9, :cond_6

    new-instance v7, Ljava/io/File;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    .line 355
    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    invoke-virtual {v8, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v3, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 356
    :cond_6
    invoke-static {v0, v7}, Lcom/sillytavern/mobile/MainActivity;->moveFile(Ljava/io/File;Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    .line 357
    :catch_0
    move-exception v0

    :goto_3
    nop

    .line 346
    :goto_4
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 361
    :cond_7
    :try_start_1
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 362
    const-string v1, "1"

    const-string v2, "UTF-8"

    invoke-virtual {v1, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/FileOutputStream;->write([B)V

    .line 363
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_5

    .line 364
    :catch_1
    move-exception v0

    :goto_5
    nop

    .line 365
    return-void
.end method

.method private static writeAllText(Ljava/io/File;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 468
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 469
    :try_start_0
    const-string p0, "UTF-8"

    invoke-virtual {p1, p0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/OutputStream;->write([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 470
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    .line 471
    return-void

    .line 468
    :catchall_0
    move-exception p0

    :try_start_1
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0
.end method

.method private static zipDir(Ljava/io/File;Ljava/lang/String;Ljava/util/zip/ZipOutputStream;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1330
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    .line 1331
    if-nez p0, :cond_0

    return-void

    .line 1332
    :cond_0
    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_3

    aget-object v3, p0, v2

    .line 1333
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1334
    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_1

    .line 1335
    invoke-static {v3, v4, p2}, Lcom/sillytavern/mobile/MainActivity;->zipDir(Ljava/io/File;Ljava/lang/String;Ljava/util/zip/ZipOutputStream;)V

    goto :goto_2

    .line 1337
    :cond_1
    new-instance v5, Ljava/util/zip/ZipEntry;

    invoke-direct {v5, v4}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v5}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 1338
    new-instance v4, Ljava/io/BufferedInputStream;

    new-instance v5, Ljava/io/FileInputStream;

    invoke-direct {v5, v3}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v4, v5}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    .line 1339
    const/high16 v3, 0x10000

    :try_start_0
    new-array v3, v3, [B

    .line 1341
    :goto_1
    invoke-virtual {v4, v3}, Ljava/io/InputStream;->read([B)I

    move-result v5

    const/4 v6, -0x1

    if-eq v5, v6, :cond_2

    invoke-virtual {p2, v3, v1, v5}, Ljava/util/zip/ZipOutputStream;->write([BII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 1342
    :cond_2
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V

    .line 1343
    invoke-virtual {p2}, Ljava/util/zip/ZipOutputStream;->closeEntry()V

    .line 1332
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1338
    :catchall_0
    move-exception p0

    :try_start_1
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw p0

    .line 1346
    :cond_3
    return-void
.end method


# virtual methods
.method synthetic lambda$emitEvent$13$com-sillytavern-mobile-MainActivity(Ljava/lang/String;)V
    .locals 3

    .line 1391
    iget-object v0, p0, Lcom/sillytavern/mobile/MainActivity;->webView:Landroid/webkit/WebView;

    if-eqz v0, :cond_0

    .line 1392
    iget-object v0, p0, Lcom/sillytavern/mobile/MainActivity;->webView:Landroid/webkit/WebView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "window.__sdEvent && window.__sdEvent(\'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "\');"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    .line 1395
    :cond_0
    return-void
.end method

.method synthetic lambda$handleImport$11$com-sillytavern-mobile-MainActivity()V
    .locals 0

    .line 1379
    invoke-virtual {p0}, Lcom/sillytavern/mobile/MainActivity;->recreate()V

    return-void
.end method

.method synthetic lambda$handleImport$12$com-sillytavern-mobile-MainActivity(Landroid/net/Uri;)V
    .locals 9

    .line 1351
    nop

    .line 1352
    :try_start_0
    invoke-virtual {p0}, Lcom/sillytavern/mobile/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_6

    .line 1353
    :try_start_1
    new-instance v0, Ljava/util/zip/ZipInputStream;

    new-instance v1, Ljava/io/BufferedInputStream;

    invoke-direct {v1, p1}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v0, v1}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    .line 1354
    :try_start_2
    iget-object v1, p0, Lcom/sillytavern/mobile/MainActivity;->runtimeDir:Ljava/io/File;

    .line 1355
    if-eqz v1, :cond_8

    .line 1357
    const/high16 v2, 0x10000

    new-array v2, v2, [B

    const/4 v3, 0x0

    move v4, v3

    .line 1358
    :goto_0
    invoke-virtual {v0}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v5

    if-eqz v5, :cond_6

    .line 1359
    invoke-virtual {v5}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v6

    const/16 v7, 0x5c

    const/16 v8, 0x2f

    invoke-virtual {v6, v7, v8}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v6

    .line 1360
    const-string v7, "./"

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_0

    const/4 v7, 0x2

    invoke-virtual {v6, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    .line 1362
    :cond_0
    const-string v7, "config/"

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_1

    const-string v7, "data/"

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_1

    const-string v7, "plugins/"

    .line 1363
    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_1

    const-string v7, "public/uploads/"

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_1

    .line 1364
    goto :goto_0

    .line 1366
    :cond_1
    new-instance v7, Ljava/io/File;

    invoke-direct {v7, v1, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1367
    invoke-virtual {v7}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_2

    goto :goto_0

    .line 1368
    :cond_2
    invoke-virtual {v5}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-virtual {v7}, Ljava/io/File;->mkdirs()Z

    goto :goto_0

    .line 1369
    :cond_3
    invoke-virtual {v7}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v5

    .line 1370
    if-eqz v5, :cond_4

    invoke-virtual {v5}, Ljava/io/File;->isDirectory()Z

    move-result v6

    if-nez v6, :cond_4

    invoke-virtual {v5}, Ljava/io/File;->mkdirs()Z

    .line 1371
    :cond_4
    new-instance v5, Ljava/io/BufferedOutputStream;

    new-instance v6, Ljava/io/FileOutputStream;

    invoke-direct {v6, v7}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v5, v6}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 1373
    :goto_1
    :try_start_3
    invoke-virtual {v0, v2}, Ljava/util/zip/ZipInputStream;->read([B)I

    move-result v6

    const/4 v7, -0x1

    if-eq v6, v7, :cond_5

    invoke-virtual {v5, v2, v3, v6}, Ljava/io/OutputStream;->write([BII)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_1

    .line 1374
    :cond_5
    :try_start_4
    invoke-virtual {v5}, Ljava/io/OutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 1375
    add-int/lit8 v4, v4, 0x1

    .line 1376
    goto/16 :goto_0

    .line 1371
    :catchall_0
    move-exception v1

    :try_start_5
    invoke-virtual {v5}, Ljava/io/OutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v2

    :try_start_6
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw v1

    .line 1377
    :cond_6
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "{\"type\":\"import\",\"ok\":true,\"msg\":\"\u5df2\u5bfc\u5165 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u4e2a\u6587\u4ef6\uff0c\u5e94\u7528\u5c06\u91cd\u542f\"}"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/sillytavern/mobile/MainActivity;->emitEvent(Ljava/lang/String;)V

    .line 1379
    iget-object v1, p0, Lcom/sillytavern/mobile/MainActivity;->handler:Landroid/os/Handler;

    new-instance v2, Lcom/sillytavern/mobile/MainActivity$$ExternalSyntheticLambda13;

    invoke-direct {v2, p0}, Lcom/sillytavern/mobile/MainActivity$$ExternalSyntheticLambda13;-><init>(Lcom/sillytavern/mobile/MainActivity;)V

    const-wide/16 v3, 0x4b0

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 1380
    :try_start_7
    invoke-virtual {v0}, Ljava/util/zip/ZipInputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    if-eqz p1, :cond_7

    :try_start_8
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_6

    .line 1383
    :cond_7
    goto :goto_5

    .line 1355
    :cond_8
    :try_start_9
    new-instance v1, Ljava/io/IOException;

    const-string v2, "\u8fd0\u884c\u73af\u5883\u672a\u5c31\u7eea"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    .line 1352
    :catchall_2
    move-exception v1

    :try_start_a
    invoke-virtual {v0}, Ljava/util/zip/ZipInputStream;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception v0

    :try_start_b
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw v1
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    :catchall_4
    move-exception v0

    if-eqz p1, :cond_9

    :try_start_c
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_5

    goto :goto_4

    :catchall_5
    move-exception p1

    :try_start_d
    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_9
    :goto_4
    throw v0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_6

    .line 1380
    :catchall_6
    move-exception p1

    .line 1381
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "{\"type\":\"import\",\"ok\":false,\"msg\":\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1382
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/sillytavern/mobile/MainActivity;->jsEscape(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\"}"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1381
    invoke-direct {p0, p1}, Lcom/sillytavern/mobile/MainActivity;->emitEvent(Ljava/lang/String;)V

    .line 1384
    :goto_5
    return-void
.end method

.method synthetic lambda$onCreate$0$com-sillytavern-mobile-MainActivity(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)V
    .locals 1

    .line 223
    :try_start_0
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    .line 224
    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    iget v0, p0, Lcom/sillytavern/mobile/MainActivity;->serverPort:I

    .line 223
    invoke-static {p1, p2, v0, p3}, Lcom/sillytavern/mobile/MainActivity;->startNode(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)I

    move-result p1

    .line 225
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "\u9152\u9986\u670d\u52a1\u5df2\u9000\u51fa\uff08code="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\uff09"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/sillytavern/mobile/MainActivity;->runtimeError:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 229
    goto :goto_0

    .line 226
    :catchall_0
    move-exception p1

    .line 227
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "\u670d\u52a1\u542f\u52a8\u5931\u8d25\uff1a"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, "\uff1a"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    .line 228
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/sillytavern/mobile/MainActivity;->runtimeError:Ljava/lang/String;

    .line 230
    :goto_0
    return-void
.end method

.method synthetic lambda$onCreate$1$com-sillytavern-mobile-MainActivity(Ljava/lang/String;)V
    .locals 0

    .line 258
    invoke-direct {p0, p1}, Lcom/sillytavern/mobile/MainActivity;->showError(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onCreate$2$com-sillytavern-mobile-MainActivity()V
    .locals 6

    .line 163
    :try_start_0
    invoke-direct {p0}, Lcom/sillytavern/mobile/MainActivity;->runtimeBase()Ljava/io/File;

    move-result-object v1

    invoke-static {v1}, Lcom/sillytavern/mobile/RuntimePaths;->runtimeDir(Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    .line 164
    iput-object v0, p0, Lcom/sillytavern/mobile/MainActivity;->runtimeDir:Ljava/io/File;

    .line 168
    new-instance v1, Ljava/io/File;

    const-string v2, ".ready"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 169
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-nez v2, :cond_0

    .line 170
    const-string v2, "\u9996\u6b21\u542f\u52a8\uff0c\u6b63\u5728\u4e0b\u8f7d\u8fd0\u884c\u73af\u5883\uff08\u7ea6 49MB\uff0c\u9700\u8054\u7f51\uff0c\u4ec5\u4e00\u6b21\uff09\u2026"

    invoke-direct {p0, v2}, Lcom/sillytavern/mobile/MainActivity;->setStatus(Ljava/lang/String;)V

    .line 171
    invoke-direct {p0, v0}, Lcom/sillytavern/mobile/MainActivity;->extractRuntime(Ljava/io/File;)V

    .line 172
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_5

    .line 173
    :try_start_1
    const-string v1, "1"

    const-string v3, "UTF-8"

    invoke-virtual {v1, v3}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 174
    :try_start_2
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_5

    goto :goto_1

    .line 172
    :catchall_0
    move-exception v0

    :try_start_3
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v1

    :try_start_4
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw v0

    .line 178
    :cond_0
    :goto_1
    invoke-direct {p0, v0}, Lcom/sillytavern/mobile/MainActivity;->migrateOldRuntimes(Ljava/io/File;)V

    .line 181
    invoke-direct {p0, v0}, Lcom/sillytavern/mobile/MainActivity;->tidySillyTavernDir(Ljava/io/File;)V

    .line 184
    invoke-direct {p0, v0}, Lcom/sillytavern/mobile/MainActivity;->removeObsoleteExtensions(Ljava/io/File;)V

    invoke-virtual {p0}, Lcom/sillytavern/mobile/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v5

    invoke-static {v0, v5}, Lcom/sillytavern/mobile/ExtensionRestore;->restore(Ljava/io/File;Ljava/io/File;)V

    .line 188
    invoke-direct {p0, v0}, Lcom/sillytavern/mobile/MainActivity;->applyCharConcurrencyPatch(Ljava/io/File;)V

    .line 191
    invoke-direct {p0, v0}, Lcom/sillytavern/mobile/MainActivity;->applyLanRuntimePatch(Ljava/io/File;)V

    .line 196
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/sillytavern/mobile/MainActivity;->getPreferences(I)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "customPort"

    const/16 v4, 0x1f40

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_5

    .line 197
    nop

    .line 199
    const/4 v3, 0x1

    if-lt v2, v3, :cond_1

    const v5, 0xffff

    if-gt v2, v5, :cond_1

    .line 200
    :try_start_5
    new-instance v5, Ljava/net/ServerSocket;

    invoke-direct {v5, v2, v3}, Ljava/net/ServerSocket;-><init>(II)V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_1
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_5

    .line 201
    :try_start_6
    invoke-virtual {v5}, Ljava/net/ServerSocket;->getLocalPort()I

    move-result v2

    iput v2, p0, Lcom/sillytavern/mobile/MainActivity;->serverPort:I
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 202
    nop

    .line 203
    :try_start_7
    invoke-virtual {v5}, Ljava/net/ServerSocket;->close()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_0
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_5

    .line 205
    move v2, v3

    goto :goto_3

    .line 203
    :catch_0
    move-exception v2

    move v2, v3

    goto :goto_3

    .line 200
    :catchall_2
    move-exception v2

    :try_start_8
    invoke-virtual {v5}, Ljava/net/ServerSocket;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception v5

    :try_start_9
    invoke-virtual {v2, v5}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw v2
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_1
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_5

    .line 203
    :catch_1
    move-exception v2

    move v2, v1

    goto :goto_3

    .line 207
    :cond_1
    move v2, v1

    :goto_3
    if-nez v2, :cond_2

    .line 208
    :try_start_a
    new-instance v2, Ljava/net/ServerSocket;

    invoke-direct {v2, v1, v3}, Ljava/net/ServerSocket;-><init>(II)V
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_2
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_5

    .line 209
    :try_start_b
    invoke-virtual {v2}, Ljava/net/ServerSocket;->getLocalPort()I

    move-result v3

    iput v3, p0, Lcom/sillytavern/mobile/MainActivity;->serverPort:I
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    .line 210
    :try_start_c
    invoke-virtual {v2}, Ljava/net/ServerSocket;->close()V
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_c} :catch_2
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_5

    .line 212
    goto :goto_5

    .line 208
    :catchall_4
    move-exception v3

    :try_start_d
    invoke-virtual {v2}, Ljava/net/ServerSocket;->close()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_5

    goto :goto_4

    :catchall_5
    move-exception v2

    :try_start_e
    invoke-virtual {v3, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_4
    throw v3
    :try_end_e
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_e} :catch_2
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_5

    .line 210
    :catch_2
    move-exception v2

    .line 211
    :try_start_f
    iput v4, p0, Lcom/sillytavern/mobile/MainActivity;->serverPort:I

    .line 214
    :cond_2
    :goto_5
    invoke-virtual {p0, v1}, Lcom/sillytavern/mobile/MainActivity;->getPreferences(I)Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "serverPort"

    iget v4, p0, Lcom/sillytavern/mobile/MainActivity;->serverPort:I

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 216
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "-"

    const-string v4, ""

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    .line 217
    new-instance v3, Ljava/io/File;

    const-string v4, "bootstrap.cjs"

    invoke-direct {v3, v0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 218
    new-instance v4, Ljava/io/File;

    const-string v5, "node-startup.log"

    invoke-direct {v4, v0, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lcom/sillytavern/mobile/MainActivity;->nodeLogPath:Ljava/lang/String;

    invoke-static {v4}, Lcom/sillytavern/mobile/LogCleaner;->clear(Ljava/lang/String;)V

    .line 221
    new-instance v4, Ljava/lang/Thread;

    new-instance v5, Lcom/sillytavern/mobile/MainActivity$$ExternalSyntheticLambda0;

    invoke-direct {v5, p0, v3, v0, v2}, Lcom/sillytavern/mobile/MainActivity$$ExternalSyntheticLambda0;-><init>(Lcom/sillytavern/mobile/MainActivity;Ljava/io/File;Ljava/io/File;Ljava/lang/String;)V

    const-string v0, "ST-Node"

    invoke-direct {v4, v5, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 230
    invoke-virtual {v4}, Ljava/lang/Thread;->start()V

    .line 232
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "http://127.0.0.1:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/sillytavern/mobile/MainActivity;->serverPort:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "/"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sillytavern/mobile/MainActivity;->appUrl:Ljava/lang/String;

    .line 235
    nop

    :goto_6
    const/16 v0, 0xf0

    if-ge v1, v0, :cond_8

    .line 236
    iget-object v0, p0, Lcom/sillytavern/mobile/MainActivity;->runtimeError:Ljava/lang/String;
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_5

    if-nez v0, :cond_7

    .line 237
    nop

    .line 239
    const/4 v0, 0x0

    :try_start_10
    new-instance v2, Ljava/net/URL;

    iget-object v3, p0, Lcom/sillytavern/mobile/MainActivity;->appUrl:Ljava/lang/String;

    invoke-direct {v2, v3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v2

    check-cast v2, Ljava/net/HttpURLConnection;
    :try_end_10
    .catch Ljava/io/IOException; {:try_start_10 .. :try_end_10} :catch_4
    .catchall {:try_start_10 .. :try_end_10} :catchall_7

    .line 240
    const/16 v0, 0x1f4

    :try_start_11
    invoke-virtual {v2, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 241
    invoke-virtual {v2, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 242
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    const/16 v3, 0xc8

    if-ne v0, v3, :cond_4

    .line 244
    invoke-direct {p0}, Lcom/sillytavern/mobile/MainActivity;->runtimeBase()Ljava/io/File;

    move-result-object v4

    iget v5, p0, Lcom/sillytavern/mobile/MainActivity;->serverPort:I

    invoke-static {v4, v5}, Lcom/sillytavern/mobile/BootStatus;->markReady(Ljava/io/File;I)V

    invoke-direct {p0}, Lcom/sillytavern/mobile/MainActivity;->syncKeepAliveWithConfig()V

    .line 245
    iget-object v0, p0, Lcom/sillytavern/mobile/MainActivity;->handler:Landroid/os/Handler;

    new-instance v3, Lcom/sillytavern/mobile/MainActivity$$ExternalSyntheticLambda1;

    invoke-direct {v3, p0}, Lcom/sillytavern/mobile/MainActivity$$ExternalSyntheticLambda1;-><init>(Lcom/sillytavern/mobile/MainActivity;)V

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_11
    .catch Ljava/io/IOException; {:try_start_11 .. :try_end_11} :catch_3
    .catchall {:try_start_11 .. :try_end_11} :catchall_6

    .line 251
    if-eqz v2, :cond_3

    :try_start_12
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 246
    :cond_3
    return-void

    .line 251
    :cond_4
    if-eqz v2, :cond_6

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    goto :goto_9

    :catchall_6
    move-exception v0

    goto :goto_7

    .line 248
    :catch_3
    move-exception v0

    move-object v0, v2

    goto :goto_8

    .line 251
    :catchall_7
    move-exception v1

    move-object v2, v0

    move-object v0, v1

    :goto_7
    if-eqz v2, :cond_5

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 252
    :cond_5
    throw v0

    .line 248
    :catch_4
    move-exception v2

    .line 251
    :goto_8
    if-eqz v0, :cond_6

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 253
    :cond_6
    :goto_9
    const-wide/16 v2, 0xfa

    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V

    .line 235
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 236
    :cond_7
    new-instance v0, Ljava/io/IOException;

    iget-object v1, p0, Lcom/sillytavern/mobile/MainActivity;->runtimeError:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 255
    :cond_8
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u542f\u52a8\u8d85\u65f6\uff0c\u8bf7\u5173\u95ed\u5e94\u7528\u540e\u91cd\u8bd5\u3002"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_12} :catch_5

    .line 256
    :catch_5
    move-exception v0

    .line 257
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_9

    const-string v0, "\u542f\u52a8\u5931\u8d25"

    goto :goto_a

    :cond_9
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    .line 258
    :goto_a
    iget-object v1, p0, Lcom/sillytavern/mobile/MainActivity;->handler:Landroid/os/Handler;

    new-instance v2, Lcom/sillytavern/mobile/MainActivity$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, v0}, Lcom/sillytavern/mobile/MainActivity$$ExternalSyntheticLambda2;-><init>(Lcom/sillytavern/mobile/MainActivity;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 260
    return-void
.end method

.method synthetic lambda$setStatus$7$com-sillytavern-mobile-MainActivity(Ljava/lang/String;)V
    .locals 0

    .line 1030
    invoke-direct {p0, p1}, Lcom/sillytavern/mobile/MainActivity;->setStatusStatic(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$showBrowser$10$com-sillytavern-mobile-MainActivity()V
    .locals 1

    # [显示策略统一入口] 400ms 兜底与 onResume / onPageFinished / onNewIntent 共用同一判定
    invoke-virtual {p0}, Lcom/sillytavern/mobile/MainActivity;->applyDisplayPolicy()V

    return-void
.end method

.method synthetic lambda$showError$8$com-sillytavern-mobile-MainActivity(Ljava/lang/String;Ljava/lang/String;Landroid/view/View;)V
    .locals 1

    .line 1080
    const-string p3, "clipboard"

    invoke-virtual {p0, p3}, Lcom/sillytavern/mobile/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/content/ClipboardManager;

    .line 1081
    if-eqz p3, :cond_1

    .line 1082
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\n\n===== node-startup.log =====\n"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 1083
    if-nez p2, :cond_0

    const-string p2, ""

    :cond_0
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1082
    const-string p2, "SillyTavern \u542f\u52a8\u65e5\u5fd7"

    invoke-static {p2, p1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 1084
    const-string p1, "\u65e5\u5fd7\u5df2\u590d\u5236\uff0c\u53ef\u7c98\u8d34\u53d1\u7ed9\u6211"

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1086
    :cond_1
    return-void
.end method

.method synthetic lambda$showError$9$com-sillytavern-mobile-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 1089
    invoke-virtual {p0}, Lcom/sillytavern/mobile/MainActivity;->recreate()V

    return-void
.end method

.method synthetic lambda$syncKeepAliveWithConfig$6$com-sillytavern-mobile-MainActivity()V
    .locals 3

    .line 579
    const-string v0, "android.permission.POST_NOTIFICATIONS"

    :try_start_0
    invoke-direct {p0}, Lcom/sillytavern/mobile/MainActivity;->isLanEnabled()Z

    move-result v1

    # [LAN通知控制] LAN关闭时跳转到 stopService + 取消通知, 不显示状态栏图标
    if-eqz v1, :cond_1

    .line 583
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x21

    if-lt v1, v2, :cond_0

    .line 584
    invoke-virtual {p0, v0}, Lcom/sillytavern/mobile/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v1, :cond_0

    .line 587
    :try_start_1
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x7d1

    invoke-virtual {p0, v0, v1}, Lcom/sillytavern/mobile/MainActivity;->requestPermissions([Ljava/lang/String;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 590
    :catchall_0
    move-exception v0

    :goto_0
    nop

    .line 592
    :cond_0
    :try_start_2
    invoke-direct {p0}, Lcom/sillytavern/mobile/MainActivity;->startKeepAliveServiceInternal()V

    goto :goto_1

    .line 594
    :cond_1
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/sillytavern/mobile/KeepAliveService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/sillytavern/mobile/MainActivity;->stopService(Landroid/content/Intent;)Z

    .line 596
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Lcom/sillytavern/mobile/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 597
    if-eqz v0, :cond_2

    const/16 v1, 0x3e9

    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->cancel(I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_1

    .line 599
    :catchall_1
    move-exception v0

    :cond_2
    :goto_1
    nop

    .line 600
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 3

    .line 1400
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    .line 1401
    const/4 v0, -0x1

    const/4 v1, 0x1

    if-ne p1, v1, :cond_4

    .line 1402
    iget-object p1, p0, Lcom/sillytavern/mobile/MainActivity;->filePathCallback:Landroid/webkit/ValueCallback;

    if-nez p1, :cond_0

    return-void

    .line 1403
    :cond_0
    nop

    .line 1404
    const/4 p1, 0x0

    if-ne p2, v0, :cond_2

    if-eqz p3, :cond_2

    .line 1405
    invoke-virtual {p3}, Landroid/content/Intent;->getDataString()Ljava/lang/String;

    move-result-object p2

    .line 1406
    const/4 v0, 0x0

    if-eqz p2, :cond_1

    new-array v1, v1, [Landroid/net/Uri;

    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    aput-object p2, v1, v0

    goto :goto_0

    :cond_1
    move-object v1, p1

    .line 1407
    :goto_0
    invoke-virtual {p3}, Landroid/content/Intent;->getClipData()Landroid/content/ClipData;

    move-result-object p2

    if-eqz p2, :cond_3

    .line 1408
    invoke-virtual {p3}, Landroid/content/Intent;->getClipData()Landroid/content/ClipData;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/ClipData;->getItemCount()I

    move-result p2

    .line 1409
    new-array v1, p2, [Landroid/net/Uri;

    .line 1410
    nop

    :goto_1
    if-ge v0, p2, :cond_3

    invoke-virtual {p3}, Landroid/content/Intent;->getClipData()Landroid/content/ClipData;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/ClipData$Item;->getUri()Landroid/net/Uri;

    move-result-object v2

    aput-object v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 1413
    :cond_2
    move-object v1, p1

    :cond_3
    iget-object p2, p0, Lcom/sillytavern/mobile/MainActivity;->filePathCallback:Landroid/webkit/ValueCallback;

    invoke-interface {p2, v1}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    .line 1414
    iput-object p1, p0, Lcom/sillytavern/mobile/MainActivity;->filePathCallback:Landroid/webkit/ValueCallback;

    goto :goto_2

    .line 1415
    :cond_4
    const/4 v1, 0x2

    if-ne p1, v1, :cond_6

    .line 1416
    if-ne p2, v0, :cond_5

    if-eqz p3, :cond_5

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_5

    .line 1417
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/sillytavern/mobile/MainActivity;->handleImport(Landroid/net/Uri;)V

    goto :goto_3

    .line 1419
    :cond_5
    const-string p1, "{\"type\":\"import\",\"ok\":false,\"msg\":\"\u5df2\u53d6\u6d88\"}"

    invoke-direct {p0, p1}, Lcom/sillytavern/mobile/MainActivity;->emitEvent(Ljava/lang/String;)V

    goto :goto_3

    .line 1415
    :cond_6
    :goto_2
    nop

    .line 1422
    :goto_3
    return-void
.end method

.method public onBackPressed()V
    .locals 6

    # [显示许可] 离开酒馆即撤销上屏凭据：
    # 之后 :node 进程被复用/重建时不会再自行把 WebView 贴上来（根治"关闭了还进"）。
    # File.delete() 不抛受检异常，直接顺序执行；使用全新寄存器 v3/v4/v5 避免污染 v0(Intent)
    new-instance v3, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v4

    const-string v5, "tavern_show.flag"

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->delete()Z
    nop

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/sillytavern/mobile/HomeActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x20000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Lcom/sillytavern/mobile/MainActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    .line 149
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    # [根治广播拉起自杀] 动态注册 STOP_NODE 接收器：
    # 静态注册在 :node 进程时，广播会拉起已死进程执行 killProcess 自杀，导致打开应用/进入闪一下。
    # 改为动态注册后，进程存活时才接收；进程已死则广播无人接收，不会拉起进程。
    new-instance v0, Lcom/sillytavern/mobile/NodeStopReceiver;

    invoke-direct {v0}, Lcom/sillytavern/mobile/NodeStopReceiver;-><init>()V

    iput-object v0, p0, Lcom/sillytavern/mobile/MainActivity;->stopReceiver:Landroid/content/BroadcastReceiver;

    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "com.sillytavern.mobile.STOP_NODE"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/sillytavern/mobile/MainActivity;->stopReceiver:Landroid/content/BroadcastReceiver;

    # Android 13+ 需 RECEIVER_NOT_EXPORTED(2)，低版本无此重载，用 try/catch 回退
    :try_start_reg
    const/4 v2, 0x2

    invoke-virtual {p0, v1, v0, v2}, Lcom/sillytavern/mobile/MainActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;
    :try_end_reg
    .catchall {:try_start_reg .. :try_end_reg} :catch_reg

    goto :goto_reg_done

    :catch_reg
    move-exception v2

    invoke-virtual {p0, v1, v0}, Lcom/sillytavern/mobile/MainActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    :goto_reg_done
    nop

    # [LAN通知] 动态注册 LAN_SYNC 接收器：首页保存 LAN 后广播到此刷新通知栏
    new-instance v0, Lcom/sillytavern/mobile/MainActivity$LanSyncReceiver;

    invoke-direct {v0, p0}, Lcom/sillytavern/mobile/MainActivity$LanSyncReceiver;-><init>(Lcom/sillytavern/mobile/MainActivity;)V

    iput-object v0, p0, Lcom/sillytavern/mobile/MainActivity;->lanSyncReceiver:Landroid/content/BroadcastReceiver;

    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "com.sillytavern.mobile.SYNC_LAN"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/sillytavern/mobile/MainActivity;->lanSyncReceiver:Landroid/content/BroadcastReceiver;

    :try_start_reg_lan
    const/4 v2, 0x2

    invoke-virtual {p0, v1, v0, v2}, Lcom/sillytavern/mobile/MainActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;
    :try_end_reg_lan
    .catchall {:try_start_reg_lan .. :try_end_reg_lan} :catch_reg_lan

    goto :goto_reg_lan_done

    :catch_reg_lan
    move-exception v2

    invoke-virtual {p0, v1, v0}, Lcom/sillytavern/mobile/MainActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    :goto_reg_lan_done
    nop

    invoke-virtual {p0}, Lcom/sillytavern/mobile/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "silent_boot"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {p0}, Lcom/sillytavern/mobile/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v1

    new-instance v2, Ljava/io/File;

    const-string v3, "silent_boot.flag"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v1

    or-int v0, v0, v1

    iput-boolean v0, p0, Lcom/sillytavern/mobile/MainActivity;->silentBoot:Z

    invoke-static {}, Lcom/sillytavern/mobile/CrashLogger;->install()V

    .line 153
    invoke-virtual {p0}, Lcom/sillytavern/mobile/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x12

    const/16 v1, 0x18

    invoke-static {v0, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 154
    invoke-direct {p0}, Lcom/sillytavern/mobile/MainActivity;->applyFullscreen()V

    .line 155
    const-string p1, "\u6b63\u5728\u521d\u59cb\u5316..."

    invoke-virtual {p0}, Lcom/sillytavern/mobile/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    const v2, 0x0

    invoke-direct {v1, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-direct {p0}, Lcom/sillytavern/mobile/MainActivity;->runtimeBase()Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lcom/sillytavern/mobile/BootStatus;->markStart(Ljava/io/File;)V

    .line 157
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lcom/sillytavern/mobile/MainActivity$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0}, Lcom/sillytavern/mobile/MainActivity$$ExternalSyntheticLambda7;-><init>(Lcom/sillytavern/mobile/MainActivity;)V

    const-string v1, "ST-Bootstrap"

    invoke-direct {p1, v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 260
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 261
    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 1467
    :try_start_0
    # [LAN通知] 局域网开启时不随 Activity 销毁停掉保活服务, 否则通知栏常驻通知会消失
    invoke-direct {p0}, Lcom/sillytavern/mobile/MainActivity;->isLanEnabled()Z

    move-result v1

    if-nez v1, :cond_keep_service

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/sillytavern/mobile/KeepAliveService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/sillytavern/mobile/MainActivity;->stopService(Landroid/content/Intent;)Z

    :cond_keep_service
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 1468
    :goto_0
    iget-object v0, p0, Lcom/sillytavern/mobile/MainActivity;->webView:Landroid/webkit/WebView;

    if-eqz v0, :cond_0

    .line 1469
    iget-object v0, p0, Lcom/sillytavern/mobile/MainActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V

    .line 1470
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sillytavern/mobile/MainActivity;->webView:Landroid/webkit/WebView;

    .line 1472
    :cond_0
    # [LAN通知] 注销 LAN_SYNC 接收器
    :try_start_unreg_lan
    iget-object v0, p0, Lcom/sillytavern/mobile/MainActivity;->lanSyncReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_no_unreg_lan

    invoke-virtual {p0, v0}, Lcom/sillytavern/mobile/MainActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sillytavern/mobile/MainActivity;->lanSyncReceiver:Landroid/content/BroadcastReceiver;

    :cond_no_unreg_lan
    :try_end_unreg_lan
    .catchall {:try_start_unreg_lan .. :try_end_unreg_lan} :catch_unreg_lan

    :catch_unreg_lan
    nop

    # [根治广播拉起自杀] 注销动态接收器
    :try_start_unreg
    iget-object v0, p0, Lcom/sillytavern/mobile/MainActivity;->stopReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_no_unreg

    invoke-virtual {p0, v0}, Lcom/sillytavern/mobile/MainActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sillytavern/mobile/MainActivity;->stopReceiver:Landroid/content/BroadcastReceiver;

    :cond_no_unreg
    :try_end_unreg
    .catchall {:try_start_unreg .. :try_end_unreg} :catch_unreg

    :catch_unreg
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 1473
    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 1

    .line 1426
    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    iget-object v0, p0, Lcom/sillytavern/mobile/MainActivity;->webView:Landroid/webkit/WebView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sillytavern/mobile/MainActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->canGoBack()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1427
    iget-object p1, p0, Lcom/sillytavern/mobile/MainActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->goBack()V

    .line 1428
    const/4 p1, 0x1

    return p1

    .line 1430
    :cond_0
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method protected onPause()V
    .locals 3

    .line 1437
    iget-object v0, p0, Lcom/sillytavern/mobile/MainActivity;->webView:Landroid/webkit/WebView;

    if-eqz v0, :cond_0

    .line 1438
    :try_start_0
    iget-object v0, p0, Lcom/sillytavern/mobile/MainActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->onPause()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 1439
    :goto_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_0

    .line 1441
    :try_start_1
    iget-object v0, p0, Lcom/sillytavern/mobile/MainActivity;->webView:Landroid/webkit/WebView;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->setRendererPriorityPolicy(IZ)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    .line 1443
    :catchall_1
    move-exception v0

    :goto_1
    nop

    .line 1446
    :cond_0
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 1447
    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 0

    .line 619
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    .line 620
    const/16 p2, 0x7d1

    if-ne p1, p2, :cond_1

    .line 621
    const/4 p1, 0x0

    if-eqz p3, :cond_0

    array-length p2, p3

    if-lez p2, :cond_0

    aget p2, p3, p1

    if-nez p2, :cond_0

    const/4 p1, 0x1

    .line 623
    :cond_0
    if-eqz p1, :cond_1

    # [LAN通知控制] 授权后仍需 LAN 开启才启动保活服务
    invoke-direct {p0}, Lcom/sillytavern/mobile/MainActivity;->isLanEnabled()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-direct {p0}, Lcom/sillytavern/mobile/MainActivity;->startKeepAliveServiceInternal()V

    .line 625
    :cond_1
    return-void
.end method

.method public final applyDisplayPolicy()V
    .locals 4

    # ============================================================
    # [显示策略统一入口] 唯一决定 WebView 是否可见
    #   tavern_show.flag 存在 = 允许显示（点了「进入酒馆」/ 开关开启自动进入）
    #   不存在             = 禁止显示（后台预热 / 开关关闭），并复位残留可见状态
    # 任何回调（onResume / onNewIntent / onPageFinished / 400ms 兜底）都只调本方法。
    # [闪屏修复] 本方法幂等化：displayPolicyState 记录已应用的策略态，
    # 状态未变化时直接返回，不再反复 addFlags/clearFlags/setBackgroundDrawable
    # —— 每次窗口操作都会触发 relayout，是预热期闪黑屏的来源之一。
    # 另：窗口背景全部交由 TransparentTheme（全透明），本方法不再触碰背景。
    # ============================================================

    # 读许可文件 → v0 = 是否允许
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lcom/sillytavern/mobile/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "tavern_show.flag"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    # v1 = 当前策略态（0=未初始化 1=隐藏已应用 2=显示已应用）
    iget v1, p0, Lcom/sillytavern/mobile/MainActivity;->displayPolicyState:I

    if-eqz v0, :cond_hide

    # ================= 允许显示 =================
    const/16 v2, 0x2

    if-eq v1, v2, :cond_show_flags_done

    # 首次进入显示态：清触摸穿透标志（仅此一次）
    invoke-virtual {p0}, Lcom/sillytavern/mobile/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v3

    const/16 v2, 0x10

    invoke-virtual {v3, v2}, Landroid/view/Window;->clearFlags(I)V

    const/16 v2, 0x2

    iput v2, p0, Lcom/sillytavern/mobile/MainActivity;->displayPolicyState:I

    :cond_show_flags_done
    iget-object v1, p0, Lcom/sillytavern/mobile/MainActivity;->webView:Landroid/webkit/WebView;

    if-eqz v1, :cond_done

    iget-boolean v2, p0, Lcom/sillytavern/mobile/MainActivity;->browserAttached:Z

    if-nez v2, :cond_show_visible

    # [就绪驱动] 页面未真正加载完成时不 attach，等 onPageFinished 再显示（避免闪白）
    iget-boolean v2, p0, Lcom/sillytavern/mobile/MainActivity;->pageFinished:Z

    if-eqz v2, :cond_done

    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/sillytavern/mobile/MainActivity;->browserAttached:Z

    const/16 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/webkit/WebView;->setVisibility(I)V

    invoke-virtual {p0, v1}, Lcom/sillytavern/mobile/MainActivity;->setContentView(Landroid/view/View;)V

    goto :cond_done

    :cond_show_visible
    # 已 attach：只需确保 VISIBLE（复位预热态的 GONE）
    const/16 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/webkit/WebView;->setVisibility(I)V

    goto :cond_done

    # ================= 禁止显示 =================
    :cond_hide
    const/16 v2, 0x1

    if-eq v1, v2, :cond_done

    # 首次进入隐藏态：设触摸穿透 + 复位残留可见 WebView（仅此一次）
    # 透明叠在首页之上时绝不能吞掉触摸，否则首页点不动
    invoke-virtual {p0}, Lcom/sillytavern/mobile/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v3

    const/16 v2, 0x10

    invoke-virtual {v3, v2}, Landroid/view/Window;->addFlags(I)V

    # WebView 若已创建：隐藏并复位 attach 状态
    iget-object v1, p0, Lcom/sillytavern/mobile/MainActivity;->webView:Landroid/webkit/WebView;

    if-eqz v1, :cond_hide_mark

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/webkit/WebView;->setVisibility(I)V

    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/sillytavern/mobile/MainActivity;->browserAttached:Z

    :cond_hide_mark
    const/16 v2, 0x1

    iput v2, p0, Lcom/sillytavern/mobile/MainActivity;->displayPolicyState:I

    :cond_done
    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 1

    invoke-super {p0, p1}, Landroid/app/Activity;->onNewIntent(Landroid/content/Intent;)V

    invoke-virtual {p0, p1}, Landroid/app/Activity;->setIntent(Landroid/content/Intent;)V

    # [关键] :node 进程复用时 startActivity 不会重新触发 onResume，
    # 这里补一次显示策略判定，保证"点进入酒馆"能立刻显示、"开关关闭"能立刻隐藏
    invoke-virtual {p0}, Lcom/sillytavern/mobile/MainActivity;->applyDisplayPolicy()V

    return-void
.end method

.method protected onResume()V
    .locals 3

    .line 1451
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    # [显示策略统一入口] 唯一决定 WebView 是否可见：
    #   tavern_show.flag 存在 = 允许显示（用户点了「进入酒馆」/ 开关开启自动进入）
    #   不存在             = 禁止显示（后台预热 / 开关关闭），并强制复位残留可见状态
    # 旧的双向协议（silent_boot.flag 存在=预热/不存在=显示）在此彻底移除，
    # 避免"开关关闭却仍然进入酒馆"这类非确定性行为。
    invoke-virtual {p0}, Lcom/sillytavern/mobile/MainActivity;->applyDisplayPolicy()V

    .line 1453
    :cond_0
    iget-object v0, p0, Lcom/sillytavern/mobile/MainActivity;->webView:Landroid/webkit/WebView;

    if-eqz v0, :cond_2

    .line 1454
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_1

    .line 1456
    :try_start_0
    iget-object v0, p0, Lcom/sillytavern/mobile/MainActivity;->webView:Landroid/webkit/WebView;

    const/4 v1, 0x2

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->setRendererPriorityPolicy(IZ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 1458
    :catchall_0
    move-exception v0

    :goto_0
    nop

    .line 1460
    :cond_1
    :try_start_1
    iget-object v0, p0, Lcom/sillytavern/mobile/MainActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->onResume()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    .line 1462
    :cond_2
    :goto_1
    return-void
.end method
