.class public final Lcom/sillytavern/mobile/CharAlbumImport;
.super Ljava/lang/Object;
.source "CharAlbumImport.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sillytavern/mobile/CharAlbumImport$Work;,
        Lcom/sillytavern/mobile/CharAlbumImport$DelEntry;
    }
.end annotation


# static fields
.field private static final ACTION_PICK_IMAGES:Ljava/lang/String; = "android.provider.action.PICK_IMAGES"

.field private static final EXTRA_PICK_IMAGES_MAX:Ljava/lang/String; = "android.provider.extra.PICK_IMAGES_MAX"

.field private static final REQ:I = 0x26b7


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/lang/String;)[B
    .registers 1

    .line 39
    invoke-static {p0}, Lcom/sillytavern/mobile/CharAlbumImport;->download(Ljava/lang/String;)[B

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100([B)Z
    .registers 1

    .line 39
    invoke-static {p0}, Lcom/sillytavern/mobile/CharAlbumImport;->isPng([B)Z

    move-result p0

    return p0
.end method

.method static synthetic access$200([B)Z
    .registers 1

    .line 39
    invoke-static {p0}, Lcom/sillytavern/mobile/CharAlbumImport;->isJson([B)Z

    move-result p0

    return p0
.end method

.method static synthetic access$300(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    .line 39
    invoke-static {p0}, Lcom/sillytavern/mobile/CharAlbumImport;->nameFromUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$400(Landroid/app/Activity;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;)V
    .registers 4

    .line 39
    invoke-static {p0, p1, p2, p3}, Lcom/sillytavern/mobile/CharAlbumImport;->commitImports(Landroid/app/Activity;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    return-void
.end method

.method static synthetic access$500(Landroid/app/Activity;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/Map;I[I)V
    .registers 6

    .line 39
    invoke-static/range {p0 .. p5}, Lcom/sillytavern/mobile/CharAlbumImport;->askNext(Landroid/app/Activity;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/Map;I[I)V

    return-void
.end method

.method static synthetic access$600(Ljava/lang/String;Lcom/sillytavern/mobile/CharAlbumImport$Work;Z)V
    .registers 3

    .line 39
    invoke-static {p0, p1, p2}, Lcom/sillytavern/mobile/CharAlbumImport;->writeWork(Ljava/lang/String;Lcom/sillytavern/mobile/CharAlbumImport$Work;Z)V

    return-void
.end method

.method static synthetic access$700(Landroid/app/Activity;Ljava/lang/String;Ljava/util/ArrayList;[ZZ)V
    .registers 5

    .line 39
    invoke-static {p0, p1, p2, p3, p4}, Lcom/sillytavern/mobile/CharAlbumImport;->confirmDelete(Landroid/app/Activity;Ljava/lang/String;Ljava/util/ArrayList;[ZZ)V

    return-void
.end method

.method static synthetic access$800(Landroid/app/Activity;Ljava/lang/String;Ljava/util/ArrayList;[ZZ)V
    .registers 5

    .line 39
    invoke-static {p0, p1, p2, p3, p4}, Lcom/sillytavern/mobile/CharAlbumImport;->doDelete(Landroid/app/Activity;Ljava/lang/String;Ljava/util/ArrayList;[ZZ)V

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

    .line 319
    move-object v8, p0

    move/from16 v9, p4

    invoke-virtual/range {p2 .. p2}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    if-lt v9, v0, :cond_3e

    .line 320
    aget v0, p5, v1

    if-lez v0, :cond_34

    .line 322
    invoke-static/range {p1 .. p1}, Lcom/sillytavern/mobile/CharAlbumImport;->signalCharReload(Ljava/lang/String;)V

    .line 323
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5df2\u5bfc\u5165 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget v2, p5, v1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u4e2a\u89d2\u8272\u5361\uff0c\u9152\u9986\u89d2\u8272\u5217\u8868\u5c06\u81ea\u52a8\u5237\u65b0"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_3d

    .line 325
    :cond_34
    const-string v0, "\u6ca1\u6709\u5bfc\u5165\u4efb\u4f55\u89d2\u8272\u5361"

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 327
    :goto_3d
    return-void

    .line 329
    :cond_3e
    move-object/from16 v10, p2

    invoke-virtual {v10, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lcom/sillytavern/mobile/CharAlbumImport$Work;

    .line 330
    iget-object v0, v2, Lcom/sillytavern/mobile/CharAlbumImport$Work;->existFile:Ljava/lang/String;

    const/4 v3, 0x1

    if-nez v0, :cond_65

    .line 331
    move-object/from16 v11, p1

    invoke-static {v11, v2, v1}, Lcom/sillytavern/mobile/CharAlbumImport;->writeWork(Ljava/lang/String;Lcom/sillytavern/mobile/CharAlbumImport$Work;Z)V

    .line 332
    aget v0, p5, v1

    add-int/2addr v0, v3

    aput v0, p5, v1

    .line 333
    add-int/lit8 v4, v9, 0x1

    move-object v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v5, p5

    invoke-static/range {v0 .. v5}, Lcom/sillytavern/mobile/CharAlbumImport;->askNext(Landroid/app/Activity;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/Map;I[I)V

    .line 334
    return-void

    .line 337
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

    .line 342
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u540c\u540d\u89d2\u8272\u300c"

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

    .line 343
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v13

    new-instance v14, Lcom/sillytavern/mobile/CharAlbumImport$5;

    move-object v0, v14

    move-object/from16 v1, p1

    move-object/from16 v3, p5

    move-object v4, p0

    move-object/from16 v5, p2

    move-object/from16 v6, p3

    move/from16 v7, p4

    invoke-direct/range {v0 .. v7}, Lcom/sillytavern/mobile/CharAlbumImport$5;-><init>(Ljava/lang/String;Lcom/sillytavern/mobile/CharAlbumImport$Work;[ILandroid/app/Activity;Ljava/util/ArrayList;Ljava/util/Map;I)V

    .line 344
    invoke-virtual {v13, v12, v14}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v7

    new-instance v12, Lcom/sillytavern/mobile/CharAlbumImport$4;

    move-object v0, v12

    move-object v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move/from16 v5, p4

    move-object/from16 v6, p5

    invoke-direct/range {v0 .. v6}, Lcom/sillytavern/mobile/CharAlbumImport$4;-><init>(Landroid/app/Activity;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/Map;I[I)V

    .line 361
    invoke-virtual {v7, v12}, Landroid/app/AlertDialog$Builder;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 367
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 368
    return-void
.end method

.method private static be32([BI)I
    .registers 4

    .line 689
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

    .line 407
    invoke-static {p0}, Lcom/sillytavern/mobile/CharAlbumImport;->sanitize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 408
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_c

    .line 409
    const-string p0, "role"

    .line 411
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

    .line 671
    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object p0

    .line 672
    const-string v0, "tEXt"

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    .line 673
    array-length v1, p0

    add-int/lit8 v1, v1, 0x1

    array-length v2, p1

    add-int/2addr v1, v2

    new-array v2, v1, [B

    .line 674
    array-length v3, p0

    const/4 v4, 0x0

    invoke-static {p0, v4, v2, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 675
    array-length v3, p0

    aput-byte v4, v2, v3

    .line 676
    array-length p0, p0

    add-int/lit8 p0, p0, 0x1

    array-length v3, p1

    invoke-static {p1, v4, v2, p0, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 677
    add-int/lit8 p0, v1, 0xc

    new-array p0, p0, [B

    .line 678
    invoke-static {p0, v4, v1}, Lcom/sillytavern/mobile/CharAlbumImport;->putBe32([BII)V

    .line 679
    const/4 p1, 0x4

    invoke-static {v0, v4, p0, p1, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 680
    const/16 p1, 0x8

    invoke-static {v2, v4, p0, p1, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 681
    new-instance v3, Ljava/util/zip/CRC32;

    invoke-direct {v3}, Ljava/util/zip/CRC32;-><init>()V

    .line 682
    invoke-virtual {v3, v0}, Ljava/util/zip/CRC32;->update([B)V

    .line 683
    invoke-virtual {v3, v2}, Ljava/util/zip/CRC32;->update([B)V

    .line 684
    add-int/2addr v1, p1

    invoke-virtual {v3}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v2

    long-to-int p1, v2

    invoke-static {p0, v1, p1}, Lcom/sillytavern/mobile/CharAlbumImport;->putBe32([BII)V

    .line 685
    return-object p0
.end method

.method private static cardWorld([B)Ljava/lang/String;
    .registers 5

    .line 941
    const-string v0, "extensions"

    .line 942
    const/4 v1, 0x0

    :try_start_3
    invoke-static {p0}, Lcom/sillytavern/mobile/CharAlbumImport;->isPng([B)Z

    move-result v2

    if-eqz v2, :cond_e

    invoke-static {p0}, Lcom/sillytavern/mobile/CharAlbumImport;->findCardJson([B)Ljava/lang/String;

    move-result-object p0

    goto :goto_1e

    .line 943
    :cond_e
    invoke-static {p0}, Lcom/sillytavern/mobile/CharAlbumImport;->isJson([B)Z

    move-result v2

    if-eqz v2, :cond_1d

    new-instance v2, Ljava/lang/String;

    const-string v3, "UTF-8"

    invoke-direct {v2, p0, v3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    move-object p0, v2

    goto :goto_1e

    :cond_1d
    move-object p0, v1

    .line 944
    :goto_1e
    if-eqz p0, :cond_5a

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_27

    goto :goto_5a

    .line 945
    :cond_27
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 946
    const-string p0, "data"

    invoke-virtual {v2, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 947
    if-eqz p0, :cond_35

    goto :goto_36

    :cond_35
    move-object p0, v2

    .line 948
    :goto_36
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 949
    if-nez p0, :cond_40

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 950
    :cond_40
    if-nez p0, :cond_43

    return-object v1

    .line 951
    :cond_43
    const-string v0, "world"

    const-string v2, ""

    invoke-virtual {p0, v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 952
    if-nez p0, :cond_4e

    return-object v1

    .line 953
    :cond_4e
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 954
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0
    :try_end_56
    .catchall {:try_start_3 .. :try_end_56} :catchall_5b

    if-lez v0, :cond_59

    move-object v1, p0

    :cond_59
    return-object v1

    .line 944
    :cond_5a
    :goto_5a
    return-object v1

    .line 955
    :catchall_5b
    move-exception p0

    .line 956
    return-object v1
.end method

.method private static charDir(Ljava/lang/String;)Ljava/io/File;
    .registers 3

    .line 795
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

    .line 289
    const/4 v0, 0x0

    :try_start_1
    invoke-static {p1}, Lcom/sillytavern/mobile/CharAlbumImport;->existingNames(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v4

    .line 290
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 291
    const/4 v1, 0x0

    :goto_b
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_6b

    .line 292
    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    .line 293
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

    .line 295
    :goto_28
    nop

    .line 296
    invoke-static {v2}, Lcom/sillytavern/mobile/CharAlbumImport;->isPng([B)Z

    move-result v6

    if-eqz v6, :cond_33

    .line 297
    invoke-static {v2, v5}, Lcom/sillytavern/mobile/CharAlbumImport;->ensureCharaData([BLjava/lang/String;)[B

    move-result-object v2

    .line 299
    :cond_33
    invoke-static {v2, v5}, Lcom/sillytavern/mobile/CharAlbumImport;->parseCardName([BLjava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 300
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

    .line 301
    new-instance v7, Lcom/sillytavern/mobile/CharAlbumImport$Work;

    invoke-direct {v7}, Lcom/sillytavern/mobile/CharAlbumImport$Work;-><init>()V

    .line 302
    iput-object v2, v7, Lcom/sillytavern/mobile/CharAlbumImport$Work;->bytes:[B

    .line 303
    iput-object v5, v7, Lcom/sillytavern/mobile/CharAlbumImport$Work;->realName:Ljava/lang/String;

    .line 304
    iput-object v6, v7, Lcom/sillytavern/mobile/CharAlbumImport$Work;->finalName:Ljava/lang/String;

    .line 305
    invoke-virtual {v5}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    .line 306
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

    .line 307
    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 291
    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    .line 309
    :cond_6b
    const/4 p2, 0x1

    new-array v6, p2, [I

    aput v0, v6, v0

    .line 310
    const/4 v5, 0x0

    move-object v1, p0

    move-object v2, p1

    invoke-static/range {v1 .. v6}, Lcom/sillytavern/mobile/CharAlbumImport;->askNext(Landroid/app/Activity;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/Map;I[I)V
    :try_end_76
    .catchall {:try_start_1 .. :try_end_76} :catchall_77

    .line 313
    goto :goto_96

    .line 311
    :catchall_77
    move-exception p1

    .line 312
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

    .line 314
    :goto_96
    return-void
.end method

.method private static confirmDelete(Landroid/app/Activity;Ljava/lang/String;Ljava/util/ArrayList;[ZZ)V
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList<",
            "Lcom/sillytavern/mobile/CharAlbumImport$DelEntry;",
            ">;[ZZ)V"
        }
    .end annotation

    .line 872
    nop

    .line 873
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 874
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 875
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 876
    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_13
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge v4, v6, :cond_5d

    array-length v6, p3

    if-ge v4, v6, :cond_5d

    .line 877
    aget-boolean v6, p3, v4

    if-nez v6, :cond_21

    goto :goto_5a

    .line 878
    :cond_21
    invoke-virtual {p2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/sillytavern/mobile/CharAlbumImport$DelEntry;

    .line 879
    add-int/lit8 v5, v5, 0x1

    .line 880
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v7

    const-string v8, "\u3001"

    if-lez v7, :cond_34

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 881
    :cond_34
    iget-object v7, v6, Lcom/sillytavern/mobile/CharAlbumImport$DelEntry;->name:Ljava/lang/String;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 882
    if-eqz p4, :cond_5a

    iget-object v7, v6, Lcom/sillytavern/mobile/CharAlbumImport$DelEntry;->world:Ljava/lang/String;

    if-eqz v7, :cond_5a

    iget-object v7, v6, Lcom/sillytavern/mobile/CharAlbumImport$DelEntry;->world:Ljava/lang/String;

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_5a

    .line 883
    iget-object v7, v6, Lcom/sillytavern/mobile/CharAlbumImport$DelEntry;->world:Ljava/lang/String;

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 884
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v7

    if-lez v7, :cond_55

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 885
    :cond_55
    iget-object v6, v6, Lcom/sillytavern/mobile/CharAlbumImport$DelEntry;->world:Ljava/lang/String;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 876
    :cond_5a
    :goto_5a
    add-int/lit8 v4, v4, 0x1

    goto :goto_13

    .line 888
    :cond_5d
    if-nez v5, :cond_69

    .line 889
    const-string p1, "\u8bf7\u5148\u52fe\u9009\u8981\u5220\u9664\u7684\u89d2\u8272"

    invoke-static {p0, p1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 890
    return-void

    .line 892
    :cond_69
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 893
    const-string v4, "\u786e\u8ba4\u5220\u9664 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " \u4e2a\u89d2\u8272\u5361\uff1a\u300c"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, "\u300d\uff1f"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 894
    if-eqz p4, :cond_b1

    .line 895
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_ac

    .line 896
    const-string v0, "\n\n\u5c06\u540c\u65f6\u5220\u9664 "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u672c\u4e16\u754c\u4e66\uff1a"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    .line 897
    const-string v0, "\n\u4e16\u754c\u4e66\u5220\u9664\u540e\u4e0d\u53ef\u6062\u590d\uff0c\u8bf7\u786e\u8ba4\u3002"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_b1

    .line 899
    :cond_ac
    const-string v0, "\n\n\u6240\u9009\u89d2\u8272\u672a\u7ed1\u5b9a\u4e16\u754c\u4e66\uff0c\u5c06\u53ea\u5220\u9664\u89d2\u8272\u5361\u3002"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 902
    :cond_b1
    :goto_b1
    const-string v0, "\n\n\u6b64\u64cd\u4f5c\u4e0d\u53ef\u6062\u590d\u3002"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 903
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 904
    const-string v1, "\u786e\u8ba4\u5220\u9664"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 905
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v8, Lcom/sillytavern/mobile/CharAlbumImport$9;

    move-object v2, v8

    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    move v7, p4

    invoke-direct/range {v2 .. v7}, Lcom/sillytavern/mobile/CharAlbumImport$9;-><init>(Landroid/app/Activity;Ljava/lang/String;Ljava/util/ArrayList;[ZZ)V

    .line 906
    invoke-virtual {v0, v1, v8}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const/4 p1, 0x0

    .line 912
    const-string p2, "\u53d6\u6d88"

    invoke-virtual {p0, p2, p1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 913
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 914
    return-void
.end method

.method private static deleteWorlds(Ljava/lang/String;Ljava/util/ArrayList;)I
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)I"
        }
    .end annotation

    .line 987
    const-string v0, "selected_world_info"

    .line 989
    const/4 v1, 0x0

    :try_start_3
    invoke-static {p0}, Lcom/sillytavern/mobile/CharAlbumImport;->userDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    .line 990
    new-instance v2, Ljava/io/File;

    const-string v3, "worldinfo.json"

    invoke-direct {v2, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 991
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v3
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_cc

    const-string v4, "UTF-8"

    if-eqz v3, :cond_5e

    .line 992
    :try_start_16
    new-instance v3, Ljava/lang/String;

    new-instance v5, Ljava/io/FileInputStream;

    invoke-direct {v5, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-static {v5}, Lcom/sillytavern/mobile/CharAlbumImport;->readAll(Ljava/io/InputStream;)[B

    move-result-object v5

    invoke-direct {v3, v5, v4}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    .line 993
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_29
    .catchall {:try_start_16 .. :try_end_29} :catchall_cc

    .line 994
    const/4 v3, 0x0

    const/4 v6, 0x0

    :goto_2b
    :try_start_2b
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-ge v3, v7, :cond_45

    .line 995
    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 996
    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_42

    .line 997
    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 998
    add-int/lit8 v6, v6, 0x1

    .line 994
    :cond_42
    add-int/lit8 v3, v3, 0x1

    goto :goto_2b

    .line 1001
    :cond_45
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_4a
    .catchall {:try_start_2b .. :try_end_4a} :catchall_c9

    .line 1002
    :try_start_4a
    invoke-virtual {v5}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_55
    .catchall {:try_start_4a .. :try_end_55} :catchall_59

    :try_start_55
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V

    goto :goto_5f

    :catchall_59
    move-exception p0

    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V

    throw p0

    .line 991
    :cond_5e
    const/4 v6, 0x0

    .line 1005
    :goto_5f
    new-instance v2, Ljava/io/File;

    const-string v3, "settings.json"

    invoke-direct {v2, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1006
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result p0
    :try_end_6a
    .catchall {:try_start_55 .. :try_end_6a} :catchall_c9

    if-eqz p0, :cond_c8

    if-lez v6, :cond_c8

    .line 1008
    :try_start_6e
    new-instance p0, Ljava/lang/String;

    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-static {v3}, Lcom/sillytavern/mobile/CharAlbumImport;->readAll(Ljava/io/InputStream;)[B

    move-result-object v3

    invoke-direct {p0, v3, v4}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    .line 1009
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 1010
    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_c8

    .line 1011
    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 1012
    if-eqz p0, :cond_c8

    .line 1013
    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5}, Lorg/json/JSONArray;-><init>()V

    .line 1014
    nop

    :goto_93
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v1, v7, :cond_ab

    .line 1015
    const-string v7, ""

    invoke-virtual {p0, v1, v7}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 1016
    invoke-virtual {p1, v7}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_a8

    invoke-virtual {v5, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 1014
    :cond_a8
    add-int/lit8 v1, v1, 0x1

    goto :goto_93

    .line 1018
    :cond_ab
    invoke-virtual {v3, v0, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1019
    new-instance p0, Ljava/io/FileOutputStream;

    invoke-direct {p0, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_b3
    .catchall {:try_start_6e .. :try_end_b3} :catchall_c7

    .line 1020
    :try_start_b3
    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_be
    .catchall {:try_start_b3 .. :try_end_be} :catchall_c2

    :try_start_be
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V

    goto :goto_c8

    :catchall_c2
    move-exception p1

    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V

    throw p1
    :try_end_c7
    .catchall {:try_start_be .. :try_end_c7} :catchall_c7

    .line 1023
    :catchall_c7
    move-exception p0

    .line 1025
    :cond_c8
    :goto_c8
    goto :goto_ce

    :catchall_c9
    move-exception p0

    move v1, v6

    goto :goto_cd

    :catchall_cc
    move-exception p0

    :goto_cd
    move v6, v1

    .line 1026
    :goto_ce
    return v6
.end method

.method private static displayName(Landroid/app/Activity;Landroid/net/Uri;)Ljava/lang/String;
    .registers 9

    .line 714
    nop

    .line 716
    const/4 v0, 0x0

    :try_start_2
    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 717
    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v2, p1

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0
    :try_end_f
    .catchall {:try_start_2 .. :try_end_f} :catchall_35

    .line 718
    if-eqz p0, :cond_2d

    :try_start_11
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p1

    if-eqz p1, :cond_2d

    .line 719
    const-string p1, "_display_name"

    invoke-interface {p0, p1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p1

    .line 720
    if-ltz p1, :cond_2d

    invoke-interface {p0, p1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p1
    :try_end_23
    .catchall {:try_start_11 .. :try_end_23} :catchall_2b

    .line 725
    if-eqz p0, :cond_2a

    .line 726
    :try_start_25
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_28
    .catchall {:try_start_25 .. :try_end_28} :catchall_29

    goto :goto_2a

    :catchall_29
    move-exception p0

    .line 720
    :cond_2a
    :goto_2a
    return-object p1

    .line 722
    :catchall_2b
    move-exception p1

    goto :goto_37

    .line 725
    :cond_2d
    if-eqz p0, :cond_3c

    .line 726
    :try_start_2f
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    goto :goto_3c

    :catchall_33
    move-exception p0

    goto :goto_3c

    .line 722
    :catchall_35
    move-exception p0

    move-object p0, v0

    .line 725
    :goto_37
    if-eqz p0, :cond_3c

    .line 726
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_3c
    .catchall {:try_start_2f .. :try_end_3c} :catchall_33

    .line 729
    :cond_3c
    :goto_3c
    return-object v0
.end method

.method private static doDelete(Landroid/app/Activity;Ljava/lang/String;Ljava/util/ArrayList;[ZZ)V
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList<",
            "Lcom/sillytavern/mobile/CharAlbumImport$DelEntry;",
            ">;[ZZ)V"
        }
    .end annotation

    .line 963
    nop

    .line 964
    const/4 v0, 0x0

    :try_start_2
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 965
    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_9
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v2, v4, :cond_4c

    array-length v4, p3

    if-ge v2, v4, :cond_4c

    .line 966
    aget-boolean v4, p3, v2

    if-nez v4, :cond_17

    goto :goto_49

    .line 967
    :cond_17
    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sillytavern/mobile/CharAlbumImport$DelEntry;

    .line 968
    new-instance v5, Ljava/io/File;

    invoke-static {p1}, Lcom/sillytavern/mobile/CharAlbumImport;->charDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v6

    iget-object v7, v4, Lcom/sillytavern/mobile/CharAlbumImport$DelEntry;->file:Ljava/lang/String;

    invoke-direct {v5, v6, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 969
    invoke-virtual {v5}, Ljava/io/File;->isFile()Z

    move-result v6

    if-eqz v6, :cond_36

    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    move-result v5

    if-eqz v5, :cond_36

    add-int/lit8 v3, v3, 0x1

    .line 970
    :cond_36
    if-eqz p4, :cond_49

    iget-object v5, v4, Lcom/sillytavern/mobile/CharAlbumImport$DelEntry;->world:Ljava/lang/String;

    if-eqz v5, :cond_49

    iget-object v5, v4, Lcom/sillytavern/mobile/CharAlbumImport$DelEntry;->world:Ljava/lang/String;

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_49

    iget-object v4, v4, Lcom/sillytavern/mobile/CharAlbumImport$DelEntry;->world:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 965
    :cond_49
    :goto_49
    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    .line 972
    :cond_4c
    nop

    .line 973
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result p2

    if-lez p2, :cond_58

    .line 974
    invoke-static {p1, v1}, Lcom/sillytavern/mobile/CharAlbumImport;->deleteWorlds(Ljava/lang/String;Ljava/util/ArrayList;)I

    move-result p1

    goto :goto_59

    .line 973
    :cond_58
    const/4 p1, 0x0

    .line 976
    :goto_59
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "\u5df2\u5220\u9664 "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " \u4e2a\u89d2\u8272\u5361"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 977
    if-eqz p4, :cond_91

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, "\uff0c"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " \u672c\u4e16\u754c\u4e66"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 978
    :cond_91
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\uff0c\u8fdb\u5165\u9152\u9986\u751f\u6548"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 979
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_ab
    .catchall {:try_start_2 .. :try_end_ab} :catchall_ac

    .line 982
    goto :goto_cb

    .line 980
    :catchall_ac
    move-exception p1

    .line 981
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "\u5220\u9664\u5931\u8d25:"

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

    .line 983
    :goto_cb
    return-void
.end method

.method private static download(Ljava/lang/String;)[B
    .registers 11

    .line 161
    nop

    .line 163
    const/4 v0, 0x0

    :try_start_2
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 164
    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;
    :try_end_d
    .catchall {:try_start_2 .. :try_end_d} :catchall_6e

    .line 165
    const/4 v1, 0x1

    :try_start_e
    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 166
    const/16 v1, 0x1f40

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 167
    const/16 v1, 0x2ee0

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 168
    const-string v1, "GET"

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 169
    const-string v1, "User-Agent"

    const-string v2, "Mozilla/5.0 SillyBar"

    invoke-virtual {p0, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 170
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1

    .line 171
    const/16 v2, 0xc8

    if-lt v1, v2, :cond_65

    const/16 v2, 0x12c

    if-lt v1, v2, :cond_34

    goto :goto_65

    .line 174
    :cond_34
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    .line 175
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 176
    const/16 v3, 0x2000

    new-array v3, v3, [B

    .line 178
    const-wide/16 v4, 0x0

    .line 179
    :goto_43
    invoke-virtual {v1, v3}, Ljava/io/InputStream;->read([B)I

    move-result v6

    if-lez v6, :cond_58

    .line 180
    int-to-long v7, v6

    add-long/2addr v4, v7

    .line 181
    const-wide/32 v7, 0x1900000

    cmp-long v9, v4, v7

    if-lez v9, :cond_53

    .line 182
    goto :goto_58

    .line 184
    :cond_53
    const/4 v7, 0x0

    invoke-virtual {v2, v3, v7, v6}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_43

    .line 186
    :cond_58
    :goto_58
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 187
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0
    :try_end_5f
    .catchall {:try_start_e .. :try_end_5f} :catchall_6c

    .line 191
    if-eqz p0, :cond_64

    .line 192
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 187
    :cond_64
    return-object v0

    .line 172
    :cond_65
    :goto_65
    nop

    .line 191
    if-eqz p0, :cond_6b

    .line 192
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 172
    :cond_6b
    return-object v0

    .line 188
    :catchall_6c
    move-exception v1

    goto :goto_70

    :catchall_6e
    move-exception p0

    move-object p0, v0

    .line 189
    :goto_70
    nop

    .line 191
    if-eqz p0, :cond_76

    .line 192
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 189
    :cond_76
    return-object v0
.end method

.method private static ensureCharaData([BLjava/lang/String;)[B
    .registers 6

    .line 590
    const-string v0, ""

    :try_start_2
    invoke-static {p0}, Lcom/sillytavern/mobile/CharAlbumImport;->hasCharaChunk([B)Z

    move-result v1
    :try_end_6
    .catchall {:try_start_2 .. :try_end_6} :catchall_c4

    if-eqz v1, :cond_9

    .line 591
    return-object p0

    .line 593
    :cond_9
    nop

    .line 594
    const-string v1, "role"

    if-nez p1, :cond_f

    move-object p1, v1

    .line 595
    :cond_f
    const/16 v2, 0x2e

    :try_start_11
    invoke-virtual {p1, v2}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v2

    .line 596
    const/4 v3, 0x0

    if-lez v2, :cond_1c

    invoke-virtual {p1, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 597
    :cond_1c
    invoke-static {p1}, Lcom/sillytavern/mobile/CharAlbumImport;->sanitize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 598
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_27

    goto :goto_28

    :cond_27
    move-object v1, p1

    .line 600
    :goto_28
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    .line 601
    const-string v2, "name"

    invoke-virtual {p1, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 602
    const-string v1, "description"

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 603
    const-string v1, "personality"

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 604
    const-string v1, "scenario"

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 605
    const-string v1, "first_mes"

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 606
    const-string v1, "mes_example"

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 607
    const-string v1, "creator_notes"

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 608
    const-string v1, "system_prompt"

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 609
    const-string v1, "post_history_instructions"

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 610
    const-string v1, "alternate_greetings"

    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 611
    const-string v1, "tags"

    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 612
    const-string v1, "creator"

    const-string v2, "SillyBar"

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 613
    const-string v1, "character_version"

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 614
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 615
    const-string v1, "spec"

    const-string v2, "chara_card_v2"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 616
    const-string v1, "spec_version"

    const-string v2, "2.0"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 617
    const-string v1, "data"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 619
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "UTF-8"

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    .line 620
    const/4 v0, 0x2

    invoke-static {p1, v0}, Landroid/util/Base64;->encode([BI)[B

    move-result-object p1

    .line 621
    invoke-static {p0}, Lcom/sillytavern/mobile/CharAlbumImport;->findIendOffset([B)I

    move-result v0

    .line 622
    const/16 v1, 0x8

    if-ge v0, v1, :cond_aa

    return-object p0

    .line 623
    :cond_aa
    const-string v1, "chara"

    invoke-static {v1, p1}, Lcom/sillytavern/mobile/CharAlbumImport;->buildTextChunk(Ljava/lang/String;[B)[B

    move-result-object p1

    .line 624
    array-length v1, p0

    array-length v2, p1

    add-int/2addr v1, v2

    new-array v1, v1, [B

    .line 625
    invoke-static {p0, v3, v1, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 626
    array-length v2, p1

    invoke-static {p1, v3, v1, v0, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 627
    array-length p1, p1

    add-int/2addr p1, v0

    array-length v2, p0

    sub-int/2addr v2, v0

    invoke-static {p0, v0, v1, p1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_c3
    .catchall {:try_start_11 .. :try_end_c3} :catchall_c4

    .line 628
    return-object v1

    .line 629
    :catchall_c4
    move-exception p1

    .line 630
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

    .line 544
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 546
    :try_start_5
    invoke-static {p0}, Lcom/sillytavern/mobile/CharAlbumImport;->charDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    .line 547
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    .line 548
    if-nez p0, :cond_10

    return-object v0

    .line 549
    :cond_10
    const/4 v1, 0x0

    :goto_11
    array-length v2, p0

    if-ge v1, v2, :cond_63

    .line 550
    aget-object v2, p0, v1

    .line 551
    if-eqz v2, :cond_60

    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v3

    if-nez v3, :cond_1f

    goto :goto_60

    .line 552
    :cond_1f
    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    .line 553
    const-string v4, ".png"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_38

    const-string v4, ".json"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_38

    goto :goto_60

    .line 554
    :cond_38
    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-static {v3}, Lcom/sillytavern/mobile/CharAlbumImport;->readAll(Ljava/io/InputStream;)[B

    move-result-object v3

    .line 555
    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sillytavern/mobile/CharAlbumImport;->parseCardName([BLjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 556
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_60

    .line 557
    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    .line 558
    invoke-interface {v0, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_60

    .line 559
    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_60
    .catchall {:try_start_5 .. :try_end_60} :catchall_64

    .line 549
    :cond_60
    :goto_60
    add-int/lit8 v1, v1, 0x1

    goto :goto_11

    .line 565
    :cond_63
    goto :goto_65

    .line 563
    :catchall_64
    move-exception p0

    .line 566
    :goto_65
    return-object v0
.end method

.method private static findCardJson([B)Ljava/lang/String;
    .registers 12

    .line 458
    const-string v0, "UTF-8"

    const/16 v1, 0x8

    .line 459
    :goto_4
    add-int/lit8 v2, v1, 0xc

    array-length v3, p0

    if-gt v2, v3, :cond_b5

    .line 460
    invoke-static {p0, v1}, Lcom/sillytavern/mobile/CharAlbumImport;->be32([BI)I

    move-result v3

    .line 461
    if-ltz v3, :cond_b5

    add-int/2addr v2, v3

    array-length v4, p0

    if-le v2, v4, :cond_15

    goto/16 :goto_b5

    .line 462
    :cond_15
    new-instance v2, Ljava/lang/String;

    add-int/lit8 v4, v1, 0x4

    const/4 v5, 0x4

    invoke-direct {v2, p0, v4, v5}, Ljava/lang/String;-><init>([BII)V

    .line 463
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

    .line 464
    :cond_35
    add-int/lit8 v4, v1, 0x8

    add-int v7, v4, v3

    .line 465
    const/4 v8, -0x1

    .line 466
    move v9, v4

    :goto_3b
    if-ge v9, v7, :cond_46

    .line 467
    aget-byte v10, p0, v9

    if-nez v10, :cond_43

    move v8, v9

    goto :goto_46

    .line 466
    :cond_43
    add-int/lit8 v9, v9, 0x1

    goto :goto_3b

    .line 469
    :cond_46
    :goto_46
    if-le v8, v4, :cond_a7

    .line 470
    new-instance v9, Ljava/lang/String;

    sub-int v10, v8, v4

    invoke-direct {v9, p0, v4, v10}, Ljava/lang/String;-><init>([BII)V

    .line 471
    invoke-virtual {v9}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    .line 472
    const-string v9, "chara"

    invoke-virtual {v4, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_63

    const-string v9, "ccv3"

    invoke-virtual {v4, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_a7

    .line 473
    :cond_63
    add-int/lit8 v8, v8, 0x1

    sub-int/2addr v7, v8

    new-array v4, v7, [B

    .line 474
    const/4 v9, 0x0

    invoke-static {p0, v8, v4, v9, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 475
    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_84

    const/4 v6, 0x1

    if-le v7, v6, :cond_84

    .line 476
    add-int/lit8 v7, v7, -0x1

    new-array v5, v7, [B

    .line 477
    invoke-static {v4, v6, v5, v9, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 478
    invoke-static {v5}, Lcom/sillytavern/mobile/CharAlbumImport;->inflate([B)[B

    move-result-object v5

    .line 479
    if-eqz v5, :cond_8f

    move-object v4, v5

    goto :goto_8f

    .line 480
    :cond_84
    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_8f

    .line 481
    invoke-static {v4}, Lcom/sillytavern/mobile/CharAlbumImport;->itxtText([B)[B

    move-result-object v4

    goto :goto_90

    .line 480
    :cond_8f
    :goto_8f
    nop

    .line 484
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

    .line 485
    :catchall_9f
    move-exception v5

    .line 486
    :try_start_a0
    new-instance v5, Ljava/lang/String;

    invoke-direct {v5, v4, v0}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_a5
    .catchall {:try_start_a0 .. :try_end_a5} :catchall_a6

    return-object v5

    :catchall_a6
    move-exception v4

    .line 491
    :cond_a7
    add-int/lit8 v3, v3, 0xc

    add-int/2addr v1, v3

    .line 492
    const-string v3, "IEND"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_b3

    goto :goto_b5

    .line 493
    :cond_b3
    goto/16 :goto_4

    .line 494
    :cond_b5
    :goto_b5
    const/4 p0, 0x0

    return-object p0
.end method

.method private static findIendOffset([B)I
    .registers 6

    .line 659
    const/16 v0, 0x8

    .line 660
    :goto_2
    add-int/lit8 v1, v0, 0xc

    array-length v2, p0

    const/4 v3, -0x1

    if-gt v1, v2, :cond_29

    .line 661
    invoke-static {p0, v0}, Lcom/sillytavern/mobile/CharAlbumImport;->be32([BI)I

    move-result v2

    .line 662
    if-ltz v2, :cond_28

    add-int/2addr v1, v2

    array-length v4, p0

    if-le v1, v4, :cond_13

    goto :goto_28

    .line 663
    :cond_13
    new-instance v1, Ljava/lang/String;

    add-int/lit8 v3, v0, 0x4

    const/4 v4, 0x4

    invoke-direct {v1, p0, v3, v4}, Ljava/lang/String;-><init>([BII)V

    .line 664
    const-string v3, "IEND"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_24

    return v0

    .line 665
    :cond_24
    add-int/lit8 v2, v2, 0xc

    add-int/2addr v0, v2

    .line 666
    goto :goto_2

    .line 662
    :cond_28
    :goto_28
    return v3

    .line 667
    :cond_29
    return v3
.end method

.method private static hasCharaChunk([B)Z
    .registers 10

    .line 635
    const/16 v0, 0x8

    .line 636
    :goto_2
    add-int/lit8 v1, v0, 0xc

    array-length v2, p0

    const/4 v3, 0x0

    if-gt v1, v2, :cond_70

    .line 637
    invoke-static {p0, v0}, Lcom/sillytavern/mobile/CharAlbumImport;->be32([BI)I

    move-result v2

    .line 638
    if-ltz v2, :cond_6f

    add-int/2addr v1, v2

    array-length v4, p0

    if-le v1, v4, :cond_13

    goto :goto_6f

    .line 639
    :cond_13
    new-instance v1, Ljava/lang/String;

    add-int/lit8 v4, v0, 0x4

    const/4 v5, 0x4

    invoke-direct {v1, p0, v4, v5}, Ljava/lang/String;-><init>([BII)V

    .line 640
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

    .line 641
    :cond_33
    add-int/lit8 v4, v0, 0x8

    add-int v5, v4, v2

    .line 642
    const/4 v6, -0x1

    .line 643
    move v7, v4

    :goto_39
    if-ge v7, v5, :cond_44

    .line 644
    aget-byte v8, p0, v7

    if-nez v8, :cond_41

    move v6, v7

    goto :goto_44

    .line 643
    :cond_41
    add-int/lit8 v7, v7, 0x1

    goto :goto_39

    .line 646
    :cond_44
    :goto_44
    if-le v6, v4, :cond_62

    .line 647
    new-instance v5, Ljava/lang/String;

    sub-int/2addr v6, v4

    invoke-direct {v5, p0, v4, v6}, Ljava/lang/String;-><init>([BII)V

    .line 648
    invoke-virtual {v5}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    .line 649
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

    .line 652
    :cond_62
    add-int/lit8 v2, v2, 0xc

    add-int/2addr v0, v2

    .line 653
    const-string v2, "IEND"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6e

    goto :goto_70

    .line 654
    :cond_6e
    goto :goto_2

    .line 638
    :cond_6f
    :goto_6f
    return v3

    .line 655
    :cond_70
    :goto_70
    return v3
.end method

.method private static inflate([B)[B
    .registers 5

    .line 499
    :try_start_0
    new-instance v0, Ljava/util/zip/Inflater;

    invoke-direct {v0}, Ljava/util/zip/Inflater;-><init>()V

    .line 500
    invoke-virtual {v0, p0}, Ljava/util/zip/Inflater;->setInput([B)V

    .line 501
    new-instance p0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 502
    const/16 v1, 0x1000

    new-array v1, v1, [B

    .line 504
    :goto_11
    invoke-virtual {v0}, Ljava/util/zip/Inflater;->finished()Z

    move-result v2

    if-nez v2, :cond_23

    .line 505
    invoke-virtual {v0, v1}, Ljava/util/zip/Inflater;->inflate([B)I

    move-result v2

    .line 506
    if-gtz v2, :cond_1e

    goto :goto_23

    .line 507
    :cond_1e
    const/4 v3, 0x0

    invoke-virtual {p0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_11

    .line 509
    :cond_23
    :goto_23
    invoke-virtual {v0}, Ljava/util/zip/Inflater;->end()V

    .line 510
    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0
    :try_end_2a
    .catchall {:try_start_0 .. :try_end_2a} :catchall_2b

    return-object p0

    .line 511
    :catchall_2b
    move-exception p0

    .line 512
    const/4 p0, 0x0

    return-object p0
.end method

.method private static isJson([B)Z
    .registers 5

    .line 570
    const/4 v0, 0x0

    if-eqz p0, :cond_33

    array-length v1, p0

    const/4 v2, 0x2

    if-ge v1, v2, :cond_8

    goto :goto_33

    .line 572
    :cond_8
    const/4 v1, 0x0

    :goto_9
    array-length v2, p0

    const/16 v3, 0x8

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    if-ge v1, v2, :cond_32

    .line 573
    aget-byte v2, p0, v1

    .line 574
    const/16 v3, 0x20

    if-eq v2, v3, :cond_2f

    const/16 v3, 0xa

    if-eq v2, v3, :cond_2f

    const/16 v3, 0xd

    if-eq v2, v3, :cond_2f

    const/16 v3, 0x9

    if-ne v2, v3, :cond_25

    goto :goto_2f

    .line 575
    :cond_25
    const/16 p0, 0x7b

    if-eq v2, p0, :cond_2d

    const/16 p0, 0x5b

    if-ne v2, p0, :cond_2e

    :cond_2d
    const/4 v0, 0x1

    :cond_2e
    return v0

    .line 572
    :cond_2f
    :goto_2f
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    .line 577
    :cond_32
    return v0

    .line 570
    :cond_33
    :goto_33
    return v0
.end method

.method private static isPng([B)Z
    .registers 6

    .line 581
    const/4 v0, 0x0

    if-eqz p0, :cond_42

    array-length v1, p0

    const/16 v2, 0x8

    if-ge v1, v2, :cond_9

    goto :goto_42

    .line 582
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

    .line 581
    :cond_42
    :goto_42
    return v0
.end method

.method private static itxtText([B)[B
    .registers 7

    .line 518
    nop

    .line 519
    :try_start_1
    array-length v0, p0

    if-gtz v0, :cond_5

    return-object p0

    .line 520
    :cond_5
    const/4 v0, 0x0

    aget-byte v1, p0, v0

    and-int/lit16 v1, v1, 0xff

    .line 521
    const/4 v2, 0x2

    .line 522
    nop

    .line 523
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

    .line 524
    :goto_1a
    if-gez v2, :cond_1d

    return-object p0

    .line 525
    :cond_1d
    const/4 v3, 0x1

    add-int/2addr v2, v3

    .line 526
    nop

    .line 527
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

    .line 528
    :cond_2d
    :goto_2d
    if-gez v4, :cond_30

    return-object p0

    .line 529
    :cond_30
    add-int/2addr v4, v3

    .line 530
    array-length v2, p0

    sub-int/2addr v2, v4

    new-array v5, v2, [B

    .line 531
    invoke-static {p0, v4, v5, v0, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 532
    if-ne v1, v3, :cond_42

    .line 533
    invoke-static {v5}, Lcom/sillytavern/mobile/CharAlbumImport;->inflate([B)[B

    move-result-object p0
    :try_end_3e
    .catchall {:try_start_1 .. :try_end_3e} :catchall_43

    .line 534
    if-eqz p0, :cond_41

    move-object v5, p0

    :cond_41
    return-object v5

    .line 536
    :cond_42
    return-object v5

    .line 537
    :catchall_43
    move-exception v0

    .line 538
    return-object p0
.end method

.method public static launch(Landroid/app/Activity;)V
    .registers 7

    .line 202
    nop

    .line 203
    const/4 v0, 0x0

    :try_start_2
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_4
    .catchall {:try_start_2 .. :try_end_4} :catchall_45

    const/16 v2, 0x21

    const-string v3, "image/*"

    const/4 v4, 0x0

    if-lt v1, v2, :cond_28

    .line 204
    :try_start_b
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.provider.action.PICK_IMAGES"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 205
    invoke-virtual {v1, v3}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 206
    const-string v2, "android.provider.extra.PICK_IMAGES_MAX"

    const/16 v5, 0x1e

    invoke-virtual {v1, v2, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 207
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {v2, v1, v0}, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;

    move-result-object v2

    if-nez v2, :cond_27

    .line 208
    goto :goto_28

    .line 207
    :cond_27
    move-object v4, v1

    .line 211
    :cond_28
    :goto_28
    if-nez v4, :cond_3f

    .line 212
    new-instance v4, Landroid/content/Intent;

    const-string v1, "android.intent.action.GET_CONTENT"

    invoke-direct {v4, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 213
    invoke-virtual {v4, v3}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 214
    const-string v1, "android.intent.extra.ALLOW_MULTIPLE"

    const/4 v2, 0x1

    invoke-virtual {v4, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 215
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v4, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 217
    :cond_3f
    const/16 v1, 0x26b7

    invoke-virtual {p0, v4, v1}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_44
    .catchall {:try_start_b .. :try_end_44} :catchall_45

    .line 220
    goto :goto_64

    .line 218
    :catchall_45
    move-exception v1

    .line 219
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

    .line 221
    :goto_64
    return-void
.end method

.method private static listForDelete(Ljava/lang/String;)Ljava/util/ArrayList;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/ArrayList<",
            "Lcom/sillytavern/mobile/CharAlbumImport$DelEntry;",
            ">;"
        }
    .end annotation

    .line 917
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 919
    :try_start_5
    invoke-static {p0}, Lcom/sillytavern/mobile/CharAlbumImport;->charDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    .line 920
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    .line 921
    if-nez p0, :cond_10

    return-object v0

    .line 922
    :cond_10
    const/4 v1, 0x0

    :goto_11
    array-length v2, p0

    if-ge v1, v2, :cond_64

    .line 923
    aget-object v2, p0, v1

    .line 924
    if-eqz v2, :cond_60

    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v3

    if-nez v3, :cond_1f

    goto :goto_60

    .line 925
    :cond_1f
    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    .line 926
    const-string v4, ".png"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_38

    const-string v4, ".json"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_38

    goto :goto_60

    .line 927
    :cond_38
    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-static {v3}, Lcom/sillytavern/mobile/CharAlbumImport;->readAll(Ljava/io/InputStream;)[B

    move-result-object v3

    .line 928
    new-instance v4, Lcom/sillytavern/mobile/CharAlbumImport$DelEntry;

    const/4 v5, 0x0

    invoke-direct {v4, v5}, Lcom/sillytavern/mobile/CharAlbumImport$DelEntry;-><init>(Lcom/sillytavern/mobile/CharAlbumImport$1;)V

    .line 929
    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/sillytavern/mobile/CharAlbumImport$DelEntry;->file:Ljava/lang/String;

    .line 930
    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lcom/sillytavern/mobile/CharAlbumImport;->parseCardName([BLjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v4, Lcom/sillytavern/mobile/CharAlbumImport$DelEntry;->name:Ljava/lang/String;

    .line 931
    invoke-static {v3}, Lcom/sillytavern/mobile/CharAlbumImport;->cardWorld([B)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v4, Lcom/sillytavern/mobile/CharAlbumImport$DelEntry;->world:Ljava/lang/String;

    .line 932
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_60
    .catchall {:try_start_5 .. :try_end_60} :catchall_63

    .line 922
    :cond_60
    :goto_60
    add-int/lit8 v1, v1, 0x1

    goto :goto_11

    .line 934
    :catchall_63
    move-exception p0

    :cond_64
    nop

    .line 935
    return-object v0
.end method

.method private static nameFromJson(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 445
    const-string v0, "name"

    const-string v1, ""

    :try_start_4
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 446
    const-string p0, "data"

    invoke-virtual {v2, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 447
    if-eqz p0, :cond_12

    goto :goto_13

    :cond_12
    move-object p0, v2

    .line 448
    :goto_13
    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 449
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_21

    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 450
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

    .line 451
    :catchall_29
    move-exception p0

    .line 452
    return-object v1
.end method

.method private static nameFromUrl(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 149
    const-string v0, "url_card.png"

    .line 150
    const/16 v1, 0x3f

    :try_start_4
    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 151
    if-lez v1, :cond_f

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 152
    :cond_f
    const/16 v1, 0x2f

    invoke-virtual {p0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    .line 153
    if-ltz v1, :cond_25

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    if-ge v1, v2, :cond_25

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 154
    :cond_25
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1
    :try_end_29
    .catchall {:try_start_4 .. :try_end_29} :catchall_2d

    if-lez v1, :cond_2c

    move-object v0, p0

    :cond_2c
    return-object v0

    .line 155
    :catchall_2d
    move-exception p0

    .line 156
    return-object v0
.end method

.method public static onResult(Landroid/app/Activity;IILandroid/content/Intent;Ljava/lang/String;)Z
    .registers 12

    .line 226
    const/4 v0, 0x0

    const/16 v1, 0x26b7

    if-eq p1, v1, :cond_6

    .line 227
    return v0

    .line 229
    :cond_6
    const/4 p1, -0x1

    if-eq p2, p1, :cond_a

    .line 230
    return v0

    .line 232
    :cond_a
    if-nez p3, :cond_16

    .line 233
    const-string p1, "\u672a\u9009\u62e9\u56fe\u7247"

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 234
    return v0

    .line 236
    :cond_16
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 237
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 239
    :try_start_20
    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 240
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 241
    invoke-virtual {p3}, Landroid/content/Intent;->getClipData()Landroid/content/ClipData;

    move-result-object v3

    .line 242
    if-eqz v3, :cond_46

    .line 243
    const/4 v4, 0x0

    :goto_30
    invoke-virtual {v3}, Landroid/content/ClipData;->getItemCount()I

    move-result v5

    if-ge v4, v5, :cond_46

    .line 244
    invoke-virtual {v3, v4}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/ClipData$Item;->getUri()Landroid/net/Uri;

    move-result-object v5

    .line 245
    if-eqz v5, :cond_43

    .line 246
    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 243
    :cond_43
    add-int/lit8 v4, v4, 0x1

    goto :goto_30

    .line 250
    :cond_46
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_55

    .line 251
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p3

    .line 252
    if-eqz p3, :cond_55

    .line 253
    invoke-virtual {v2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 256
    :cond_55
    const/4 p3, 0x0

    :goto_56
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge p3, v3, :cond_8c

    .line 257
    invoke-virtual {v2, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/Uri;
    :try_end_62
    .catchall {:try_start_20 .. :try_end_62} :catchall_a1

    .line 259
    :try_start_62
    invoke-virtual {v1, v3}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v4

    .line 260
    invoke-static {v4}, Lcom/sillytavern/mobile/CharAlbumImport;->readAll(Ljava/io/InputStream;)[B

    move-result-object v4

    .line 261
    if-eqz v4, :cond_87

    array-length v5, v4

    const/16 v6, 0x8

    if-lt v5, v6, :cond_87

    invoke-static {v4}, Lcom/sillytavern/mobile/CharAlbumImport;->isPng([B)Z

    move-result v5

    if-nez v5, :cond_78

    goto :goto_87

    .line 264
    :cond_78
    invoke-static {p0, v3}, Lcom/sillytavern/mobile/CharAlbumImport;->displayName(Landroid/app/Activity;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v3

    .line 265
    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 266
    if-nez v3, :cond_83

    const-string v3, ""

    :cond_83
    invoke-virtual {p2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_86
    .catchall {:try_start_62 .. :try_end_86} :catchall_88

    .line 269
    goto :goto_89

    .line 262
    :cond_87
    :goto_87
    goto :goto_89

    .line 267
    :catchall_88
    move-exception v3

    .line 256
    :goto_89
    add-int/lit8 p3, p3, 0x1

    goto :goto_56

    .line 274
    :cond_8c
    nop

    .line 275
    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_9d

    .line 276
    const-string p1, "\u6240\u9009\u56fe\u7247\u4e2d\u6ca1\u6709 PNG \u89d2\u8272\u5361"

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 277
    return v0

    .line 279
    :cond_9d
    invoke-static {p0, p4, p1, p2}, Lcom/sillytavern/mobile/CharAlbumImport;->commitImports(Landroid/app/Activity;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    .line 280
    return v0

    .line 271
    :catchall_a1
    move-exception p1

    .line 272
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

    .line 273
    return v0
.end method

.method private static parseCardName([BLjava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 417
    :try_start_0
    invoke-static {p0}, Lcom/sillytavern/mobile/CharAlbumImport;->isPng([B)Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 418
    invoke-static {p0}, Lcom/sillytavern/mobile/CharAlbumImport;->findCardJson([B)Ljava/lang/String;

    move-result-object p0

    .line 419
    if-eqz p0, :cond_35

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_35

    .line 420
    invoke-static {p0}, Lcom/sillytavern/mobile/CharAlbumImport;->nameFromJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 421
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_35

    .line 422
    return-object p0

    .line 425
    :cond_1d
    invoke-static {p0}, Lcom/sillytavern/mobile/CharAlbumImport;->isJson([B)Z

    move-result v0

    if-eqz v0, :cond_35

    .line 426
    new-instance v0, Ljava/lang/String;

    const-string v1, "UTF-8"

    invoke-direct {v0, p0, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-static {v0}, Lcom/sillytavern/mobile/CharAlbumImport;->nameFromJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 427
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0
    :try_end_32
    .catchall {:try_start_0 .. :try_end_32} :catchall_37

    if-lez v0, :cond_36

    .line 428
    return-object p0

    .line 425
    :cond_35
    nop

    .line 433
    :cond_36
    goto :goto_38

    .line 431
    :catchall_37
    move-exception p0

    .line 434
    :goto_38
    nop

    .line 435
    if-eqz p1, :cond_48

    .line 436
    const/16 p0, 0x2e

    invoke-virtual {p1, p0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result p0

    .line 437
    if-lez p0, :cond_48

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 439
    :cond_48
    invoke-static {p1}, Lcom/sillytavern/mobile/CharAlbumImport;->sanitize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 440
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

    .line 84
    :try_start_0
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 85
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 86
    const-string v1, "\u89d2\u8272\u5361\u56fe\u7247\u76f4\u94fe\uff08http/https\uff0cPNG \u6216 JSON\uff09"

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 87
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "\u4ece\u7f51\u5740\u5bfc\u5165\u89d2\u8272\u5361"

    .line 88
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 89
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "\u4e0b\u8f7d\u5e76\u5bfc\u5165"

    new-instance v3, Lcom/sillytavern/mobile/CharAlbumImport$2;

    invoke-direct {v3, v0, p0, p1}, Lcom/sillytavern/mobile/CharAlbumImport$2;-><init>(Landroid/widget/EditText;Landroid/app/Activity;Ljava/lang/String;)V

    .line 90
    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v1, "\u53d6\u6d88"

    const/4 v2, 0x0

    .line 125
    invoke-virtual {p1, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 126
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    :try_end_32
    .catchall {:try_start_0 .. :try_end_32} :catchall_41

    .line 130
    :try_start_32
    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    .line 131
    new-instance p1, Lcom/sillytavern/mobile/CharAlbumImport$3;

    invoke-direct {p1, v0, p0}, Lcom/sillytavern/mobile/CharAlbumImport$3;-><init>(Landroid/widget/EditText;Landroid/app/Activity;)V

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->post(Ljava/lang/Runnable;)Z
    :try_end_3d
    .catchall {:try_start_32 .. :try_end_3d} :catchall_3e

    goto :goto_3f

    .line 141
    :catchall_3e
    move-exception p0

    :goto_3f
    nop

    .line 144
    goto :goto_61

    .line 142
    :catchall_41
    move-exception p1

    .line 143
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

    .line 145
    :goto_61
    return-void
.end method

.method private static putBe32([BII)V
    .registers 5

    .line 694
    ushr-int/lit8 v0, p2, 0x18

    int-to-byte v0, v0

    aput-byte v0, p0, p1

    .line 695
    add-int/lit8 v0, p1, 0x1

    ushr-int/lit8 v1, p2, 0x10

    int-to-byte v1, v1

    aput-byte v1, p0, v0

    .line 696
    add-int/lit8 v0, p1, 0x2

    ushr-int/lit8 v1, p2, 0x8

    int-to-byte v1, v1

    aput-byte v1, p0, v0

    .line 697
    add-int/lit8 p1, p1, 0x3

    int-to-byte p2, p2

    aput-byte p2, p0, p1

    .line 698
    return-void
.end method

.method private static readAll(Ljava/io/InputStream;)[B
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 701
    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 703
    :cond_4
    :try_start_4
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 704
    const/16 v1, 0x2000

    new-array v1, v1, [B

    .line 706
    :goto_d
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_18

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_d

    .line 707
    :cond_18
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0
    :try_end_1c
    .catchall {:try_start_4 .. :try_end_1c} :catchall_20

    .line 709
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 707
    return-object v0

    .line 709
    :catchall_20
    move-exception v0

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 710
    goto :goto_26

    :goto_25
    throw v0

    :goto_26
    goto :goto_25
.end method

.method private static restart(Landroid/app/Activity;)V
    .registers 5

    .line 395
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "restartRuntime"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 396
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 397
    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_16
    .catchall {:try_start_0 .. :try_end_16} :catchall_17

    .line 400
    goto :goto_18

    .line 398
    :catchall_17
    move-exception p0

    .line 401
    :goto_18
    return-void
.end method

.method private static runtimeRoot(Ljava/lang/String;)Ljava/io/File;
    .registers 7

    .line 766
    :try_start_0
    const-string v0, "com.sillytavern.mobile.RuntimePaths"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 767
    const-string v1, "runtimeDir"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Ljava/io/File;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 768
    const/4 v1, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    new-instance v3, Ljava/io/File;

    invoke-direct {v3, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    aput-object v3, v2, v5

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 769
    instance-of v1, v0, Ljava/io/File;

    if-eqz v1, :cond_2a

    check-cast v0, Ljava/io/File;
    :try_end_28
    .catchall {:try_start_0 .. :try_end_28} :catchall_29

    return-object v0

    .line 770
    :catchall_29
    move-exception v0

    :cond_2a
    nop

    .line 771
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method private static sanitize(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 733
    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    .line 734
    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 735
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 736
    const/4 v1, 0x0

    :goto_f
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_4e

    .line 737
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 738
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

    .line 742
    :cond_42
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_4b

    .line 740
    :cond_46
    :goto_46
    const/16 v2, 0x5f

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 736
    :goto_4b
    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    .line 745
    :cond_4e
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 746
    :goto_56
    const-string v0, "."

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_64

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_56

    .line 747
    :cond_64
    return-object p0
.end method

.method public static showDeleteMenu(Landroid/app/Activity;Ljava/lang/String;)V
    .registers 11

    .line 828
    const/4 v0, 0x0

    :try_start_1
    invoke-static {p1}, Lcom/sillytavern/mobile/CharAlbumImport;->listForDelete(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v1

    .line 829
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-nez v2, :cond_15

    .line 830
    const-string p1, "\u6682\u65e0\u53ef\u5220\u9664\u7684\u89d2\u8272\u5361"

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 831
    return-void

    .line 833
    :cond_15
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    new-array v2, v2, [Ljava/lang/String;

    .line 834
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    new-array v3, v3, [Z

    .line 835
    const/4 v4, 0x0

    :goto_22
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v4, v5, :cond_6a

    .line 836
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sillytavern/mobile/CharAlbumImport$DelEntry;

    .line 837
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, v5, Lcom/sillytavern/mobile/CharAlbumImport$DelEntry;->name:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, v5, Lcom/sillytavern/mobile/CharAlbumImport$DelEntry;->world:Ljava/lang/String;

    if-eqz v7, :cond_59

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\uff08\u4e16\u754c\u4e66:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v5, v5, Lcom/sillytavern/mobile/CharAlbumImport$DelEntry;->world:Ljava/lang/String;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, "\uff09"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_5b

    :cond_59
    const-string v5, ""

    :goto_5b
    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v2, v4

    .line 838
    aput-boolean v0, v3, v4

    .line 835
    add-int/lit8 v4, v4, 0x1

    goto :goto_22

    .line 840
    :cond_6a
    nop

    .line 841
    new-instance v4, Landroid/app/AlertDialog$Builder;

    invoke-direct {v4, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v5, "\u5220\u9664\u89d2\u8272\u5361\uff08\u52fe\u9009\u8981\u5220\u7684\uff09"

    .line 842
    invoke-virtual {v4, v5}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    new-instance v5, Lcom/sillytavern/mobile/CharAlbumImport$8;

    invoke-direct {v5, v3}, Lcom/sillytavern/mobile/CharAlbumImport$8;-><init>([Z)V

    .line 843
    invoke-virtual {v4, v2, v3, v5}, Landroid/app/AlertDialog$Builder;->setMultiChoiceItems([Ljava/lang/CharSequence;[ZLandroid/content/DialogInterface$OnMultiChoiceClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    const-string v4, "\u5220\u9664\u89d2\u8272\u5361"

    new-instance v5, Lcom/sillytavern/mobile/CharAlbumImport$7;

    invoke-direct {v5, p0, p1, v1, v3}, Lcom/sillytavern/mobile/CharAlbumImport$7;-><init>(Landroid/app/Activity;Ljava/lang/String;Ljava/util/ArrayList;[Z)V

    .line 849
    invoke-virtual {v2, v4, v5}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    const-string v4, "\u5220\u9664\u89d2\u8272\u5361\u548c\u4e16\u754c\u4e66"

    new-instance v5, Lcom/sillytavern/mobile/CharAlbumImport$6;

    invoke-direct {v5, p0, p1, v1, v3}, Lcom/sillytavern/mobile/CharAlbumImport$6;-><init>(Landroid/app/Activity;Ljava/lang/String;Ljava/util/ArrayList;[Z)V

    .line 855
    invoke-virtual {v2, v4, v5}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v1, "\u53d6\u6d88"

    const/4 v2, 0x0

    .line 861
    invoke-virtual {p1, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 862
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    :try_end_9f
    .catchall {:try_start_1 .. :try_end_9f} :catchall_a0

    .line 865
    goto :goto_bf

    .line 863
    :catchall_a0
    move-exception p1

    .line 864
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u6253\u4e0d\u5f00\u5220\u9664\u5217\u8868:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 866
    :goto_bf
    return-void
.end method

.method public static showImportMenu(Landroid/app/Activity;Ljava/lang/String;)V
    .registers 6

    .line 59
    const/4 v0, 0x2

    const/4 v1, 0x0

    :try_start_2
    new-array v0, v0, [Ljava/lang/String;

    const-string v2, "\u4ece\u76f8\u518c\u9009\u62e9"

    aput-object v2, v0, v1

    const/4 v2, 0x1

    const-string v3, "\u4ece\u7f51\u5740\u5bfc\u5165"

    aput-object v3, v0, v2

    .line 60
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v3, "\u5bfc\u5165\u89d2\u8272\u5361"

    .line 61
    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    new-instance v3, Lcom/sillytavern/mobile/CharAlbumImport$1;

    invoke-direct {v3, p0, p1}, Lcom/sillytavern/mobile/CharAlbumImport$1;-><init>(Landroid/app/Activity;Ljava/lang/String;)V

    .line 62
    invoke-virtual {v2, v0, v3}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "\u53d6\u6d88"

    const/4 v2, 0x0

    .line 72
    invoke-virtual {p1, v0, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 73
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    :try_end_2b
    .catchall {:try_start_2 .. :try_end_2b} :catchall_2c

    .line 76
    goto :goto_4b

    .line 74
    :catchall_2c
    move-exception p1

    .line 75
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

    .line 77
    :goto_4b
    return-void
.end method

.method private static signalCharReload(Ljava/lang/String;)V
    .registers 5

    .line 803
    :try_start_0
    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Lcom/sillytavern/mobile/CharAlbumImport;->runtimeRoot(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    const-string v1, "public"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 804
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result p0

    if-nez p0, :cond_14

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 805
    :cond_14
    new-instance p0, Ljava/io/File;

    const-string v1, "char_reload.json"

    invoke-direct {p0, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 806
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 807
    const-string v1, "t"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 808
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_2e
    .catchall {:try_start_0 .. :try_end_2e} :catchall_44

    .line 810
    :try_start_2e
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "UTF-8"

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_3b
    .catchall {:try_start_2e .. :try_end_3b} :catchall_3f

    .line 812
    :try_start_3b
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    .line 813
    goto :goto_45

    .line 812
    :catchall_3f
    move-exception p0

    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    .line 813
    throw p0
    :try_end_44
    .catchall {:try_start_3b .. :try_end_44} :catchall_44

    .line 814
    :catchall_44
    move-exception p0

    :goto_45
    nop

    .line 815
    return-void
.end method

.method private static uniqueFile(Ljava/io/File;Ljava/lang/String;JI)Ljava/io/File;
    .registers 11

    .line 751
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 752
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_c

    return-object v0

    .line 753
    :cond_c
    const/16 v0, 0x2e

    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    .line 754
    if-lez v0, :cond_1a

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    goto :goto_1b

    :cond_1a
    move-object v1, p1

    .line 755
    :goto_1b
    const-string v2, ".png"

    if-lez v0, :cond_24

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_25

    :cond_24
    move-object p1, v2

    .line 756
    :goto_25
    const/4 v0, 0x1

    :goto_26
    const/16 v3, 0x3e8

    const-string v4, "_"

    if-ge v0, v3, :cond_64

    .line 757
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

    .line 758
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_61

    return-object v3

    .line 756
    :cond_61
    add-int/lit8 v0, v0, 0x1

    goto :goto_26

    .line 760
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

    .line 775
    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Lcom/sillytavern/mobile/CharAlbumImport;->runtimeRoot(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    const-string v1, "data"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 776
    new-instance p0, Ljava/io/File;

    const-string v1, "default-user"

    invoke-direct {p0, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 777
    new-instance v1, Ljava/io/File;

    const-string v2, "settings.json"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_20

    return-object p0

    .line 778
    :cond_20
    const/4 v1, 0x0

    .line 779
    const-wide/16 v3, -0x1

    .line 780
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 781
    if-eqz v0, :cond_51

    .line 782
    const/4 v5, 0x0

    :goto_2a
    array-length v6, v0

    if-ge v5, v6, :cond_51

    .line 783
    aget-object v6, v0, v5

    .line 784
    if-eqz v6, :cond_4e

    invoke-virtual {v6}, Ljava/io/File;->isDirectory()Z

    move-result v7

    if-nez v7, :cond_38

    goto :goto_4e

    .line 785
    :cond_38
    new-instance v7, Ljava/io/File;

    invoke-direct {v7, v6, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 786
    invoke-virtual {v7}, Ljava/io/File;->isFile()Z

    move-result v8

    if-nez v8, :cond_44

    goto :goto_4e

    .line 787
    :cond_44
    invoke-virtual {v7}, Ljava/io/File;->length()J

    move-result-wide v7

    .line 788
    cmp-long v9, v7, v3

    if-lez v9, :cond_4e

    move-object v1, v6

    move-wide v3, v7

    .line 782
    :cond_4e
    :goto_4e
    add-int/lit8 v5, v5, 0x1

    goto :goto_2a

    .line 791
    :cond_51
    if-eqz v1, :cond_54

    move-object p0, v1

    :cond_54
    return-object p0
.end method

.method private static writeWork(Ljava/lang/String;Lcom/sillytavern/mobile/CharAlbumImport$Work;Z)V
    .registers 6

    .line 372
    :try_start_0
    invoke-static {p0}, Lcom/sillytavern/mobile/CharAlbumImport;->charDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    .line 373
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_d

    .line 374
    invoke-virtual {p0}, Ljava/io/File;->mkdirs()Z

    .line 377
    :cond_d
    if-eqz p2, :cond_1b

    iget-object p2, p1, Lcom/sillytavern/mobile/CharAlbumImport$Work;->existFile:Ljava/lang/String;

    if-eqz p2, :cond_1b

    .line 378
    new-instance p2, Ljava/io/File;

    iget-object v0, p1, Lcom/sillytavern/mobile/CharAlbumImport$Work;->existFile:Ljava/lang/String;

    invoke-direct {p2, p0, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    goto :goto_26

    .line 380
    :cond_1b
    iget-object p2, p1, Lcom/sillytavern/mobile/CharAlbumImport$Work;->finalName:Ljava/lang/String;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const/4 v2, 0x0

    invoke-static {p0, p2, v0, v1, v2}, Lcom/sillytavern/mobile/CharAlbumImport;->uniqueFile(Ljava/io/File;Ljava/lang/String;JI)Ljava/io/File;

    move-result-object p2

    .line 382
    :goto_26
    new-instance p0, Ljava/io/FileOutputStream;

    invoke-direct {p0, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_2b
    .catchall {:try_start_0 .. :try_end_2b} :catchall_3a

    .line 384
    :try_start_2b
    iget-object p1, p1, Lcom/sillytavern/mobile/CharAlbumImport$Work;->bytes:[B

    invoke-virtual {p0, p1}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_30
    .catchall {:try_start_2b .. :try_end_30} :catchall_35

    .line 386
    :try_start_30
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V

    .line 387
    nop

    .line 390
    goto :goto_3b

    .line 386
    :catchall_35
    move-exception p1

    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V

    .line 387
    throw p1
    :try_end_3a
    .catchall {:try_start_30 .. :try_end_3a} :catchall_3a

    .line 388
    :catchall_3a
    move-exception p0

    .line 391
    :goto_3b
    return-void
.end method
