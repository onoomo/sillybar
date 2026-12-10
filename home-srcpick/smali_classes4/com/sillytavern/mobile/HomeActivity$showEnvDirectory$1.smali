.class final Lcom/sillytavern/mobile/HomeActivity$showEnvDirectory$1;
.super Lkotlin/jvm/internal/Lambda;
.source "HomeActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sillytavern/mobile/HomeActivity;->showEnvDirectory()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function0<",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0008\n\u0000\n\u0002\u0010\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n\u00a2\u0006\u0002\u0008\u0002"
    }
    d2 = {
        "<anonymous>",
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

.field final synthetic $target:Lcom/sillytavern/mobile/HomeActivity$Inst;

.field final synthetic this$0:Lcom/sillytavern/mobile/HomeActivity;


# direct methods
.method constructor <init>(Lcom/sillytavern/mobile/HomeActivity$Inst;Ljava/lang/String;Lcom/sillytavern/mobile/HomeActivity;)V
    .locals 1

    iput-object p1, p0, Lcom/sillytavern/mobile/HomeActivity$showEnvDirectory$1;->$target:Lcom/sillytavern/mobile/HomeActivity$Inst;

    iput-object p2, p0, Lcom/sillytavern/mobile/HomeActivity$showEnvDirectory$1;->$activeId:Ljava/lang/String;

    iput-object p3, p0, Lcom/sillytavern/mobile/HomeActivity$showEnvDirectory$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 522
    invoke-virtual {p0}, Lcom/sillytavern/mobile/HomeActivity$showEnvDirectory$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 3

    .line 523
    iget-object v0, p0, Lcom/sillytavern/mobile/HomeActivity$showEnvDirectory$1;->$target:Lcom/sillytavern/mobile/HomeActivity$Inst;

    invoke-virtual {v0}, Lcom/sillytavern/mobile/HomeActivity$Inst;->getId()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/sillytavern/mobile/HomeActivity$showEnvDirectory$1;->$activeId:Ljava/lang/String;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    goto :goto_0

    .line 524
    iget-object v0, p0, Lcom/sillytavern/mobile/HomeActivity$showEnvDirectory$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5f53\u524d\u5df2\u662f\u300c"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/sillytavern/mobile/HomeActivity$showEnvDirectory$1;->$target:Lcom/sillytavern/mobile/HomeActivity$Inst;

    invoke-virtual {v2}, Lcom/sillytavern/mobile/HomeActivity$Inst;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0x300d

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sillytavern/mobile/HomeActivity;->access$toast(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;)V

    goto :goto_1

    .line 526
    :goto_0
    iget-object v0, p0, Lcom/sillytavern/mobile/HomeActivity$showEnvDirectory$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    iget-object v1, p0, Lcom/sillytavern/mobile/HomeActivity$showEnvDirectory$1;->$target:Lcom/sillytavern/mobile/HomeActivity$Inst;

    invoke-virtual {v1}, Lcom/sillytavern/mobile/HomeActivity$Inst;->getId()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/sillytavern/mobile/HomeActivity$showEnvDirectory$1;->$target:Lcom/sillytavern/mobile/HomeActivity$Inst;

    invoke-virtual {v2}, Lcom/sillytavern/mobile/HomeActivity$Inst;->getVariant()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/sillytavern/mobile/HomeActivity;->access$activateInstance(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 528
    :goto_1
    return-void
.end method
