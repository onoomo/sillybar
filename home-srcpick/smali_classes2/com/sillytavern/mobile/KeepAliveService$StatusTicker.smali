.class Lcom/sillytavern/mobile/KeepAliveService$StatusTicker;
.super Ljava/lang/Object;
.source "KeepAliveService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sillytavern/mobile/KeepAliveService;
.end annotation

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic this$0:Lcom/sillytavern/mobile/KeepAliveService;


# direct methods
.method constructor <init>(Lcom/sillytavern/mobile/KeepAliveService;)V
    .locals 0

    iput-object p1, p0, Lcom/sillytavern/mobile/KeepAliveService$StatusTicker;->this$0:Lcom/sillytavern/mobile/KeepAliveService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    # 重建并刷新通知(内部会重新 postDelayed, 形成 1.5 秒周期循环)
    iget-object v0, p0, Lcom/sillytavern/mobile/KeepAliveService$StatusTicker;->this$0:Lcom/sillytavern/mobile/KeepAliveService;

    invoke-virtual {v0}, Lcom/sillytavern/mobile/KeepAliveService;->updateStatusNotification()V

    return-void
.end method
