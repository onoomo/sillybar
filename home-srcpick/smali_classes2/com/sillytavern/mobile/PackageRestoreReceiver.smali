.class public Lcom/sillytavern/mobile/PackageRestoreReceiver;
.super Landroid/content/BroadcastReceiver;
.source "PackageRestoreReceiver.java"


# [升级自愈] 覆盖安装完成后系统会发 android.intent.action.MY_PACKAGE_REPLACED。
# 原先装完必须手动打开一次应用才会重新拉起保活服务, 否则状态栏通知一直是空的。
# 这里在收到广播时按持久化的 LAN 配置决定是否自动拉起, 装完即恢复, 无需用户操作。


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method private static enabledAt(Ljava/io/File;)Z
    .locals 4

    # 与 KeepAliveService.lanEnabledAt 同口径: 紧凑与带空格两种 enabled:true 都算开启
    const/4 v0, 0x0

    :try_start_0
    if-nez p0, :cond_at_done

    new-instance v1, Ljava/io/File;

    const-string v2, "lan-access.json"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-nez v2, :cond_at_done

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-static {v1, v3, v2, v3}, Lkotlin/io/FilesKt;->readText$default(Ljava/io/File;Ljava/nio/charset/Charset;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_at_done

    const-string v3, "\"enabled\":true"

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_at_hit

    const-string v3, "\"enabled\": true"

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_at_done

    :cond_at_hit
    const/4 v0, 0x1

    :cond_at_done
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_at

    goto :goto_at_done

    :catchall_at
    move-exception v1

    :goto_at_done
    return v0
.end method

.method private static lanEnabled(Landroid/content/Context;)Z
    .locals 3

    # 首页写根目录, 酒馆内面板写 runtimeDir, 任一处 enabled 即算开启
    const/4 v0, 0x0

    :try_start_0
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    if-nez v1, :cond_lan_done

    invoke-static {v1}, Lcom/sillytavern/mobile/PackageRestoreReceiver;->enabledAt(Ljava/io/File;)Z

    move-result v2

    if-nez v2, :cond_lan_on

    invoke-static {v1}, Lcom/sillytavern/mobile/RuntimePaths;->runtimeDir(Ljava/io/File;)Ljava/io/File;

    move-result-object v1

    if-nez v1, :cond_lan_done

    invoke-static {v1}, Lcom/sillytavern/mobile/PackageRestoreReceiver;->enabledAt(Ljava/io/File;)Z

    move-result v2

    if-nez v2, :cond_lan_on

    goto :cond_lan_done

    :cond_lan_on
    const/4 v0, 0x1

    :cond_lan_done
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_lan

    goto :goto_lan_done

    :catchall_lan
    move-exception v1

    :goto_lan_done
    return v0
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 4

    :try_start_0
    invoke-static {p1}, Lcom/sillytavern/mobile/PackageRestoreReceiver;->lanEnabled(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_restore_done

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "com.sillytavern.mobile.KeepAliveService"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p1, v0}, Landroid/content/Context;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    :cond_restore_done
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_restore_done

    :catchall_0
    move-exception v0

    :goto_restore_done
    return-void
.end method
