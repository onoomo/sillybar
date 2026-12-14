.class public final Lcom/sillytavern/mobile/CharAlbumImport;
.super Ljava/lang/Object;
.source "CharAlbumImport.java"


# static fields
.field private static final ACTION_PICK_IMAGES:Ljava/lang/String; = "android.provider.action.PICK_IMAGES"

.field private static final EXTRA_PICK_IMAGES_MAX:Ljava/lang/String; = "android.provider.extra.PICK_IMAGES_MAX"

.field public static final REQ:I = 0x26b7


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static be32([BI)I
    .registers 4

    .line 507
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

.method private static buildTextChunk(Ljava/lang/String;[B)[B
    .registers 7

    .line 489
    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object p0

    .line 490
    const-string v0, "tEXt"

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    .line 491
    array-length v1, p0

    add-int/lit8 v1, v1, 0x1

    array-length v2, p1

    add-int/2addr v1, v2

    new-array v2, v1, [B

    .line 492
    array-length v3, p0

    const/4 v4, 0x0

    invoke-static {p0, v4, v2, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 493
    array-length v3, p0

    aput-byte v4, v2, v3

    .line 494
    array-length p0, p0

    add-int/lit8 p0, p0, 0x1

    array-length v3, p1

    invoke-static {p1, v4, v2, p0, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 495
    add-int/lit8 p0, v1, 0xc

    new-array p0, p0, [B

    .line 496
    invoke-static {p0, v4, v1}, Lcom/sillytavern/mobile/CharAlbumImport;->putBe32([BII)V

    .line 497
    const/4 p1, 0x4

    invoke-static {v0, v4, p0, p1, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 498
    const/16 p1, 0x8

    invoke-static {v2, v4, p0, p1, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 499
    new-instance v3, Ljava/util/zip/CRC32;

    invoke-direct {v3}, Ljava/util/zip/CRC32;-><init>()V

    .line 500
    invoke-virtual {v3, v0}, Ljava/util/zip/CRC32;->update([B)V

    .line 501
    invoke-virtual {v3, v2}, Ljava/util/zip/CRC32;->update([B)V

    .line 502
    add-int/2addr v1, p1

    invoke-virtual {v3}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v2

    long-to-int p1, v2

    invoke-static {p0, v1, p1}, Lcom/sillytavern/mobile/CharAlbumImport;->putBe32([BII)V

    .line 503
    return-object p0
.end method

.method private static charDir(Ljava/lang/String;)Ljava/io/File;
    .registers 3

    .line 363
    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Lcom/sillytavern/mobile/CharAlbumImport;->userDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    const-string v1, "characters"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private static csrfToken(I)[Ljava/lang/String;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 160
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "http://127.0.0.1:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 161
    new-instance v0, Ljava/net/URL;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "/csrf-token"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;

    .line 163
    const/16 v0, 0x4b0

    :try_start_33
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 164
    const/16 v0, 0x5dc

    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 165
    const-string v0, "GET"

    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 166
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    .line 167
    const/16 v1, 0xc8

    if-lt v0, v1, :cond_bc

    const/16 v1, 0x12c

    if-ge v0, v1, :cond_bc

    .line 170
    nop

    .line 171
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getHeaderFields()Ljava/util/Map;

    move-result-object v0

    const-string v1, "Set-Cookie"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 172
    if-nez v0, :cond_67

    .line 173
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getHeaderFields()Ljava/util/Map;

    move-result-object v0

    const-string v1, "set-cookie"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;
    :try_end_67
    .catchall {:try_start_33 .. :try_end_67} :catchall_d5

    .line 175
    :cond_67
    const/4 v1, 0x0

    const-string v2, ""

    if-eqz v0, :cond_99

    .line 176
    :try_start_6c
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_70
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_99

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 177
    if-nez v3, :cond_7f

    .line 178
    goto :goto_70

    .line 180
    :cond_7f
    const/16 v4, 0x3b

    invoke-virtual {v3, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    .line 181
    if-lez v4, :cond_8b

    invoke-virtual {v3, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 182
    :cond_8b
    const/16 v4, 0x3d

    invoke-virtual {v3, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    if-lez v4, :cond_98

    .line 183
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 184
    goto :goto_9a

    .line 186
    :cond_98
    goto :goto_70

    .line 188
    :cond_99
    move-object v0, v2

    :goto_9a
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    invoke-static {v3}, Lcom/sillytavern/mobile/CharAlbumImport;->readStr(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v3
    :try_end_a2
    .catchall {:try_start_6c .. :try_end_a2} :catchall_d5

    .line 189
    nop

    .line 191
    :try_start_a3
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 192
    const-string v3, "token"

    invoke-virtual {v4, v3, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2
    :try_end_ae
    .catchall {:try_start_a3 .. :try_end_ae} :catchall_af

    .line 195
    goto :goto_b0

    .line 193
    :catchall_af
    move-exception v3

    .line 196
    :goto_b0
    const/4 v3, 0x2

    :try_start_b1
    new-array v3, v3, [Ljava/lang/String;

    aput-object v2, v3, v1

    const/4 v1, 0x1

    aput-object v0, v3, v1
    :try_end_b8
    .catchall {:try_start_b1 .. :try_end_b8} :catchall_d5

    .line 198
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 196
    return-object v3

    .line 168
    :cond_bc
    :try_start_bc
    new-instance v1, Ljava/lang/Exception;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "csrf HTTP "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_d5
    .catchall {:try_start_bc .. :try_end_d5} :catchall_d5

    .line 198
    :catchall_d5
    move-exception v0

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 199
    goto :goto_db

    :goto_da
    throw v0

    :goto_db
    goto :goto_da
.end method

.method private static displayName(Landroid/app/Activity;Landroid/net/Uri;)Ljava/lang/String;
    .registers 9

    .line 541
    nop

    .line 543
    const/4 v0, 0x0

    :try_start_2
    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 544
    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v2, p1

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0
    :try_end_f
    .catchall {:try_start_2 .. :try_end_f} :catchall_33

    .line 545
    if-eqz p0, :cond_2d

    :try_start_11
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p1

    if-eqz p1, :cond_2d

    .line 546
    const-string p1, "_display_name"

    invoke-interface {p0, p1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p1

    .line 547
    if-ltz p1, :cond_2d

    .line 548
    invoke-interface {p0, p1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p1
    :try_end_23
    .catchall {:try_start_11 .. :try_end_23} :catchall_2b

    .line 554
    if-eqz p0, :cond_2a

    .line 556
    :try_start_25
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_28
    .catchall {:try_start_25 .. :try_end_28} :catchall_29

    .line 559
    goto :goto_2a

    .line 557
    :catchall_29
    move-exception p0

    .line 548
    :cond_2a
    :goto_2a
    return-object p1

    .line 551
    :catchall_2b
    move-exception p1

    goto :goto_35

    .line 554
    :cond_2d
    if-eqz p0, :cond_3d

    .line 556
    :try_start_2f
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    goto :goto_3a

    .line 551
    :catchall_33
    move-exception p0

    move-object p0, v0

    .line 554
    :goto_35
    if-eqz p0, :cond_3d

    .line 556
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_3a
    .catchall {:try_start_2f .. :try_end_3a} :catchall_3b

    .line 559
    :goto_3a
    goto :goto_3d

    .line 557
    :catchall_3b
    move-exception p0

    goto :goto_3a

    .line 562
    :cond_3d
    :goto_3d
    return-object v0
.end method

.method private static ensureCharaData([BLjava/lang/String;)[B
    .registers 6

    .line 381
    const-string v0, ""

    :try_start_2
    invoke-static {p0}, Lcom/sillytavern/mobile/CharAlbumImport;->hasCharaChunk([B)Z

    move-result v1
    :try_end_6
    .catchall {:try_start_2 .. :try_end_6} :catchall_c4

    if-eqz v1, :cond_9

    .line 382
    return-object p0

    .line 384
    :cond_9
    nop

    .line 385
    const-string v1, "role"

    if-nez p1, :cond_f

    .line 386
    move-object p1, v1

    .line 388
    :cond_f
    const/16 v2, 0x2e

    :try_start_11
    invoke-virtual {p1, v2}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v2

    .line 389
    const/4 v3, 0x0

    if-lez v2, :cond_1c

    .line 390
    invoke-virtual {p1, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 392
    :cond_1c
    invoke-static {p1}, Lcom/sillytavern/mobile/CharAlbumImport;->sanitize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 393
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_27

    .line 394
    goto :goto_28

    .line 393
    :cond_27
    move-object v1, p1

    .line 398
    :goto_28
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    .line 399
    const-string v2, "name"

    invoke-virtual {p1, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 400
    const-string v1, "description"

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 401
    const-string v1, "personality"

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 402
    const-string v1, "scenario"

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 403
    const-string v1, "first_mes"

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 404
    const-string v1, "mes_example"

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 405
    const-string v1, "creator_notes"

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 406
    const-string v1, "system_prompt"

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 407
    const-string v1, "post_history_instructions"

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 408
    const-string v1, "alternate_greetings"

    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 409
    const-string v1, "tags"

    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 410
    const-string v1, "creator"

    const-string v2, "SillyBar"

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 411
    const-string v1, "character_version"

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 412
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 413
    const-string v1, "spec"

    const-string v2, "chara_card_v2"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 414
    const-string v1, "spec_version"

    const-string v2, "2.0"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 415
    const-string v1, "data"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 417
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "UTF-8"

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    .line 418
    const/4 v0, 0x2

    invoke-static {p1, v0}, Landroid/util/Base64;->encode([BI)[B

    move-result-object p1

    .line 421
    invoke-static {p0}, Lcom/sillytavern/mobile/CharAlbumImport;->findIendOffset([B)I

    move-result v0

    .line 422
    const/16 v1, 0x8

    if-ge v0, v1, :cond_aa

    .line 423
    return-object p0

    .line 425
    :cond_aa
    const-string v1, "chara"

    invoke-static {v1, p1}, Lcom/sillytavern/mobile/CharAlbumImport;->buildTextChunk(Ljava/lang/String;[B)[B

    move-result-object p1

    .line 426
    array-length v1, p0

    array-length v2, p1

    add-int/2addr v1, v2

    new-array v1, v1, [B

    .line 427
    invoke-static {p0, v3, v1, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 428
    array-length v2, p1

    invoke-static {p1, v3, v1, v0, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 429
    array-length p1, p1

    add-int/2addr p1, v0

    array-length v2, p0

    sub-int/2addr v2, v0

    invoke-static {p0, v0, v1, p1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_c3
    .catchall {:try_start_11 .. :try_end_c3} :catchall_c4

    .line 430
    return-object v1

    .line 431
    :catchall_c4
    move-exception p1

    .line 432
    return-object p0
.end method

.method private static findIendOffset([B)I
    .registers 6

    .line 472
    const/16 v0, 0x8

    .line 473
    :goto_2
    add-int/lit8 v1, v0, 0xc

    array-length v2, p0

    const/4 v3, -0x1

    if-gt v1, v2, :cond_29

    .line 474
    invoke-static {p0, v0}, Lcom/sillytavern/mobile/CharAlbumImport;->be32([BI)I

    move-result v2

    .line 475
    if-ltz v2, :cond_28

    add-int/2addr v1, v2

    array-length v4, p0

    if-le v1, v4, :cond_13

    goto :goto_28

    .line 478
    :cond_13
    new-instance v1, Ljava/lang/String;

    add-int/lit8 v3, v0, 0x4

    const/4 v4, 0x4

    invoke-direct {v1, p0, v3, v4}, Ljava/lang/String;-><init>([BII)V

    .line 479
    const-string v3, "IEND"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_24

    .line 480
    return v0

    .line 482
    :cond_24
    add-int/lit8 v2, v2, 0xc

    add-int/2addr v0, v2

    .line 483
    goto :goto_2

    .line 476
    :cond_28
    :goto_28
    return v3

    .line 484
    :cond_29
    return v3
.end method

.method private static hasCharaChunk([B)Z
    .registers 10

    .line 438
    const/16 v0, 0x8

    .line 439
    :goto_2
    add-int/lit8 v1, v0, 0xc

    array-length v2, p0

    const/4 v3, 0x0

    if-gt v1, v2, :cond_71

    .line 440
    invoke-static {p0, v0}, Lcom/sillytavern/mobile/CharAlbumImport;->be32([BI)I

    move-result v2

    .line 441
    if-ltz v2, :cond_70

    add-int/2addr v1, v2

    array-length v4, p0

    if-le v1, v4, :cond_13

    goto :goto_70

    .line 444
    :cond_13
    new-instance v1, Ljava/lang/String;

    add-int/lit8 v4, v0, 0x4

    const/4 v5, 0x4

    invoke-direct {v1, p0, v4, v5}, Ljava/lang/String;-><init>([BII)V

    .line 445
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

    if-eqz v4, :cond_63

    .line 446
    :cond_33
    add-int/lit8 v4, v0, 0x8

    add-int v5, v4, v2

    .line 447
    const/4 v6, -0x1

    .line 448
    move v7, v4

    :goto_39
    if-ge v7, v5, :cond_45

    .line 449
    aget-byte v8, p0, v7

    if-nez v8, :cond_42

    .line 450
    nop

    .line 451
    move v6, v7

    goto :goto_45

    .line 448
    :cond_42
    add-int/lit8 v7, v7, 0x1

    goto :goto_39

    .line 454
    :cond_45
    :goto_45
    if-le v6, v4, :cond_63

    .line 455
    new-instance v5, Ljava/lang/String;

    sub-int/2addr v6, v4

    invoke-direct {v5, p0, v4, v6}, Ljava/lang/String;-><init>([BII)V

    .line 456
    invoke-virtual {v5}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    .line 457
    const-string v5, "chara"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_61

    const-string v5, "ccv3"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_63

    .line 458
    :cond_61
    const/4 p0, 0x1

    return p0

    .line 462
    :cond_63
    add-int/lit8 v2, v2, 0xc

    add-int/2addr v0, v2

    .line 463
    const-string v2, "IEND"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6f

    .line 464
    goto :goto_71

    .line 466
    :cond_6f
    goto :goto_2

    .line 442
    :cond_70
    :goto_70
    return v3

    .line 467
    :cond_71
    :goto_71
    return v3
.end method

.method private static importViaHttp(ILjava/lang/String;Ljava/lang/String;[BLjava/lang/String;)Z
    .registers 12

    .line 208
    const-string v0, ".png"

    const-string v1, "--"

    const-string v2, "\r\n"

    .line 210
    const/4 v3, 0x0

    const/4 v4, 0x0

    :try_start_8
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "http://127.0.0.1:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 211
    new-instance v5, Ljava/net/URL;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v6, "/api/characters/import"

    invoke-virtual {p0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v5, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;
    :try_end_39
    .catchall {:try_start_8 .. :try_end_39} :catchall_1ae

    .line 212
    const/16 v4, 0x5dc

    :try_start_3b
    invoke-virtual {p0, v4}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 213
    const/16 v4, 0x1770

    invoke-virtual {p0, v4}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 214
    const-string v4, "POST"

    invoke-virtual {p0, v4}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 215
    const/4 v4, 0x1

    invoke-virtual {p0, v4}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 216
    const-string v5, "Content-Type"

    const-string v6, "multipart/form-data; boundary=----SBAvatarBoundary7MA4YWxk"

    invoke-virtual {p0, v5, v6}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 217
    const-string v5, "x-csrf-token"

    invoke-virtual {p0, v5, p1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 218
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_63

    .line 219
    const-string p1, "Cookie"

    invoke-virtual {p0, p1, p2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 221
    :cond_63
    const-string p1, "----SBAvatarBoundary7MA4YWxk"

    .line 222
    new-instance p2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 223
    invoke-static {p4}, Lcom/sillytavern/mobile/CharAlbumImport;->sanitize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    .line 224
    invoke-virtual {p4}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_76

    .line 225
    const-string p4, "char.png"

    .line 227
    :cond_76
    invoke-virtual {p4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_91

    .line 228
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    .line 230
    :cond_91
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/sillytavern/mobile/CharAlbumImport;->writeAscii(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 231
    const-string v0, "Content-Disposition: form-data; name=\"file_type\"\r\n\r\n"

    invoke-static {p2, v0}, Lcom/sillytavern/mobile/CharAlbumImport;->writeAscii(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 232
    const-string v0, "png\r\n"

    invoke-static {p2, v0}, Lcom/sillytavern/mobile/CharAlbumImport;->writeAscii(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 233
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/sillytavern/mobile/CharAlbumImport;->writeAscii(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 234
    const-string v0, "Content-Disposition: form-data; name=\"preserved_name\"\r\n\r\n"

    invoke-static {p2, v0}, Lcom/sillytavern/mobile/CharAlbumImport;->writeAscii(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 235
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/sillytavern/mobile/CharAlbumImport;->writeAscii(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 236
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/sillytavern/mobile/CharAlbumImport;->writeAscii(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 237
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Content-Disposition: form-data; name=\"avatar\"; filename=\""

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    const-string v0, "\"\r\n"

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-static {p2, p4}, Lcom/sillytavern/mobile/CharAlbumImport;->writeAscii(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 238
    const-string p4, "Content-Type: image/png\r\n\r\n"

    invoke-static {p2, p4}, Lcom/sillytavern/mobile/CharAlbumImport;->writeAscii(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 239
    invoke-virtual {p2, p3}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 240
    invoke-static {p2, v2}, Lcom/sillytavern/mobile/CharAlbumImport;->writeAscii(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 241
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, "--\r\n"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/sillytavern/mobile/CharAlbumImport;->writeAscii(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 242
    invoke-virtual {p2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    .line 243
    const-string p2, "Content-Length"

    array-length p3, p1

    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p0, p2, p3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 244
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p2
    :try_end_14f
    .catchall {:try_start_3b .. :try_end_14f} :catchall_1ab

    .line 246
    :try_start_14f
    invoke-virtual {p2, p1}, Ljava/io/OutputStream;->write([B)V

    .line 247
    invoke-virtual {p2}, Ljava/io/OutputStream;->flush()V
    :try_end_155
    .catchall {:try_start_14f .. :try_end_155} :catchall_1a6

    .line 249
    :try_start_155
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V

    .line 250
    nop

    .line 251
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p1

    .line 252
    nop

    .line 253
    const/16 p2, 0xc8

    if-lt p1, p2, :cond_198

    const/16 p2, 0x12c

    if-ge p1, p2, :cond_198

    .line 254
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p1

    invoke-static {p1}, Lcom/sillytavern/mobile/CharAlbumImport;->readStr(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object p1
    :try_end_16e
    .catchall {:try_start_155 .. :try_end_16e} :catchall_1ab

    .line 256
    :try_start_16e
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 257
    const-string p1, "error"

    invoke-virtual {p2, p1, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-nez p1, :cond_18a

    const-string p1, "file_name"

    const-string p3, ""

    invoke-virtual {p2, p1, p3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1
    :try_end_187
    .catchall {:try_start_16e .. :try_end_187} :catchall_190

    if-lez p1, :cond_18a

    const/4 v3, 0x1

    .line 267
    :cond_18a
    if-eqz p0, :cond_18f

    .line 268
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 257
    :cond_18f
    return v3

    .line 258
    :catchall_190
    move-exception p1

    .line 259
    nop

    .line 267
    if-eqz p0, :cond_197

    .line 268
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 259
    :cond_197
    return v4

    .line 262
    :cond_198
    :try_start_198
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object p1

    invoke-static {p1}, Lcom/sillytavern/mobile/CharAlbumImport;->readAll(Ljava/io/InputStream;)[B
    :try_end_19f
    .catchall {:try_start_198 .. :try_end_19f} :catchall_1ab

    .line 263
    nop

    .line 267
    if-eqz p0, :cond_1a5

    .line 268
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 263
    :cond_1a5
    return v3

    .line 249
    :catchall_1a6
    move-exception p1

    :try_start_1a7
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V

    .line 250
    throw p1
    :try_end_1ab
    .catchall {:try_start_1a7 .. :try_end_1ab} :catchall_1ab

    .line 264
    :catchall_1ab
    move-exception p1

    move-object v4, p0

    goto :goto_1af

    :catchall_1ae
    move-exception p0

    .line 265
    :goto_1af
    nop

    .line 267
    if-eqz v4, :cond_1b5

    .line 268
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 265
    :cond_1b5
    return v3
.end method

.method private static isPng([B)Z
    .registers 6

    .line 367
    const/4 v0, 0x0

    if-eqz p0, :cond_42

    array-length v1, p0

    const/16 v2, 0x8

    if-ge v1, v2, :cond_9

    goto :goto_42

    .line 370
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

    .line 368
    :cond_42
    :goto_42
    return v0
.end method

.method public static launch(Landroid/app/Activity;)V
    .registers 7

    .line 51
    nop

    .line 52
    const/4 v0, 0x0

    :try_start_2
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_4
    .catchall {:try_start_2 .. :try_end_4} :catchall_45

    const/16 v2, 0x21

    const-string v3, "image/*"

    const/4 v4, 0x0

    if-lt v1, v2, :cond_28

    .line 53
    :try_start_b
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.provider.action.PICK_IMAGES"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 54
    invoke-virtual {v1, v3}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 55
    const-string v2, "android.provider.extra.PICK_IMAGES_MAX"

    const/16 v5, 0x1e

    invoke-virtual {v1, v2, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 56
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {v2, v1, v0}, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;

    move-result-object v2

    if-nez v2, :cond_27

    .line 57
    goto :goto_28

    .line 56
    :cond_27
    move-object v4, v1

    .line 60
    :cond_28
    :goto_28
    if-nez v4, :cond_3f

    .line 61
    new-instance v4, Landroid/content/Intent;

    const-string v1, "android.intent.action.GET_CONTENT"

    invoke-direct {v4, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 62
    invoke-virtual {v4, v3}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 63
    const-string v1, "android.intent.extra.ALLOW_MULTIPLE"

    const/4 v2, 0x1

    invoke-virtual {v4, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 64
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v4, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 66
    :cond_3f
    const/16 v1, 0x26b7

    invoke-virtual {p0, v4, v1}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_44
    .catchall {:try_start_b .. :try_end_44} :catchall_45

    .line 69
    goto :goto_64

    .line 67
    :catchall_45
    move-exception v1

    .line 68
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

    .line 70
    :goto_64
    return-void
.end method

.method public static onResult(Landroid/app/Activity;IILandroid/content/Intent;Ljava/lang/String;)Z
    .registers 12

    .line 77
    const/4 v0, 0x0

    const/16 v1, 0x26b7

    if-eq p1, v1, :cond_6

    .line 78
    return v0

    .line 80
    :cond_6
    const/4 p1, -0x1

    if-eq p2, p1, :cond_a

    .line 81
    return v0

    .line 83
    :cond_a
    if-nez p3, :cond_16

    .line 84
    const-string p1, "\u672a\u9009\u62e9\u56fe\u7247"

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 85
    return v0

    .line 88
    :cond_16
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 89
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 91
    :try_start_20
    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 92
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 93
    invoke-virtual {p3}, Landroid/content/Intent;->getClipData()Landroid/content/ClipData;

    move-result-object v3

    .line 94
    if-eqz v3, :cond_46

    .line 95
    const/4 v4, 0x0

    :goto_30
    invoke-virtual {v3}, Landroid/content/ClipData;->getItemCount()I

    move-result v5

    if-ge v4, v5, :cond_46

    .line 96
    invoke-virtual {v3, v4}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/ClipData$Item;->getUri()Landroid/net/Uri;

    move-result-object v5

    .line 97
    if-eqz v5, :cond_43

    .line 98
    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 95
    :cond_43
    add-int/lit8 v4, v4, 0x1

    goto :goto_30

    .line 102
    :cond_46
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_55

    .line 103
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p3

    .line 104
    if-eqz p3, :cond_55

    .line 105
    invoke-virtual {v2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 108
    :cond_55
    const/4 p3, 0x0

    :goto_56
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge p3, v3, :cond_90

    .line 109
    invoke-virtual {v2, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/Uri;
    :try_end_62
    .catchall {:try_start_20 .. :try_end_62} :catchall_d3

    .line 111
    :try_start_62
    invoke-virtual {v1, v3}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v4

    .line 112
    invoke-static {v4}, Lcom/sillytavern/mobile/CharAlbumImport;->readAll(Ljava/io/InputStream;)[B

    move-result-object v4

    .line 113
    if-eqz v4, :cond_8b

    array-length v5, v4

    const/16 v6, 0x8

    if-lt v5, v6, :cond_8b

    invoke-static {v4}, Lcom/sillytavern/mobile/CharAlbumImport;->isPng([B)Z

    move-result v5

    if-nez v5, :cond_78

    goto :goto_8b

    .line 116
    :cond_78
    invoke-static {p0, v3}, Lcom/sillytavern/mobile/CharAlbumImport;->displayName(Landroid/app/Activity;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v3

    .line 120
    invoke-static {v4, v3}, Lcom/sillytavern/mobile/CharAlbumImport;->ensureCharaData([BLjava/lang/String;)[B

    move-result-object v4

    .line 121
    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 122
    if-nez v3, :cond_87

    const-string v3, ""

    :cond_87
    invoke-virtual {p2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_8a
    .catchall {:try_start_62 .. :try_end_8a} :catchall_8c

    .line 125
    goto :goto_8d

    .line 114
    :cond_8b
    :goto_8b
    goto :goto_8d

    .line 123
    :catchall_8c
    move-exception v3

    .line 108
    :goto_8d
    add-int/lit8 p3, p3, 0x1

    goto :goto_56

    .line 130
    :cond_90
    nop

    .line 131
    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_a1

    .line 132
    const-string p1, "\u6240\u9009\u56fe\u7247\u4e2d\u6ca1\u6709 PNG \u89d2\u8272\u5361"

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 133
    return v0

    .line 138
    :cond_a1
    invoke-static {p4, p1, p2}, Lcom/sillytavern/mobile/CharAlbumImport;->writeFiles(Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;)I

    move-result p1

    .line 139
    if-lez p1, :cond_c9

    .line 140
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "\u5df2\u5bfc\u5165 "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " \u4e2a\u89d2\u8272\u5361\uff0c\u6b63\u5728\u91cd\u542f\u9152\u9986\u52a0\u8f7d"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 141
    const/4 p0, 0x1

    return p0

    .line 144
    :cond_c9
    const-string p1, "\u5bfc\u5165\u5931\u8d25\uff1a\u65e0\u6cd5\u5199\u5165\u89d2\u8272\u5361"

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 145
    return v0

    .line 127
    :catchall_d3
    move-exception p1

    .line 128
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

    .line 129
    return v0
.end method

.method private static putBe32([BII)V
    .registers 5

    .line 512
    ushr-int/lit8 v0, p2, 0x18

    int-to-byte v0, v0

    aput-byte v0, p0, p1

    .line 513
    add-int/lit8 v0, p1, 0x1

    ushr-int/lit8 v1, p2, 0x10

    int-to-byte v1, v1

    aput-byte v1, p0, v0

    .line 514
    add-int/lit8 v0, p1, 0x2

    ushr-int/lit8 v1, p2, 0x8

    int-to-byte v1, v1

    aput-byte v1, p0, v0

    .line 515
    add-int/lit8 p1, p1, 0x3

    int-to-byte p2, p2

    aput-byte p2, p0, p1

    .line 516
    return-void
.end method

.method private static readAll(Ljava/io/InputStream;)[B
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 519
    if-nez p0, :cond_4

    .line 520
    const/4 p0, 0x0

    return-object p0

    .line 523
    :cond_4
    :try_start_4
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 524
    const/16 v1, 0x2000

    new-array v1, v1, [B

    .line 526
    :goto_d
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_18

    .line 527
    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_d

    .line 529
    :cond_18
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0
    :try_end_1c
    .catchall {:try_start_4 .. :try_end_1c} :catchall_20

    .line 531
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 529
    return-object v0

    .line 531
    :catchall_20
    move-exception v0

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 532
    goto :goto_26

    :goto_25
    throw v0

    :goto_26
    goto :goto_25
.end method

.method private static readPort(Ljava/lang/String;)I
    .registers 3

    .line 316
    :try_start_0
    new-instance v0, Ljava/io/File;

    const-string v1, "boot_status.json"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 317
    invoke-static {v0}, Lcom/sillytavern/mobile/CharAlbumImport;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    .line 318
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 319
    const-string p0, "port"

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0
    :try_end_17
    .catchall {:try_start_0 .. :try_end_17} :catchall_1f

    .line 320
    if-lez p0, :cond_1e

    const/high16 v0, 0x10000

    if-ge p0, v0, :cond_1e

    .line 321
    return p0

    .line 325
    :cond_1e
    goto :goto_20

    .line 323
    :catchall_1f
    move-exception p0

    .line 326
    :goto_20
    const/16 p0, 0x1ffe

    return p0
.end method

.method private static readStr(Ljava/io/InputStream;)Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 536
    invoke-static {p0}, Lcom/sillytavern/mobile/CharAlbumImport;->readAll(Ljava/io/InputStream;)[B

    move-result-object p0

    .line 537
    if-nez p0, :cond_9

    const-string p0, ""

    goto :goto_11

    :cond_9
    new-instance v0, Ljava/lang/String;

    const-string v1, "UTF-8"

    invoke-direct {v0, p0, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    move-object p0, v0

    :goto_11
    return-object p0
.end method

.method private static readText(Ljava/io/File;)Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 330
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 331
    new-instance p0, Ljava/lang/String;

    invoke-static {v0}, Lcom/sillytavern/mobile/CharAlbumImport;->readAll(Ljava/io/InputStream;)[B

    move-result-object v0

    const-string v1, "UTF-8"

    invoke-direct {p0, v0, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    return-object p0
.end method

.method private static sanitize(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 566
    if-nez p0, :cond_5

    .line 567
    const-string p0, ""

    return-object p0

    .line 569
    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 570
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 571
    const/4 v1, 0x0

    :goto_f
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_4e

    .line 572
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 573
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

    .line 577
    :cond_42
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_4b

    .line 575
    :cond_46
    :goto_46
    const/16 v2, 0x5f

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 571
    :goto_4b
    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    .line 580
    :cond_4e
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 581
    :goto_56
    const-string v0, "."

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_64

    .line 582
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_56

    .line 584
    :cond_64
    return-object p0
.end method

.method private static tokenUnavailable(I)Z
    .registers 4

    .line 151
    const/4 v0, 0x1

    :try_start_1
    invoke-static {p0}, Lcom/sillytavern/mobile/CharAlbumImport;->csrfToken(I)[Ljava/lang/String;

    move-result-object p0

    .line 152
    const/4 v1, 0x0

    aget-object v2, p0, v1

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-eqz v2, :cond_1a

    aget-object p0, p0, v1

    const-string v2, "disabled"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_16
    .catchall {:try_start_1 .. :try_end_16} :catchall_1b

    if-eqz p0, :cond_19

    goto :goto_1a

    :cond_19
    const/4 v0, 0x0

    :cond_1a
    :goto_1a
    return v0

    .line 153
    :catchall_1b
    move-exception p0

    .line 154
    return v0
.end method

.method private static uniqueFile(Ljava/io/File;Ljava/lang/String;JI)Ljava/io/File;
    .registers 11

    .line 588
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 589
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_c

    .line 590
    return-object v0

    .line 592
    :cond_c
    const/16 v0, 0x2e

    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    .line 593
    if-lez v0, :cond_1a

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    goto :goto_1b

    :cond_1a
    move-object v1, p1

    .line 594
    :goto_1b
    const-string v2, ".png"

    if-lez v0, :cond_24

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_25

    :cond_24
    move-object p1, v2

    .line 595
    :goto_25
    const/4 v0, 0x1

    :goto_26
    const/16 v3, 0x3e8

    const-string v4, "_"

    if-ge v0, v3, :cond_64

    .line 596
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

    .line 597
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_61

    .line 598
    return-object v3

    .line 595
    :cond_61
    add-int/lit8 v0, v0, 0x1

    goto :goto_26

    .line 601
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
    .registers 12

    .line 335
    new-instance v0, Ljava/io/File;

    const-string v1, "data"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 336
    new-instance p0, Ljava/io/File;

    const-string v1, "default-user"

    invoke-direct {p0, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 337
    new-instance v1, Ljava/io/File;

    const-string v2, "settings.json"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_1c

    .line 338
    return-object p0

    .line 340
    :cond_1c
    const/4 v1, 0x0

    .line 341
    const-wide/16 v3, -0x1

    .line 342
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 343
    if-eqz v0, :cond_4e

    .line 344
    array-length v5, v0

    const/4 v6, 0x0

    :goto_27
    if-ge v6, v5, :cond_4e

    aget-object v7, v0, v6

    .line 345
    if-eqz v7, :cond_4b

    invoke-virtual {v7}, Ljava/io/File;->isDirectory()Z

    move-result v8

    if-nez v8, :cond_34

    .line 346
    goto :goto_4b

    .line 348
    :cond_34
    new-instance v8, Ljava/io/File;

    invoke-direct {v8, v7, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 349
    invoke-virtual {v8}, Ljava/io/File;->isFile()Z

    move-result v9

    if-nez v9, :cond_40

    .line 350
    goto :goto_4b

    .line 352
    :cond_40
    invoke-virtual {v8}, Ljava/io/File;->length()J

    move-result-wide v8

    .line 353
    cmp-long v10, v8, v3

    if-lez v10, :cond_4b

    .line 354
    nop

    .line 355
    move-object v1, v7

    move-wide v3, v8

    .line 344
    :cond_4b
    :goto_4b
    add-int/lit8 v6, v6, 0x1

    goto :goto_27

    .line 359
    :cond_4e
    if-eqz v1, :cond_51

    move-object p0, v1

    :cond_51
    return-object p0
.end method

.method private static writeAscii(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 274
    const-string v0, "UTF-8"

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 275
    return-void
.end method

.method private static writeFiles(Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;)I
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList<",
            "[B>;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)I"
        }
    .end annotation

    .line 280
    const-string v0, ".png"

    .line 282
    const/4 v1, 0x0

    :try_start_3
    invoke-static {p0}, Lcom/sillytavern/mobile/CharAlbumImport;->charDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    .line 283
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_10

    .line 284
    invoke-virtual {p0}, Ljava/io/File;->mkdirs()Z

    .line 286
    :cond_10
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_6e

    .line 287
    const/4 v4, 0x0

    :goto_15
    :try_start_15
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v5
    :try_end_19
    .catchall {:try_start_15 .. :try_end_19} :catchall_6b

    if-ge v1, v5, :cond_6a

    .line 289
    :try_start_1b
    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-static {v5}, Lcom/sillytavern/mobile/CharAlbumImport;->sanitize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 290
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    if-nez v6, :cond_2d

    .line 291
    const-string v5, "char"

    .line 293
    :cond_2d
    invoke-virtual {v5}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_48

    .line 294
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 296
    :cond_48
    invoke-static {p0, v5, v2, v3, v1}, Lcom/sillytavern/mobile/CharAlbumImport;->uniqueFile(Ljava/io/File;Ljava/lang/String;JI)Ljava/io/File;

    move-result-object v5

    .line 297
    new-instance v6, Ljava/io/FileOutputStream;

    invoke-direct {v6, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_51
    .catchall {:try_start_1b .. :try_end_51} :catchall_66

    .line 299
    :try_start_51
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    invoke-virtual {v6, v5}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_5a
    .catchall {:try_start_51 .. :try_end_5a} :catchall_61

    .line 301
    :try_start_5a
    invoke-virtual {v6}, Ljava/io/FileOutputStream;->close()V

    .line 302
    nop

    .line 303
    add-int/lit8 v4, v4, 0x1

    .line 306
    goto :goto_67

    .line 301
    :catchall_61
    move-exception v5

    invoke-virtual {v6}, Ljava/io/FileOutputStream;->close()V

    .line 302
    throw v5
    :try_end_66
    .catchall {:try_start_5a .. :try_end_66} :catchall_66

    .line 304
    :catchall_66
    move-exception v5

    .line 287
    :goto_67
    add-int/lit8 v1, v1, 0x1

    goto :goto_15

    .line 310
    :cond_6a
    goto :goto_70

    .line 308
    :catchall_6b
    move-exception p0

    move v1, v4

    goto :goto_6f

    :catchall_6e
    move-exception p0

    :goto_6f
    move v4, v1

    .line 311
    :goto_70
    return v4
.end method
