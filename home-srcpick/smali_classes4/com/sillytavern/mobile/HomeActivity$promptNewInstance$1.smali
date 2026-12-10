.class final Lcom/sillytavern/mobile/HomeActivity$promptNewInstance$1;
.super Lkotlin/jvm/internal/Lambda;
.source "HomeActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sillytavern/mobile/HomeActivity;->promptNewInstance()V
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

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nHomeActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 HomeActivity.kt\ncom/sillytavern/mobile/HomeActivity$promptNewInstance$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,2627:1\n1747#2,3:2628\n*S KotlinDebug\n*F\n+ 1 HomeActivity.kt\ncom/sillytavern/mobile/HomeActivity$promptNewInstance$1\n*L\n613#1:2628,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n\u00a2\u0006\u0002\u0008\u0004"
    }
    d2 = {
        "<anonymous>",
        "",
        "name",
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

    iput-object p1, p0, Lcom/sillytavern/mobile/HomeActivity$promptNewInstance$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 610
    move-object v0, p1

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/sillytavern/mobile/HomeActivity$promptNewInstance$1;->invoke(Ljava/lang/String;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Ljava/lang/String;)V
    .locals 9
    .param p1, "name"    # Ljava/lang/String;

    const-string v0, "name"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 612
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/sillytavern/mobile/HomeActivity$promptNewInstance$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    const-string v1, "\u540d\u5b57\u4e0d\u80fd\u4e3a\u7a7a"

    invoke-static {v0, v1}, Lcom/sillytavern/mobile/HomeActivity;->access$toast(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;)V

    return-void

    .line 613
    :cond_1
    iget-object v0, p0, Lcom/sillytavern/mobile/HomeActivity$promptNewInstance$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v0}, Lcom/sillytavern/mobile/HomeActivity;->access$allInstances(Lcom/sillytavern/mobile/HomeActivity;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$any$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 2628
    .local v3, "$i$f$any":I
    instance-of v4, v0, Ljava/util/Collection;

    if-eqz v4, :cond_2

    move-object v4, v0

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_2

    move v1, v2

    goto :goto_1

    .line 2629
    :cond_2
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_3
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .local v5, "element$iv":Ljava/lang/Object;
    move-object v6, v5

    check-cast v6, Lcom/sillytavern/mobile/HomeActivity$Inst;

    .local v6, "it":Lcom/sillytavern/mobile/HomeActivity$Inst;
    const/4 v7, 0x0

    .line 613
    .local v7, "$i$a$-any-HomeActivity$promptNewInstance$1$existing$1":I
    invoke-virtual {v6}, Lcom/sillytavern/mobile/HomeActivity$Inst;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    .line 2629
    .end local v6    # "it":Lcom/sillytavern/mobile/HomeActivity$Inst;
    .end local v7    # "$i$a$-any-HomeActivity$promptNewInstance$1$existing$1":I
    if-eqz v6, :cond_3

    goto :goto_1

    .line 2630
    .end local v5    # "element$iv":Ljava/lang/Object;
    :cond_4
    move v1, v2

    .line 613
    .end local v0    # "$this$any$iv":Ljava/lang/Iterable;
    .end local v3    # "$i$f$any":I
    :goto_1
    move v0, v1

    .line 614
    .local v0, "existing":Z
    if-eqz v0, :cond_5

    iget-object v1, p0, Lcom/sillytavern/mobile/HomeActivity$promptNewInstance$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    const-string v2, "\u5df2\u6709\u540c\u540d\u5b9e\u4f8b"

    invoke-static {v1, v2}, Lcom/sillytavern/mobile/HomeActivity;->access$toast(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;)V

    return-void

    .line 615
    :cond_5
    iget-object v3, p0, Lcom/sillytavern/mobile/HomeActivity$promptNewInstance$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v2, 0x300c

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u300d\u57fa\u4e8e\u54ea\u4e2a\u7248\u672c\uff1f\n\u7cbe\u7b80\u7ea641MB\uff0c\u5b8c\u6574\u7ea681MB\uff08\u542b\u672c\u5730\u6a21\u578b\u4e0e\u8bed\u97f3\uff09\u3002"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 616
    const-string v1, "\u7cbe\u7b80\u7248 \u00b7 \u6838\u5fc3+8\u6269\u5c55"

    const-string v2, "\u5b8c\u6574\u7248 \u00b7 14\u6269\u5c55+\u672c\u5730\u6a21\u578b+\u8bed\u97f3"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v6

    .line 615
    new-instance v1, Lcom/sillytavern/mobile/HomeActivity$promptNewInstance$1$1;

    iget-object v2, p0, Lcom/sillytavern/mobile/HomeActivity$promptNewInstance$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-direct {v1, v2, p1}, Lcom/sillytavern/mobile/HomeActivity$promptNewInstance$1$1;-><init>(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;)V

    move-object v8, v1

    check-cast v8, Lkotlin/jvm/functions/Function1;

    const-string v4, "\u9009\u62e9\u8fd0\u884c\u73af\u5883"

    const/4 v7, -0x1

    invoke-static/range {v3 .. v8}, Lcom/sillytavern/mobile/HomeActivity;->access$sheet(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;ILkotlin/jvm/functions/Function1;)V

    .line 622
    return-void
.end method
