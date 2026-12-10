.class public final Lcom/sillytavern/mobile/SplashProgress;
.super Ljava/lang/Object;
.source "SplashProgress.java"


# static fields
.field private static final CELLS:I = 0x10

.field private static final LOOP:Ljava/lang/Runnable;

.field private static volatile label:Ljava/lang/String;

.field private static volatile progress:I

.field private static volatile running:Z

.field private static volatile statusView:Landroid/widget/TextView;

.field private static volatile uiHandler:Landroid/os/Handler;

.field private static volatile visible:Z


# direct methods
.method static bridge synthetic -$$Nest$sfgetlabel()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/sillytavern/mobile/SplashProgress;->label:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetprogress()I
    .locals 1

    sget v0, Lcom/sillytavern/mobile/SplashProgress;->progress:I

    return v0
.end method

.method static bridge synthetic -$$Nest$sfgetrunning()Z
    .locals 1

    sget-boolean v0, Lcom/sillytavern/mobile/SplashProgress;->running:Z

    return v0
.end method

.method static bridge synthetic -$$Nest$sfgetstatusView()Landroid/widget/TextView;
    .locals 1

    sget-object v0, Lcom/sillytavern/mobile/SplashProgress;->statusView:Landroid/widget/TextView;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetuiHandler()Landroid/os/Handler;
    .locals 1

    sget-object v0, Lcom/sillytavern/mobile/SplashProgress;->uiHandler:Landroid/os/Handler;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetvisible()Z
    .locals 1

    sget-boolean v0, Lcom/sillytavern/mobile/SplashProgress;->visible:Z

    return v0
.end method

.method static bridge synthetic -$$Nest$sfputrunning(Z)V
    .locals 0

    sput-boolean p0, Lcom/sillytavern/mobile/SplashProgress;->running:Z

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 12
    const/4 v0, 0x0

    sput-object v0, Lcom/sillytavern/mobile/SplashProgress;->statusView:Landroid/widget/TextView;

    .line 13
    sput-object v0, Lcom/sillytavern/mobile/SplashProgress;->uiHandler:Landroid/os/Handler;

    .line 14
    const/4 v0, 0x0

    sput v0, Lcom/sillytavern/mobile/SplashProgress;->progress:I

    .line 15
    const-string v1, ""

    sput-object v1, Lcom/sillytavern/mobile/SplashProgress;->label:Ljava/lang/String;

    .line 16
    sput-boolean v0, Lcom/sillytavern/mobile/SplashProgress;->running:Z

    .line 17
    sput-boolean v0, Lcom/sillytavern/mobile/SplashProgress;->visible:Z

    .line 51
    new-instance v0, Lcom/sillytavern/mobile/SplashProgress$1;

    invoke-direct {v0}, Lcom/sillytavern/mobile/SplashProgress$1;-><init>()V

    sput-object v0, Lcom/sillytavern/mobile/SplashProgress;->LOOP:Ljava/lang/Runnable;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static attach(Landroid/os/Handler;Landroid/widget/TextView;)V
    .locals 1

    .line 24
    sput-object p0, Lcom/sillytavern/mobile/SplashProgress;->uiHandler:Landroid/os/Handler;

    .line 25
    sput-object p1, Lcom/sillytavern/mobile/SplashProgress;->statusView:Landroid/widget/TextView;

    .line 26
    const/4 p0, 0x0

    sput p0, Lcom/sillytavern/mobile/SplashProgress;->progress:I

    .line 27
    const-string v0, ""

    sput-object v0, Lcom/sillytavern/mobile/SplashProgress;->label:Ljava/lang/String;

    .line 28
    sput-boolean p0, Lcom/sillytavern/mobile/SplashProgress;->visible:Z

    .line 29
    if-eqz p1, :cond_0

    .line 30
    :try_start_0
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 32
    :cond_0
    :goto_0
    return-void
.end method

.method public static done()V
    .locals 1

    .line 48
    const/4 v0, 0x0

    sput-boolean v0, Lcom/sillytavern/mobile/SplashProgress;->visible:Z

    .line 49
    return-void
.end method

.method public static setProgress(ILjava/lang/String;)V
    .locals 2

    .line 36
    sput p0, Lcom/sillytavern/mobile/SplashProgress;->progress:I

    .line 37
    if-eqz p1, :cond_0

    sput-object p1, Lcom/sillytavern/mobile/SplashProgress;->label:Ljava/lang/String;

    .line 38
    :cond_0
    const/4 p0, 0x1

    sput-boolean p0, Lcom/sillytavern/mobile/SplashProgress;->visible:Z

    .line 39
    sget-object p1, Lcom/sillytavern/mobile/SplashProgress;->uiHandler:Landroid/os/Handler;

    .line 40
    sget-boolean v0, Lcom/sillytavern/mobile/SplashProgress;->running:Z

    if-nez v0, :cond_1

    if-eqz p1, :cond_1

    .line 41
    sput-boolean p0, Lcom/sillytavern/mobile/SplashProgress;->running:Z

    .line 42
    sget-object p0, Lcom/sillytavern/mobile/SplashProgress;->LOOP:Ljava/lang/Runnable;

    const-wide/16 v0, 0x3c

    invoke-virtual {p1, p0, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 44
    :cond_1
    return-void
.end method
