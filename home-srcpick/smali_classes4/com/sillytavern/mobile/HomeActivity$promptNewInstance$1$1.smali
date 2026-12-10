.class final Lcom/sillytavern/mobile/HomeActivity$promptNewInstance$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "HomeActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sillytavern/mobile/HomeActivity$promptNewInstance$1;->invoke(Ljava/lang/String;)V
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
.field final synthetic $name:Ljava/lang/String;

.field final synthetic this$0:Lcom/sillytavern/mobile/HomeActivity;


# direct methods
.method constructor <init>(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;)V
    .locals 1

    iput-object p1, p0, Lcom/sillytavern/mobile/HomeActivity$promptNewInstance$1$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    iput-object p2, p0, Lcom/sillytavern/mobile/HomeActivity$promptNewInstance$1$1;->$name:Ljava/lang/String;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 615
    move-object v0, p1

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sillytavern/mobile/HomeActivity$promptNewInstance$1$1;->invoke(I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(I)V
    .locals 4
    .param p1, "w"    # I

    .line 617
    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    const-string v0, "full"

    goto :goto_0

    :cond_0
    const-string v0, "slim"

    .line 618
    .local v0, "variant":Ljava/lang/String;
    :goto_0
    iget-object v1, p0, Lcom/sillytavern/mobile/HomeActivity$promptNewInstance$1$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v1}, Lcom/sillytavern/mobile/HomeActivity;->access$getRuntimeBase$p(Lcom/sillytavern/mobile/HomeActivity;)Ljava/io/File;

    move-result-object v1

    iget-object v2, p0, Lcom/sillytavern/mobile/HomeActivity$promptNewInstance$1$1;->$name:Ljava/lang/String;

    invoke-static {v1, v2, v0}, Lcom/sillytavern/mobile/RuntimePaths;->createInstance(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 619
    .local v1, "id":Ljava/lang/String;
    if-nez v1, :cond_1

    iget-object v2, p0, Lcom/sillytavern/mobile/HomeActivity$promptNewInstance$1$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    const-string v3, "\u521b\u5efa\u5931\u8d25"

    invoke-static {v2, v3}, Lcom/sillytavern/mobile/HomeActivity;->access$toast(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;)V

    return-void

    .line 620
    :cond_1
    iget-object v2, p0, Lcom/sillytavern/mobile/HomeActivity$promptNewInstance$1$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v2, v1, v0}, Lcom/sillytavern/mobile/HomeActivity;->access$activateInstance(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 621
    return-void
.end method
