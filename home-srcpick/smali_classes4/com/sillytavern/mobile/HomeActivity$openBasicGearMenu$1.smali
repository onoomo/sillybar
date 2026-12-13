.class final Lcom/sillytavern/mobile/HomeActivity$openBasicGearMenu$1;
.super Lkotlin/jvm/internal/Lambda;
.source "HomeActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;

# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sillytavern/mobile/HomeActivity;->openBasicGearMenu()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Ljava/lang/Integer;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

# instance fields
.field final synthetic this$0:Lcom/sillytavern/mobile/HomeActivity;

# direct methods
.method constructor <init>(Lcom/sillytavern/mobile/HomeActivity;)V
    .locals 1

    iput-object p1, p0, Lcom/sillytavern/mobile/HomeActivity$openBasicGearMenu$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method

# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    move-object v0, p1

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sillytavern/mobile/HomeActivity$openBasicGearMenu$1;->invoke(I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(I)V
    .locals 2
    .param p1, "index"    # I

    iget-object v0, p0, Lcom/sillytavern/mobile/HomeActivity$openBasicGearMenu$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    const/4 v1, 0x0

    if-eq p1, v1, :cond_off
    const/4 v1, 0x1
    if-eq p1, v1, :cond_restore

    # index 2 -> 还原(退出基础模式)
    invoke-virtual {v0}, Lcom/sillytavern/mobile/HomeActivity;->toggleBasicMode()V
    return-void

    :cond_off
    # index 0 -> 开启局域网: 复用 LAN 入口的"提栈+延迟弹窗"机制(LanMenuOpener),
    # 弹出完整局域网配置弹窗(开关/用户名/密码/端口), 保证输入框能拿到焦点、输入法可弹出。
    # 直接调 openLanMenu 会因透明预热 MainActivity 持有窗口焦点导致输入法被丢弃。
    new-instance v1, Lcom/sillytavern/mobile/HomeActivity$buildLanSection$1;
    invoke-direct {v1, v0}, Lcom/sillytavern/mobile/HomeActivity$buildLanSection$1;-><init>(Lcom/sillytavern/mobile/HomeActivity;)V
    invoke-virtual {v1}, Lcom/sillytavern/mobile/HomeActivity$buildLanSection$1;->invoke()V
    return-void

    :cond_restore
    # index 1 -> 关闭局域网
    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Lcom/sillytavern/mobile/HomeActivity;->setLanEnabledSimple(Z)V
    return-void
.end method
