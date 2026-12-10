.class final Lcom/sillytavern/mobile/HomeActivity$openRescueMenu$1;
.super Lkotlin/jvm/internal/Lambda;
.source "HomeActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sillytavern/mobile/HomeActivity;->openRescueMenu()V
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
.field final synthetic $scopes:[Ljava/lang/String;

.field final synthetic this$0:Lcom/sillytavern/mobile/HomeActivity;


# direct methods
.method public static synthetic $r8$lambda$vxT5DiFNG_PDyT5PnI3z9qngPHE(Lcom/sillytavern/mobile/HomeActivity;[Ljava/lang/String;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/sillytavern/mobile/HomeActivity$openRescueMenu$1;->invoke$lambda$0(Lcom/sillytavern/mobile/HomeActivity;[Ljava/lang/String;I)V

    return-void
.end method

.method constructor <init>(Lcom/sillytavern/mobile/HomeActivity;[Ljava/lang/String;)V
    .locals 1

    iput-object p1, p0, Lcom/sillytavern/mobile/HomeActivity$openRescueMenu$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    iput-object p2, p0, Lcom/sillytavern/mobile/HomeActivity$openRescueMenu$1;->$scopes:[Ljava/lang/String;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method

.method private static final invoke$lambda$0(Lcom/sillytavern/mobile/HomeActivity;[Ljava/lang/String;I)V
    .locals 4
    .param p0, "this$0"    # Lcom/sillytavern/mobile/HomeActivity;
    .param p1, "$scopes"    # [Ljava/lang/String;
    .param p2, "$which"    # I

    const-string v0, "\u6551\u63f4\u5b58\u6863"

    const-string v1, "this$0"

    invoke-static {p0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "$scopes"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1545
    nop

    .line 1546
    :try_start_0
    invoke-static {p0}, Lcom/sillytavern/mobile/HomeActivity;->access$bridge2(Lcom/sillytavern/mobile/HomeActivity;)Lcom/sillytavern/mobile/HomeBridge;

    move-result-object v1

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    aget-object v2, p1, p2

    invoke-virtual {v1, v2}, Lcom/sillytavern/mobile/HomeBridge;->rescue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/sillytavern/mobile/HomeActivity;->access$parse(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 1547
    .local v1, "r":Lorg/json/JSONObject;
    const-string v2, "ok"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1548
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u5df2\u5bfc\u51fa\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "where"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const v3, 0xff08

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "sizeText"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const v3, 0xff09

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    .line 1549
    :cond_0
    const-string v2, "msg"

    const-string v3, "\u5bfc\u51fa\u5931\u8d25"

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1547
    :goto_0
    nop

    .line 1550
    .local v2, "msg":Ljava/lang/String;
    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {p0, v0, v2}, Lcom/sillytavern/mobile/HomeActivity;->access$showResult(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .end local v1    # "r":Lorg/json/JSONObject;
    .end local v2    # "msg":Ljava/lang/String;
    goto :goto_1

    .line 1551
    :catchall_0
    move-exception v1

    .local v1, "t":Ljava/lang/Throwable;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u5bfc\u51fa\u5931\u8d25\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v0, v2}, Lcom/sillytavern/mobile/HomeActivity;->access$showResult(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 1552
    .end local v1    # "t":Ljava/lang/Throwable;
    :goto_1
    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 1543
    move-object v0, p1

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sillytavern/mobile/HomeActivity$openRescueMenu$1;->invoke(I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(I)V
    .locals 4
    .param p1, "which"    # I

    .line 1544
    iget-object v0, p0, Lcom/sillytavern/mobile/HomeActivity$openRescueMenu$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v0}, Lcom/sillytavern/mobile/HomeActivity;->access$getUi$p(Lcom/sillytavern/mobile/HomeActivity;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/sillytavern/mobile/HomeActivity$openRescueMenu$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    iget-object v2, p0, Lcom/sillytavern/mobile/HomeActivity$openRescueMenu$1;->$scopes:[Ljava/lang/String;

    new-instance v3, Lcom/sillytavern/mobile/HomeActivity$openRescueMenu$1$$ExternalSyntheticLambda0;

    invoke-direct {v3, v1, v2, p1}, Lcom/sillytavern/mobile/HomeActivity$openRescueMenu$1$$ExternalSyntheticLambda0;-><init>(Lcom/sillytavern/mobile/HomeActivity;[Ljava/lang/String;I)V

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1553
    return-void
.end method
