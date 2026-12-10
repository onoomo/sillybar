.class public final Lcom/sillytavern/mobile/HomeActivity$maybeAutoLoadAfterSwitch$1;
.super Ljava/lang/Object;
.source "HomeActivity.kt"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sillytavern/mobile/HomeActivity;->maybeAutoLoadAfterSwitch(J)V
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
        "com/sillytavern/mobile/HomeActivity$maybeAutoLoadAfterSwitch$1",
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
.field final synthetic this$0:Lcom/sillytavern/mobile/HomeActivity;


# direct methods
.method constructor <init>(Lcom/sillytavern/mobile/HomeActivity;)V
    .locals 0
    .param p1, "$receiver"    # Lcom/sillytavern/mobile/HomeActivity;

    iput-object p1, p0, Lcom/sillytavern/mobile/HomeActivity$maybeAutoLoadAfterSwitch$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    .line 1087
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1090
    iget-object v0, p0, Lcom/sillytavern/mobile/HomeActivity$maybeAutoLoadAfterSwitch$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v0}, Lcom/sillytavern/mobile/HomeActivity;->access$getPrefs$p(Lcom/sillytavern/mobile/HomeActivity;)Landroid/content/SharedPreferences;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/sillytavern/mobile/HomeActivity$maybeAutoLoadAfterSwitch$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v2}, Lcom/sillytavern/mobile/HomeActivity;->access$getPREF_AUTO_LOAD_AFTER_SWITCH$p(Lcom/sillytavern/mobile/HomeActivity;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    :cond_0
    if-nez v1, :cond_1

    return-void

    .line 1091
    :cond_1
    :try_start_0
    iget-object v0, p0, Lcom/sillytavern/mobile/HomeActivity$maybeAutoLoadAfterSwitch$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v0}, Lcom/sillytavern/mobile/HomeActivity;->access$launchRuntimeBackground(Lcom/sillytavern/mobile/HomeActivity;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 1092
    :goto_0
    return-void
.end method
