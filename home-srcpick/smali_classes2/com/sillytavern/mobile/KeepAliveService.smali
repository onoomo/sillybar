.class public Lcom/sillytavern/mobile/KeepAliveService;
.super Landroid/app/Service;
.source "KeepAliveService.java"


# static fields
.field private static final CHANNEL_ID:Ljava/lang/String; = "st_lan_keepalive_v6"

.field private static final NOTIFY_ID:I = 0x3e9


# instance fields
.field private wakeLock:Landroid/os/PowerManager$WakeLock;

# [LAN保活] WiFi锁: 屏幕熄灭后防止系统休眠WiFi导致局域网网页断连
.field private wifiLock:Landroid/net/wifi/WifiManager$WifiLock;

.field private lanUrl:Ljava/lang/String;

# [LAN通知] 定时刷新通知栏状态用的 Handler 与 Runnable
.field private statusHandler:Landroid/os/Handler;

.field private statusRunnable:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    return-void
.end method

.method private buildNotification()Landroid/app/Notification;
    .locals 8

    .line 55
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/sillytavern/mobile/MainActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 56
    const/high16 v1, 0x24000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 57
    nop

    .line 58
    nop

    .line 59
    const/4 v1, 0x0

    const/high16 v2, 0xc000000

    invoke-static {p0, v1, v0, v2}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    .line 62
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-lt v1, v2, :cond_0

    .line 63
    new-instance v1, Landroid/app/Notification$Builder;

    const-string v2, "st_lan_keepalive_v6"

    invoke-direct {v1, p0, v2}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0

    .line 65
    :cond_0
    new-instance v1, Landroid/app/Notification$Builder;

    invoke-direct {v1, p0}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;)V

    .line 67
    :goto_0
    # [LAN关闭标题] 局域网关闭时标题只显示 SillyTavern, 开启时才显示"局域网服务"
    invoke-direct {p0}, Lcom/sillytavern/mobile/KeepAliveService;->isLanEnabled()Z

    move-result v4

    if-eqz v4, :cond_title_off

    const-string v2, "SillyTavern \u5c40\u57df\u7f51\u670d\u52a1"

    goto :goto_title_done

    :cond_title_off
    const-string v2, "SillyTavern"

    :goto_title_done
    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v2

    .line 68
    # [LAN地址] 优先显示实际访问地址，无地址时回退默认文案
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0}, Lcom/sillytavern/mobile/KeepAliveService;->getStatusText()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    # [LAN关闭不显示IP] 仅在局域网开启时才追加"电脑访问:地址", 关闭时走 fallback
    invoke-direct {p0}, Lcom/sillytavern/mobile/KeepAliveService;->isLanEnabled()Z

    move-result v4

    if-eqz v4, :cond_lan_fallback

    # [IP兜底] 心跳广播/冷启动拉起服务时 Intent 不带 lan_url, 此处按当前网络重新解析地址,
    # 否则通知只会显示"点此返回", 看不到电脑访问地址
    iget-object v4, p0, Lcom/sillytavern/mobile/KeepAliveService;->lanUrl:Ljava/lang/String;

    if-nez v4, :cond_lan_url_ready

    invoke-static {p0}, Lcom/sillytavern/mobile/LanAddr;->buildUrl(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lcom/sillytavern/mobile/KeepAliveService;->lanUrl:Ljava/lang/String;

    :cond_lan_url_ready
    iget-object v4, p0, Lcom/sillytavern/mobile/KeepAliveService;->lanUrl:Ljava/lang/String;

    if-eqz v4, :cond_lan_fallback

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-eqz v5, :cond_lan_fallback

    const-string v5, " \u00b7 \u7535\u8111\u8bbf\u95ee\uff1a"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    goto :goto_lan_text

    :cond_lan_fallback
    const-string v5, " \u00b7 \u70b9\u6b64\u8fd4\u56de"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    :goto_lan_text
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v2

    .line 69
    const v3, 0x7f030000

    invoke-virtual {v2, v3}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v2

    .line 70
    invoke-virtual {v2, v0}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 71
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    .line 72
    invoke-virtual {v1}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    return-object v0
.end method

.method public updateStatusNotification()V
    .locals 5

    # [LAN总闸] LAN关闭: 停止自我刷新, 通知由onDestroy移除
    # 注意分支方向: isLanEnabled 为 false 才 stopSelf; 为 true 必须继续刷新通知
    invoke-direct {p0}, Lcom/sillytavern/mobile/KeepAliveService;->isLanEnabled()Z

    move-result v0

    if-nez v0, :cond_ticker_lan_on

    invoke-virtual {p0}, Lcom/sillytavern/mobile/KeepAliveService;->stopSelf()V

    return-void

    :cond_ticker_lan_on
    :try_start_0
    invoke-direct {p0}, Lcom/sillytavern/mobile/KeepAliveService;->buildNotification()Landroid/app/Notification;

    move-result-object v0

    const-string v1, "notification"

    invoke-virtual {p0, v1}, Lcom/sillytavern/mobile/KeepAliveService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/NotificationManager;

    if-eqz v1, :cond_notify_done

    const/16 v2, 0x3e9

    invoke-virtual {v1, v2, v0}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    :cond_notify_done
    iget-object v1, p0, Lcom/sillytavern/mobile/KeepAliveService;->statusHandler:Landroid/os/Handler;

    if-eqz v1, :cond_resched_done

    iget-object v2, p0, Lcom/sillytavern/mobile/KeepAliveService;->statusRunnable:Ljava/lang/Runnable;

    const-wide/16 v3, 0xbb8

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_resched_done
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_notify_done

    :catchall_0
    move-exception v0

    :goto_notify_done
    return-void
.end method

.method private isLanEnabled()Z
    .locals 4

    # [多路径] 首页写根目录, 酒馆内面板写 runtimeDir, 任一处 enabled 即算开启
    # 注意: 分支方向必须为 "命中 true 才置 1", 任一文件 enabled 即返回 true
    const/4 v0, 0x0

    :try_start_0
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/sillytavern/mobile/KeepAliveService;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    if-nez v1, :cond_lan_done

    # 路径1: 根目录 lan-access.json
    invoke-direct {p0, v1}, Lcom/sillytavern/mobile/KeepAliveService;->lanEnabledAt(Ljava/io/File;)Z

    move-result v2

    if-nez v2, :cond_lan_on

    # 路径2: runtimeDir lan-access.json
    invoke-static {v1}, Lcom/sillytavern/mobile/RuntimePaths;->runtimeDir(Ljava/io/File;)Ljava/io/File;

    move-result-object v1

    if-nez v1, :cond_lan_done

    invoke-direct {p0, v1}, Lcom/sillytavern/mobile/KeepAliveService;->lanEnabledAt(Ljava/io/File;)Z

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

.method private lanEnabledAt(Ljava/io/File;)Z
    .locals 4

    # [判定修复] 空格的 "enabled": true 与紧凑的 "enabled":true 都要命中,
    # 命中任意一种即返回 true(原实现命中第一种后仍会覆盖判定结果, 导致恒为 false)
    const/4 v0, 0x0

    :try_start_0
    if-nez p1, :cond_at_done

    new-instance v1, Ljava/io/File;

    const-string v2, "lan-access.json"

    invoke-direct {v1, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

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

.method private getStatusText()Ljava/lang/String;
    .locals 5

    # 默认返回「准备中」
    const-string v0, "\u51c6\u5907\u4e2d"

    :try_start_0
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/sillytavern/mobile/KeepAliveService;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    if-eqz v2, :cond_status_done

    new-instance v3, Ljava/io/File;

    const-string v4, "boot_status.json"

    invoke-direct {v3, v2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_status_done

    const/4 v4, 0x1

    const/4 v1, 0x0

    invoke-static {v3, v1, v4, v1}, Lkotlin/io/FilesKt;->readText$default(Ljava/io/File;Ljava/nio/charset/Charset;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_status_done

    const-string v4, "\"ready\":1"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_status_done

    const-string v0, "\u5df2\u5c31\u7eea"

    :cond_status_done
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_status_done

    :catchall_0
    move-exception v1

    :goto_status_done
    return-object v0
.end method

.method private createChannel()V
    .locals 4

    .line 43
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_1

    .line 45
    :try_start_0
    new-instance v0, Landroid/app/NotificationChannel;

    const-string v1, "st_lan_keepalive_v6"

    const-string v2, "\u5c40\u57df\u7f51\u4fdd\u6d3b"

    # [状态栏图标] importance 由 LOW(2) 提到 DEFAULT(3): 国产ROM(如vivo)对LOW渠道默认不显示状态栏常驻图标
    const/4 v3, 0x3

    invoke-direct {v0, v1, v2, v3}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 47
    const-string v1, "\u9152\u9986\u8fd0\u884c\u4fdd\u6d3b\uff0c\u70b9\u6b64\u8fd4\u56de\u5e94\u7528"

    invoke-virtual {v0, v1}, Landroid/app/NotificationChannel;->setDescription(Ljava/lang/String;)V

    # [优化3] 通知静音: 关闭提示音与振动, 不影响状态栏常驻图标
    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/NotificationChannel;->setSound(Landroid/net/Uri;Landroid/media/AudioAttributes;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/NotificationChannel;->enableVibration(Z)V

    .line 48
    const-string v1, "notification"

    invoke-virtual {p0, v1}, Lcom/sillytavern/mobile/KeepAliveService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/NotificationManager;

    .line 49
    if-eqz v1, :cond_0

    invoke-virtual {v1, v0}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 50
    :catchall_0
    move-exception v0

    :cond_0
    :goto_0
    nop

    .line 52
    :cond_1
    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    .line 103
    const/4 p1, 0x0

    return-object p1
.end method

.method public onCreate()V
    .locals 4

    .line 29
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 30
    invoke-direct {p0}, Lcom/sillytavern/mobile/KeepAliveService;->createChannel()V

    .line 33
    :try_start_0
    const-string v0, "power"

    invoke-virtual {p0, v0}, Lcom/sillytavern/mobile/KeepAliveService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    .line 34
    if-eqz v0, :cond_0

    .line 35
    const-string v1, "SillyTavern::LanKeepAlive"

    const/4 v2, 0x1

    invoke-virtual {v0, v2, v1}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v0

    iput-object v0, p0, Lcom/sillytavern/mobile/KeepAliveService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    .line 36
    iget-object v0, p0, Lcom/sillytavern/mobile/KeepAliveService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/PowerManager$WakeLock;->setReferenceCounted(Z)V

    .line 37
    iget-object v0, p0, Lcom/sillytavern/mobile/KeepAliveService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->acquire()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 39
    :catchall_0
    move-exception v0

    :cond_0
    :goto_0
    nop

    # [LAN保活] 申请WiFi锁(高性能模式), 屏幕熄灭后保持WiFi不断开
    :try_start_wifi
    const-string v0, "wifi"

    invoke-virtual {p0, v0}, Lcom/sillytavern/mobile/KeepAliveService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiManager;

    if-eqz v0, :cond_wifi_done

    const-string v1, "SillyTavern::LanWifi"

    const/4 v2, 0x3

    invoke-virtual {v0, v2, v1}, Landroid/net/wifi/WifiManager;->createWifiLock(ILjava/lang/String;)Landroid/net/wifi/WifiManager$WifiLock;

    move-result-object v0

    iput-object v0, p0, Lcom/sillytavern/mobile/KeepAliveService;->wifiLock:Landroid/net/wifi/WifiManager$WifiLock;

    iget-object v0, p0, Lcom/sillytavern/mobile/KeepAliveService;->wifiLock:Landroid/net/wifi/WifiManager$WifiLock;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiManager$WifiLock;->setReferenceCounted(Z)V

    iget-object v0, p0, Lcom/sillytavern/mobile/KeepAliveService;->wifiLock:Landroid/net/wifi/WifiManager$WifiLock;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager$WifiLock;->acquire()V

    :cond_wifi_done
    :try_end_wifi
    .catchall {:try_start_wifi .. :try_end_wifi} :catchall_wifi

    goto :goto_wifi_done

    :catchall_wifi
    move-exception v0

    :goto_wifi_done
    nop

    # [LAN保活] 安排系统级Alarm心跳, 防止vivo等ROM冻结:node进程
    :try_start_alarm
    invoke-static {p0}, Lcom/sillytavern/mobile/KeepAliveAlarmReceiver;->schedule(Landroid/content/Context;)V
    :try_end_alarm
    .catchall {:try_start_alarm .. :try_end_alarm} :catchall_alarm

    :catchall_alarm
    nop

    # [LAN通知] 启动通知状态定时刷新(每1.5秒), 让准备中->已就绪自动同步到通知栏
    :try_start_ticker
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/sillytavern/mobile/KeepAliveService;->statusHandler:Landroid/os/Handler;

    new-instance v0, Lcom/sillytavern/mobile/KeepAliveService$StatusTicker;

    invoke-direct {v0, p0}, Lcom/sillytavern/mobile/KeepAliveService$StatusTicker;-><init>(Lcom/sillytavern/mobile/KeepAliveService;)V

    iput-object v0, p0, Lcom/sillytavern/mobile/KeepAliveService;->statusRunnable:Ljava/lang/Runnable;

    iget-object v0, p0, Lcom/sillytavern/mobile/KeepAliveService;->statusHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/sillytavern/mobile/KeepAliveService;->statusRunnable:Ljava/lang/Runnable;

    const-wide/16 v2, 0xbb8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_ticker
    .catchall {:try_start_ticker .. :try_end_ticker} :catchall_ticker

    :catchall_ticker
    nop

    .line 40
    return-void
.end method

.method public onDestroy()V
    .locals 2

    .line 95
    :try_start_0
    iget-object v0, p0, Lcom/sillytavern/mobile/KeepAliveService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sillytavern/mobile/KeepAliveService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sillytavern/mobile/KeepAliveService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 96
    :catchall_0
    move-exception v0

    :cond_0
    :goto_0
    nop

    # [LAN保活] 释放WiFi锁
    :try_start_wifi
    iget-object v0, p0, Lcom/sillytavern/mobile/KeepAliveService;->wifiLock:Landroid/net/wifi/WifiManager$WifiLock;

    if-eqz v0, :cond_wifi_done

    iget-object v0, p0, Lcom/sillytavern/mobile/KeepAliveService;->wifiLock:Landroid/net/wifi/WifiManager$WifiLock;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager$WifiLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_wifi_done

    iget-object v0, p0, Lcom/sillytavern/mobile/KeepAliveService;->wifiLock:Landroid/net/wifi/WifiManager$WifiLock;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager$WifiLock;->release()V
    :try_end_wifi
    .catchall {:try_start_wifi .. :try_end_wifi} :catchall_wifi

    :cond_wifi_done
    goto :goto_wifi_done

    :catchall_wifi
    move-exception v0

    :goto_wifi_done
    nop

    .line 97
    const/4 v0, 0x1

    :try_start_1
    invoke-virtual {p0, v0}, Lcom/sillytavern/mobile/KeepAliveService;->stopForeground(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    .line 98
    :goto_1
    # [LAN保活] 停止时取消Alarm心跳, 避免停止后被重新唤醒
    :try_start_alarm
    invoke-static {p0}, Lcom/sillytavern/mobile/KeepAliveAlarmReceiver;->cancel(Landroid/content/Context;)V
    :try_end_alarm
    .catchall {:try_start_alarm .. :try_end_alarm} :catchall_alarm

    :catchall_alarm
    nop

    # [LAN通知] 取消通知状态定时刷新
    :try_start_ticker
    iget-object v0, p0, Lcom/sillytavern/mobile/KeepAliveService;->statusHandler:Landroid/os/Handler;

    if-eqz v0, :cond_ticker_cancel_done

    iget-object v1, p0, Lcom/sillytavern/mobile/KeepAliveService;->statusRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_ticker_cancel_done
    :try_end_ticker
    .catchall {:try_start_ticker .. :try_end_ticker} :catchall_ticker

    :catchall_ticker
    nop

    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    .line 99
    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 4

    # [LAN总闸] LAN关闭: 取消心跳+移除通知+自我停止, 不显示状态栏通知
    # 注意分支方向: 为 true 必须落进 cond_lan_on 正常路径, 否则会把刚显示的通知立刻移除
    invoke-direct {p0}, Lcom/sillytavern/mobile/KeepAliveService;->isLanEnabled()Z

    move-result v0

    if-nez v0, :cond_lan_on

    invoke-static {p0}, Lcom/sillytavern/mobile/KeepAliveAlarmReceiver;->cancel(Landroid/content/Context;)V

    # [防崩溃] startForegroundService 启动后 5 秒内必须 startForeground, 否则系统抛
    # ForegroundServiceDidNotStartInTimeException。这里立即用两参版本 startForeground 满足约束:
    # 三参版本传入 type 会因 manifest 未声明 foregroundServiceType(属性=0)而抛 IllegalArgumentException,
    # 故只用两参版本(不传 type)。随后 stopForeground 移除通知, LAN 关闭时用户看不到。
    invoke-direct {p0}, Lcom/sillytavern/mobile/KeepAliveService;->buildNotification()Landroid/app/Notification;

    move-result-object v1

    const/16 v2, 0x3e9

    :try_start_off
    invoke-virtual {p0, v2, v1}, Lcom/sillytavern/mobile/KeepAliveService;->startForeground(ILandroid/app/Notification;)V
    :try_end_off
    .catchall {:try_start_off .. :try_end_off} :catchall_off

    :goto_off_started
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/sillytavern/mobile/KeepAliveService;->stopForeground(I)V

    invoke-virtual {p0}, Lcom/sillytavern/mobile/KeepAliveService;->stopSelf()V

    const/4 v0, 0x0

    return v0

    :catchall_off
    move-exception v3

    goto :goto_off_started

    :cond_lan_on
    # [LAN地址] 从 Intent 读取访问地址并保存，供通知内容显示
    if-eqz p1, :cond_no_url

    const-string v0, "lan_url"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sillytavern/mobile/KeepAliveService;->lanUrl:Ljava/lang/String;

    :cond_no_url
    .line 77
    invoke-direct {p0}, Lcom/sillytavern/mobile/KeepAliveService;->buildNotification()Landroid/app/Notification;

    move-result-object p1

    .line 79
    const/16 p2, 0x3e9

    # [FGS类型修复] 统一用两参 startForeground: manifest已声明foregroundServiceType=specialUse,
    # 系统会自动采用manifest声明的类型。避免三参传0x40000000导致的type子集校验崩溃。
    :try_start_0
    invoke-virtual {p0, p2, p1}, Lcom/sillytavern/mobile/KeepAliveService;->startForeground(ILandroid/app/Notification;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 88
    :goto_0
    goto :goto_1

    .line 85
    :catchall_0
    move-exception p3

    .line 87
    :try_start_1
    invoke-virtual {p0, p2, p1}, Lcom/sillytavern/mobile/KeepAliveService;->startForeground(ILandroid/app/Notification;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    .line 89
    :goto_1
    const/4 p1, 0x1

    return p1
.end method
