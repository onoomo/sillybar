.class final Lcom/sillytavern/mobile/HomeActivity$promptDeleteInstance$1;
.super Lkotlin/jvm/internal/Lambda;
.source "HomeActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sillytavern/mobile/HomeActivity;->promptDeleteInstance(Ljava/util/List;)V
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
        "w",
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
.field final synthetic $deletable:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/sillytavern/mobile/HomeActivity$Inst;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/sillytavern/mobile/HomeActivity;


# direct methods
.method constructor <init>(Ljava/util/ArrayList;Lcom/sillytavern/mobile/HomeActivity;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/sillytavern/mobile/HomeActivity$Inst;",
            ">;",
            "Lcom/sillytavern/mobile/HomeActivity;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lcom/sillytavern/mobile/HomeActivity$promptDeleteInstance$1;->$deletable:Ljava/util/ArrayList;

    iput-object p2, p0, Lcom/sillytavern/mobile/HomeActivity$promptDeleteInstance$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 634
    move-object v0, p1

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sillytavern/mobile/HomeActivity$promptDeleteInstance$1;->invoke(I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(I)V
    .locals 5
    .param p1, "w"    # I

    .line 635
    iget-object v0, p0, Lcom/sillytavern/mobile/HomeActivity$promptDeleteInstance$1;->$deletable:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "get(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/sillytavern/mobile/HomeActivity$Inst;

    .line 636
    .local v0, "ins":Lcom/sillytavern/mobile/HomeActivity$Inst;
    iget-object v1, p0, Lcom/sillytavern/mobile/HomeActivity$promptDeleteInstance$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v1}, Lcom/sillytavern/mobile/HomeActivity;->access$getRuntimeBase$p(Lcom/sillytavern/mobile/HomeActivity;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v0}, Lcom/sillytavern/mobile/HomeActivity$Inst;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sillytavern/mobile/RuntimePaths;->deleteInstance(Ljava/io/File;Ljava/lang/String;)Z

    move-result v1

    .line 637
    .local v1, "ok":Z
    iget-object v2, p0, Lcom/sillytavern/mobile/HomeActivity$promptDeleteInstance$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    if-eqz v1, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u5df2\u5220\u9664\u300c"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Lcom/sillytavern/mobile/HomeActivity$Inst;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v4, 0x300d

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :cond_0
    const-string v3, "\u5220\u9664\u5931\u8d25"

    :goto_0
    invoke-static {v2, v3}, Lcom/sillytavern/mobile/HomeActivity;->access$toast(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;)V

    .line 638
    return-void
.end method
