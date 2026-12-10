.class final Lcom/sillytavern/mobile/HomeActivity$confirmFactoryReset$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "HomeActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sillytavern/mobile/HomeActivity$confirmFactoryReset$1;->invoke(I)V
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
.method public static synthetic $r8$lambda$TyBbj82dgbGVdycFhFo9_4BOyYI(Lcom/sillytavern/mobile/HomeActivity;)V
    .locals 0

    invoke-static {p0}, Lcom/sillytavern/mobile/HomeActivity$confirmFactoryReset$1$1;->invoke$lambda$0(Lcom/sillytavern/mobile/HomeActivity;)V

    return-void
.end method

.method constructor <init>(Lcom/sillytavern/mobile/HomeActivity;)V
    .locals 1

    iput-object p1, p0, Lcom/sillytavern/mobile/HomeActivity$confirmFactoryReset$1$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method

.method private static final invoke$lambda$0(Lcom/sillytavern/mobile/HomeActivity;)V
    .locals 5
    .param p0, "this$0"    # Lcom/sillytavern/mobile/HomeActivity;

    const-string v0, "\u5b8c\u5168\u91cd\u7f6e"

    const-string v1, "this$0"

    invoke-static {p0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1575
    nop

    .line 1576
    :try_start_0
    invoke-static {p0}, Lcom/sillytavern/mobile/HomeActivity;->access$bridge2(Lcom/sillytavern/mobile/HomeActivity;)Lcom/sillytavern/mobile/HomeBridge;

    move-result-object v1

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v1}, Lcom/sillytavern/mobile/HomeBridge;->factoryReset()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/sillytavern/mobile/HomeActivity;->access$parse(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 1577
    .local v1, "r":Lorg/json/JSONObject;
    const-string v2, "msg"

    const-string v3, "\u5df2\u91cd\u7f6e"

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "optString(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0, v0, v2}, Lcom/sillytavern/mobile/HomeActivity;->access$showResult(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1579
    :try_start_1
    new-instance v2, Ljava/io/File;

    invoke-static {p0}, Lcom/sillytavern/mobile/HomeActivity;->access$getRuntimeBase$p(Lcom/sillytavern/mobile/HomeActivity;)Ljava/io/File;

    move-result-object v3

    const-string v4, "boot_status.json"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->delete()Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    .line 1580
    :goto_0
    :try_start_2
    invoke-static {p0}, Lcom/sillytavern/mobile/HomeActivity;->access$refreshStatus(Lcom/sillytavern/mobile/HomeActivity;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .end local v1    # "r":Lorg/json/JSONObject;
    goto :goto_1

    .line 1581
    :catchall_1
    move-exception v1

    .local v1, "t":Ljava/lang/Throwable;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u91cd\u7f6e\u5931\u8d25\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v0, v2}, Lcom/sillytavern/mobile/HomeActivity;->access$showResult(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 1582
    .end local v1    # "t":Ljava/lang/Throwable;
    :goto_1
    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 1572
    move-object v0, p1

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sillytavern/mobile/HomeActivity$confirmFactoryReset$1$1;->invoke(I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(I)V
    .locals 2

    .line 1574
    iget-object p1, p0, Lcom/sillytavern/mobile/HomeActivity$confirmFactoryReset$1$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {p1}, Lcom/sillytavern/mobile/HomeActivity;->access$getUi$p(Lcom/sillytavern/mobile/HomeActivity;)Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lcom/sillytavern/mobile/HomeActivity$confirmFactoryReset$1$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    new-instance v1, Lcom/sillytavern/mobile/HomeActivity$confirmFactoryReset$1$1$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0}, Lcom/sillytavern/mobile/HomeActivity$confirmFactoryReset$1$1$$ExternalSyntheticLambda0;-><init>(Lcom/sillytavern/mobile/HomeActivity;)V

    invoke-virtual {p1, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1583
    return-void
.end method
