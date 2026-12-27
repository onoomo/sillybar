.class final Lcom/sillytavern/mobile/HomeActivity$BgFullRemindCheck;
.super Ljava/lang/Object;
.source "HomeActivity.kt"


# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic this$0:Lcom/sillytavern/mobile/HomeActivity;


# direct methods
.method constructor <init>(Lcom/sillytavern/mobile/HomeActivity;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sillytavern/mobile/HomeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/sillytavern/mobile/HomeActivity$BgFullRemindCheck;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcom/sillytavern/mobile/HomeActivity$BgFullRemindCheck;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-virtual {v0}, Lcom/sillytavern/mobile/HomeActivity;->maybeRemindFullBackground()V

    return-void
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
