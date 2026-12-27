.class final Lcom/sillytavern/mobile/HomeActivity$BgFullRemindListener;
.super Ljava/lang/Object;
.source "HomeActivity.kt"


# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field final synthetic this$0:Lcom/sillytavern/mobile/HomeActivity;


# direct methods
.method constructor <init>(Lcom/sillytavern/mobile/HomeActivity;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sillytavern/mobile/HomeActivity;

    iput-object p1, p0, Lcom/sillytavern/mobile/HomeActivity$BgFullRemindListener;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 1
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "which"    # I

    :try_start_0
    iget-object v0, p0, Lcom/sillytavern/mobile/HomeActivity$BgFullRemindListener;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    check-cast v0, Landroid/content/Context;

    invoke-static {v0}, Lcom/sillytavern/mobile/SystemBridge;->openAppBgFullSettings(Landroid/content/Context;)V
    return-void
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
