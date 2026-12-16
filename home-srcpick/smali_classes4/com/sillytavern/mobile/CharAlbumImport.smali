.class public final Lcom/sillytavern/mobile/CharAlbumImport;
.super Ljava/lang/Object;
.source "CharAlbumImport.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sillytavern/mobile/CharAlbumImport$Work;
    }
.end annotation


# static fields
.field private static final ACTION_PICK_IMAGES:Ljava/lang/String; = "android.provider.action.PICK_IMAGES"

.field private static final EXTRA_PICK_IMAGES_MAX:Ljava/lang/String; = "android.provider.extra.PICK_IMAGES_MAX"

.field private static final REQ:I = 0x26b7


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/lang/String;)[B
    .registers 1

    .line 38
    invoke-static {p0}, Lcom/sillytavern/mobile/CharAlbumImport;->download(Ljava/lang/String;)[B

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100([B)Z
    .registers 1

    .line 38
    invoke-static {p0}, Lcom/sillytavern/mobile/CharAlbumImport;->isPng([B)Z

    move-result p0

    return p0
.end method

.method static synthetic access$200([B)Z
    .registers 1

    .line 38
    invoke-static {p0}, Lcom/sillytavern/mobile/CharAlbumImport;->isJson([B)Z

    move-result p0

    return p0
.end method

.method static synthetic access$300(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    .line 38
    invoke-static {p0}, Lcom/sillytavern/mobile/CharAlbumImport;->nameFromUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$400(Landroid/app/Activity;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;)V
    .registers 4

    .line 38
    invoke-static {p0, p1, p2, p3}, Lcom/sillytavern/mobile/CharAlbumImport;->commitImports(Landroid/app/Activity;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    return-void
.end method

.method static synthetic access$500(Landroid/app/Activity;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/Map;I[I)V
    .registers 6

    .line 38
    invoke-static/range {p0 .. p5}, Lcom/sillytavern/mobile/CharAlbumImport;->askNext(Landroid/app/Activity;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/Map;I[I)V

    return-void
.end method

.method static synthetic access$600(Ljava/lang/String;Lcom/sillytavern/mobile/CharAlbumImport$Work;Z)V
    .registers 3

    .line 38
    invoke-static {p0, p1, p2}, Lcom/sillytavern/mobile/CharAlbumImport;->writeWork(Ljava/lang/String;Lcom/sillytavern/mobile/CharAlbumImport$Work;Z)V

    return-void
.end method

.method private static askNext(Landroid/app/Activity;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/Map;I[I)V
    .registers 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList<",
            "Lcom/sillytavern/mobile/CharAlbumImport$Work;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;I[I)V"
        }
    .end annotation

    .line 303
    move-object v8, p0

    move/from16 v9, p4

    invoke-virtual/range {p2 .. p2}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    if-lt v9, v0, :cond_3e

    .line 304
    aget v0, p5, v1

    if-lez v0, :cond_34

    .line 305
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5df2\u5bfc\u5165 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget v2, p5, v1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u4e2a\u89d2\u8272\u5361\uff0c\u6b63\u5728\u91cd\u542f\u9152\u9986\u52a0\u8f7d"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 306
    invoke-static {p0}, Lcom/sillytavern/mobile/CharAlbumImport;->restart(Landroid/app/Activity;)V

    goto :goto_3d

    .line 308
    :cond_34
    const-string v0, "\u6ca1\u6709\u5bfc\u5165\u4efb\u4f55\u89d2\u8272\u5361"

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 310
    :goto_3d
    return-void

    .line 312
    :cond_3e
    move-object/from16 v10, p2

    invoke-virtual {v10, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lcom/sillytavern/mobile/CharAlbumImport$Work;

    .line 313
    iget-object v0, v2, Lcom/sillytavern/mobile/CharAlbumImport$Work;->existFile:Ljava/lang/String;

    const/4 v3, 0x1

    if-nez v0, :cond_65

    .line 314
    move-object/from16 v11, p1

    invoke-static {v11, v2, v1}, Lcom/sillytavern/mobile/CharAlbumImport;->writeWork(Ljava/lang/String;Lcom/sillytavern/mobile/CharAlbumImport$Work;Z)V

    .line 315
    aget v0, p5, v1

    add-int/2addr v0, v3

    aput v0, p5, v1

    .line 316
    add-int/lit8 v4, v9, 0x1

    move-object v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v5, p5

    invoke-static/range {v0 .. v5}, Lcom/sillytavern/mobile/CharAlbumImport;->askNext(Landroid/app/Activity;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/Map;I[I)V

    .line 317
    return-void

    .line 320
    :cond_65
    move-object/from16 v11, p1

    const/4 v0, 0x3

    new-array v12, v0, [Ljava/lang/String;

    const-string v0, "\u66f4\u65b0\u8fd9\u5f20\u5361\uff08\u8986\u76d6\uff09"

    aput-object v0, v12, v1

    const-string v0, "\u4f5c\u4e3a\u65b0\u5361\u5bfc\u5165"

    aput-object v0, v12, v3

    const/4 v0, 0x2

    const-string v1, "\u8df3\u8fc7\u8fd9\u5f20"

    aput-object v1, v12, v0

    .line 325
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 326
    const-string v1, "\u53d1\u73b0\u540c\u540d\u89d2\u8272\u5361"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u89d2\u8272\u300c"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, v2, Lcom/sillytavern/mobile/CharAlbumImport$Work;->realName:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "\u300d\u5df2\u5b58\u5728\uff0c\u5982\u4f55\u5904\u7406\uff1f"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 327
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v13

    new-instance v14, Lcom/sillytavern/mobile/CharAlbumImport$4;

    move-object v0, v14

    move-object/from16 v1, p1

    move-object/from16 v3, p5

    move-object v4, p0

    move-object/from16 v5, p2

    move-object/from16 v6, p3

    move/from16 v7, p4

    invoke-direct/range {v0 .. v7}, Lcom/sillytavern/mobile/CharAlbumImport$4;-><init>(Ljava/lang/String;Lcom/sillytavern/mobile/CharAlbumImport$Work;[ILandroid/app/Activity;Ljava/util/ArrayList;Ljava/util/Map;I)V

    .line 328
    invoke-virtual {v13, v12, v14}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v7

    new-instance v12, Lcom/sillytavern/mobile/CharAlbumImport$3;

    move-object v0, v12

    move-object v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move/from16 v5, p4

    move-object/from16 v6, p5

    invoke-direct/range {v0 .. v6}, Lcom/sillytavern/mobile/CharAlbumImport$3;-><init>(Landroid/app/Activity;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/Map;I[I)V

    .line 345
    invoke-virtual {v7, v12}, Landroid/app/AlertDialog$Builder;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 351
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 352
    return-void
.end method

.method private static be32([BI)I
    .registers 4

    .line 673
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x18

    add-int/lit8 v1, p1, 0x1

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    add-int/lit8 v1, p1, 0x2

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    add-int/lit8 p1, p1, 0x3

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    or-int/2addr p0, v0

    return p0
.end method

.method private static buildFileName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 391
    invoke-static {p0}, Lcom/sillytavern/mobile/CharAlbumImport;->sanitize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 392
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_c

    .line 393
    const-string p0, "role"

    .line 395
    :cond_c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "."

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static buildTextChunk(Ljava/lang/String;[B)[B
    .registers 7

    .line 655
    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object p0

    .line 656
    const-string v0, "tEXt"

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    .line 657
    array-length v1, p0

    add-int/lit8 v1, v1, 0x1

    array-length v2, p1

    add-int/2addr v1, v2

    new-array v2, v1, [B

    .line 658
    array-length v3, p0

    const/4 v4, 0x0

    invoke-static {p0, v4, v2, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 659
    array-length v3, p0

    aput-byte v4, v2, v3

    .line 660
    array-length p0, p0

    add-int/lit8 p0, p0, 0x1

    array-length v3, p1

    invoke-static {p1, v4, v2, p0, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 661
    add-int/lit8 p0, v1, 0xc

    new-array p0, p0, [B

    .line 662
    invoke-static {p0, v4, v1}, Lcom/sillytavern/mobile/CharAlbumImport;->putBe32([BII)V

    .line 663
    const/4 p1, 0x4

    invoke-static {v0, v4, p0, p1, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 664
    const/16 p1, 0x8

    invoke-static {v2, v4, p0, p1, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 665
    new-instance v3, Ljava/util/zip/CRC32;

    invoke-direct {v3}, Ljava/util/zip/CRC32;-><init>()V

    .line 666
    invoke-virtual {v3, v0}, Ljava/util/zip/CRC32;->update([B)V

    .line 667
    invoke-virtual {v3, v2}, Ljava/util/zip/CRC32;->update([B)V

    .line 668
    add-int/2addr v1, p1

    invoke-virtual {v3}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v2

    long-to-int p1, v2

    invoke-static {p0, v1, p1}, Lcom/sillytavern/mobile/CharAlbumImport;->putBe32([BII)V

    .line 669
    return-object p0
.end method

.method private static charDir(Ljava/lang/String;)Ljava/io/File;
    .registers 3

    .line 768
    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Lcom/sillytavern/mobile/CharAlbumImport;->userDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    const-string v1, "characters"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private static commitImports(Landroid/app/Activity;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;)V
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList<",
            "[B>;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 273
    const/4 v0, 0x0

    :try_start_1
    invoke-static {p1}, Lcom/sillytavern/mobile/CharAlbumImport;->existingNames(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v4

    .line 274
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 275
    const/4 v1, 0x0

    :goto_b
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_6b

    .line 276
    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    .line 277
    if-eqz p3, :cond_26

    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v1, v5, :cond_26

    invoke-virtual {p3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    goto :goto_28

    :cond_26
    const-string v5, ""

    .line 279
    :goto_28
    nop

    .line 280
    invoke-static {v2}, Lcom/sillytavern/mobile/CharAlbumImport;->isPng([B)Z

    move-result v6

    if-eqz v6, :cond_33

    .line 281
    invoke-static {v2, v5}, Lcom/sillytavern/mobile/CharAlbumImport;->ensureCharaData([BLjava/lang/String;)[B

    move-result-object v2

    .line 283
    :cond_33
    invoke-static {v2, v5}, Lcom/sillytavern/mobile/CharAlbumImport;->parseCardName([BLjava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 284
    invoke-static {v2}, Lcom/sillytavern/mobile/CharAlbumImport;->isPng([B)Z

    move-result v6

    if-eqz v6, :cond_40

    const-string v6, "png"

    goto :goto_42

    :cond_40
    const-string v6, "json"

    :goto_42
    invoke-static {v5, v6}, Lcom/sillytavern/mobile/CharAlbumImport;->buildFileName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 285
    new-instance v7, Lcom/sillytavern/mobile/CharAlbumImport$Work;

    invoke-direct {v7}, Lcom/sillytavern/mobile/CharAlbumImport$Work;-><init>()V

    .line 286
    iput-object v2, v7, Lcom/sillytavern/mobile/CharAlbumImport$Work;->bytes:[B

    .line 287
    iput-object v5, v7, Lcom/sillytavern/mobile/CharAlbumImport$Work;->realName:Ljava/lang/String;

    .line 288
    iput-object v6, v7, Lcom/sillytavern/mobile/CharAlbumImport$Work;->finalName:Ljava/lang/String;

    .line 289
    invoke-virtual {v5}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    .line 290
    invoke-interface {v4, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_62

    invoke-interface {v4, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    goto :goto_63

    :cond_62
    const/4 v2, 0x0

    :goto_63
    iput-object v2, v7, Lcom/sillytavern/mobile/CharAlbumImport$Work;->existFile:Ljava/lang/String;

    .line 291
    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 275
    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    .line 293
    :cond_6b
    const/4 p2, 0x1

    new-array v6, p2, [I

    aput v0, v6, v0

    .line 294
    const/4 v5, 0x0

    move-object v1, p0

    move-object v2, p1

    invoke-static/range {v1 .. v6}, Lcom/sillytavern/mobile/CharAlbumImport;->askNext(Landroid/app/Activity;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/Map;I[I)V
    :try_end_76
    .catchall {:try_start_1 .. :try_end_76} :catchall_77

    .line 297
    goto :goto_96

    .line 295
    :catchall_77
    move-exception p1

    .line 296
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "\u5bfc\u5165\u5931\u8d25:"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 298
    :goto_96
    return-void
.end method

.method private static displayName(Landroid/app/Activity;Landroid/net/Uri;)Ljava/lang/String;
    .registers 9

    .line 698
    nop

    .line 700
    const/4 v0, 0x0

    :try_start_2
    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 701
    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v2, p1

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0
    :try_end_f
    .catchall {:try_start_2 .. :try_end_f} :catchall_35

    .line 702
    if-eqz p0, :cond_2d

    :try_start_11
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p1

    if-eqz p1, :cond_2d

    .line 703
    const-string p1, "_display_name"

    invoke-interface {p0, p1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p1

    .line 704
    if-ltz p1, :cond_2d

    invoke-interface {p0, p1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p1
    :try_end_23
    .catchall {:try_start_11 .. :try_end_23} :catchall_2b

    .line 709
    if-eqz p0, :cond_2a

    .line 710
    :try_start_25
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_28
    .catchall {:try_start_25 .. :try_end_28} :catchall_29

    goto :goto_2a

    :catchall_29
    move-exception p0

    .line 704
    :cond_2a
    :goto_2a
    return-object p1

    .line 706
    :catchall_2b
    move-exception p1

    goto :goto_37

    .line 709
    :cond_2d
    if-eqz p0, :cond_3c

    .line 710
    :try_start_2f
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    goto :goto_3c

    :catchall_33
    move-exception p0

    goto :goto_3c

    .line 706
    :catchall_35
    move-exception p0

    move-object p0, v0

    .line 709
    :goto_37
    if-eqz p0, :cond_3c

    .line 710
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_3c
    .catchall {:try_start_2f .. :try_end_3c} :catchall_33

    .line 713
    :cond_3c
    :goto_3c
    return-object v0
.end method

.method private static download(Ljava/lang/String;)[B
    .registers 11

    .line 145
    nop

    .line 147
    const/4 v0, 0x0

    :try_start_2
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 148
    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;
    :try_end_d
    .catchall {:try_start_2 .. :try_end_d} :catchall_6e

    .line 149
    const/4 v1, 0x1

    :try_start_e
    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 150
    const/16 v1, 0x1f40

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 151
    const/16 v1, 0x2ee0

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 152
    const-string v1, "GET"

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 153
    const-string v1, "User-Agent"

    const-string v2, "Mozilla/5.0 SillyBar"

    invoke-virtual {p0, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 154
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1

    .line 155
    const/16 v2, 0xc8

    if-lt v1, v2, :cond_65

    const/16 v2, 0x12c

    if-lt v1, v2, :cond_34

    goto :goto_65

    .line 158
    :cond_34
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    .line 159
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 160
    const/16 v3, 0x2000

    new-array v3, v3, [B

    .line 162
    const-wide/16 v4, 0x0

    .line 163
    :goto_43
    invoke-virtual {v1, v3}, Ljava/io/InputStream;->read([B)I

    move-result v6

    if-lez v6, :cond_58

    .line 164
    int-to-long v7, v6

    add-long/2addr v4, v7

    .line 165
    const-wide/32 v7, 0x1900000

    cmp-long v9, v4, v7

    if-lez v9, :cond_53

    .line 166
    goto :goto_58

    .line 168
    :cond_53
    const/4 v7, 0x0

    invoke-virtual {v2, v3, v7, v6}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_43

    .line 170
    :cond_58
    :goto_58
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 171
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0
    :try_end_5f
    .catchall {:try_start_e .. :try_end_5f} :catchall_6c

    .line 175
    if-eqz p0, :cond_64

    .line 176
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 171
    :cond_64
    return-object v0

    .line 156
    :cond_65
    :goto_65
    nop

    .line 175
    if-eqz p0, :cond_6b

    .line 176
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 156
    :cond_6b
    return-object v0

    .line 172
    :catchall_6c
    move-exception v1

    goto :goto_70

    :catchall_6e
    move-exception p0

    move-object p0, v0

    .line 173
    :goto_70
    nop

    .line 175
    if-eqz p0, :cond_76

    .line 176
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 173
    :cond_76
    return-object v0
.end method

.method private static ensureCharaData([BLjava/lang/String;)[B
    .registers 6

    .line 574
    const-string v0, ""

    :try_start_2
    invoke-static {p0}, Lcom/sillytavern/mobile/CharAlbumImport;->hasCharaChunk([B)Z

    move-result v1
    :try_end_6
    .catchall {:try_start_2 .. :try_end_6} :catchall_c4

    if-eqz v1, :cond_9

    .line 575
    return-object p0

    .line 577
    :cond_9
    nop

    .line 578
    const-string v1, "role"

    if-nez p1, :cond_f

    move-object p1, v1

    .line 579
    :cond_f
    const/16 v2, 0x2e

    :try_start_11
    invoke-virtual {p1, v2}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v2

    .line 580
    const/4 v3, 0x0

    if-lez v2, :cond_1c

    invoke-virtual {p1, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 581
    :cond_1c
    invoke-static {p1}, Lcom/sillytavern/mobile/CharAlbumImport;->sanitize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 582
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_27

    goto :goto_28

    :cond_27
    move-object v1, p1

    .line 584
    :goto_28
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    .line 585
    const-string v2, "name"

    invoke-virtual {p1, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 586
    const-string v1, "description"

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 587
    const-string v1, "personality"

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 588
    const-string v1, "scenario"

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 589
    const-string v1, "first_mes"

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 590
    const-string v1, "mes_example"

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 591
    const-string v1, "creator_notes"

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 592
    const-string v1, "system_prompt"

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 593
    const-string v1, "post_history_instructions"

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 594
    const-string v1, "alternate_greetings"

    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 595
    const-string v1, "tags"

    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 596
    const-string v1, "creator"

    const-string v2, "SillyBar"

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 597
    const-string v1, "character_version"

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 598
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 599
    const-string v1, "spec"

    const-string v2, "chara_card_v2"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 600
    const-string v1, "spec_version"

    const-string v2, "2.0"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 601
    const-string v1, "data"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 603
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "UTF-8"

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    .line 604
    const/4 v0, 0x2

    invoke-static {p1, v0}, Landroid/util/Base64;->encode([BI)[B

    move-result-object p1

    .line 605
    invoke-static {p0}, Lcom/sillytavern/mobile/CharAlbumImport;->findIendOffset([B)I

    move-result v0

    .line 606
    const/16 v1, 0x8

    if-ge v0, v1, :cond_aa

    return-object p0

    .line 607
    :cond_aa
    const-string v1, "chara"

    invoke-static {v1, p1}, Lcom/sillytavern/mobile/CharAlbumImport;->buildTextChunk(Ljava/lang/String;[B)[B

    move-result-object p1

    .line 608
    array-length v1, p0

    array-length v2, p1

    add-int/2addr v1, v2

    new-array v1, v1, [B

    .line 609
    invoke-static {p0, v3, v1, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 610
    array-length v2, p1

    invoke-static {p1, v3, v1, v0, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 611
    array-length p1, p1

    add-int/2addr p1, v0

    array-length v2, p0

    sub-int/2addr v2, v0

    invoke-static {p0, v0, v1, p1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_c3
    .catchall {:try_start_11 .. :try_end_c3} :catchall_c4

    .line 612
    return-object v1

    .line 613
    :catchall_c4
    move-exception p1

    .line 614
    return-object p0
.end method

.method private static existingNames(Ljava/lang/String;)Ljava/util/Map;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 528
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 530
    :try_start_5
    invoke-static {p0}, Lcom/sillytavern/mobile/CharAlbumImport;->charDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    .line 531
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    .line 532
    if-nez p0, :cond_10

    return-object v0

    .line 533
    :cond_10
    const/4 v1, 0x0

    :goto_11
    array-length v2, p0

    if-ge v1, v2, :cond_63

    .line 534
    aget-object v2, p0, v1

    .line 535
    if-eqz v2, :cond_60

    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v3

    if-nez v3, :cond_1f

    goto :goto_60

    .line 536
    :cond_1f
    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    .line 537
    const-string v4, ".png"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_38

    const-string v4, ".json"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_38

    goto :goto_60

    .line 538
    :cond_38
    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-static {v3}, Lcom/sillytavern/mobile/CharAlbumImport;->readAll(Ljava/io/InputStream;)[B

    move-result-object v3

    .line 539
    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sillytavern/mobile/CharAlbumImport;->parseCardName([BLjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 540
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_60

    .line 541
    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    .line 542
    invoke-interface {v0, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_60

    .line 543
    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_60
    .catchall {:try_start_5 .. :try_end_60} :catchall_64

    .line 533
    :cond_60
    :goto_60
    add-int/lit8 v1, v1, 0x1

    goto :goto_11

    .line 549
    :cond_63
    goto :goto_65

    .line 547
    :catchall_64
    move-exception p0

    .line 550
    :goto_65
    return-object v0
.end method

.method private static findCardJson([B)Ljava/lang/String;
    .registers 12

    .line 442
    const-string v0, "UTF-8"

    const/16 v1, 0x8

    .line 443
    :goto_4
    add-int/lit8 v2, v1, 0xc

    array-length v3, p0

    if-gt v2, v3, :cond_b5

    .line 444
    invoke-static {p0, v1}, Lcom/sillytavern/mobile/CharAlbumImport;->be32([BI)I

    move-result v3

    .line 445
    if-ltz v3, :cond_b5

    add-int/2addr v2, v3

    array-length v4, p0

    if-le v2, v4, :cond_15

    goto/16 :goto_b5

    .line 446
    :cond_15
    new-instance v2, Ljava/lang/String;

    add-int/lit8 v4, v1, 0x4

    const/4 v5, 0x4

    invoke-direct {v2, p0, v4, v5}, Ljava/lang/String;-><init>([BII)V

    .line 447
    const-string v4, "tEXt"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const-string v5, "iTXt"

    const-string v6, "zTXt"

    if-nez v4, :cond_35

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_35

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_a7

    .line 448
    :cond_35
    add-int/lit8 v4, v1, 0x8

    add-int v7, v4, v3

    .line 449
    const/4 v8, -0x1

    .line 450
    move v9, v4

    :goto_3b
    if-ge v9, v7, :cond_46

    .line 451
    aget-byte v10, p0, v9

    if-nez v10, :cond_43

    move v8, v9

    goto :goto_46

    .line 450
    :cond_43
    add-int/lit8 v9, v9, 0x1

    goto :goto_3b

    .line 453
    :cond_46
    :goto_46
    if-le v8, v4, :cond_a7

    .line 454
    new-instance v9, Ljava/lang/String;

    sub-int v10, v8, v4

    invoke-direct {v9, p0, v4, v10}, Ljava/lang/String;-><init>([BII)V

    .line 455
    invoke-virtual {v9}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    .line 456
    const-string v9, "chara"

    invoke-virtual {v4, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_63

    const-string v9, "ccv3"

    invoke-virtual {v4, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_a7

    .line 457
    :cond_63
    add-int/lit8 v8, v8, 0x1

    sub-int/2addr v7, v8

    new-array v4, v7, [B

    .line 458
    const/4 v9, 0x0

    invoke-static {p0, v8, v4, v9, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 459
    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_84

    const/4 v6, 0x1

    if-le v7, v6, :cond_84

    .line 460
    add-int/lit8 v7, v7, -0x1

    new-array v5, v7, [B

    .line 461
    invoke-static {v4, v6, v5, v9, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 462
    invoke-static {v5}, Lcom/sillytavern/mobile/CharAlbumImport;->inflate([B)[B

    move-result-object v5

    .line 463
    if-eqz v5, :cond_8f

    move-object v4, v5

    goto :goto_8f

    .line 464
    :cond_84
    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_8f

    .line 465
    invoke-static {v4}, Lcom/sillytavern/mobile/CharAlbumImport;->itxtText([B)[B

    move-result-object v4

    goto :goto_90

    .line 464
    :cond_8f
    :goto_8f
    nop

    .line 468
    :goto_90
    :try_start_90
    new-instance v5, Ljava/lang/String;

    new-instance v6, Ljava/lang/String;

    invoke-direct {v6, v4, v0}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-static {v6, v9}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v6

    invoke-direct {v5, v6, v0}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_9e
    .catchall {:try_start_90 .. :try_end_9e} :catchall_9f

    return-object v5

    .line 469
    :catchall_9f
    move-exception v5

    .line 470
    :try_start_a0
    new-instance v5, Ljava/lang/String;

    invoke-direct {v5, v4, v0}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_a5
    .catchall {:try_start_a0 .. :try_end_a5} :catchall_a6

    return-object v5

    :catchall_a6
    move-exception v4

    .line 475
    :cond_a7
    add-int/lit8 v3, v3, 0xc

    add-int/2addr v1, v3

    .line 476
    const-string v3, "IEND"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_b3

    goto :goto_b5

    .line 477
    :cond_b3
    goto/16 :goto_4

    .line 478
    :cond_b5
    :goto_b5
    const/4 p0, 0x0

    return-object p0
.end method

.method private static findIendOffset([B)I
    .registers 6

    .line 643
    const/16 v0, 0x8

    .line 644
    :goto_2
    add-int/lit8 v1, v0, 0xc

    array-length v2, p0

    const/4 v3, -0x1

    if-gt v1, v2, :cond_29

    .line 645
    invoke-static {p0, v0}, Lcom/sillytavern/mobile/CharAlbumImport;->be32([BI)I

    move-result v2

    .line 646
    if-ltz v2, :cond_28

    add-int/2addr v1, v2

    array-length v4, p0

    if-le v1, v4, :cond_13

    goto :goto_28

    .line 647
    :cond_13
    new-instance v1, Ljava/lang/String;

    add-int/lit8 v3, v0, 0x4

    const/4 v4, 0x4

    invoke-direct {v1, p0, v3, v4}, Ljava/lang/String;-><init>([BII)V

    .line 648
    const-string v3, "IEND"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_24

    return v0

    .line 649
    :cond_24
    add-int/lit8 v2, v2, 0xc

    add-int/2addr v0, v2

    .line 650
    goto :goto_2

    .line 646
    :cond_28
    :goto_28
    return v3

    .line 651
    :cond_29
    return v3
.end method

.method private static hasCharaChunk([B)Z
    .registers 10

    .line 619
    const/16 v0, 0x8

    .line 620
    :goto_2
    add-int/lit8 v1, v0, 0xc

    array-length v2, p0

    const/4 v3, 0x0

    if-gt v1, v2, :cond_70

    .line 621
    invoke-static {p0, v0}, Lcom/sillytavern/mobile/CharAlbumImport;->be32([BI)I

    move-result v2

    .line 622
    if-ltz v2, :cond_6f

    add-int/2addr v1, v2

    array-length v4, p0

    if-le v1, v4, :cond_13

    goto :goto_6f

    .line 623
    :cond_13
    new-instance v1, Ljava/lang/String;

    add-int/lit8 v4, v0, 0x4

    const/4 v5, 0x4

    invoke-direct {v1, p0, v4, v5}, Ljava/lang/String;-><init>([BII)V

    .line 624
    const-string v4, "tEXt"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_33

    const-string v4, "zTXt"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_33

    const-string v4, "iTXt"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_62

    .line 625
    :cond_33
    add-int/lit8 v4, v0, 0x8

    add-int v5, v4, v2

    .line 626
    const/4 v6, -0x1

    .line 627
    move v7, v4

    :goto_39
    if-ge v7, v5, :cond_44

    .line 628
    aget-byte v8, p0, v7

    if-nez v8, :cond_41

    move v6, v7

    goto :goto_44

    .line 627
    :cond_41
    add-int/lit8 v7, v7, 0x1

    goto :goto_39

    .line 630
    :cond_44
    :goto_44
    if-le v6, v4, :cond_62

    .line 631
    new-instance v5, Ljava/lang/String;

    sub-int/2addr v6, v4

    invoke-direct {v5, p0, v4, v6}, Ljava/lang/String;-><init>([BII)V

    .line 632
    invoke-virtual {v5}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    .line 633
    const-string v5, "chara"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_60

    const-string v5, "ccv3"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_62

    :cond_60
    const/4 p0, 0x1

    return p0

    .line 636
    :cond_62
    add-int/lit8 v2, v2, 0xc

    add-int/2addr v0, v2

    .line 637
    const-string v2, "IEND"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6e

    goto :goto_70

    .line 638
    :cond_6e
    goto :goto_2

    .line 622
    :cond_6f
    :goto_6f
    return v3

    .line 639
    :cond_70
    :goto_70
    return v3
.end method

.method private static inflate([B)[B
    .registers 5

    .line 483
    :try_start_0
    new-instance v0, Ljava/util/zip/Inflater;

    invoke-direct {v0}, Ljava/util/zip/Inflater;-><init>()V

    .line 484
    invoke-virtual {v0, p0}, Ljava/util/zip/Inflater;->setInput([B)V

    .line 485
    new-instance p0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 486
    const/16 v1, 0x1000

    new-array v1, v1, [B

    .line 488
    :goto_11
    invoke-virtual {v0}, Ljava/util/zip/Inflater;->finished()Z

    move-result v2

    if-nez v2, :cond_23

    .line 489
    invoke-virtual {v0, v1}, Ljava/util/zip/Inflater;->inflate([B)I

    move-result v2

    .line 490
    if-gtz v2, :cond_1e

    goto :goto_23

    .line 491
    :cond_1e
    const/4 v3, 0x0

    invoke-virtual {p0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_11

    .line 493
    :cond_23
    :goto_23
    invoke-virtual {v0}, Ljava/util/zip/Inflater;->end()V

    .line 494
    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0
    :try_end_2a
    .catchall {:try_start_0 .. :try_end_2a} :catchall_2b

    return-object p0

    .line 495
    :catchall_2b
    move-exception p0

    .line 496
    const/4 p0, 0x0

    return-object p0
.end method

.method private static isJson([B)Z
    .registers 5

    .line 554
    const/4 v0, 0x0

    if-eqz p0, :cond_33

    array-length v1, p0

    const/4 v2, 0x2

    if-ge v1, v2, :cond_8

    goto :goto_33

    .line 556
    :cond_8
    const/4 v1, 0x0

    :goto_9
    array-length v2, p0

    const/16 v3, 0x8

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    if-ge v1, v2, :cond_32

    .line 557
    aget-byte v2, p0, v1

    .line 558
    const/16 v3, 0x20

    if-eq v2, v3, :cond_2f

    const/16 v3, 0xa

    if-eq v2, v3, :cond_2f

    const/16 v3, 0xd

    if-eq v2, v3, :cond_2f

    const/16 v3, 0x9

    if-ne v2, v3, :cond_25

    goto :goto_2f

    .line 559
    :cond_25
    const/16 p0, 0x7b

    if-eq v2, p0, :cond_2d

    const/16 p0, 0x5b

    if-ne v2, p0, :cond_2e

    :cond_2d
    const/4 v0, 0x1

    :cond_2e
    return v0

    .line 556
    :cond_2f
    :goto_2f
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    .line 561
    :cond_32
    return v0

    .line 554
    :cond_33
    :goto_33
    return v0
.end method

.method private static isPng([B)Z
    .registers 6

    .line 565
    const/4 v0, 0x0

    if-eqz p0, :cond_42

    array-length v1, p0

    const/16 v2, 0x8

    if-ge v1, v2, :cond_9

    goto :goto_42

    .line 566
    :cond_9
    aget-byte v1, p0, v0

    and-int/lit16 v1, v1, 0xff

    const/16 v2, 0x89

    const/4 v3, 0x1

    if-ne v1, v2, :cond_41

    aget-byte v1, p0, v3

    const/16 v2, 0x50

    if-ne v1, v2, :cond_41

    const/4 v1, 0x2

    aget-byte v1, p0, v1

    const/16 v2, 0x4e

    if-ne v1, v2, :cond_41

    const/4 v1, 0x3

    aget-byte v1, p0, v1

    const/16 v2, 0x47

    if-ne v1, v2, :cond_41

    const/4 v1, 0x4

    aget-byte v1, p0, v1

    const/16 v2, 0xd

    if-ne v1, v2, :cond_41

    const/4 v1, 0x5

    aget-byte v1, p0, v1

    const/16 v2, 0xa

    if-ne v1, v2, :cond_41

    const/4 v1, 0x6

    aget-byte v1, p0, v1

    const/16 v4, 0x1a

    if-ne v1, v4, :cond_41

    const/4 v1, 0x7

    aget-byte p0, p0, v1

    if-ne p0, v2, :cond_41

    const/4 v0, 0x1

    :cond_41
    return v0

    .line 565
    :cond_42
    :goto_42
    return v0
.end method

.method private static itxtText([B)[B
    .registers 7

    .line 502
    nop

    .line 503
    :try_start_1
    array-length v0, p0

    if-gtz v0, :cond_5

    return-object p0

    .line 504
    :cond_5
    const/4 v0, 0x0

    aget-byte v1, p0, v0

    and-int/lit16 v1, v1, 0xff

    .line 505
    const/4 v2, 0x2

    .line 506
    nop

    .line 507
    nop

    :goto_d
    array-length v3, p0

    const/4 v4, -0x1

    if-ge v2, v3, :cond_19

    aget-byte v3, p0, v2

    if-nez v3, :cond_16

    goto :goto_1a

    :cond_16
    add-int/lit8 v2, v2, 0x1

    goto :goto_d

    :cond_19
    const/4 v2, -0x1

    .line 508
    :goto_1a
    if-gez v2, :cond_1d

    return-object p0

    .line 509
    :cond_1d
    const/4 v3, 0x1

    add-int/2addr v2, v3

    .line 510
    nop

    .line 511
    nop

    :goto_21
    array-length v5, p0

    if-ge v2, v5, :cond_2d

    aget-byte v5, p0, v2

    if-nez v5, :cond_2a

    move v4, v2

    goto :goto_2d

    :cond_2a
    add-int/lit8 v2, v2, 0x1

    goto :goto_21

    .line 512
    :cond_2d
    :goto_2d
    if-gez v4, :cond_30

    return-object p0

    .line 513
    :cond_30
    add-int/2addr v4, v3

    .line 514
    array-length v2, p0

    sub-int/2addr v2, v4

    new-array v5, v2, [B

    .line 515
    invoke-static {p0, v4, v5, v0, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 516
    if-ne v1, v3, :cond_42

    .line 517
    invoke-static {v5}, Lcom/sillytavern/mobile/CharAlbumImport;->inflate([B)[B

    move-result-object p0
    :try_end_3e
    .catchall {:try_start_1 .. :try_end_3e} :catchall_43

    .line 518
    if-eqz p0, :cond_41

    move-object v5, p0

    :cond_41
    return-object v5

    .line 520
    :cond_42
    return-object v5

    .line 521
    :catchall_43
    move-exception v0

    .line 522
    return-object p0
.end method

.method public static launch(Landroid/app/Activity;)V
    .registers 7

    .line 186
    nop

    .line 187
    const/4 v0, 0x0

    :try_start_2
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_4
    .catchall {:try_start_2 .. :try_end_4} :catchall_45

    const/16 v2, 0x21

    const-string v3, "image/*"

    const/4 v4, 0x0

    if-lt v1, v2, :cond_28

    .line 188
    :try_start_b
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.provider.action.PICK_IMAGES"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 189
    invoke-virtual {v1, v3}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 190
    const-string v2, "android.provider.extra.PICK_IMAGES_MAX"

    const/16 v5, 0x1e

    invoke-virtual {v1, v2, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 191
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {v2, v1, v0}, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;

    move-result-object v2

    if-nez v2, :cond_27

    .line 192
    goto :goto_28

    .line 191
    :cond_27
    move-object v4, v1

    .line 195
    :cond_28
    :goto_28
    if-nez v4, :cond_3f

    .line 196
    new-instance v4, Landroid/content/Intent;

    const-string v1, "android.intent.action.GET_CONTENT"

    invoke-direct {v4, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 197
    invoke-virtual {v4, v3}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 198
    const-string v1, "android.intent.extra.ALLOW_MULTIPLE"

    const/4 v2, 0x1

    invoke-virtual {v4, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 199
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v4, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 201
    :cond_3f
    const/16 v1, 0x26b7

    invoke-virtual {p0, v4, v1}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_44
    .catchall {:try_start_b .. :try_end_44} :catchall_45

    .line 204
    goto :goto_64

    .line 202
    :catchall_45
    move-exception v1

    .line 203
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u65e0\u6cd5\u6253\u5f00\u76f8\u518c:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 205
    :goto_64
    return-void
.end method

.method private static nameFromJson(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 429
    const-string v0, "name"

    const-string v1, ""

    :try_start_4
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 430
    const-string p0, "data"

    invoke-virtual {v2, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 431
    if-eqz p0, :cond_12

    goto :goto_13

    :cond_12
    move-object p0, v2

    .line 432
    :goto_13
    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 433
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_21

    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 434
    :cond_21
    if-nez p0, :cond_24

    goto :goto_28

    :cond_24
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1
    :try_end_28
    .catchall {:try_start_4 .. :try_end_28} :catchall_29

    :goto_28
    return-object v1

    .line 435
    :catchall_29
    move-exception p0

    .line 436
    return-object v1
.end method

.method private static nameFromUrl(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 133
    const-string v0, "url_card.png"

    .line 134
    const/16 v1, 0x3f

    :try_start_4
    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 135
    if-lez v1, :cond_f

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 136
    :cond_f
    const/16 v1, 0x2f

    invoke-virtual {p0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    .line 137
    if-ltz v1, :cond_25

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    if-ge v1, v2, :cond_25

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 138
    :cond_25
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1
    :try_end_29
    .catchall {:try_start_4 .. :try_end_29} :catchall_2d

    if-lez v1, :cond_2c

    move-object v0, p0

    :cond_2c
    return-object v0

    .line 139
    :catchall_2d
    move-exception p0

    .line 140
    return-object v0
.end method

.method public static onResult(Landroid/app/Activity;IILandroid/content/Intent;Ljava/lang/String;)Z
    .registers 12

    .line 210
    const/4 v0, 0x0

    const/16 v1, 0x26b7

    if-eq p1, v1, :cond_6

    .line 211
    return v0

    .line 213
    :cond_6
    const/4 p1, -0x1

    if-eq p2, p1, :cond_a

    .line 214
    return v0

    .line 216
    :cond_a
    if-nez p3, :cond_16

    .line 217
    const-string p1, "\u672a\u9009\u62e9\u56fe\u7247"

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 218
    return v0

    .line 220
    :cond_16
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 221
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 223
    :try_start_20
    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 224
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 225
    invoke-virtual {p3}, Landroid/content/Intent;->getClipData()Landroid/content/ClipData;

    move-result-object v3

    .line 226
    if-eqz v3, :cond_46

    .line 227
    const/4 v4, 0x0

    :goto_30
    invoke-virtual {v3}, Landroid/content/ClipData;->getItemCount()I

    move-result v5

    if-ge v4, v5, :cond_46

    .line 228
    invoke-virtual {v3, v4}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/ClipData$Item;->getUri()Landroid/net/Uri;

    move-result-object v5

    .line 229
    if-eqz v5, :cond_43

    .line 230
    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 227
    :cond_43
    add-int/lit8 v4, v4, 0x1

    goto :goto_30

    .line 234
    :cond_46
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_55

    .line 235
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p3

    .line 236
    if-eqz p3, :cond_55

    .line 237
    invoke-virtual {v2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 240
    :cond_55
    const/4 p3, 0x0

    :goto_56
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge p3, v3, :cond_8c

    .line 241
    invoke-virtual {v2, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/Uri;
    :try_end_62
    .catchall {:try_start_20 .. :try_end_62} :catchall_a1

    .line 243
    :try_start_62
    invoke-virtual {v1, v3}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v4

    .line 244
    invoke-static {v4}, Lcom/sillytavern/mobile/CharAlbumImport;->readAll(Ljava/io/InputStream;)[B

    move-result-object v4

    .line 245
    if-eqz v4, :cond_87

    array-length v5, v4

    const/16 v6, 0x8

    if-lt v5, v6, :cond_87

    invoke-static {v4}, Lcom/sillytavern/mobile/CharAlbumImport;->isPng([B)Z

    move-result v5

    if-nez v5, :cond_78

    goto :goto_87

    .line 248
    :cond_78
    invoke-static {p0, v3}, Lcom/sillytavern/mobile/CharAlbumImport;->displayName(Landroid/app/Activity;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v3

    .line 249
    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 250
    if-nez v3, :cond_83

    const-string v3, ""

    :cond_83
    invoke-virtual {p2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_86
    .catchall {:try_start_62 .. :try_end_86} :catchall_88

    .line 253
    goto :goto_89

    .line 246
    :cond_87
    :goto_87
    goto :goto_89

    .line 251
    :catchall_88
    move-exception v3

    .line 240
    :goto_89
    add-int/lit8 p3, p3, 0x1

    goto :goto_56

    .line 258
    :cond_8c
    nop

    .line 259
    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_9d

    .line 260
    const-string p1, "\u6240\u9009\u56fe\u7247\u4e2d\u6ca1\u6709 PNG \u89d2\u8272\u5361"

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 261
    return v0

    .line 263
    :cond_9d
    invoke-static {p0, p4, p1, p2}, Lcom/sillytavern/mobile/CharAlbumImport;->commitImports(Landroid/app/Activity;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    .line 264
    return v0

    .line 255
    :catchall_a1
    move-exception p1

    .line 256
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "\u8bfb\u53d6\u56fe\u7247\u5931\u8d25:"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 257
    return v0
.end method

.method private static parseCardName([BLjava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 401
    :try_start_0
    invoke-static {p0}, Lcom/sillytavern/mobile/CharAlbumImport;->isPng([B)Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 402
    invoke-static {p0}, Lcom/sillytavern/mobile/CharAlbumImport;->findCardJson([B)Ljava/lang/String;

    move-result-object p0

    .line 403
    if-eqz p0, :cond_35

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_35

    .line 404
    invoke-static {p0}, Lcom/sillytavern/mobile/CharAlbumImport;->nameFromJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 405
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_35

    .line 406
    return-object p0

    .line 409
    :cond_1d
    invoke-static {p0}, Lcom/sillytavern/mobile/CharAlbumImport;->isJson([B)Z

    move-result v0

    if-eqz v0, :cond_35

    .line 410
    new-instance v0, Ljava/lang/String;

    const-string v1, "UTF-8"

    invoke-direct {v0, p0, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-static {v0}, Lcom/sillytavern/mobile/CharAlbumImport;->nameFromJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 411
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0
    :try_end_32
    .catchall {:try_start_0 .. :try_end_32} :catchall_37

    if-lez v0, :cond_36

    .line 412
    return-object p0

    .line 409
    :cond_35
    nop

    .line 417
    :cond_36
    goto :goto_38

    .line 415
    :catchall_37
    move-exception p0

    .line 418
    :goto_38
    nop

    .line 419
    if-eqz p1, :cond_48

    .line 420
    const/16 p0, 0x2e

    invoke-virtual {p1, p0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result p0

    .line 421
    if-lez p0, :cond_48

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 423
    :cond_48
    invoke-static {p1}, Lcom/sillytavern/mobile/CharAlbumImport;->sanitize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 424
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_53

    goto :goto_55

    :cond_53
    const-string p0, "role"

    :goto_55
    return-object p0
.end method

.method public static promptUrl(Landroid/app/Activity;Ljava/lang/String;)V
    .registers 6

    .line 83
    :try_start_0
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 84
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 85
    const-string v1, "\u89d2\u8272\u5361\u56fe\u7247\u76f4\u94fe\uff08http/https\uff0cPNG \u6216 JSON\uff09"

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 86
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "\u4ece\u7f51\u5740\u5bfc\u5165\u89d2\u8272\u5361"

    .line 87
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 88
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "\u4e0b\u8f7d\u5e76\u5bfc\u5165"

    new-instance v3, Lcom/sillytavern/mobile/CharAlbumImport$2;

    invoke-direct {v3, v0, p0, p1}, Lcom/sillytavern/mobile/CharAlbumImport$2;-><init>(Landroid/widget/EditText;Landroid/app/Activity;Ljava/lang/String;)V

    .line 89
    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "\u53d6\u6d88"

    const/4 v1, 0x0

    .line 124
    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 125
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    :try_end_32
    .catchall {:try_start_0 .. :try_end_32} :catchall_33

    .line 128
    goto :goto_53

    .line 126
    :catchall_33
    move-exception p1

    .line 127
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u6253\u4e0d\u5f00\u7f51\u5740\u8f93\u5165:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 129
    :goto_53
    return-void
.end method

.method private static putBe32([BII)V
    .registers 5

    .line 678
    ushr-int/lit8 v0, p2, 0x18

    int-to-byte v0, v0

    aput-byte v0, p0, p1

    .line 679
    add-int/lit8 v0, p1, 0x1

    ushr-int/lit8 v1, p2, 0x10

    int-to-byte v1, v1

    aput-byte v1, p0, v0

    .line 680
    add-int/lit8 v0, p1, 0x2

    ushr-int/lit8 v1, p2, 0x8

    int-to-byte v1, v1

    aput-byte v1, p0, v0

    .line 681
    add-int/lit8 p1, p1, 0x3

    int-to-byte p2, p2

    aput-byte p2, p0, p1

    .line 682
    return-void
.end method

.method private static readAll(Ljava/io/InputStream;)[B
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 685
    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 687
    :cond_4
    :try_start_4
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 688
    const/16 v1, 0x2000

    new-array v1, v1, [B

    .line 690
    :goto_d
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_18

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_d

    .line 691
    :cond_18
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0
    :try_end_1c
    .catchall {:try_start_4 .. :try_end_1c} :catchall_20

    .line 693
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 691
    return-object v0

    .line 693
    :catchall_20
    move-exception v0

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 694
    goto :goto_26

    :goto_25
    throw v0

    :goto_26
    goto :goto_25
.end method

.method private static restart(Landroid/app/Activity;)V
    .registers 5

    .line 379
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "restartRuntime"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 380
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 381
    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_16
    .catchall {:try_start_0 .. :try_end_16} :catchall_17

    .line 384
    goto :goto_18

    .line 382
    :catchall_17
    move-exception p0

    .line 385
    :goto_18
    return-void
.end method

.method private static sanitize(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 717
    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    .line 718
    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 719
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 720
    const/4 v1, 0x0

    :goto_f
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_4e

    .line 721
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 722
    const/16 v3, 0x20

    if-lt v2, v3, :cond_46

    const/16 v3, 0x2f

    if-eq v2, v3, :cond_46

    const/16 v3, 0x5c

    if-eq v2, v3, :cond_46

    const/16 v3, 0x3a

    if-eq v2, v3, :cond_46

    const/16 v3, 0x2a

    if-eq v2, v3, :cond_46

    const/16 v3, 0x3f

    if-eq v2, v3, :cond_46

    const/16 v3, 0x22

    if-eq v2, v3, :cond_46

    const/16 v3, 0x3c

    if-eq v2, v3, :cond_46

    const/16 v3, 0x3e

    if-eq v2, v3, :cond_46

    const/16 v3, 0x7c

    if-ne v2, v3, :cond_42

    goto :goto_46

    .line 726
    :cond_42
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_4b

    .line 724
    :cond_46
    :goto_46
    const/16 v2, 0x5f

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 720
    :goto_4b
    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    .line 729
    :cond_4e
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 730
    :goto_56
    const-string v0, "."

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_64

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_56

    .line 731
    :cond_64
    return-object p0
.end method

.method public static showImportMenu(Landroid/app/Activity;Ljava/lang/String;)V
    .registers 6

    .line 58
    const/4 v0, 0x2

    const/4 v1, 0x0

    :try_start_2
    new-array v0, v0, [Ljava/lang/String;

    const-string v2, "\u4ece\u76f8\u518c\u9009\u62e9"

    aput-object v2, v0, v1

    const/4 v2, 0x1

    const-string v3, "\u4ece\u7f51\u5740\u5bfc\u5165"

    aput-object v3, v0, v2

    .line 59
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v3, "\u5bfc\u5165\u89d2\u8272\u5361"

    .line 60
    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    new-instance v3, Lcom/sillytavern/mobile/CharAlbumImport$1;

    invoke-direct {v3, p0, p1}, Lcom/sillytavern/mobile/CharAlbumImport$1;-><init>(Landroid/app/Activity;Ljava/lang/String;)V

    .line 61
    invoke-virtual {v2, v0, v3}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "\u53d6\u6d88"

    const/4 v2, 0x0

    .line 71
    invoke-virtual {p1, v0, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 72
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    :try_end_2b
    .catchall {:try_start_2 .. :try_end_2b} :catchall_2c

    .line 75
    goto :goto_4b

    .line 73
    :catchall_2c
    move-exception p1

    .line 74
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u6253\u4e0d\u5f00\u5bfc\u5165\u83dc\u5355:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 76
    :goto_4b
    return-void
.end method

.method private static uniqueFile(Ljava/io/File;Ljava/lang/String;JI)Ljava/io/File;
    .registers 11

    .line 735
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 736
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_c

    return-object v0

    .line 737
    :cond_c
    const/16 v0, 0x2e

    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    .line 738
    if-lez v0, :cond_1a

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    goto :goto_1b

    :cond_1a
    move-object v1, p1

    .line 739
    :goto_1b
    const-string v2, ".png"

    if-lez v0, :cond_24

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_25

    :cond_24
    move-object p1, v2

    .line 740
    :goto_25
    const/4 v0, 0x1

    :goto_26
    const/16 v3, 0x3e8

    const-string v4, "_"

    if-ge v0, v3, :cond_64

    .line 741
    new-instance v3, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, p0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 742
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_61

    return-object v3

    .line 740
    :cond_61
    add-int/lit8 v0, v0, 0x1

    goto :goto_26

    .line 744
    :cond_64
    new-instance p1, Ljava/io/File;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "char_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide p3

    invoke-virtual {p2, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p0, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object p1
.end method

.method private static userDir(Ljava/lang/String;)Ljava/io/File;
    .registers 11

    .line 748
    new-instance v0, Ljava/io/File;

    const-string v1, "data"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 749
    new-instance p0, Ljava/io/File;

    const-string v1, "default-user"

    invoke-direct {p0, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 750
    new-instance v1, Ljava/io/File;

    const-string v2, "settings.json"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_1c

    return-object p0

    .line 751
    :cond_1c
    const/4 v1, 0x0

    .line 752
    const-wide/16 v3, -0x1

    .line 753
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 754
    if-eqz v0, :cond_4d

    .line 755
    const/4 v5, 0x0

    :goto_26
    array-length v6, v0

    if-ge v5, v6, :cond_4d

    .line 756
    aget-object v6, v0, v5

    .line 757
    if-eqz v6, :cond_4a

    invoke-virtual {v6}, Ljava/io/File;->isDirectory()Z

    move-result v7

    if-nez v7, :cond_34

    goto :goto_4a

    .line 758
    :cond_34
    new-instance v7, Ljava/io/File;

    invoke-direct {v7, v6, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 759
    invoke-virtual {v7}, Ljava/io/File;->isFile()Z

    move-result v8

    if-nez v8, :cond_40

    goto :goto_4a

    .line 760
    :cond_40
    invoke-virtual {v7}, Ljava/io/File;->length()J

    move-result-wide v7

    .line 761
    cmp-long v9, v7, v3

    if-lez v9, :cond_4a

    move-object v1, v6

    move-wide v3, v7

    .line 755
    :cond_4a
    :goto_4a
    add-int/lit8 v5, v5, 0x1

    goto :goto_26

    .line 764
    :cond_4d
    if-eqz v1, :cond_50

    move-object p0, v1

    :cond_50
    return-object p0
.end method

.method private static writeWork(Ljava/lang/String;Lcom/sillytavern/mobile/CharAlbumImport$Work;Z)V
    .registers 6

    .line 356
    :try_start_0
    invoke-static {p0}, Lcom/sillytavern/mobile/CharAlbumImport;->charDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    .line 357
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_d

    .line 358
    invoke-virtual {p0}, Ljava/io/File;->mkdirs()Z

    .line 361
    :cond_d
    if-eqz p2, :cond_1b

    iget-object p2, p1, Lcom/sillytavern/mobile/CharAlbumImport$Work;->existFile:Ljava/lang/String;

    if-eqz p2, :cond_1b

    .line 362
    new-instance p2, Ljava/io/File;

    iget-object v0, p1, Lcom/sillytavern/mobile/CharAlbumImport$Work;->existFile:Ljava/lang/String;

    invoke-direct {p2, p0, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    goto :goto_26

    .line 364
    :cond_1b
    iget-object p2, p1, Lcom/sillytavern/mobile/CharAlbumImport$Work;->finalName:Ljava/lang/String;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const/4 v2, 0x0

    invoke-static {p0, p2, v0, v1, v2}, Lcom/sillytavern/mobile/CharAlbumImport;->uniqueFile(Ljava/io/File;Ljava/lang/String;JI)Ljava/io/File;

    move-result-object p2

    .line 366
    :goto_26
    new-instance p0, Ljava/io/FileOutputStream;

    invoke-direct {p0, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_2b
    .catchall {:try_start_0 .. :try_end_2b} :catchall_3a

    .line 368
    :try_start_2b
    iget-object p1, p1, Lcom/sillytavern/mobile/CharAlbumImport$Work;->bytes:[B

    invoke-virtual {p0, p1}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_30
    .catchall {:try_start_2b .. :try_end_30} :catchall_35

    .line 370
    :try_start_30
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V

    .line 371
    nop

    .line 374
    goto :goto_3b

    .line 370
    :catchall_35
    move-exception p1

    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V

    .line 371
    throw p1
    :try_end_3a
    .catchall {:try_start_30 .. :try_end_3a} :catchall_3a

    .line 372
    :catchall_3a
    move-exception p0

    .line 375
    :goto_3b
    return-void
.end method
