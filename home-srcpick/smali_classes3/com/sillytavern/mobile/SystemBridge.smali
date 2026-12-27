.class public final Lcom/sillytavern/mobile/SystemBridge;
.super Ljava/lang/Object;
.source "SystemBridge.java"


# static fields
.field private static final DEBUG_FILE:Ljava/lang/String; = "/storage/emulated/0/Android/data/com.sillytavern.mobile/intent_debug.txt"

.field private static wakeLock:Landroid/os/PowerManager$WakeLock;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static applyCutoutInset(Landroid/view/View;I)V
    .locals 5

    .line 39
    :try_start_0
    const-string v0, "android.view.View$OnApplyWindowInsetsListener"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 40
    new-instance v1, Lcom/sillytavern/mobile/SystemBridge$1;

    invoke-direct {v1, p0, p1}, Lcom/sillytavern/mobile/SystemBridge$1;-><init>(Landroid/view/View;I)V

    .line 84
    nop

    .line 85
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p1

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    .line 84
    invoke-static {p1, v3, v1}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object p1

    .line 86
    const-class v1, Landroid/view/View;

    const-string v3, "setOnApplyWindowInsetsListener"

    new-array v2, v2, [Ljava/lang/Class;

    aput-object v0, v2, v4

    invoke-virtual {v1, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 87
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 90
    :try_start_1
    const-class p1, Landroid/view/View;

    const-string v0, "requestApplyInsets"

    new-array v1, v4, [Ljava/lang/Class;

    invoke-virtual {p1, v0, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 91
    new-array v0, v4, [Ljava/lang/Object;

    invoke-virtual {p1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 92
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 95
    goto :goto_1

    .line 93
    :catchall_1
    move-exception p0

    .line 96
    :goto_1
    return-void
.end method

.method public static buildLogoView(Landroid/content/Context;)Landroid/view/View;
    .locals 3

    .line 132
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    const-string v2, "st_logo.png"

    invoke-virtual {v1, v2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 135
    :try_start_1
    invoke-static {v1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 137
    :try_start_2
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 138
    nop

    .line 139
    :goto_0
    if-nez v2, :cond_0

    return-object v0

    .line 140
    :cond_0
    :try_start_3
    new-instance v1, Landroid/widget/ImageView;

    invoke-direct {v1, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 141
    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 142
    sget-object p0, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v1, p0}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 143
    const/4 p0, 0x1

    invoke-virtual {v1, p0}, Landroid/widget/ImageView;->setAdjustViewBounds(Z)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 144
    return-object v1

    .line 137
    :catchall_1
    move-exception p0

    :try_start_4
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_1

    :catchall_2
    move-exception v1

    .line 138
    :goto_1
    :try_start_5
    throw p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 145
    :catchall_3
    move-exception p0

    .line 146
    return-object v0
.end method

.method private static dbg(Ljava/lang/String;)V
    .locals 3
    # [优化2] 关闭调试日志写盘
    return-void
.end method

.method public static isBatteryExempt(Landroid/content/Context;)Z
    .locals 2

    .line 171
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "power"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/PowerManager;

    .line 172
    if-nez v1, :cond_0

    return v0

    .line 173
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Landroid/os/PowerManager;->isIgnoringBatteryOptimizations(Ljava/lang/String;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 174
    :catchall_0
    move-exception p0

    .line 175
    return v0
.end method

# ── [实时检测 v4] 多信号判定：电池白名单 / ActivityManager 后台限制 / AppOps(含 ColorOS 私有 op) ──
.method public static isFullBackgroundAllowed(Landroid/content/Context;)Z
    .locals 2

    :try_start_0
    invoke-static {p0}, Lcom/sillytavern/mobile/SystemBridge;->isBatteryExempt(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_check_restricted

    const/4 v0, 0x1

    return v0

    :cond_check_restricted
    invoke-static {p0}, Lcom/sillytavern/mobile/SystemBridge;->isBackgroundUnrestricted(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_check_ops

    const/4 v0, 0x1

    return v0

    :cond_check_ops
    invoke-static {p0}, Lcom/sillytavern/mobile/SystemBridge;->isAppOpsBgAllowed(Landroid/content/Context;)Z

    move-result v0

    return v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    const/4 v0, 0x0

    return v0
.end method

.method private static isBackgroundUnrestricted(Landroid/content/Context;)Z
    .locals 1

    :try_start_0
    const-string v0, "activity"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    if-nez v0, :cond_restricted

    invoke-virtual {v0}, Landroid/app/ActivityManager;->isBackgroundRestricted()Z

    move-result v0

    if-nez v0, :cond_unrestricted

    :cond_restricted
    const/4 v0, 0x0

    return v0

    :cond_unrestricted
    const/4 v0, 0x1

    return v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    const/4 v0, 0x0

    return v0
.end method

.method private static isAppOpsBgAllowed(Landroid/content/Context;)Z
    .locals 5

    :try_start_0
    const-string v0, "appops"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/AppOpsManager;

    if-nez v1, :cond_denied

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v2

    iget v2, v2, Landroid/content/pm/ApplicationInfo;->uid:I

    const-string v4, "run_any_in_background"

    invoke-virtual {v1, v4, v2, v3}, Landroid/app/AppOpsManager;->checkOpNoThrow(Ljava/lang/String;ILjava/lang/String;)I

    move-result v0

    # MODE_ALLOWED(0) / MODE_DEFAULT(3) 均视为未显式限制
    if-nez v0, :cond_allowed

    const/4 v4, 0x3

    if-eq v0, v4, :cond_check_coloros

    :cond_allowed
    const/4 v0, 0x1

    return v0

    :cond_check_coloros
    # ColorOS / realme UI「允许后台活动」使用私有 op 70
    sget-object v0, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sillytavern/mobile/SystemBridge;->isColorOsBrand(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_denied

    const/16 v4, 0x46

    invoke-virtual {v1, v4, v2, v3}, Landroid/app/AppOpsManager;->checkOpNoThrow(IILjava/lang/String;)I

    move-result v0

    if-nez v0, :cond_allowed

    :cond_denied
    const/4 v0, 0x0

    return v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    const/4 v0, 0x0

    return v0
.end method

.method private static isColorOsBrand(Ljava/lang/String;)Z
    .locals 4

    const/4 v0, 0x0

    :try_start_0
    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "realme"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const-string v3, "oppo"

    aput-object v3, v1, v2

    const/4 v2, 0x2

    const-string v3, "oneplus"

    aput-object v3, v1, v2

    const/4 v2, 0x0

    :goto_loop
    array-length v3, v1

    if-ge v2, v3, :cond_done

    aget-object v3, v1, v2

    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_next

    const/4 v0, 0x1

    return v0

    :cond_next
    add-int/lit8 v2, v2, 0x1

    goto :goto_loop

    :cond_done
    const/4 v0, 0x0

    return v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    const/4 v0, 0x0

    return v0
.end method

# ── [多 ROM 适配] 直达后台完全行为/自启动设置页，逐级兜底应用详情与标准电池白名单 ──
.method public static openAppBgFullSettings(Landroid/content/Context;)V
    .locals 4

    :try_start_0
    sget-object v0, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    # 小米/华为/vivo 系优先直达专用自启动/后台启动管理页
    invoke-static {v0}, Lcom/sillytavern/mobile/SystemBridge;->hasDedicatedBgPage(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_app_details

    const/4 v1, 0x6

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "com.miui.securitycenter/com.miui.permcenter.autostart.AutoStartManagementActivity"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const-string v3, "com.huawei.systemmanager/com.huawei.systemmanager.startupmgr.ui.StartupNormalAppListActivity"

    aput-object v3, v1, v2

    const/4 v2, 0x2

    const-string v3, "com.honor.systemmanager/com.honor.systemmanager.startupmgr.ui.StartupNormalAppListActivity"

    aput-object v3, v1, v2

    const/4 v2, 0x3

    const-string v3, "com.vivo.permissionmanager/com.vivo.permissionmanager.activity.BgStartUpManagerActivity"

    aput-object v3, v1, v2

    const/4 v2, 0x4

    const-string v3, "com.iqoo.secure/com.iqoo.secure.ui.phoneoptimize.BgStartUpManager"

    aput-object v3, v1, v2

    const/4 v2, 0x5

    const-string v3, "com.miui.powerkeeper/com.miui.powerkeeper.ui.HiddenAppsConfigActivity"

    aput-object v3, v1, v2

    invoke-static {p0, v1}, Lcom/sillytavern/mobile/SystemBridge;->tryStartComponents(Landroid/content/Context;[Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_app_details

    return-void

    :cond_app_details
    # realme UI / ColorOS / 一加 / 三星 / 通用: 应用详情页内含耗电管理/电池入口
    invoke-static {p0}, Lcom/sillytavern/mobile/SystemBridge;->tryStartAppDetails(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_fallback_battery

    return-void

    :cond_fallback_battery
    # 不再回落到 android.settings.IGNORE_BATTERY_OPTIMIZATION_SETTINGS 电池优化列表，
    # 该页只有应用清单，没有「允许完全后台行为」开关；这里只重试应用详情页
    invoke-static {p0}, Lcom/sillytavern/mobile/SystemBridge;->tryStartAppDetails(Landroid/content/Context;)Z

    return-void
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    invoke-static {p0}, Lcom/sillytavern/mobile/SystemBridge;->tryStartAppDetails(Landroid/content/Context;)Z

    return-void
.end method

.method private static hasDedicatedBgPage(Ljava/lang/String;)Z
    .locals 5

    :try_start_0
    const/4 v0, 0x0

    const/4 v1, 0x7

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "xiaomi"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const-string v3, "redmi"

    aput-object v3, v1, v2

    const/4 v2, 0x2

    const-string v3, "poco"

    aput-object v3, v1, v2

    const/4 v2, 0x3

    const-string v3, "huawei"

    aput-object v3, v1, v2

    const/4 v2, 0x4

    const-string v3, "honor"

    aput-object v3, v1, v2

    const/4 v2, 0x5

    const-string v3, "vivo"

    aput-object v3, v1, v2

    const/4 v2, 0x6

    const-string v3, "iqoo"

    aput-object v3, v1, v2

    array-length v2, v1

    const/4 v3, 0x0

    :goto_loop
    if-ge v3, v2, :cond_done

    aget-object v4, v1, v3

    invoke-virtual {p0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_next

    const/4 v0, 0x1

    return v0

    :cond_next
    add-int/lit8 v3, v3, 0x1

    goto :goto_loop

    :cond_done
    const/4 v0, 0x0

    return v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    const/4 v0, 0x0

    return v0
.end method

.method private static tryStartComponents(Landroid/content/Context;[Ljava/lang/String;)Z
    .locals 2

    const/4 v0, 0x0

    :goto_loop
    array-length v1, p1

    if-ge v0, v1, :cond_fail

    aget-object v1, p1, v0

    invoke-static {p0, v1}, Lcom/sillytavern/mobile/SystemBridge;->tryStartComponentSpec(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_next

    const/4 v1, 0x1

    return v1

    :cond_next
    add-int/lit8 v0, v0, 0x1

    goto :goto_loop

    :cond_fail
    const/4 v1, 0x0

    return v1
.end method

.method private static tryStartComponentSpec(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 4

    :try_start_0
    const/16 v0, 0x2f

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gez v0, :cond_fail

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Landroid/content/Intent;

    invoke-direct {v3}, Landroid/content/Intent;-><init>()V

    invoke-virtual {v3, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    # 附带 package: URI，确保显式应用详情组件定位到 SillyBar 而不是应用列表
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "package:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    const/high16 v1, 0x10000000

    invoke-virtual {v3, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {p0, v3}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    const/4 v1, 0x1

    return v1

    :cond_fail
    const/4 v1, 0x0

    return v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    const/4 v0, 0x0

    return v0
.end method

.method private static tryStartAppDetails(Landroid/content/Context;)Z
    .locals 4

    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.APPLICATION_DETAILS_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "package:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    const/4 v0, 0x1

    return v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    move-exception v3

    # 标准 ACTION_APPLICATION_DETAILS_SETTINGS 失败时尝试显式应用详情组件（带 package: URI）
    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "com.android.settings/com.android.settings.applications.InstalledAppDetails"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "com.coloros.settings.feature/com.coloros.settings.feature.appdetails.AppDetailsActivity"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "com.oplus.settings/com.oplus.settings.applications.InstalledAppDetails"

    aput-object v2, v0, v1

    invoke-static {p0, v0}, Lcom/sillytavern/mobile/SystemBridge;->tryStartComponents(Landroid/content/Context;[Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public static openBatterySettings(Landroid/content/Context;)V
    .locals 5

    .line 181
    const-string v0, "[battery] enter"

    invoke-static {v0}, Lcom/sillytavern/mobile/SystemBridge;->dbg(Ljava/lang/String;)V

    .line 182
    nop

    .line 183
    :try_start_0
    const-string v0, "power"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[battery] getSystemService FAIL "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sillytavern/mobile/SystemBridge;->dbg(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 184
    :goto_0
    nop

    .line 185
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/os/PowerManager;->isIgnoringBatteryOptimizations(Ljava/lang/String;)Z

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    move v1, v0

    goto :goto_1

    :catchall_1
    move-exception v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[battery] isIgnoring FAIL "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sillytavern/mobile/SystemBridge;->dbg(Ljava/lang/String;)V

    .line 186
    :cond_0
    :goto_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[battery] exempt="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sillytavern/mobile/SystemBridge;->dbg(Ljava/lang/String;)V

    .line 187
    const-string v0, "android.settings.IGNORE_BATTERY_OPTIMIZATION_SETTINGS"

    if-eqz v1, :cond_1

    .line 189
    :try_start_2
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 190
    const-string p0, "[battery] OK list"

    invoke-static {p0}, Lcom/sillytavern/mobile/SystemBridge;->dbg(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 191
    goto :goto_2

    :catchall_2
    move-exception p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[battery] list FAIL "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sillytavern/mobile/SystemBridge;->dbg(Ljava/lang/String;)V

    .line 192
    :goto_2
    return-void

    .line 196
    :cond_1
    :try_start_3
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.REQUEST_IGNORE_BATTERY_OPTIMIZATIONS"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 197
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "package:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 198
    invoke-virtual {p0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 199
    const-string v1, "[battery] OK request-whitelist"

    invoke-static {v1}, Lcom/sillytavern/mobile/SystemBridge;->dbg(Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 200
    return-void

    .line 201
    :catchall_3
    move-exception v1

    .line 202
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[battery] request-whitelist FAIL "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sillytavern/mobile/SystemBridge;->dbg(Ljava/lang/String;)V

    .line 206
    :try_start_4
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 207
    const-string p0, "[battery] OK fallback-list"

    invoke-static {p0}, Lcom/sillytavern/mobile/SystemBridge;->dbg(Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 210
    goto :goto_3

    .line 208
    :catchall_4
    move-exception p0

    .line 209
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[battery] fallback-list FAIL "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sillytavern/mobile/SystemBridge;->dbg(Ljava/lang/String;)V

    .line 211
    :goto_3
    return-void
.end method

.method public static setWakeLock(Landroid/content/Context;Z)V
    .locals 1

    .line 153
    :try_start_0
    const-string v0, "power"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/PowerManager;

    .line 154
    if-nez p0, :cond_0

    return-void

    .line 155
    :cond_0
    if-eqz p1, :cond_2

    .line 156
    sget-object p1, Lcom/sillytavern/mobile/SystemBridge;->wakeLock:Landroid/os/PowerManager$WakeLock;

    if-nez p1, :cond_1

    .line 157
    const-string p1, "XinMengTavern::bg"

    const/4 v0, 0x1

    invoke-virtual {p0, v0, p1}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object p0

    sput-object p0, Lcom/sillytavern/mobile/SystemBridge;->wakeLock:Landroid/os/PowerManager$WakeLock;

    .line 158
    sget-object p0, Lcom/sillytavern/mobile/SystemBridge;->wakeLock:Landroid/os/PowerManager$WakeLock;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/os/PowerManager$WakeLock;->setReferenceCounted(Z)V

    .line 160
    :cond_1
    sget-object p0, Lcom/sillytavern/mobile/SystemBridge;->wakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {p0}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result p0

    if-nez p0, :cond_3

    sget-object p0, Lcom/sillytavern/mobile/SystemBridge;->wakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {p0}, Landroid/os/PowerManager$WakeLock;->acquire()V

    goto :goto_0

    .line 162
    :cond_2
    sget-object p0, Lcom/sillytavern/mobile/SystemBridge;->wakeLock:Landroid/os/PowerManager$WakeLock;

    if-eqz p0, :cond_3

    sget-object p0, Lcom/sillytavern/mobile/SystemBridge;->wakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {p0}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result p0

    if-eqz p0, :cond_3

    sget-object p0, Lcom/sillytavern/mobile/SystemBridge;->wakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {p0}, Landroid/os/PowerManager$WakeLock;->release()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 165
    :cond_3
    :goto_0
    goto :goto_1

    .line 164
    :catchall_0
    move-exception p0

    .line 166
    :goto_1
    return-void
.end method

.method public static setWindowBgColor(Landroid/content/Context;I)V
    .locals 6

    .line 105
    if-nez p0, :cond_0

    return-void

    .line 106
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getWindow"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 107
    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 108
    if-nez p0, :cond_1

    return-void

    .line 109
    :cond_1
    const-string v0, "android.graphics.drawable.Drawable"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 110
    const-string v1, "android.graphics.drawable.ColorDrawable"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 111
    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Class;

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v4, v2

    invoke-virtual {v1, v4}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    new-array v4, v3, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v4, v2

    invoke-virtual {v1, v4}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 112
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v4, "setBackgroundDrawable"

    new-array v3, v3, [Ljava/lang/Class;

    aput-object v0, v3, v2

    invoke-virtual {v1, v4, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 113
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 114
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 115
    return-void
.end method
