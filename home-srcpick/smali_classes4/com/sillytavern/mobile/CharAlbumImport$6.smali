.class Lcom/sillytavern/mobile/CharAlbumImport$6;
.super Ljava/lang/Object;
.source "CharAlbumImport.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sillytavern/mobile/CharAlbumImport;->showDeleteMenu(Landroid/app/Activity;Ljava/lang/String;)V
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


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/lang/String;Ljava/util/ArrayList;[Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 855
    iput-object p1, p0, Lcom/sillytavern/mobile/CharAlbumImport$6;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lcom/sillytavern/mobile/CharAlbumImport$6;->val$runtimePath:Ljava/lang/String;

    iput-object p3, p0, Lcom/sillytavern/mobile/CharAlbumImport$6;->val$entries:Ljava/util/ArrayList;

    iput-object p4, p0, Lcom/sillytavern/mobile/CharAlbumImport$6;->val$sel:[Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 6

    .line 858
    iget-object p1, p0, Lcom/sillytavern/mobile/CharAlbumImport$6;->val$act:Landroid/app/Activity;

    iget-object p2, p0, Lcom/sillytavern/mobile/CharAlbumImport$6;->val$runtimePath:Ljava/lang/String;

    iget-object v0, p0, Lcom/sillytavern/mobile/CharAlbumImport$6;->val$entries:Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/sillytavern/mobile/CharAlbumImport$6;->val$sel:[Z

    const/4 v2, 0x1

    # invokes: Lcom/sillytavern/mobile/CharAlbumImport;->confirmDelete(Landroid/app/Activity;Ljava/lang/String;Ljava/util/ArrayList;[ZZ)V
    invoke-static {p1, p2, v0, v1, v2}, Lcom/sillytavern/mobile/CharAlbumImport;->access$700(Landroid/app/Activity;Ljava/lang/String;Ljava/util/ArrayList;[ZZ)V

    .line 859
    return-void
.end method
