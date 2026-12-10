.class public final Lcom/sillytavern/mobile/HomeActivity$startRuntimeTicker$1;
.super Ljava/lang/Object;
.source "HomeActivity.kt"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sillytavern/mobile/HomeActivity;->startRuntimeTicker(Lorg/json/JSONObject;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000f\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H\u0016"
    }
    d2 = {
        "com/sillytavern/mobile/HomeActivity$startRuntimeTicker$1",
        "Ljava/lang/Runnable;",
        "run",
        ""
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $st:Lorg/json/JSONObject;

.field final synthetic this$0:Lcom/sillytavern/mobile/HomeActivity;


# direct methods
.method constructor <init>(Lcom/sillytavern/mobile/HomeActivity;Lorg/json/JSONObject;)V
    .locals 0
    .param p1, "$receiver"    # Lcom/sillytavern/mobile/HomeActivity;
    .param p2, "$st"    # Lorg/json/JSONObject;

    iput-object p1, p0, Lcom/sillytavern/mobile/HomeActivity$startRuntimeTicker$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    iput-object p2, p0, Lcom/sillytavern/mobile/HomeActivity$startRuntimeTicker$1;->$st:Lorg/json/JSONObject;

    .line 1272
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 1275
    iget-object v0, p0, Lcom/sillytavern/mobile/HomeActivity$startRuntimeTicker$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v0}, Lcom/sillytavern/mobile/HomeActivity;->access$getBootTickerRunning$p(Lcom/sillytavern/mobile/HomeActivity;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/sillytavern/mobile/HomeActivity$startRuntimeTicker$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v0}, Lcom/sillytavern/mobile/HomeActivity;->access$getDownloadInProgress$p(Lcom/sillytavern/mobile/HomeActivity;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/sillytavern/mobile/HomeActivity$startRuntimeTicker$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v0}, Lcom/sillytavern/mobile/HomeActivity;->access$getBootPolling$p(Lcom/sillytavern/mobile/HomeActivity;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 1276
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/sillytavern/mobile/HomeActivity$startRuntimeTicker$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v0}, Lcom/sillytavern/mobile/HomeActivity;->access$getStatusDetail$p(Lcom/sillytavern/mobile/HomeActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/sillytavern/mobile/HomeActivity$startRuntimeTicker$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    iget-object v2, p0, Lcom/sillytavern/mobile/HomeActivity$startRuntimeTicker$1;->$st:Lorg/json/JSONObject;

    invoke-static {v1, v2}, Lcom/sillytavern/mobile/HomeActivity;->access$runtimeDetail(Lcom/sillytavern/mobile/HomeActivity;Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 1277
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/sillytavern/mobile/HomeActivity$startRuntimeTicker$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v0}, Lcom/sillytavern/mobile/HomeActivity;->access$getBootHandler$p(Lcom/sillytavern/mobile/HomeActivity;)Landroid/os/Handler;

    move-result-object v0

    move-object v1, p0

    check-cast v1, Ljava/lang/Runnable;

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1278
    return-void

    .line 1275
    :cond_2
    :goto_1
    return-void
.end method
