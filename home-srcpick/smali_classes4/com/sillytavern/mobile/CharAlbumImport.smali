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

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static charDir(Ljava/lang/String;)Ljava/io/File;
    .registers 3

    .line 391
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

    .line 188
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "http://127.0.0.1:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 189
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

    .line 191
    const/16 v0, 0x4b0

    :try_start_33
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 192
    const/16 v0, 0x5dc

    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 193
    const-string v0, "GET"

    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 194
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    .line 195
    const/16 v1, 0xc8

    if-lt v0, v1, :cond_bc

    const/16 v1, 0x12c

    if-ge v0, v1, :cond_bc

    .line 198
    nop

    .line 199
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getHeaderFields()Ljava/util/Map;

    move-result-object v0

    const-string v1, "Set-Cookie"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 200
    if-nez v0, :cond_67

    .line 201
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getHeaderFields()Ljava/util/Map;

    move-result-object v0

    const-string v1, "set-cookie"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;
    :try_end_67
    .catchall {:try_start_33 .. :try_end_67} :catchall_d5

    .line 203
    :cond_67
    const/4 v1, 0x0

    const-string v2, ""

    if-eqz v0, :cond_99

    .line 204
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

    .line 205
    if-nez v3, :cond_7f

    .line 206
    goto :goto_70

    .line 208
    :cond_7f
    const/16 v4, 0x3b

    invoke-virtual {v3, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    .line 209
    if-lez v4, :cond_8b

    invoke-virtual {v3, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 210
    :cond_8b
    const/16 v4, 0x3d

    invoke-virtual {v3, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    if-lez v4, :cond_98

    .line 211
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 212
    goto :goto_9a

    .line 214
    :cond_98
    goto :goto_70

    .line 216
    :cond_99
    move-object v0, v2

    :goto_9a
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    invoke-static {v3}, Lcom/sillytavern/mobile/CharAlbumImport;->readStr(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v3
    :try_end_a2
    .catchall {:try_start_6c .. :try_end_a2} :catchall_d5

    .line 217
    nop

    .line 219
    :try_start_a3
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 220
    const-string v3, "token"

    invoke-virtual {v4, v3, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2
    :try_end_ae
    .catchall {:try_start_a3 .. :try_end_ae} :catchall_af

    .line 223
    goto :goto_b0

    .line 221
    :catchall_af
    move-exception v3

    .line 224
    :goto_b0
    const/4 v3, 0x2

    :try_start_b1
    new-array v3, v3, [Ljava/lang/String;

    aput-object v2, v3, v1

    const/4 v1, 0x1

    aput-object v0, v3, v1
    :try_end_b8
    .catchall {:try_start_b1 .. :try_end_b8} :catchall_d5

    .line 226
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 224
    return-object v3

    .line 196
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

    .line 226
    :catchall_d5
    move-exception v0

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 227
    goto :goto_db

    :goto_da
    throw v0

    :goto_db
    goto :goto_da
.end method

.method private static displayName(Landroid/app/Activity;Landroid/net/Uri;)Ljava/lang/String;
    .registers 9

    .line 426
    nop

    .line 428
    const/4 v0, 0x0

    :try_start_2
    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 429
    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v2, p1

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0
    :try_end_f
    .catchall {:try_start_2 .. :try_end_f} :catchall_33

    .line 430
    if-eqz p0, :cond_2d

    :try_start_11
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p1

    if-eqz p1, :cond_2d

    .line 431
    const-string p1, "_display_name"

    invoke-interface {p0, p1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p1

    .line 432
    if-ltz p1, :cond_2d

    .line 433
    invoke-interface {p0, p1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p1
    :try_end_23
    .catchall {:try_start_11 .. :try_end_23} :catchall_2b

    .line 439
    if-eqz p0, :cond_2a

    .line 441
    :try_start_25
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_28
    .catchall {:try_start_25 .. :try_end_28} :catchall_29

    .line 444
    goto :goto_2a

    .line 442
    :catchall_29
    move-exception p0

    .line 433
    :cond_2a
    :goto_2a
    return-object p1

    .line 436
    :catchall_2b
    move-exception p1

    goto :goto_35

    .line 439
    :cond_2d
    if-eqz p0, :cond_3d

    .line 441
    :try_start_2f
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    goto :goto_3a

    .line 436
    :catchall_33
    move-exception p0

    move-object p0, v0

    .line 439
    :goto_35
    if-eqz p0, :cond_3d

    .line 441
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_3a
    .catchall {:try_start_2f .. :try_end_3a} :catchall_3b

    .line 444
    :goto_3a
    goto :goto_3d

    .line 442
    :catchall_3b
    move-exception p0

    goto :goto_3a

    .line 447
    :cond_3d
    :goto_3d
    return-object v0
.end method

.method private static importViaHttp(ILjava/lang/String;Ljava/lang/String;[BLjava/lang/String;)Z
    .registers 12

    .line 236
    const-string v0, ".png"

    const-string v1, "--"

    const-string v2, "\r\n"

    .line 238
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

    .line 239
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

    .line 240
    const/16 v4, 0x5dc

    :try_start_3b
    invoke-virtual {p0, v4}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 241
    const/16 v4, 0x1770

    invoke-virtual {p0, v4}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 242
    const-string v4, "POST"

    invoke-virtual {p0, v4}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 243
    const/4 v4, 0x1

    invoke-virtual {p0, v4}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 244
    const-string v5, "Content-Type"

    const-string v6, "multipart/form-data; boundary=----SBAvatarBoundary7MA4YWxk"

    invoke-virtual {p0, v5, v6}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 245
    const-string v5, "x-csrf-token"

    invoke-virtual {p0, v5, p1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 246
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_63

    .line 247
    const-string p1, "Cookie"

    invoke-virtual {p0, p1, p2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 249
    :cond_63
    const-string p1, "----SBAvatarBoundary7MA4YWxk"

    .line 250
    new-instance p2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 251
    invoke-static {p4}, Lcom/sillytavern/mobile/CharAlbumImport;->sanitize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    .line 252
    invoke-virtual {p4}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_76

    .line 253
    const-string p4, "char.png"

    .line 255
    :cond_76
    invoke-virtual {p4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_91

    .line 256
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    .line 258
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

    .line 259
    const-string v0, "Content-Disposition: form-data; name=\"file_type\"\r\n\r\n"

    invoke-static {p2, v0}, Lcom/sillytavern/mobile/CharAlbumImport;->writeAscii(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 260
    const-string v0, "png\r\n"

    invoke-static {p2, v0}, Lcom/sillytavern/mobile/CharAlbumImport;->writeAscii(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 261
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

    .line 262
    const-string v0, "Content-Disposition: form-data; name=\"preserved_name\"\r\n\r\n"

    invoke-static {p2, v0}, Lcom/sillytavern/mobile/CharAlbumImport;->writeAscii(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 263
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/sillytavern/mobile/CharAlbumImport;->writeAscii(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 264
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

    .line 265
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

    .line 266
    const-string p4, "Content-Type: image/png\r\n\r\n"

    invoke-static {p2, p4}, Lcom/sillytavern/mobile/CharAlbumImport;->writeAscii(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 267
    invoke-virtual {p2, p3}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 268
    invoke-static {p2, v2}, Lcom/sillytavern/mobile/CharAlbumImport;->writeAscii(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 269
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

    .line 270
    invoke-virtual {p2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    .line 271
    const-string p2, "Content-Length"

    array-length p3, p1

    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p0, p2, p3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 272
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p2
    :try_end_14f
    .catchall {:try_start_3b .. :try_end_14f} :catchall_1ab

    .line 274
    :try_start_14f
    invoke-virtual {p2, p1}, Ljava/io/OutputStream;->write([B)V

    .line 275
    invoke-virtual {p2}, Ljava/io/OutputStream;->flush()V
    :try_end_155
    .catchall {:try_start_14f .. :try_end_155} :catchall_1a6

    .line 277
    :try_start_155
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V

    .line 278
    nop

    .line 279
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p1

    .line 280
    nop

    .line 281
    const/16 p2, 0xc8

    if-lt p1, p2, :cond_198

    const/16 p2, 0x12c

    if-ge p1, p2, :cond_198

    .line 282
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p1

    invoke-static {p1}, Lcom/sillytavern/mobile/CharAlbumImport;->readStr(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object p1
    :try_end_16e
    .catchall {:try_start_155 .. :try_end_16e} :catchall_1ab

    .line 284
    :try_start_16e
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 285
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

    .line 295
    :cond_18a
    if-eqz p0, :cond_18f

    .line 296
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 285
    :cond_18f
    return v3

    .line 286
    :catchall_190
    move-exception p1

    .line 287
    nop

    .line 295
    if-eqz p0, :cond_197

    .line 296
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 287
    :cond_197
    return v4

    .line 290
    :cond_198
    :try_start_198
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object p1

    invoke-static {p1}, Lcom/sillytavern/mobile/CharAlbumImport;->readAll(Ljava/io/InputStream;)[B
    :try_end_19f
    .catchall {:try_start_198 .. :try_end_19f} :catchall_1ab

    .line 291
    nop

    .line 295
    if-eqz p0, :cond_1a5

    .line 296
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 291
    :cond_1a5
    return v3

    .line 277
    :catchall_1a6
    move-exception p1

    :try_start_1a7
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V

    .line 278
    throw p1
    :try_end_1ab
    .catchall {:try_start_1a7 .. :try_end_1ab} :catchall_1ab

    .line 292
    :catchall_1ab
    move-exception p1

    move-object v4, p0

    goto :goto_1af

    :catchall_1ae
    move-exception p0

    .line 293
    :goto_1af
    nop

    .line 295
    if-eqz v4, :cond_1b5

    .line 296
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 293
    :cond_1b5
    return v3
.end method

.method private static isPng([B)Z
    .registers 6

    .line 395
    const/4 v0, 0x0

    if-eqz p0, :cond_42

    array-length v1, p0

    const/16 v2, 0x8

    if-ge v1, v2, :cond_9

    goto :goto_42

    .line 398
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

    .line 396
    :cond_42
    :goto_42
    return v0
.end method

.method public static launch(Landroid/app/Activity;)V
    .registers 7

    .line 48
    nop

    .line 49
    const/4 v0, 0x0

    :try_start_2
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_4
    .catchall {:try_start_2 .. :try_end_4} :catchall_45

    const/16 v2, 0x21

    const-string v3, "image/*"

    const/4 v4, 0x0

    if-lt v1, v2, :cond_28

    .line 50
    :try_start_b
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.provider.action.PICK_IMAGES"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 51
    invoke-virtual {v1, v3}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 52
    const-string v2, "android.provider.extra.PICK_IMAGES_MAX"

    const/16 v5, 0x1e

    invoke-virtual {v1, v2, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 53
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {v2, v1, v0}, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;

    move-result-object v2

    if-nez v2, :cond_27

    .line 54
    goto :goto_28

    .line 53
    :cond_27
    move-object v4, v1

    .line 57
    :cond_28
    :goto_28
    if-nez v4, :cond_3f

    .line 58
    new-instance v4, Landroid/content/Intent;

    const-string v1, "android.intent.action.GET_CONTENT"

    invoke-direct {v4, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 59
    invoke-virtual {v4, v3}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 60
    const-string v1, "android.intent.extra.ALLOW_MULTIPLE"

    const/4 v2, 0x1

    invoke-virtual {v4, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 61
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v4, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 63
    :cond_3f
    const/16 v1, 0x26b7

    invoke-virtual {p0, v4, v1}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_44
    .catchall {:try_start_b .. :try_end_44} :catchall_45

    .line 66
    goto :goto_64

    .line 64
    :catchall_45
    move-exception v1

    .line 65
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

    .line 67
    :goto_64
    return-void
.end method

.method public static onResult(Landroid/app/Activity;IILandroid/content/Intent;Ljava/lang/String;)Z
    .registers 14

    .line 74
    const/4 v0, 0x0

    const/16 v1, 0x26b7

    if-eq p1, v1, :cond_6

    .line 75
    return v0

    .line 77
    :cond_6
    const/4 p1, -0x1

    if-eq p2, p1, :cond_a

    .line 78
    return v0

    .line 80
    :cond_a
    if-nez p3, :cond_16

    .line 81
    const-string p1, "\u672a\u9009\u62e9\u56fe\u7247"

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 82
    return v0

    .line 85
    :cond_16
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 86
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 88
    :try_start_20
    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 89
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 90
    invoke-virtual {p3}, Landroid/content/Intent;->getClipData()Landroid/content/ClipData;

    move-result-object v3

    .line 91
    if-eqz v3, :cond_46

    .line 92
    const/4 v4, 0x0

    :goto_30
    invoke-virtual {v3}, Landroid/content/ClipData;->getItemCount()I

    move-result v5

    if-ge v4, v5, :cond_46

    .line 93
    invoke-virtual {v3, v4}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/ClipData$Item;->getUri()Landroid/net/Uri;

    move-result-object v5

    .line 94
    if-eqz v5, :cond_43

    .line 95
    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 92
    :cond_43
    add-int/lit8 v4, v4, 0x1

    goto :goto_30

    .line 99
    :cond_46
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_55

    .line 100
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p3

    .line 101
    if-eqz p3, :cond_55

    .line 102
    invoke-virtual {v2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 105
    :cond_55
    const/4 p3, 0x0

    :goto_56
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge p3, v3, :cond_8c

    .line 106
    invoke-virtual {v2, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/Uri;
    :try_end_62
    .catchall {:try_start_20 .. :try_end_62} :catchall_17d

    .line 108
    :try_start_62
    invoke-virtual {v1, v3}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v4

    .line 109
    invoke-static {v4}, Lcom/sillytavern/mobile/CharAlbumImport;->readAll(Ljava/io/InputStream;)[B

    move-result-object v4

    .line 110
    if-eqz v4, :cond_87

    array-length v5, v4

    const/16 v6, 0x8

    if-lt v5, v6, :cond_87

    invoke-static {v4}, Lcom/sillytavern/mobile/CharAlbumImport;->isPng([B)Z

    move-result v5

    if-nez v5, :cond_78

    goto :goto_87

    .line 113
    :cond_78
    invoke-static {p0, v3}, Lcom/sillytavern/mobile/CharAlbumImport;->displayName(Landroid/app/Activity;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v3

    .line 114
    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 115
    if-nez v3, :cond_83

    const-string v3, ""

    :cond_83
    invoke-virtual {p2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_86
    .catchall {:try_start_62 .. :try_end_86} :catchall_88

    .line 118
    goto :goto_89

    .line 111
    :cond_87
    :goto_87
    goto :goto_89

    .line 116
    :catchall_88
    move-exception v3

    .line 105
    :goto_89
    add-int/lit8 p3, p3, 0x1

    goto :goto_56

    .line 123
    :cond_8c
    nop

    .line 124
    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_9d

    .line 125
    const-string p1, "\u6240\u9009\u56fe\u7247\u4e2d\u6ca1\u6709 PNG \u89d2\u8272\u5361"

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 126
    return v0

    .line 129
    :cond_9d
    invoke-static {p4}, Lcom/sillytavern/mobile/CharAlbumImport;->readPort(Ljava/lang/String;)I

    move-result p3

    .line 130
    nop

    .line 131
    nop

    .line 134
    nop

    .line 135
    nop

    .line 136
    const/4 v1, 0x1

    :try_start_a6
    invoke-static {p3}, Lcom/sillytavern/mobile/CharAlbumImport;->csrfToken(I)[Ljava/lang/String;

    move-result-object v2

    .line 137
    aget-object v3, v2, v0

    .line 138
    aget-object v2, v2, v1

    .line 139
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_e1

    const-string v4, "disabled"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4
    :try_end_ba
    .catchall {:try_start_a6 .. :try_end_ba} :catchall_e4

    if-nez v4, :cond_e1

    .line 140
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_bf
    :try_start_bf
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-ge v4, v7, :cond_e3

    .line 141
    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [B

    invoke-virtual {p2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-static {p3, v3, v2, v7, v8}, Lcom/sillytavern/mobile/CharAlbumImport;->importViaHttp(ILjava/lang/String;Ljava/lang/String;[BLjava/lang/String;)Z

    move-result v7
    :try_end_d5
    .catchall {:try_start_bf .. :try_end_d5} :catchall_df

    if-eqz v7, :cond_da

    .line 142
    add-int/lit8 v5, v5, 0x1

    goto :goto_dc

    .line 144
    :cond_da
    add-int/lit8 v6, v6, 0x1

    .line 140
    :goto_dc
    add-int/lit8 v4, v4, 0x1

    goto :goto_bf

    .line 148
    :catchall_df
    move-exception v2

    goto :goto_e7

    .line 150
    :cond_e1
    const/4 v5, 0x0

    const/4 v6, 0x0

    :cond_e3
    goto :goto_e7

    .line 148
    :catchall_e4
    move-exception v2

    const/4 v5, 0x0

    const/4 v6, 0x0

    .line 152
    :goto_e7
    if-lez v5, :cond_13c

    .line 153
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "\u5df2\u5bfc\u5165 "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " \u4e2a\u89d2\u8272\u5361"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 154
    if-lez v6, :cond_121

    .line 155
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\uff08"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " \u4e2a\u5931\u8d25\uff0c\u975e\u6709\u6548\u89d2\u8272\u5361\uff09"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 157
    :cond_121
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\uff0c\u6b63\u5728\u91cd\u542f\u9152\u9986\u52a0\u8f7d"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 158
    return v1

    .line 162
    :cond_13c
    invoke-static {p3}, Lcom/sillytavern/mobile/CharAlbumImport;->tokenUnavailable(I)Z

    move-result p3

    if-eqz p3, :cond_173

    .line 163
    invoke-static {p4, p1, p2}, Lcom/sillytavern/mobile/CharAlbumImport;->writeFiles(Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;)I

    move-result p1

    .line 164
    if-lez p1, :cond_169

    .line 165
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "\u5df2\u5199\u5165 "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " \u4e2a\u89d2\u8272\u5361\u6587\u4ef6\uff0c\u6b63\u5728\u542f\u52a8\u9152\u9986\u52a0\u8f7d"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 166
    return v1

    .line 168
    :cond_169
    const-string p1, "\u5bfc\u5165\u5931\u8d25\uff1a\u56fe\u7247\u4e0d\u662f\u6709\u6548\u7684\u9152\u9986\u89d2\u8272\u5361"

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 169
    return v0

    .line 172
    :cond_173
    const-string p1, "\u5bfc\u5165\u5931\u8d25\uff1a\u6240\u9009\u56fe\u7247\u4e0d\u662f\u6709\u6548\u7684\u9152\u9986\u89d2\u8272\u5361\uff08\u9700\u5728\u9152\u9986\u5185\u5bfc\u5165\uff09"

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 173
    return v0

    .line 120
    :catchall_17d
    move-exception p1

    .line 121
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

    .line 122
    return v0
.end method

.method private static readAll(Ljava/io/InputStream;)[B
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 404
    if-nez p0, :cond_4

    .line 405
    const/4 p0, 0x0

    return-object p0

    .line 408
    :cond_4
    :try_start_4
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 409
    const/16 v1, 0x2000

    new-array v1, v1, [B

    .line 411
    :goto_d
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_18

    .line 412
    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_d

    .line 414
    :cond_18
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0
    :try_end_1c
    .catchall {:try_start_4 .. :try_end_1c} :catchall_20

    .line 416
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 414
    return-object v0

    .line 416
    :catchall_20
    move-exception v0

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 417
    goto :goto_26

    :goto_25
    throw v0

    :goto_26
    goto :goto_25
.end method

.method private static readPort(Ljava/lang/String;)I
    .registers 3

    .line 344
    :try_start_0
    new-instance v0, Ljava/io/File;

    const-string v1, "boot_status.json"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 345
    invoke-static {v0}, Lcom/sillytavern/mobile/CharAlbumImport;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    .line 346
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 347
    const-string p0, "port"

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0
    :try_end_17
    .catchall {:try_start_0 .. :try_end_17} :catchall_1f

    .line 348
    if-lez p0, :cond_1e

    const/high16 v0, 0x10000

    if-ge p0, v0, :cond_1e

    .line 349
    return p0

    .line 353
    :cond_1e
    goto :goto_20

    .line 351
    :catchall_1f
    move-exception p0

    .line 354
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

    .line 421
    invoke-static {p0}, Lcom/sillytavern/mobile/CharAlbumImport;->readAll(Ljava/io/InputStream;)[B

    move-result-object p0

    .line 422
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

    .line 358
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 359
    new-instance p0, Ljava/lang/String;

    invoke-static {v0}, Lcom/sillytavern/mobile/CharAlbumImport;->readAll(Ljava/io/InputStream;)[B

    move-result-object v0

    const-string v1, "UTF-8"

    invoke-direct {p0, v0, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    return-object p0
.end method

.method private static sanitize(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 451
    if-nez p0, :cond_5

    .line 452
    const-string p0, ""

    return-object p0

    .line 454
    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 455
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 456
    const/4 v1, 0x0

    :goto_f
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_4e

    .line 457
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 458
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

    .line 462
    :cond_42
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_4b

    .line 460
    :cond_46
    :goto_46
    const/16 v2, 0x5f

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 456
    :goto_4b
    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    .line 465
    :cond_4e
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 466
    :goto_56
    const-string v0, "."

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_64

    .line 467
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_56

    .line 469
    :cond_64
    return-object p0
.end method

.method private static tokenUnavailable(I)Z
    .registers 4

    .line 179
    const/4 v0, 0x1

    :try_start_1
    invoke-static {p0}, Lcom/sillytavern/mobile/CharAlbumImport;->csrfToken(I)[Ljava/lang/String;

    move-result-object p0

    .line 180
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

    .line 181
    :catchall_1b
    move-exception p0

    .line 182
    return v0
.end method

.method private static uniqueFile(Ljava/io/File;Ljava/lang/String;JI)Ljava/io/File;
    .registers 11

    .line 473
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 474
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_c

    .line 475
    return-object v0

    .line 477
    :cond_c
    const/16 v0, 0x2e

    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    .line 478
    if-lez v0, :cond_1a

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    goto :goto_1b

    :cond_1a
    move-object v1, p1

    .line 479
    :goto_1b
    const-string v2, ".png"

    if-lez v0, :cond_24

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_25

    :cond_24
    move-object p1, v2

    .line 480
    :goto_25
    const/4 v0, 0x1

    :goto_26
    const/16 v3, 0x3e8

    const-string v4, "_"

    if-ge v0, v3, :cond_64

    .line 481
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

    .line 482
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_61

    .line 483
    return-object v3

    .line 480
    :cond_61
    add-int/lit8 v0, v0, 0x1

    goto :goto_26

    .line 486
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

    .line 363
    new-instance v0, Ljava/io/File;

    const-string v1, "data"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 364
    new-instance p0, Ljava/io/File;

    const-string v1, "default-user"

    invoke-direct {p0, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 365
    new-instance v1, Ljava/io/File;

    const-string v2, "settings.json"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_1c

    .line 366
    return-object p0

    .line 368
    :cond_1c
    const/4 v1, 0x0

    .line 369
    const-wide/16 v3, -0x1

    .line 370
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 371
    if-eqz v0, :cond_4e

    .line 372
    array-length v5, v0

    const/4 v6, 0x0

    :goto_27
    if-ge v6, v5, :cond_4e

    aget-object v7, v0, v6

    .line 373
    if-eqz v7, :cond_4b

    invoke-virtual {v7}, Ljava/io/File;->isDirectory()Z

    move-result v8

    if-nez v8, :cond_34

    .line 374
    goto :goto_4b

    .line 376
    :cond_34
    new-instance v8, Ljava/io/File;

    invoke-direct {v8, v7, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 377
    invoke-virtual {v8}, Ljava/io/File;->isFile()Z

    move-result v9

    if-nez v9, :cond_40

    .line 378
    goto :goto_4b

    .line 380
    :cond_40
    invoke-virtual {v8}, Ljava/io/File;->length()J

    move-result-wide v8

    .line 381
    cmp-long v10, v8, v3

    if-lez v10, :cond_4b

    .line 382
    nop

    .line 383
    move-object v1, v7

    move-wide v3, v8

    .line 372
    :cond_4b
    :goto_4b
    add-int/lit8 v6, v6, 0x1

    goto :goto_27

    .line 387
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

    .line 302
    const-string v0, "UTF-8"

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 303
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

    .line 308
    const-string v0, ".png"

    .line 310
    const/4 v1, 0x0

    :try_start_3
    invoke-static {p0}, Lcom/sillytavern/mobile/CharAlbumImport;->charDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    .line 311
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_10

    .line 312
    invoke-virtual {p0}, Ljava/io/File;->mkdirs()Z

    .line 314
    :cond_10
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_6e

    .line 315
    const/4 v4, 0x0

    :goto_15
    :try_start_15
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v5
    :try_end_19
    .catchall {:try_start_15 .. :try_end_19} :catchall_6b

    if-ge v1, v5, :cond_6a

    .line 317
    :try_start_1b
    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-static {v5}, Lcom/sillytavern/mobile/CharAlbumImport;->sanitize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 318
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    if-nez v6, :cond_2d

    .line 319
    const-string v5, "char"

    .line 321
    :cond_2d
    invoke-virtual {v5}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_48

    .line 322
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 324
    :cond_48
    invoke-static {p0, v5, v2, v3, v1}, Lcom/sillytavern/mobile/CharAlbumImport;->uniqueFile(Ljava/io/File;Ljava/lang/String;JI)Ljava/io/File;

    move-result-object v5

    .line 325
    new-instance v6, Ljava/io/FileOutputStream;

    invoke-direct {v6, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_51
    .catchall {:try_start_1b .. :try_end_51} :catchall_66

    .line 327
    :try_start_51
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    invoke-virtual {v6, v5}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_5a
    .catchall {:try_start_51 .. :try_end_5a} :catchall_61

    .line 329
    :try_start_5a
    invoke-virtual {v6}, Ljava/io/FileOutputStream;->close()V

    .line 330
    nop

    .line 331
    add-int/lit8 v4, v4, 0x1

    .line 334
    goto :goto_67

    .line 329
    :catchall_61
    move-exception v5

    invoke-virtual {v6}, Ljava/io/FileOutputStream;->close()V

    .line 330
    throw v5
    :try_end_66
    .catchall {:try_start_5a .. :try_end_66} :catchall_66

    .line 332
    :catchall_66
    move-exception v5

    .line 315
    :goto_67
    add-int/lit8 v1, v1, 0x1

    goto :goto_15

    .line 338
    :cond_6a
    goto :goto_70

    .line 336
    :catchall_6b
    move-exception p0

    move v1, v4

    goto :goto_6f

    :catchall_6e
    move-exception p0

    :goto_6f
    move v4, v1

    .line 339
    :goto_70
    return v4
.end method
