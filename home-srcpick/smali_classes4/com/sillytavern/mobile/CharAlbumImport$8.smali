.class Lcom/sillytavern/mobile/CharAlbumImport$8;
.super Ljava/lang/Object;
.source "CharAlbumImport.java"

# interfaces
.implements Landroid/content/DialogInterface$OnMultiChoiceClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sillytavern/mobile/CharAlbumImport;->showDeleteMenu(Landroid/app/Activity;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$sel:[Z


# direct methods
.method constructor <init>([Z)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 843
    iput-object p1, p0, Lcom/sillytavern/mobile/CharAlbumImport$8;->val$sel:[Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;IZ)V
    .registers 4

    .line 846
    iget-object p1, p0, Lcom/sillytavern/mobile/CharAlbumImport$8;->val$sel:[Z

    aput-boolean p3, p1, p2

    .line 847
    return-void
.end method
