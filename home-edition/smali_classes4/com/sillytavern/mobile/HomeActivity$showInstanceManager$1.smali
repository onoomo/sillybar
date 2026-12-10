.class final Lcom/sillytavern/mobile/HomeActivity$showInstanceManager$1;
.super Lkotlin/jvm/internal/Lambda;
.source "HomeActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sillytavern/mobile/HomeActivity;->showInstanceManager()V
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
.field final synthetic $activeId:Ljava/lang/String;

.field final synthetic $list:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sillytavern/mobile/HomeActivity$Inst;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/sillytavern/mobile/HomeActivity;


# direct methods
.method constructor <init>(Ljava/util/List;Ljava/lang/String;Lcom/sillytavern/mobile/HomeActivity;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sillytavern/mobile/HomeActivity$Inst;",
            ">;",
            "Ljava/lang/String;",
            "Lcom/sillytavern/mobile/HomeActivity;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lcom/sillytavern/mobile/HomeActivity$showInstanceManager$1;->$list:Ljava/util/List;

    iput-object p2, p0, Lcom/sillytavern/mobile/HomeActivity$showInstanceManager$1;->$activeId:Ljava/lang/String;

    iput-object p3, p0, Lcom/sillytavern/mobile/HomeActivity$showInstanceManager$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 592
    move-object v0, p1

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sillytavern/mobile/HomeActivity$showInstanceManager$1;->invoke(I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(I)V
    .locals 4
    .param p1, "which"    # I

    .line 593
    iget-object v0, p0, Lcom/sillytavern/mobile/HomeActivity$showInstanceManager$1;->$list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_1

    .line 594
    iget-object v0, p0, Lcom/sillytavern/mobile/HomeActivity$showInstanceManager$1;->$list:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sillytavern/mobile/HomeActivity$Inst;

    .line 595
    .local v0, "ins":Lcom/sillytavern/mobile/HomeActivity$Inst;
    invoke-virtual {v0}, Lcom/sillytavern/mobile/HomeActivity$Inst;->getId()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/sillytavern/mobile/HomeActivity$showInstanceManager$1;->$activeId:Ljava/lang/String;

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 596
    iget-object v1, p0, Lcom/sillytavern/mobile/HomeActivity$showInstanceManager$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v3, 0x300c

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Lcom/sillytavern/mobile/HomeActivity$Inst;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\u300d\u5df2\u662f\u5f53\u524d\u5b9e\u4f8b"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sillytavern/mobile/HomeActivity;->access$toast(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;)V

    goto :goto_0

    .line 598
    :cond_0
    iget-object v1, p0, Lcom/sillytavern/mobile/HomeActivity$showInstanceManager$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-virtual {v0}, Lcom/sillytavern/mobile/HomeActivity$Inst;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Lcom/sillytavern/mobile/HomeActivity$Inst;->getVariant()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v2, v3}, Lcom/sillytavern/mobile/HomeActivity;->access$activateInstance(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;Ljava/lang/String;)V

    .end local v0    # "ins":Lcom/sillytavern/mobile/HomeActivity$Inst;
    goto :goto_0

    .line 600
    :cond_1
    iget-object v0, p0, Lcom/sillytavern/mobile/HomeActivity$showInstanceManager$1;->$list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ne p1, v0, :cond_2

    .line 601
    iget-object v0, p0, Lcom/sillytavern/mobile/HomeActivity$showInstanceManager$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v0}, Lcom/sillytavern/mobile/HomeActivity;->access$promptNewInstance(Lcom/sillytavern/mobile/HomeActivity;)V

    goto :goto_0

    .line 603
    :cond_2
    iget-object v0, p0, Lcom/sillytavern/mobile/HomeActivity$showInstanceManager$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    iget-object v1, p0, Lcom/sillytavern/mobile/HomeActivity$showInstanceManager$1;->$list:Ljava/util/List;

    invoke-static {v0, v1}, Lcom/sillytavern/mobile/HomeActivity;->access$promptDeleteInstance(Lcom/sillytavern/mobile/HomeActivity;Ljava/util/List;)V

    .line 605
    :goto_0
    return-void
.end method
