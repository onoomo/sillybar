.class Lcom/sillytavern/mobile/CharAlbumImport$3;
.super Ljava/lang/Object;
.source "CharAlbumImport.java"

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sillytavern/mobile/CharAlbumImport;->askNext(Landroid/app/Activity;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/Map;I[I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$existing:Ljava/util/Map;

.field final synthetic val$index:I

.field final synthetic val$okCount:[I

.field final synthetic val$runtimePath:Ljava/lang/String;

.field final synthetic val$works:Ljava/util/ArrayList;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/Map;I[I)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 344
    iput-object p1, p0, Lcom/sillytavern/mobile/CharAlbumImport$3;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lcom/sillytavern/mobile/CharAlbumImport$3;->val$runtimePath:Ljava/lang/String;

    iput-object p3, p0, Lcom/sillytavern/mobile/CharAlbumImport$3;->val$works:Ljava/util/ArrayList;

    iput-object p4, p0, Lcom/sillytavern/mobile/CharAlbumImport$3;->val$existing:Ljava/util/Map;

    iput p5, p0, Lcom/sillytavern/mobile/CharAlbumImport$3;->val$index:I

    iput-object p6, p0, Lcom/sillytavern/mobile/CharAlbumImport$3;->val$okCount:[I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel(Landroid/content/DialogInterface;)V
    .registers 8

    .line 347
    iget-object v0, p0, Lcom/sillytavern/mobile/CharAlbumImport$3;->val$act:Landroid/app/Activity;

    iget-object v1, p0, Lcom/sillytavern/mobile/CharAlbumImport$3;->val$runtimePath:Ljava/lang/String;

    iget-object v2, p0, Lcom/sillytavern/mobile/CharAlbumImport$3;->val$works:Ljava/util/ArrayList;

    iget-object v3, p0, Lcom/sillytavern/mobile/CharAlbumImport$3;->val$existing:Ljava/util/Map;

    iget p1, p0, Lcom/sillytavern/mobile/CharAlbumImport$3;->val$index:I

    add-int/lit8 v4, p1, 0x1

    iget-object v5, p0, Lcom/sillytavern/mobile/CharAlbumImport$3;->val$okCount:[I

    # invokes: Lcom/sillytavern/mobile/CharAlbumImport;->askNext(Landroid/app/Activity;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/Map;I[I)V
    invoke-static/range {v0 .. v5}, Lcom/sillytavern/mobile/CharAlbumImport;->access$500(Landroid/app/Activity;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/Map;I[I)V

    .line 348
    return-void
.end method
