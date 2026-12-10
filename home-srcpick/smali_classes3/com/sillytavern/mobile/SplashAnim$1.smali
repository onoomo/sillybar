.class Lcom/sillytavern/mobile/SplashAnim$1;
.super Ljava/lang/Object;
.source "SplashAnim.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sillytavern/mobile/SplashAnim;->animate(Landroid/widget/ImageView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field halfSpan:F

.field inited:Z

.field progress:F

.field final synthetic val$h:Landroid/os/Handler;

.field final synthetic val$view:Landroid/widget/ImageView;


# direct methods
.method constructor <init>(Landroid/widget/ImageView;Landroid/os/Handler;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 23
    iput-object p1, p0, Lcom/sillytavern/mobile/SplashAnim$1;->val$view:Landroid/widget/ImageView;

    iput-object p2, p0, Lcom/sillytavern/mobile/SplashAnim$1;->val$h:Landroid/os/Handler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/sillytavern/mobile/SplashAnim$1;->inited:Z

    .line 25
    const/4 p1, 0x0

    iput p1, p0, Lcom/sillytavern/mobile/SplashAnim$1;->halfSpan:F

    .line 26
    iput p1, p0, Lcom/sillytavern/mobile/SplashAnim$1;->progress:F

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 30
    :try_start_0
    iget-object v0, p0, Lcom/sillytavern/mobile/SplashAnim$1;->val$view:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->isShown()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 33
    :cond_0
    iget-boolean v0, p0, Lcom/sillytavern/mobile/SplashAnim$1;->inited:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/high16 v1, 0x40000000    # 2.0f

    const/4 v2, 0x0

    if-nez v0, :cond_5

    .line 34
    nop

    .line 36
    :try_start_1
    iget-object v0, p0, Lcom/sillytavern/mobile/SplashAnim$1;->val$view:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 37
    if-eqz v0, :cond_1

    .line 38
    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 39
    if-eqz v0, :cond_1

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    int-to-float v0, v0

    goto :goto_0

    .line 41
    :cond_1
    move v0, v2

    :goto_0
    :try_start_2
    iget-object v3, p0, Lcom/sillytavern/mobile/SplashAnim$1;->val$view:Landroid/widget/ImageView;

    invoke-virtual {v3}, Landroid/widget/ImageView;->getWidth()I

    move-result v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    int-to-float v3, v3

    .line 42
    goto :goto_2

    :catchall_0
    move-exception v3

    goto :goto_1

    :catchall_1
    move-exception v0

    move v0, v2

    :goto_1
    move v3, v2

    .line 44
    :goto_2
    cmpl-float v4, v0, v2

    if-lez v4, :cond_2

    goto :goto_3

    :cond_2
    const/high16 v0, 0x44870000    # 1080.0f

    .line 45
    :goto_3
    cmpl-float v4, v3, v2

    if-lez v4, :cond_3

    goto :goto_4

    :cond_3
    const/high16 v3, 0x43480000    # 200.0f

    .line 46
    :goto_4
    cmpl-float v4, v3, v0

    if-lez v4, :cond_4

    const v3, 0x3ecccccd    # 0.4f

    mul-float/2addr v3, v0

    .line 49
    :cond_4
    sub-float/2addr v0, v3

    div-float/2addr v0, v1

    :try_start_3
    iput v0, p0, Lcom/sillytavern/mobile/SplashAnim$1;->halfSpan:F

    .line 50
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sillytavern/mobile/SplashAnim$1;->inited:Z

    .line 53
    :cond_5
    iget v0, p0, Lcom/sillytavern/mobile/SplashAnim$1;->halfSpan:F

    neg-float v0, v0

    iget v3, p0, Lcom/sillytavern/mobile/SplashAnim$1;->halfSpan:F

    mul-float/2addr v3, v1

    iget v1, p0, Lcom/sillytavern/mobile/SplashAnim$1;->progress:F

    mul-float/2addr v3, v1

    add-float/2addr v0, v3

    .line 55
    iget v1, p0, Lcom/sillytavern/mobile/SplashAnim$1;->progress:F

    const/high16 v3, 0x44070000    # 540.0f

    mul-float/2addr v1, v3

    .line 56
    iget-object v3, p0, Lcom/sillytavern/mobile/SplashAnim$1;->val$view:Landroid/widget/ImageView;

    invoke-virtual {v3, v0}, Landroid/widget/ImageView;->setTranslationX(F)V

    .line 57
    iget-object v0, p0, Lcom/sillytavern/mobile/SplashAnim$1;->val$view:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setRotation(F)V

    .line 58
    iget v0, p0, Lcom/sillytavern/mobile/SplashAnim$1;->progress:F

    const v1, 0x3c449ba6    # 0.012f

    add-float/2addr v0, v1

    iput v0, p0, Lcom/sillytavern/mobile/SplashAnim$1;->progress:F

    .line 59
    iget v0, p0, Lcom/sillytavern/mobile/SplashAnim$1;->progress:F

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_6

    iput v2, p0, Lcom/sillytavern/mobile/SplashAnim$1;->progress:F
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_5

    .line 60
    :catchall_2
    move-exception v0

    :cond_6
    :goto_5
    nop

    .line 61
    iget-object v0, p0, Lcom/sillytavern/mobile/SplashAnim$1;->val$h:Landroid/os/Handler;

    const-wide/16 v1, 0x20

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 62
    return-void
.end method
