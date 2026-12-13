.class final Lcom/sillytavern/mobile/HomeActivity$promptAddExtension$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "HomeActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sillytavern/mobile/HomeActivity$promptAddExtension$1;->invoke(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Ljava/lang/String;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n\u00a2\u0006\u0002\u0008\u0004"
    }
    d2 = {
        "<anonymous>",
        "",
        "rawName",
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
.field final synthetic $url:Ljava/lang/String;

.field final synthetic this$0:Lcom/sillytavern/mobile/HomeActivity;


# direct methods
.method public static synthetic $r8$lambda$YnWda31l049GOdBUeJE9W99LuFQ(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/sillytavern/mobile/HomeActivity$promptAddExtension$1$1;->invoke$lambda$2(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$g5gs87luLOf421pzPXr8aWR236M(Lorg/json/JSONObject;Lcom/sillytavern/mobile/HomeActivity;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/sillytavern/mobile/HomeActivity$promptAddExtension$1$1;->invoke$lambda$2$lambda$0(Lorg/json/JSONObject;Lcom/sillytavern/mobile/HomeActivity;)V

    return-void
.end method

.method public static synthetic $r8$lambda$teiVaQaFxl__cjf2kX4CBPuZ550(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/Throwable;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/sillytavern/mobile/HomeActivity$promptAddExtension$1$1;->invoke$lambda$2$lambda$1(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/Throwable;)V

    return-void
.end method

.method constructor <init>(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;)V
    .locals 1

    iput-object p1, p0, Lcom/sillytavern/mobile/HomeActivity$promptAddExtension$1$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    iput-object p2, p0, Lcom/sillytavern/mobile/HomeActivity$promptAddExtension$1$1;->$url:Ljava/lang/String;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method

.method private static final invoke$lambda$2(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p0, "this$0"    # Lcom/sillytavern/mobile/HomeActivity;
    .param p1, "$url"    # Ljava/lang/String;
    .param p2, "$name"    # Ljava/lang/String;

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$url"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$name"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1906
    nop

    .line 1907
    :try_start_0
    invoke-static {p0}, Lcom/sillytavern/mobile/HomeActivity;->access$getBridge$p(Lcom/sillytavern/mobile/HomeActivity;)Lcom/sillytavern/mobile/BackupBridge;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {p0}, Lcom/sillytavern/mobile/HomeActivity;->access$getRuntimeBase$p(Lcom/sillytavern/mobile/HomeActivity;)Ljava/io/File;

    move-result-object v1

    invoke-static {v0, p1, p2, v1}, Lcom/sillytavern/mobile/ExtInstaller;->install(Lcom/sillytavern/mobile/BackupBridge;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/sillytavern/mobile/HomeActivity;->access$parse(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 1908
    .local v0, "rr":Lorg/json/JSONObject;
    invoke-static {p0}, Lcom/sillytavern/mobile/HomeActivity;->access$getUi$p(Lcom/sillytavern/mobile/HomeActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/sillytavern/mobile/HomeActivity$promptAddExtension$1$1$$ExternalSyntheticLambda1;

    invoke-direct {v2, v0, p0}, Lcom/sillytavern/mobile/HomeActivity$promptAddExtension$1$1$$ExternalSyntheticLambda1;-><init>(Lorg/json/JSONObject;Lcom/sillytavern/mobile/HomeActivity;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 1913
    .end local v0    # "rr":Lorg/json/JSONObject;
    :catchall_0
    move-exception v0

    .line 1914
    .local v0, "t":Ljava/lang/Throwable;
    invoke-static {p0}, Lcom/sillytavern/mobile/HomeActivity;->access$getUi$p(Lcom/sillytavern/mobile/HomeActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/sillytavern/mobile/HomeActivity$promptAddExtension$1$1$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, v0}, Lcom/sillytavern/mobile/HomeActivity$promptAddExtension$1$1$$ExternalSyntheticLambda2;-><init>(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/Throwable;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1916
    .end local v0    # "t":Ljava/lang/Throwable;
    :goto_0
    return-void
.end method

.method private static final invoke$lambda$2$lambda$0(Lorg/json/JSONObject;Lcom/sillytavern/mobile/HomeActivity;)V
    .locals 4
    .param p0, "$rr"    # Lorg/json/JSONObject;
    .param p1, "this$0"    # Lcom/sillytavern/mobile/HomeActivity;

    const-string v0, "$rr"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "this$0"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1909
    const-string v0, "ok"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 1910
    .local v0, "ok":Z
    if-eqz v0, :cond_0

    const-string v1, "\u6dfb\u52a0\u6269\u5c55\u6210\u529f"

    goto :goto_0

    :cond_0
    const-string v1, "\u6dfb\u52a0\u6269\u5c55\u5931\u8d25"

    .line 1911
    :goto_0
    if-eqz v0, :cond_1

    const-string v2, "\u5b89\u88c5\u5b8c\u6210"

    goto :goto_1

    :cond_1
    const-string v2, "\u5b89\u88c5\u5931\u8d25"

    :goto_1
    const-string v3, "msg"

    invoke-virtual {p0, v3, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "optString(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1910
    invoke-static {p1, v1, v2}, Lcom/sillytavern/mobile/HomeActivity;->access$showResult(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 1912
    return-void
.end method

.method private static final invoke$lambda$2$lambda$1(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/Throwable;)V
    .locals 2
    .param p0, "this$0"    # Lcom/sillytavern/mobile/HomeActivity;
    .param p1, "$t"    # Ljava/lang/Throwable;

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$t"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1914
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5f02\u5e38\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u6dfb\u52a0\u6269\u5c55\u5931\u8d25"

    invoke-static {p0, v1, v0}, Lcom/sillytavern/mobile/HomeActivity;->access$showResult(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 1899
    move-object v0, p1

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/sillytavern/mobile/HomeActivity$promptAddExtension$1$1;->invoke(Ljava/lang/String;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Ljava/lang/String;)V
    .locals 5
    .param p1, "rawName"    # Ljava/lang/String;

    const-string v0, "rawName"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1902
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1903
    .local v0, "name":Ljava/lang/String;
    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-nez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/sillytavern/mobile/HomeActivity$promptAddExtension$1$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    const-string v2, "\u76ee\u5f55\u540d\u4e0d\u80fd\u4e3a\u7a7a"

    invoke-static {v1, v2}, Lcom/sillytavern/mobile/HomeActivity;->access$toast(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;)V

    return-void

    .line 1904
    :cond_1
    iget-object v1, p0, Lcom/sillytavern/mobile/HomeActivity$promptAddExtension$1$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    const-string v2, "\u6b63\u5728\u4e0b\u8f7d\u5e76\u5b89\u88c5\u6269\u5c55\u2026"

    invoke-static {v1, v2}, Lcom/sillytavern/mobile/HomeActivity;->access$toast(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;)V

    .line 1905
    new-instance v1, Ljava/lang/Thread;

    .line 1916
    iget-object v2, p0, Lcom/sillytavern/mobile/HomeActivity$promptAddExtension$1$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    iget-object v3, p0, Lcom/sillytavern/mobile/HomeActivity$promptAddExtension$1$1;->$url:Ljava/lang/String;

    new-instance v4, Lcom/sillytavern/mobile/HomeActivity$promptAddExtension$1$1$$ExternalSyntheticLambda0;

    invoke-direct {v4, v2, v3, v0}, Lcom/sillytavern/mobile/HomeActivity$promptAddExtension$1$1$$ExternalSyntheticLambda0;-><init>(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 1905
    invoke-direct {v1, v4}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1916
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 1917
    return-void
.end method
