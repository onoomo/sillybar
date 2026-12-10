.class final Lcom/sillytavern/mobile/HomeActivity$showVariantPicker$1;
.super Lkotlin/jvm/internal/Lambda;
.source "HomeActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sillytavern/mobile/HomeActivity;->showVariantPicker()V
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
        "which",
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
.field final synthetic $now:Ljava/lang/String;

.field final synthetic this$0:Lcom/sillytavern/mobile/HomeActivity;


# direct methods
.method constructor <init>(Ljava/lang/String;Lcom/sillytavern/mobile/HomeActivity;)V
    .locals 1

    iput-object p1, p0, Lcom/sillytavern/mobile/HomeActivity$showVariantPicker$1;->$now:Ljava/lang/String;

    iput-object p2, p0, Lcom/sillytavern/mobile/HomeActivity$showVariantPicker$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 650
    move-object v0, p1

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sillytavern/mobile/HomeActivity$showVariantPicker$1;->invoke(I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(I)V
    .locals 5
    .param p1, "which"    # I

    .line 651
    const/4 v0, 0x1

    const-string v1, "full"

    if-ne p1, v0, :cond_0

    move-object v0, v1

    goto :goto_0

    :cond_0
    const-string v0, "slim"

    .line 652
    .local v0, "target":Ljava/lang/String;
    :goto_0
    iget-object v2, p0, Lcom/sillytavern/mobile/HomeActivity$showVariantPicker$1;->$now:Ljava/lang/String;

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 653
    iget-object v2, p0, Lcom/sillytavern/mobile/HomeActivity$showVariantPicker$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u5df2\u7ecf\u662f"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "\u5b8c\u6574\u7248"

    goto :goto_1

    :cond_1
    const-string v1, "\u7cbe\u7b80\u7248"

    :goto_1
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/sillytavern/mobile/HomeActivity;->access$toast(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;)V

    .line 654
    return-void

    .line 656
    :cond_2
    iget-object v1, p0, Lcom/sillytavern/mobile/HomeActivity$showVariantPicker$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v1, v0}, Lcom/sillytavern/mobile/HomeActivity;->access$switchRuntimeVariant(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;)V

    .line 657
    return-void
.end method
