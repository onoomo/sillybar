.class Lcom/sillytavern/mobile/CharAlbumImport$5;
.super Ljava/lang/Object;
.source "CharAlbumImport.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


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

.field final synthetic val$w:Lcom/sillytavern/mobile/CharAlbumImport$Work;

.field final synthetic val$works:Ljava/util/ArrayList;


# direct methods
.method constructor <init>(Ljava/lang/String;Lcom/sillytavern/mobile/CharAlbumImport$Work;[ILandroid/app/Activity;Ljava/util/ArrayList;Ljava/util/Map;I)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 344
    iput-object p1, p0, Lcom/sillytavern/mobile/CharAlbumImport$5;->val$runtimePath:Ljava/lang/String;

    iput-object p2, p0, Lcom/sillytavern/mobile/CharAlbumImport$5;->val$w:Lcom/sillytavern/mobile/CharAlbumImport$Work;

    iput-object p3, p0, Lcom/sillytavern/mobile/CharAlbumImport$5;->val$okCount:[I

    iput-object p4, p0, Lcom/sillytavern/mobile/CharAlbumImport$5;->val$act:Landroid/app/Activity;

    iput-object p5, p0, Lcom/sillytavern/mobile/CharAlbumImport$5;->val$works:Ljava/util/ArrayList;

    iput-object p6, p0, Lcom/sillytavern/mobile/CharAlbumImport$5;->val$existing:Ljava/util/Map;

    iput p7, p0, Lcom/sillytavern/mobile/CharAlbumImport$5;->val$index:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 10

    .line 348
    const/4 p1, 0x0

    const/4 v0, 0x1

    if-nez p2, :cond_15

    .line 349
    :try_start_4
    iget-object p2, p0, Lcom/sillytavern/mobile/CharAlbumImport$5;->val$runtimePath:Ljava/lang/String;

    iget-object v1, p0, Lcom/sillytavern/mobile/CharAlbumImport$5;->val$w:Lcom/sillytavern/mobile/CharAlbumImport$Work;

    # invokes: Lcom/sillytavern/mobile/CharAlbumImport;->writeWork(Ljava/lang/String;Lcom/sillytavern/mobile/CharAlbumImport$Work;Z)V
    invoke-static {p2, v1, v0}, Lcom/sillytavern/mobile/CharAlbumImport;->access$600(Ljava/lang/String;Lcom/sillytavern/mobile/CharAlbumImport$Work;Z)V

    .line 350
    iget-object p2, p0, Lcom/sillytavern/mobile/CharAlbumImport$5;->val$okCount:[I

    aget v1, p2, p1

    add-int/2addr v1, v0

    aput v1, p2, p1

    goto :goto_25

    .line 355
    :catchall_13
    move-exception p1

    goto :goto_26

    .line 351
    :cond_15
    if-ne p2, v0, :cond_25

    .line 352
    iget-object p2, p0, Lcom/sillytavern/mobile/CharAlbumImport$5;->val$runtimePath:Ljava/lang/String;

    iget-object v1, p0, Lcom/sillytavern/mobile/CharAlbumImport$5;->val$w:Lcom/sillytavern/mobile/CharAlbumImport$Work;

    # invokes: Lcom/sillytavern/mobile/CharAlbumImport;->writeWork(Ljava/lang/String;Lcom/sillytavern/mobile/CharAlbumImport$Work;Z)V
    invoke-static {p2, v1, p1}, Lcom/sillytavern/mobile/CharAlbumImport;->access$600(Ljava/lang/String;Lcom/sillytavern/mobile/CharAlbumImport$Work;Z)V

    .line 353
    iget-object p2, p0, Lcom/sillytavern/mobile/CharAlbumImport$5;->val$okCount:[I

    aget v1, p2, p1

    add-int/2addr v1, v0

    aput v1, p2, p1
    :try_end_25
    .catchall {:try_start_4 .. :try_end_25} :catchall_13

    .line 357
    :cond_25
    :goto_25
    nop

    .line 358
    :goto_26
    iget-object v1, p0, Lcom/sillytavern/mobile/CharAlbumImport$5;->val$act:Landroid/app/Activity;

    iget-object v2, p0, Lcom/sillytavern/mobile/CharAlbumImport$5;->val$runtimePath:Ljava/lang/String;

    iget-object v3, p0, Lcom/sillytavern/mobile/CharAlbumImport$5;->val$works:Ljava/util/ArrayList;

    iget-object v4, p0, Lcom/sillytavern/mobile/CharAlbumImport$5;->val$existing:Ljava/util/Map;

    iget p1, p0, Lcom/sillytavern/mobile/CharAlbumImport$5;->val$index:I

    add-int/lit8 v5, p1, 0x1

    iget-object v6, p0, Lcom/sillytavern/mobile/CharAlbumImport$5;->val$okCount:[I

    # invokes: Lcom/sillytavern/mobile/CharAlbumImport;->askNext(Landroid/app/Activity;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/Map;I[I)V
    invoke-static/range {v1 .. v6}, Lcom/sillytavern/mobile/CharAlbumImport;->access$500(Landroid/app/Activity;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/Map;I[I)V

    .line 359
    return-void
.end method
