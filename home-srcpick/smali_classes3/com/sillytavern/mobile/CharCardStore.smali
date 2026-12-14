.class public final Lcom/sillytavern/mobile/CharCardStore;
.super Ljava/lang/Object;
.source "CharCardStore.java"


# static fields
.field private static final EXPORT_DIR:Ljava/lang/String; = "/storage/emulated/0/ST\u89d2\u8272\u5361\u5bfc\u51fa"

.field private static final IMPORT_DIR:Ljava/lang/String; = "/storage/emulated/0/ST\u89d2\u8272\u5361\u5bfc\u5165"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static asObj(Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 2

    .line 52
    if-eqz p0, :cond_1a

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_d

    goto :goto_1a

    .line 53
    :cond_d
    :try_start_d
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_12
    .catchall {:try_start_d .. :try_end_12} :catchall_13

    return-object v0

    .line 54
    :catchall_13
    move-exception p0

    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    return-object p0

    .line 52
    :cond_1a
    :goto_1a
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    return-object p0
.end method

.method private static b64decode(Ljava/lang/String;)[B
    .registers 7

    .line 90
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 91
    nop

    .line 92
    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_9
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v1, v4, :cond_39

    .line 93
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v4

    .line 94
    const/16 v5, 0x3d

    if-ne v4, v5, :cond_18

    goto :goto_39

    .line 95
    :cond_18
    invoke-static {v4}, Lcom/sillytavern/mobile/CharCardStore;->b64val(C)I

    move-result v4

    .line 96
    if-gez v4, :cond_1f

    goto :goto_36

    .line 97
    :cond_1f
    shl-int/lit8 v2, v2, 0x6

    or-int/2addr v2, v4

    .line 98
    add-int/lit8 v3, v3, 0x6

    .line 99
    const/16 v4, 0x8

    if-lt v3, v4, :cond_36

    .line 100
    add-int/lit8 v3, v3, -0x8

    .line 101
    shr-int v4, v2, v3

    and-int/lit16 v4, v4, 0xff

    invoke-virtual {v0, v4}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 102
    const/4 v4, 0x1

    shl-int v5, v4, v3

    sub-int/2addr v5, v4

    and-int/2addr v2, v5

    .line 92
    :cond_36
    :goto_36
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    .line 105
    :cond_39
    :goto_39
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method private static b64val(C)I
    .registers 3

    .line 81
    const/16 v0, 0x41

    if-lt p0, v0, :cond_a

    const/16 v1, 0x5a

    if-gt p0, v1, :cond_a

    sub-int/2addr p0, v0

    return p0

    .line 82
    :cond_a
    const/16 v0, 0x61

    if-lt p0, v0, :cond_16

    const/16 v1, 0x7a

    if-gt p0, v1, :cond_16

    sub-int/2addr p0, v0

    add-int/lit8 p0, p0, 0x1a

    return p0

    .line 83
    :cond_16
    const/16 v0, 0x30

    if-lt p0, v0, :cond_22

    const/16 v1, 0x39

    if-gt p0, v1, :cond_22

    sub-int/2addr p0, v0

    add-int/lit8 p0, p0, 0x34

    return p0

    .line 84
    :cond_22
    const/16 v0, 0x2b

    if-ne p0, v0, :cond_29

    const/16 p0, 0x3e

    return p0

    .line 85
    :cond_29
    const/16 v0, 0x2f

    if-ne p0, v0, :cond_30

    const/16 p0, 0x3f

    return p0

    .line 86
    :cond_30
    const/4 p0, -0x1

    return p0
.end method

.method private static be32([BI)I
    .registers 4

    .line 109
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

.method private static cardDesc(Lorg/json/JSONObject;)Ljava/lang/String;
    .registers 5

    .line 153
    const-string v0, "data"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 154
    const-string v1, "description"

    const-string v2, ""

    if-eqz v0, :cond_11

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_12

    :cond_11
    move-object v0, v2

    .line 155
    :goto_12
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_1c

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 156
    :cond_1c
    if-nez v0, :cond_1f

    goto :goto_20

    :cond_1f
    move-object v2, v0

    .line 157
    :goto_20
    const/16 p0, 0xa

    const/16 v0, 0x20

    invoke-virtual {v2, p0, v0}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    const/16 v1, 0xd

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 158
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x5a

    if-le v0, v1, :cond_52

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\u2026"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 159
    :cond_52
    return-object p0
.end method

.method private static cardName(Lorg/json/JSONObject;)Ljava/lang/String;
    .registers 5

    .line 147
    const-string v0, "data"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 148
    const-string v1, ""

    const-string v2, "name"

    if-eqz v0, :cond_1b

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_1b

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 149
    :cond_1b
    invoke-virtual {p0, v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static charDir(Ljava/lang/String;)Ljava/io/File;
    .registers 3

    .line 77
    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Lcom/sillytavern/mobile/CharCardStore;->userDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    const-string v1, "characters"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public static delete(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 202
    if-eqz p1, :cond_43

    :try_start_2
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_43

    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_43

    const-string v0, "\\"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_19

    goto :goto_43

    .line 203
    :cond_19
    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Lcom/sillytavern/mobile/CharCardStore;->charDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 204
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result p0

    if-nez p0, :cond_2f

    const-string p0, "\u6587\u4ef6\u4e0d\u5b58\u5728"

    invoke-static {p0}, Lcom/sillytavern/mobile/CharCardStore;->errJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 205
    :cond_2f
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    move-result p0

    if-nez p0, :cond_3c

    const-string p0, "\u5220\u9664\u5931\u8d25"

    invoke-static {p0}, Lcom/sillytavern/mobile/CharCardStore;->errJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 206
    :cond_3c
    const-string p0, "deleted"

    invoke-static {p0}, Lcom/sillytavern/mobile/CharCardStore;->okJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 202
    :cond_43
    :goto_43
    const-string p0, "\u975e\u6cd5\u6587\u4ef6\u540d"

    invoke-static {p0}, Lcom/sillytavern/mobile/CharCardStore;->errJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_49
    .catchall {:try_start_2 .. :try_end_49} :catchall_4a

    return-object p0

    .line 207
    :catchall_4a
    move-exception p0

    .line 208
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sillytavern/mobile/CharCardStore;->errJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static enc(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 24
    :try_start_0
    const-string v0, "UTF-8"

    invoke-static {p0, v0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_6
    .catchall {:try_start_0 .. :try_end_6} :catchall_7

    return-object p0

    .line 25
    :catchall_7
    move-exception v0

    return-object p0
.end method

.method private static errJson(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 309
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 310
    const-string v1, "ok"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 311
    const-string v1, "msg"

    if-nez p0, :cond_11

    const-string p0, ""

    :cond_11
    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 312
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sillytavern/mobile/CharCardStore;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_1c
    .catchall {:try_start_0 .. :try_end_1c} :catchall_1d

    return-object p0

    .line 313
    :catchall_1d
    move-exception p0

    const-string p0, "{\"ok\":false}"

    invoke-static {p0}, Lcom/sillytavern/mobile/CharCardStore;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static exportAll(Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    .line 239
    :try_start_0
    invoke-static {p0}, Lcom/sillytavern/mobile/CharCardStore;->charDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    .line 240
    new-instance v0, Ljava/io/File;

    const-string v1, "/storage/emulated/0/ST\u89d2\u8272\u5361\u5bfc\u51fa"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 241
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_14

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 242
    :cond_14
    nop

    .line 243
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    .line 244
    const/4 v1, 0x0

    if-eqz p0, :cond_51

    .line 245
    array-length v2, p0

    const/4 v3, 0x0

    :goto_1e
    if-ge v1, v2, :cond_50

    aget-object v4, p0, v1

    .line 246
    if-eqz v4, :cond_4d

    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v5

    if-eqz v5, :cond_4d

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v5

    const-string v6, ".png"

    invoke-virtual {v5, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_3b

    goto :goto_4d

    .line 247
    :cond_3b
    new-instance v5, Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v0, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v4}, Lcom/sillytavern/mobile/CharCardStore;->readAll(Ljava/io/File;)[B

    move-result-object v4

    invoke-static {v5, v4}, Lcom/sillytavern/mobile/CharCardStore;->writeAll(Ljava/io/File;[B)V

    .line 248
    add-int/lit8 v3, v3, 0x1

    .line 245
    :cond_4d
    :goto_4d
    add-int/lit8 v1, v1, 0x1

    goto :goto_1e

    :cond_50
    move v1, v3

    .line 251
    :cond_51
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    .line 252
    const-string v2, "ok"

    const/4 v3, 0x1

    invoke-virtual {p0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 253
    const-string v2, "msg"

    const-string v3, "exported"

    invoke-virtual {p0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 254
    const-string v2, "count"

    invoke-virtual {p0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 255
    const-string v1, "path"

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 256
    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sillytavern/mobile/CharCardStore;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_79
    .catchall {:try_start_0 .. :try_end_79} :catchall_7a

    return-object p0

    .line 257
    :catchall_7a
    move-exception p0

    .line 258
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sillytavern/mobile/CharCardStore;->errJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static exportOne(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 215
    const-string v0, ".png"

    if-eqz p1, :cond_a8

    :try_start_4
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_a8

    const-string v1, "/"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_a8

    const-string v1, "\\"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1c

    goto/16 :goto_a8

    .line 216
    :cond_1c
    new-instance v1, Ljava/io/File;

    invoke-static {p0}, Lcom/sillytavern/mobile/CharCardStore;->charDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    invoke-direct {v1, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 217
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result p0

    if-nez p0, :cond_32

    const-string p0, "\u6587\u4ef6\u4e0d\u5b58\u5728"

    invoke-static {p0}, Lcom/sillytavern/mobile/CharCardStore;->errJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 218
    :cond_32
    invoke-static {v1}, Lcom/sillytavern/mobile/CharCardStore;->readAll(Ljava/io/File;)[B

    move-result-object p0

    invoke-static {p0}, Lcom/sillytavern/mobile/CharCardStore;->readCharaJson([B)Ljava/lang/String;

    move-result-object p0

    .line 219
    invoke-static {p0}, Lcom/sillytavern/mobile/CharCardStore;->asObj(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    invoke-static {p0}, Lcom/sillytavern/mobile/CharCardStore;->cardName(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p0

    .line 220
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_49

    move-object p1, p0

    :cond_49
    invoke-static {p1}, Lcom/sillytavern/mobile/CharCardStore;->sanitize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 221
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_68

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 222
    :cond_68
    new-instance p1, Ljava/io/File;

    const-string v0, "/storage/emulated/0/ST\u89d2\u8272\u5361\u5bfc\u51fa"

    invoke-direct {p1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 223
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_78

    invoke-virtual {p1}, Ljava/io/File;->mkdirs()Z

    .line 224
    :cond_78
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 225
    invoke-static {v1}, Lcom/sillytavern/mobile/CharCardStore;->readAll(Ljava/io/File;)[B

    move-result-object p0

    invoke-static {v0, p0}, Lcom/sillytavern/mobile/CharCardStore;->writeAll(Ljava/io/File;[B)V

    .line 226
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    .line 227
    const-string p1, "ok"

    const/4 v1, 0x1

    invoke-virtual {p0, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 228
    const-string p1, "msg"

    const-string v1, "exported"

    invoke-virtual {p0, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 229
    const-string p1, "path"

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 230
    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sillytavern/mobile/CharCardStore;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 215
    :cond_a8
    :goto_a8
    const-string p0, "\u975e\u6cd5\u6587\u4ef6\u540d"

    invoke-static {p0}, Lcom/sillytavern/mobile/CharCardStore;->errJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_ae
    .catchall {:try_start_4 .. :try_end_ae} :catchall_af

    return-object p0

    .line 231
    :catchall_af
    move-exception p0

    .line 232
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sillytavern/mobile/CharCardStore;->errJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static importCards(Ljava/lang/String;)Ljava/lang/String;
    .registers 15

    .line 265
    const-string v0, ".png"

    :try_start_2
    new-instance v1, Ljava/io/File;

    const-string v2, "/storage/emulated/0/ST\u89d2\u8272\u5361\u5bfc\u5165"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 266
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-nez v2, :cond_16

    const-string p0, "\u5bfc\u5165\u76ee\u5f55\u4e0d\u5b58\u5728\uff1a/storage/emulated/0/ST\u89d2\u8272\u5361\u5bfc\u5165"

    invoke-static {p0}, Lcom/sillytavern/mobile/CharCardStore;->errJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 267
    :cond_16
    invoke-static {p0}, Lcom/sillytavern/mobile/CharCardStore;->charDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    .line 268
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_23

    invoke-virtual {p0}, Ljava/io/File;->mkdirs()Z

    .line 269
    :cond_23
    nop

    .line 270
    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    .line 271
    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_a1

    .line 272
    array-length v4, v1

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_2f
    if-ge v5, v4, :cond_a0

    aget-object v7, v1, v5

    .line 273
    if-eqz v7, :cond_9d

    invoke-virtual {v7}, Ljava/io/File;->isFile()Z

    move-result v8

    if-eqz v8, :cond_9d

    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_4a

    goto :goto_9d

    .line 274
    :cond_4a
    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    .line 275
    new-instance v9, Ljava/io/File;

    invoke-direct {v9, p0, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 276
    nop

    .line 277
    const/16 v10, 0x2e

    invoke-virtual {v8, v10}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v10

    .line 278
    if-lez v10, :cond_61

    invoke-virtual {v8, v2, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v11

    goto :goto_62

    :cond_61
    move-object v11, v8

    .line 279
    :goto_62
    if-lez v10, :cond_69

    invoke-virtual {v8, v10}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    goto :goto_6a

    :cond_69
    move-object v8, v0

    :goto_6a
    const/4 v10, 0x1

    .line 280
    :goto_6b
    invoke-virtual {v9}, Ljava/io/File;->exists()Z

    move-result v12

    if-eqz v12, :cond_94

    .line 281
    new-instance v9, Ljava/io/File;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, "_"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-direct {v9, p0, v12}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 282
    add-int/lit8 v10, v10, 0x1

    goto :goto_6b

    .line 284
    :cond_94
    invoke-static {v7}, Lcom/sillytavern/mobile/CharCardStore;->readAll(Ljava/io/File;)[B

    move-result-object v7

    invoke-static {v9, v7}, Lcom/sillytavern/mobile/CharCardStore;->writeAll(Ljava/io/File;[B)V

    .line 285
    add-int/lit8 v6, v6, 0x1

    .line 272
    :cond_9d
    :goto_9d
    add-int/lit8 v5, v5, 0x1

    goto :goto_2f

    :cond_a0
    move v2, v6

    .line 288
    :cond_a1
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    .line 289
    const-string v0, "ok"

    invoke-virtual {p0, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 290
    const-string v0, "msg"

    const-string v1, "imported"

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 291
    const-string v0, "count"

    invoke-virtual {p0, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 292
    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sillytavern/mobile/CharCardStore;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_bf
    .catchall {:try_start_2 .. :try_end_bf} :catchall_c0

    return-object p0

    .line 293
    :catchall_c0
    move-exception p0

    .line 294
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sillytavern/mobile/CharCardStore;->errJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static jq(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 29
    const-string v0, ""

    if-nez p0, :cond_5

    return-object v0

    .line 30
    :cond_5
    const-string v1, "\\"

    const-string v2, "\\\\"

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "\""

    const-string v2, "\\\""

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "\n"

    const-string v2, "\\n"

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "\r"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static list(Ljava/lang/String;)Ljava/lang/String;
    .registers 12

    .line 170
    :try_start_0
    invoke-static {p0}, Lcom/sillytavern/mobile/CharCardStore;->charDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    .line 171
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 172
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    .line 173
    if-eqz v1, :cond_70

    .line 174
    invoke-static {v1}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V

    .line 175
    array-length v2, v1

    const/4 v3, 0x0

    :goto_14
    if-ge v3, v2, :cond_70

    aget-object v4, v1, v3

    .line 176
    if-eqz v4, :cond_6d

    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v5

    if-nez v5, :cond_21

    goto :goto_6d

    .line 177
    :cond_21
    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v5

    .line 178
    const-string v6, ".png"

    invoke-virtual {v5, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_32

    goto :goto_6d

    .line 179
    :cond_32
    invoke-static {v4}, Lcom/sillytavern/mobile/CharCardStore;->readAll(Ljava/io/File;)[B

    move-result-object v5

    invoke-static {v5}, Lcom/sillytavern/mobile/CharCardStore;->readCharaJson([B)Ljava/lang/String;

    move-result-object v5

    .line 180
    invoke-static {v5}, Lcom/sillytavern/mobile/CharCardStore;->asObj(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    .line 181
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    .line 182
    const-string v7, "file"

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 183
    const-string v7, "name"

    invoke-static {v5}, Lcom/sillytavern/mobile/CharCardStore;->cardName(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 184
    const-string v7, "desc"

    invoke-static {v5}, Lcom/sillytavern/mobile/CharCardStore;->cardDesc(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v7, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 185
    const-string v5, "size"

    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v7

    const-wide/16 v9, 0x400

    div-long/2addr v7, v9

    invoke-virtual {v6, v5, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 186
    invoke-virtual {v0, v6}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 175
    :cond_6d
    :goto_6d
    add-int/lit8 v3, v3, 0x1

    goto :goto_14

    .line 189
    :cond_70
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 190
    const-string v2, "ok"

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 191
    const-string v2, "items"

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 192
    const-string v0, "dir"

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, v0, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 193
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sillytavern/mobile/CharCardStore;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_91
    .catchall {:try_start_0 .. :try_end_91} :catchall_92

    return-object p0

    .line 194
    :catchall_92
    move-exception p0

    .line 195
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sillytavern/mobile/CharCardStore;->errJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static okJson(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 300
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 301
    const-string v1, "ok"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 302
    const-string v1, "msg"

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 303
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sillytavern/mobile/CharCardStore;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_18
    .catchall {:try_start_0 .. :try_end_18} :catchall_19

    return-object p0

    .line 304
    :catchall_19
    move-exception p0

    const-string p0, "{\"ok\":true}"

    invoke-static {p0}, Lcom/sillytavern/mobile/CharCardStore;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static readAll(Ljava/io/File;)[B
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 34
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 36
    :try_start_5
    new-instance p0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 37
    const/16 v1, 0x2000

    new-array v1, v1, [B

    .line 39
    :goto_e
    invoke-virtual {v0, v1}, Ljava/io/FileInputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_19

    const/4 v3, 0x0

    invoke-virtual {p0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_e

    .line 40
    :cond_19
    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0
    :try_end_1d
    .catchall {:try_start_5 .. :try_end_1d} :catchall_21

    .line 41
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    .line 40
    return-object p0

    .line 41
    :catchall_21
    move-exception p0

    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    goto :goto_27

    :goto_26
    throw p0

    :goto_27
    goto :goto_26
.end method

.method private static readCharaJson([B)Ljava/lang/String;
    .registers 10

    .line 115
    const-string v0, ""

    if-eqz p0, :cond_90

    array-length v1, p0

    const/16 v2, 0x8

    if-ge v1, v2, :cond_b

    goto/16 :goto_90

    .line 116
    :cond_b
    nop

    .line 117
    nop

    .line 118
    move-object v1, v0

    .line 119
    :goto_e
    add-int/lit8 v3, v2, 0x8

    array-length v4, p0

    if-gt v3, v4, :cond_87

    .line 120
    invoke-static {p0, v2}, Lcom/sillytavern/mobile/CharCardStore;->be32([BI)I

    move-result v4

    .line 121
    if-ltz v4, :cond_87

    add-int/lit8 v5, v2, 0xc

    add-int/2addr v5, v4

    array-length v6, p0

    if-le v5, v6, :cond_21

    goto/16 :goto_87

    .line 122
    :cond_21
    new-instance v5, Ljava/lang/String;

    add-int/lit8 v6, v2, 0x4

    const/4 v7, 0x4

    invoke-direct {v5, p0, v6, v7}, Ljava/lang/String;-><init>([BII)V

    .line 123
    const-string v6, "tEXt"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_83

    .line 124
    nop

    .line 125
    add-int v5, v3, v4

    .line 126
    const/4 v6, -0x1

    .line 127
    move v7, v3

    :goto_36
    if-ge v7, v5, :cond_41

    .line 128
    aget-byte v8, p0, v7

    if-nez v8, :cond_3e

    move v6, v7

    goto :goto_41

    .line 127
    :cond_3e
    add-int/lit8 v7, v7, 0x1

    goto :goto_36

    .line 130
    :cond_41
    :goto_41
    if-le v6, v3, :cond_83

    .line 131
    new-instance v7, Ljava/lang/String;

    sub-int v8, v6, v3

    invoke-direct {v7, p0, v3, v8}, Ljava/lang/String;-><init>([BII)V

    .line 132
    new-instance v3, Ljava/lang/String;

    add-int/lit8 v8, v6, 0x1

    sub-int/2addr v5, v6

    add-int/lit8 v5, v5, -0x1

    invoke-direct {v3, p0, v8, v5}, Ljava/lang/String;-><init>([BII)V

    .line 133
    invoke-virtual {v7}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v5

    .line 134
    const-string v6, "ccv3"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    const-string v7, "UTF-8"

    if-eqz v6, :cond_6f

    .line 135
    :try_start_62
    new-instance v5, Ljava/lang/String;

    invoke-static {v3}, Lcom/sillytavern/mobile/CharCardStore;->b64decode(Ljava/lang/String;)[B

    move-result-object v3

    invoke-direct {v5, v3, v7}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_6b
    .catchall {:try_start_62 .. :try_end_6b} :catchall_6d

    move-object v0, v5

    goto :goto_83

    :catchall_6d
    move-exception v3

    goto :goto_83

    .line 136
    :cond_6f
    const-string v6, "chara"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_83

    .line 137
    :try_start_77
    new-instance v5, Ljava/lang/String;

    invoke-static {v3}, Lcom/sillytavern/mobile/CharCardStore;->b64decode(Ljava/lang/String;)[B

    move-result-object v3

    invoke-direct {v5, v3, v7}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_80
    .catchall {:try_start_77 .. :try_end_80} :catchall_82

    move-object v1, v5

    goto :goto_83

    :catchall_82
    move-exception v3

    .line 141
    :cond_83
    :goto_83
    add-int/lit8 v4, v4, 0xc

    add-int/2addr v2, v4

    .line 142
    goto :goto_e

    .line 143
    :cond_87
    :goto_87
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p0

    if-lez p0, :cond_8e

    goto :goto_8f

    :cond_8e
    move-object v0, v1

    :goto_8f
    return-object v0

    .line 115
    :cond_90
    :goto_90
    return-object v0
.end method

.method private static sanitize(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 163
    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    .line 164
    :cond_5
    const-string v0, "[\\\\/:*?\"<>|\\r\\n\\t]"

    const-string v1, "_"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static userDir(Ljava/lang/String;)Ljava/io/File;
    .registers 12

    .line 58
    new-instance v0, Ljava/io/File;

    const-string v1, "data"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 59
    new-instance p0, Ljava/io/File;

    const-string v1, "default-user"

    invoke-direct {p0, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 60
    new-instance v1, Ljava/io/File;

    const-string v2, "settings.json"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_1c

    return-object p0

    .line 61
    :cond_1c
    const/4 v1, 0x0

    .line 62
    const-wide/16 v3, -0x1

    .line 63
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 64
    if-eqz v0, :cond_4d

    .line 65
    array-length v5, v0

    const/4 v6, 0x0

    :goto_27
    if-ge v6, v5, :cond_4d

    aget-object v7, v0, v6

    .line 66
    if-eqz v7, :cond_4a

    invoke-virtual {v7}, Ljava/io/File;->isDirectory()Z

    move-result v8

    if-nez v8, :cond_34

    goto :goto_4a

    .line 67
    :cond_34
    new-instance v8, Ljava/io/File;

    invoke-direct {v8, v7, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 68
    invoke-virtual {v8}, Ljava/io/File;->isFile()Z

    move-result v9

    if-nez v9, :cond_40

    goto :goto_4a

    .line 69
    :cond_40
    invoke-virtual {v8}, Ljava/io/File;->length()J

    move-result-wide v8

    .line 70
    cmp-long v10, v8, v3

    if-lez v10, :cond_4a

    move-object v1, v7

    move-wide v3, v8

    .line 65
    :cond_4a
    :goto_4a
    add-int/lit8 v6, v6, 0x1

    goto :goto_27

    .line 73
    :cond_4d
    if-eqz v1, :cond_50

    move-object p0, v1

    :cond_50
    return-object p0
.end method

.method private static writeAll(Ljava/io/File;[B)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 45
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    .line 46
    if-eqz v0, :cond_f

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_f

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 47
    :cond_f
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 48
    :try_start_14
    invoke-virtual {v0, p1}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_17
    .catchall {:try_start_14 .. :try_end_17} :catchall_1b

    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    .line 49
    return-void

    .line 48
    :catchall_1b
    move-exception p0

    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    throw p0
.end method
