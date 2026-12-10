.class final Lcom/sillytavern/mobile/HomeActivity$promptAddExtension$1;
.super Lkotlin/jvm/internal/Lambda;
.source "HomeActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sillytavern/mobile/HomeActivity;->promptAddExtension()V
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
        "rawUrl",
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

    iput-object p1, p0, Lcom/sillytavern/mobile/HomeActivity$promptAddExtension$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 1894
    move-object v0, p1

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/sillytavern/mobile/HomeActivity$promptAddExtension$1;->invoke(Ljava/lang/String;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Ljava/lang/String;)V
    .locals 10
    .param p1, "rawUrl"    # Ljava/lang/String;

    const-string v0, "rawUrl"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1897
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1898
    .local v0, "url":Ljava/lang/String;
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

    iget-object v1, p0, Lcom/sillytavern/mobile/HomeActivity$promptAddExtension$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    const-string v2, "\u5730\u5740\u4e0d\u80fd\u4e3a\u7a7a"

    invoke-static {v1, v2}, Lcom/sillytavern/mobile/HomeActivity;->access$toast(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;)V

    return-void

    .line 1899
    :cond_1
    iget-object v3, p0, Lcom/sillytavern/mobile/HomeActivity$promptAddExtension$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    .line 1900
    nop

    .line 1901
    nop

    .line 1899
    new-instance v1, Lcom/sillytavern/mobile/HomeActivity$promptAddExtension$1$1;

    iget-object v2, p0, Lcom/sillytavern/mobile/HomeActivity$promptAddExtension$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-direct {v1, v2, v0}, Lcom/sillytavern/mobile/HomeActivity$promptAddExtension$1$1;-><init>(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;)V

    move-object v9, v1

    check-cast v9, Lkotlin/jvm/functions/Function1;

    const-string v4, "\u6dfb\u52a0\u6269\u5c55 \u00b7 2/2"

    const-string v5, "\u7ed9\u6269\u5c55\u8d77\u4e00\u4e2a\u82f1\u6587\u76ee\u5f55\u540d\uff08\u53ea\u7528\u5b57\u6bcd\u3001\u6570\u5b57\u3001\u6a2a\u7ebf\u3001\u4e0b\u5212\u7ebf\uff09\uff0c\u88c5\u597d\u540e\u91cd\u542f\u751f\u6548\u3002"

    const-string v6, "\u5982 my-extension"

    const-string v7, ""

    const-string v8, "\u5b89\u88c5"

    invoke-static/range {v3 .. v9}, Lcom/sillytavern/mobile/HomeActivity;->access$inputSheet(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;)V

    .line 1918
    return-void
.end method
