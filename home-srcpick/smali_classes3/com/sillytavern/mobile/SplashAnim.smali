.class public final Lcom/sillytavern/mobile/SplashAnim;
.super Ljava/lang/Object;
.source "SplashAnim.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static animate(Landroid/widget/ImageView;)V
    .locals 4

    .line 21
    if-nez p0, :cond_0

    return-void

    .line 22
    :cond_0
    :try_start_0
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    .line 23
    new-instance v1, Lcom/sillytavern/mobile/SplashAnim$1;

    invoke-direct {v1, p0, v0}, Lcom/sillytavern/mobile/SplashAnim$1;-><init>(Landroid/widget/ImageView;Landroid/os/Handler;)V

    const-wide/16 v2, 0x3c

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 64
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 65
    return-void
.end method
