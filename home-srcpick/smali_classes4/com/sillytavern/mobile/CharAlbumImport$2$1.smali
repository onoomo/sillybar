.class Lcom/sillytavern/mobile/CharAlbumImport$2$1;
.super Ljava/lang/Object;
.source "CharAlbumImport.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sillytavern/mobile/CharAlbumImport$2;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sillytavern/mobile/CharAlbumImport$2;

.field final synthetic val$url:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/sillytavern/mobile/CharAlbumImport$2;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 99
    iput-object p1, p0, Lcom/sillytavern/mobile/CharAlbumImport$2$1;->this$0:Lcom/sillytavern/mobile/CharAlbumImport$2;

    iput-object p2, p0, Lcom/sillytavern/mobile/CharAlbumImport$2$1;->val$url:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 102
    iget-object v0, p0, Lcom/sillytavern/mobile/CharAlbumImport$2$1;->val$url:Ljava/lang/String;

    # invokes: Lcom/sillytavern/mobile/CharAlbumImport;->download(Ljava/lang/String;)[B
    invoke-static {v0}, Lcom/sillytavern/mobile/CharAlbumImport;->access$000(Ljava/lang/String;)[B

    move-result-object v0

    .line 103
    iget-object v1, p0, Lcom/sillytavern/mobile/CharAlbumImport$2$1;->this$0:Lcom/sillytavern/mobile/CharAlbumImport$2;

    iget-object v1, v1, Lcom/sillytavern/mobile/CharAlbumImport$2;->val$act:Landroid/app/Activity;

    new-instance v2, Lcom/sillytavern/mobile/CharAlbumImport$2$1$1;

    invoke-direct {v2, p0, v0}, Lcom/sillytavern/mobile/CharAlbumImport$2$1$1;-><init>(Lcom/sillytavern/mobile/CharAlbumImport$2$1;[B)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 121
    return-void
.end method
