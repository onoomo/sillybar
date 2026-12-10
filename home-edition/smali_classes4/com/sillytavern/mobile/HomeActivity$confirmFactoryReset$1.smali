.class final Lcom/sillytavern/mobile/HomeActivity$confirmFactoryReset$1;
.super Lkotlin/jvm/internal/Lambda;
.source "HomeActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sillytavern/mobile/HomeActivity;->confirmFactoryReset()V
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

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n\u00a2\u0006\u0002\u0008\u0004"
    }
    d2 = {
        "<anonymous>",
        "",
        "<anonymous parameter 0>",
        "",
        "invoke"
    }
    k = 0x3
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
    .locals 1

    iput-object p1, p0, Lcom/sillytavern/mobile/HomeActivity$confirmFactoryReset$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 1569
    move-object v0, p1

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sillytavern/mobile/HomeActivity$confirmFactoryReset$1;->invoke(I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(I)V
    .locals 6

    .line 1572
    iget-object v0, p0, Lcom/sillytavern/mobile/HomeActivity$confirmFactoryReset$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    .line 1573
    const-string p1, "\u6e05\u9664\u5e76\u91cd\u7f6e"

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object v3

    .line 1572
    new-instance p1, Lcom/sillytavern/mobile/HomeActivity$confirmFactoryReset$1$1;

    iget-object v1, p0, Lcom/sillytavern/mobile/HomeActivity$confirmFactoryReset$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-direct {p1, v1}, Lcom/sillytavern/mobile/HomeActivity$confirmFactoryReset$1$1;-><init>(Lcom/sillytavern/mobile/HomeActivity;)V

    move-object v5, p1

    check-cast v5, Lkotlin/jvm/functions/Function1;

    const-string v1, "\u518d\u6b21\u786e\u8ba4"

    const-string v2, "\u771f\u7684\u8981\u6e05\u9664\u5168\u90e8\u6570\u636e\u5417\uff1f\u8fd9\u662f\u6700\u540e\u4e00\u6b21\u786e\u8ba4\u3002"

    const/4 v4, 0x0

    invoke-static/range {v0 .. v5}, Lcom/sillytavern/mobile/HomeActivity;->access$sheet(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;ILkotlin/jvm/functions/Function1;)V

    .line 1584
    return-void
.end method
