.class Lcom/sillytavern/mobile/CharAlbumImport$9;
.super Ljava/lang/Object;
.source "CharAlbumImport.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sillytavern/mobile/CharAlbumImport;->confirmDelete(Landroid/app/Activity;Ljava/lang/String;Ljava/util/ArrayList;[ZZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$entries:Ljava/util/ArrayList;

.field final synthetic val$runtimePath:Ljava/lang/String;

.field final synthetic val$sel:[Z

.field final synthetic val$withWorld:Z


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/lang/String;Ljava/util/ArrayList;[ZZ)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 887
    iput-object p1, p0, Lcom/sillytavern/mobile/CharAlbumImport$9;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lcom/sillytavern/mobile/CharAlbumImport$9;->val$runtimePath:Ljava/lang/String;

    iput-object p3, p0, Lcom/sillytavern/mobile/CharAlbumImport$9;->val$entries:Ljava/util/ArrayList;

    iput-object p4, p0, Lcom/sillytavern/mobile/CharAlbumImport$9;->val$sel:[Z

    iput-boolean p5, p0, Lcom/sillytavern/mobile/CharAlbumImport$9;->val$withWorld:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 6

    .line 890
    iget-object p1, p0, Lcom/sillytavern/mobile/CharAlbumImport$9;->val$act:Landroid/app/Activity;

    iget-object p2, p0, Lcom/sillytavern/mobile/CharAlbumImport$9;->val$runtimePath:Ljava/lang/String;

    iget-object v0, p0, Lcom/sillytavern/mobile/CharAlbumImport$9;->val$entries:Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/sillytavern/mobile/CharAlbumImport$9;->val$sel:[Z

    iget-boolean v2, p0, Lcom/sillytavern/mobile/CharAlbumImport$9;->val$withWorld:Z

    # invokes: Lcom/sillytavern/mobile/CharAlbumImport;->doDelete(Landroid/app/Activity;Ljava/lang/String;Ljava/util/ArrayList;[ZZ)V
    invoke-static {p1, p2, v0, v1, v2}, Lcom/sillytavern/mobile/CharAlbumImport;->access$800(Landroid/app/Activity;Ljava/lang/String;Ljava/util/ArrayList;[ZZ)V

    .line 891
    return-void
.end method
