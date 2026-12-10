.class Lcom/sillytavern/mobile/SplashProgress$1;
.super Ljava/lang/Object;
.source "SplashProgress.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sillytavern/mobile/SplashProgress;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 53
    invoke-static {}, Lcom/sillytavern/mobile/SplashProgress;->-$$Nest$sfgetrunning()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 54
    :cond_0
    invoke-static {}, Lcom/sillytavern/mobile/SplashProgress;->-$$Nest$sfgetstatusView()Landroid/widget/TextView;

    move-result-object v0

    .line 55
    invoke-static {}, Lcom/sillytavern/mobile/SplashProgress;->-$$Nest$sfgetuiHandler()Landroid/os/Handler;

    move-result-object v1

    .line 57
    const/4 v2, 0x0

    if-eqz v0, :cond_7

    if-eqz v1, :cond_7

    invoke-virtual {v0}, Landroid/widget/TextView;->isShown()Z

    move-result v3

    if-nez v3, :cond_1

    goto :goto_4

    .line 61
    :cond_1
    invoke-static {}, Lcom/sillytavern/mobile/SplashProgress;->-$$Nest$sfgetvisible()Z

    move-result v3

    if-nez v3, :cond_2

    .line 63
    :try_start_0
    const-string v2, ""

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 64
    :goto_0
    const-wide/16 v2, 0x78

    invoke-virtual {v1, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 65
    return-void

    .line 67
    :cond_2
    invoke-static {}, Lcom/sillytavern/mobile/SplashProgress;->-$$Nest$sfgetprogress()I

    move-result v3

    .line 68
    const/16 v4, 0x64

    if-le v3, v4, :cond_3

    move v3, v4

    .line 69
    :cond_3
    if-gez v3, :cond_4

    move v3, v2

    .line 70
    :cond_4
    mul-int/lit8 v5, v3, 0x10

    div-int/2addr v5, v4

    .line 71
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 72
    invoke-static {}, Lcom/sillytavern/mobile/SplashProgress;->-$$Nest$sfgetlabel()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const/16 v7, 0xa

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 73
    nop

    :goto_1
    const/16 v6, 0x10

    if-ge v2, v6, :cond_6

    .line 74
    if-ge v2, v5, :cond_5

    const/16 v6, 0x25a0

    goto :goto_2

    :cond_5
    const/16 v6, 0x25a1

    :goto_2
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 73
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 76
    :cond_6
    const/16 v2, 0x20

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0x25

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 77
    :try_start_1
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v0

    .line 78
    :goto_3
    const-wide/16 v2, 0x5a

    invoke-virtual {v1, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 79
    return-void

    .line 58
    :cond_7
    :goto_4
    invoke-static {v2}, Lcom/sillytavern/mobile/SplashProgress;->-$$Nest$sfputrunning(Z)V

    .line 59
    return-void
.end method
