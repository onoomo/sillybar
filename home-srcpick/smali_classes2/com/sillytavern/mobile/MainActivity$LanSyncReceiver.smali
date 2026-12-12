.class Lcom/sillytavern/mobile/MainActivity$LanSyncReceiver;
.super Landroid/content/BroadcastReceiver;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sillytavern/mobile/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "LanSyncReceiver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sillytavern/mobile/MainActivity;


# direct methods
.method constructor <init>(Lcom/sillytavern/mobile/MainActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/sillytavern/mobile/MainActivity$LanSyncReceiver;->this$0:Lcom/sillytavern/mobile/MainActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    # [LAN通知] 首页保存 LAN 后发广播到此，触发 :node 侧重新按配置启停通知栏
    iget-object v0, p0, Lcom/sillytavern/mobile/MainActivity$LanSyncReceiver;->this$0:Lcom/sillytavern/mobile/MainActivity;

    invoke-static {v0}, Lcom/sillytavern/mobile/MainActivity;->access$800(Lcom/sillytavern/mobile/MainActivity;)V

    return-void
.end method
