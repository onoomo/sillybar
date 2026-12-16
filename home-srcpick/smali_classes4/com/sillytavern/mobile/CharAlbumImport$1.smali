.class Lcom/sillytavern/mobile/CharAlbumImport$1;
.super Ljava/lang/Object;
.source "CharAlbumImport.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sillytavern/mobile/CharAlbumImport;->showImportMenu(Landroid/app/Activity;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$runtimePath:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 62
    iput-object p1, p0, Lcom/sillytavern/mobile/CharAlbumImport$1;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lcom/sillytavern/mobile/CharAlbumImport$1;->val$runtimePath:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 65
    if-nez p2, :cond_8

    .line 66
    iget-object p1, p0, Lcom/sillytavern/mobile/CharAlbumImport$1;->val$act:Landroid/app/Activity;

    invoke-static {p1}, Lcom/sillytavern/mobile/CharAlbumImport;->launch(Landroid/app/Activity;)V

    goto :goto_f

    .line 68
    :cond_8
    iget-object p1, p0, Lcom/sillytavern/mobile/CharAlbumImport$1;->val$act:Landroid/app/Activity;

    iget-object p2, p0, Lcom/sillytavern/mobile/CharAlbumImport$1;->val$runtimePath:Ljava/lang/String;

    invoke-static {p1, p2}, Lcom/sillytavern/mobile/CharAlbumImport;->promptUrl(Landroid/app/Activity;Ljava/lang/String;)V

    .line 70
    :goto_f
    return-void
.end method
