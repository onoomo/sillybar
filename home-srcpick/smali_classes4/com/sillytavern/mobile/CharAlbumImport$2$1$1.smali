.class Lcom/sillytavern/mobile/CharAlbumImport$2$1$1;
.super Ljava/lang/Object;
.source "CharAlbumImport.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sillytavern/mobile/CharAlbumImport$2$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sillytavern/mobile/CharAlbumImport$2$1;

.field final synthetic val$bytes:[B


# direct methods
.method constructor <init>(Lcom/sillytavern/mobile/CharAlbumImport$2$1;[B)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 103
    iput-object p1, p0, Lcom/sillytavern/mobile/CharAlbumImport$2$1$1;->this$1:Lcom/sillytavern/mobile/CharAlbumImport$2$1;

    iput-object p2, p0, Lcom/sillytavern/mobile/CharAlbumImport$2$1$1;->val$bytes:[B

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 106
    iget-object v0, p0, Lcom/sillytavern/mobile/CharAlbumImport$2$1$1;->val$bytes:[B

    const/4 v1, 0x0

    if-eqz v0, :cond_52

    array-length v2, v0

    const/4 v3, 0x4

    if-ge v2, v3, :cond_a

    goto :goto_52

    .line 110
    :cond_a
    # invokes: Lcom/sillytavern/mobile/CharAlbumImport;->isPng([B)Z
    invoke-static {v0}, Lcom/sillytavern/mobile/CharAlbumImport;->access$100([B)Z

    move-result v0

    if-nez v0, :cond_28

    iget-object v0, p0, Lcom/sillytavern/mobile/CharAlbumImport$2$1$1;->val$bytes:[B

    # invokes: Lcom/sillytavern/mobile/CharAlbumImport;->isJson([B)Z
    invoke-static {v0}, Lcom/sillytavern/mobile/CharAlbumImport;->access$200([B)Z

    move-result v0

    if-nez v0, :cond_28

    .line 111
    iget-object v0, p0, Lcom/sillytavern/mobile/CharAlbumImport$2$1$1;->this$1:Lcom/sillytavern/mobile/CharAlbumImport$2$1;

    iget-object v0, v0, Lcom/sillytavern/mobile/CharAlbumImport$2$1;->this$0:Lcom/sillytavern/mobile/CharAlbumImport$2;

    iget-object v0, v0, Lcom/sillytavern/mobile/CharAlbumImport$2;->val$act:Landroid/app/Activity;

    const-string v2, "\u4e0d\u652f\u6301\u7684\u683c\u5f0f\uff1a\u8bf7\u63d0\u4f9b PNG \u6216 JSON \u89d2\u8272\u5361\u76f4\u94fe"

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 112
    return-void

    .line 114
    :cond_28
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 115
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 116
    iget-object v2, p0, Lcom/sillytavern/mobile/CharAlbumImport$2$1$1;->val$bytes:[B

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 117
    iget-object v2, p0, Lcom/sillytavern/mobile/CharAlbumImport$2$1$1;->this$1:Lcom/sillytavern/mobile/CharAlbumImport$2$1;

    iget-object v2, v2, Lcom/sillytavern/mobile/CharAlbumImport$2$1;->val$url:Ljava/lang/String;

    # invokes: Lcom/sillytavern/mobile/CharAlbumImport;->nameFromUrl(Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v2}, Lcom/sillytavern/mobile/CharAlbumImport;->access$300(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 118
    iget-object v2, p0, Lcom/sillytavern/mobile/CharAlbumImport$2$1$1;->this$1:Lcom/sillytavern/mobile/CharAlbumImport$2$1;

    iget-object v2, v2, Lcom/sillytavern/mobile/CharAlbumImport$2$1;->this$0:Lcom/sillytavern/mobile/CharAlbumImport$2;

    iget-object v2, v2, Lcom/sillytavern/mobile/CharAlbumImport$2;->val$act:Landroid/app/Activity;

    iget-object v3, p0, Lcom/sillytavern/mobile/CharAlbumImport$2$1$1;->this$1:Lcom/sillytavern/mobile/CharAlbumImport$2$1;

    iget-object v3, v3, Lcom/sillytavern/mobile/CharAlbumImport$2$1;->this$0:Lcom/sillytavern/mobile/CharAlbumImport$2;

    iget-object v3, v3, Lcom/sillytavern/mobile/CharAlbumImport$2;->val$runtimePath:Ljava/lang/String;

    # invokes: Lcom/sillytavern/mobile/CharAlbumImport;->commitImports(Landroid/app/Activity;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;)V
    invoke-static {v2, v3, v0, v1}, Lcom/sillytavern/mobile/CharAlbumImport;->access$400(Landroid/app/Activity;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    .line 119
    return-void

    .line 107
    :cond_52
    :goto_52
    iget-object v0, p0, Lcom/sillytavern/mobile/CharAlbumImport$2$1$1;->this$1:Lcom/sillytavern/mobile/CharAlbumImport$2$1;

    iget-object v0, v0, Lcom/sillytavern/mobile/CharAlbumImport$2$1;->this$0:Lcom/sillytavern/mobile/CharAlbumImport$2;

    iget-object v0, v0, Lcom/sillytavern/mobile/CharAlbumImport$2;->val$act:Landroid/app/Activity;

    const-string v2, "\u4e0b\u8f7d\u5931\u8d25\uff1a\u65e0\u6cd5\u83b7\u53d6\u8be5\u7f51\u5740\u5185\u5bb9"

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 108
    return-void
.end method
