.class public final Lcom/sillytavern/mobile/HelperScriptInstaller;
.super Ljava/lang/Object;
.source "HelperScriptInstaller.java"


# static fields
.field private static final HELPER_KEYS:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 106
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "tavern_helper"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "TavernHelper"

    aput-object v2, v0, v1

    sput-object v0, Lcom/sillytavern/mobile/HelperScriptInstaller;->HELPER_KEYS:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static err(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 29
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 30
    const-string v1, "ok"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 31
    const-string v1, "msg"

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 32
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_14
    .catchall {:try_start_0 .. :try_end_14} :catchall_15

    return-object p0

    .line 33
    :catchall_15
    move-exception p0

    .line 34
    const-string p0, "{\"ok\":false,\"msg\":\"error\"}"

    return-object p0
.end method

.method public static install(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;
    .registers 13

    .line 185
    const-string v0, "script"

    :try_start_2
    invoke-static {p0, p1, v0}, Lcom/sillytavern/mobile/MirrorDownload;->fetchJsonOfType(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 186
    if-nez p1, :cond_f

    const-string p0, "\u4e0b\u8f7d\u5931\u8d25"

    invoke-static {p0}, Lcom/sillytavern/mobile/HelperScriptInstaller;->err(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 187
    :cond_f
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 188
    const-string p1, "type"

    const-string v2, ""

    invoke-virtual {v1, p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 189
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_29

    const-string p0, "\u4e0d\u662f\u6709\u6548\u7684\u9152\u9986\u52a9\u624b\u811a\u672c"

    invoke-static {p0}, Lcom/sillytavern/mobile/HelperScriptInstaller;->err(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 190
    :cond_29
    invoke-static {v1}, Lcom/sillytavern/mobile/HelperScriptInstaller;->scriptId(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p1

    .line 191
    if-nez p1, :cond_36

    const-string p0, "\u811a\u672c\u7f3a\u5c11 id/name"

    invoke-static {p0}, Lcom/sillytavern/mobile/HelperScriptInstaller;->err(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 193
    :cond_36
    invoke-static {p0}, Lcom/sillytavern/mobile/HelperScriptInstaller;->settingsFile(Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    .line 194
    new-instance v2, Lorg/json/JSONObject;

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_47

    invoke-static {p0}, Lcom/sillytavern/mobile/HelperScriptInstaller;->readAll(Ljava/io/File;)Ljava/lang/String;

    move-result-object v3

    goto :goto_49

    :cond_47
    const-string v3, "{}"

    :goto_49
    invoke-direct {v2, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 195
    const-string v3, "enabled"

    const/4 v4, 0x1

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 198
    nop

    .line 199
    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_56
    sget-object v6, Lcom/sillytavern/mobile/HelperScriptInstaller;->HELPER_KEYS:[Ljava/lang/String;

    array-length v7, v6

    if-ge v4, v7, :cond_ad

    .line 200
    aget-object v6, v6, v4

    invoke-static {v2, v6}, Lcom/sillytavern/mobile/HelperScriptInstaller;->scriptsArray(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    .line 201
    if-nez v6, :cond_64

    goto :goto_aa

    .line 202
    :cond_64
    new-instance v7, Lorg/json/JSONArray;

    invoke-direct {v7}, Lorg/json/JSONArray;-><init>()V

    .line 203
    const/4 v8, 0x0

    :goto_6a
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-ge v8, v9, :cond_8e

    .line 204
    invoke-virtual {v6, v8}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v9

    .line 205
    instance-of v10, v9, Lorg/json/JSONObject;

    if-eqz v10, :cond_88

    .line 206
    move-object v10, v9

    check-cast v10, Lorg/json/JSONObject;

    invoke-static {v10}, Lcom/sillytavern/mobile/HelperScriptInstaller;->scriptId(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v10

    .line 207
    if-eqz v10, :cond_88

    invoke-virtual {v10, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_88

    goto :goto_8b

    .line 209
    :cond_88
    invoke-virtual {v7, v9}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 203
    :goto_8b
    add-int/lit8 v8, v8, 0x1

    goto :goto_6a

    .line 211
    :cond_8e
    invoke-virtual {v7, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 212
    const-string v6, "extension_settings"

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    sget-object v8, Lcom/sillytavern/mobile/HelperScriptInstaller;->HELPER_KEYS:[Ljava/lang/String;

    aget-object v8, v8, v4

    .line 213
    invoke-virtual {v6, v8}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    const-string v8, "scripts"

    invoke-virtual {v6, v8, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 214
    add-int/lit8 v5, v5, 0x1

    .line 199
    :goto_aa
    add-int/lit8 v4, v4, 0x1

    goto :goto_56

    .line 216
    :cond_ad
    if-nez v5, :cond_b6

    const-string p0, "\u5199\u5165\u811a\u672c\u6570\u7ec4\u5931\u8d25"

    invoke-static {p0}, Lcom/sillytavern/mobile/HelperScriptInstaller;->err(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 217
    :cond_b6
    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/sillytavern/mobile/HelperScriptInstaller;->writeAll(Ljava/io/File;Ljava/lang/String;)V
    :try_end_bd
    .catchall {:try_start_2 .. :try_end_bd} :catchall_11e

    .line 220
    nop

    .line 222
    :try_start_be
    new-instance v0, Lorg/json/JSONObject;

    invoke-static {p0}, Lcom/sillytavern/mobile/HelperScriptInstaller;->readAll(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_c7
    .catchall {:try_start_be .. :try_end_c7} :catchall_fe

    .line 223
    const/4 p0, 0x0

    const/4 v1, 0x0

    :goto_c9
    :try_start_c9
    sget-object v2, Lcom/sillytavern/mobile/HelperScriptInstaller;->HELPER_KEYS:[Ljava/lang/String;

    array-length v4, v2

    if-ge p0, v4, :cond_fa

    .line 224
    aget-object v2, v2, p0

    invoke-static {v0, v2}, Lcom/sillytavern/mobile/HelperScriptInstaller;->scriptsArray(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    .line 225
    if-nez v2, :cond_d7

    goto :goto_f7

    .line 226
    :cond_d7
    const/4 v4, 0x0

    :goto_d8
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_f7

    .line 227
    invoke-virtual {v2, v4}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v5

    .line 228
    instance-of v6, v5, Lorg/json/JSONObject;

    if-eqz v6, :cond_f4

    check-cast v5, Lorg/json/JSONObject;

    invoke-static {v5}, Lcom/sillytavern/mobile/HelperScriptInstaller;->scriptId(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5
    :try_end_f0
    .catchall {:try_start_c9 .. :try_end_f0} :catchall_fb

    if-eqz v5, :cond_f4

    add-int/lit8 v1, v1, 0x1

    .line 226
    :cond_f4
    add-int/lit8 v4, v4, 0x1

    goto :goto_d8

    .line 223
    :cond_f7
    :goto_f7
    add-int/lit8 p0, p0, 0x1

    goto :goto_c9

    .line 231
    :cond_fa
    goto :goto_100

    :catchall_fb
    move-exception p0

    move v3, v1

    goto :goto_ff

    :catchall_fe
    move-exception p0

    :goto_ff
    move v1, v3

    .line 233
    :goto_100
    :try_start_100
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "\u5df2\u5b89\u88c5 "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " \u5904\uff0c\u91cd\u542f\u9152\u9986\u540e\u811a\u672c\u751f\u6548"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sillytavern/mobile/HelperScriptInstaller;->okMsg(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_11d
    .catchall {:try_start_100 .. :try_end_11d} :catchall_11e

    return-object p0

    .line 234
    :catchall_11e
    move-exception p0

    .line 235
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u5b89\u88c5\u5931\u8d25\uff1a"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sillytavern/mobile/HelperScriptInstaller;->err(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static isInstalled(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;
    .registers 9

    .line 160
    const/4 v0, 0x0

    :try_start_1
    invoke-static {p0}, Lcom/sillytavern/mobile/HelperScriptInstaller;->settingsFile(Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    .line 161
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_10

    invoke-static {v0}, Lcom/sillytavern/mobile/HelperScriptInstaller;->ok(Z)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 162
    :cond_10
    new-instance v1, Lorg/json/JSONObject;

    invoke-static {p0}, Lcom/sillytavern/mobile/HelperScriptInstaller;->readAll(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 163
    const/4 p0, 0x0

    :goto_1a
    sget-object v2, Lcom/sillytavern/mobile/HelperScriptInstaller;->HELPER_KEYS:[Ljava/lang/String;

    array-length v3, v2

    if-ge p0, v3, :cond_63

    .line 164
    aget-object v2, v2, p0

    invoke-static {v1, v2}, Lcom/sillytavern/mobile/HelperScriptInstaller;->scriptsArray(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    .line 165
    if-nez v2, :cond_28

    goto :goto_60

    .line 166
    :cond_28
    const/4 v3, 0x0

    :goto_29
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_60

    .line 167
    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v4

    .line 168
    instance-of v5, v4, Lorg/json/JSONObject;

    if-nez v5, :cond_38

    goto :goto_5d

    .line 169
    :cond_38
    move-object v5, v4

    check-cast v5, Lorg/json/JSONObject;

    invoke-static {v5}, Lcom/sillytavern/mobile/HelperScriptInstaller;->scriptId(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v5

    .line 170
    if-eqz v5, :cond_5d

    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_57

    check-cast v4, Lorg/json/JSONObject;

    const-string v5, "name"

    const-string v6, ""

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5d

    .line 171
    :cond_57
    const/4 p0, 0x1

    invoke-static {p0}, Lcom/sillytavern/mobile/HelperScriptInstaller;->ok(Z)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 166
    :cond_5d
    :goto_5d
    add-int/lit8 v3, v3, 0x1

    goto :goto_29

    .line 163
    :cond_60
    :goto_60
    add-int/lit8 p0, p0, 0x1

    goto :goto_1a

    .line 175
    :cond_63
    invoke-static {v0}, Lcom/sillytavern/mobile/HelperScriptInstaller;->ok(Z)Ljava/lang/String;

    move-result-object p0
    :try_end_67
    .catchall {:try_start_1 .. :try_end_67} :catchall_68

    return-object p0

    .line 176
    :catchall_68
    move-exception p0

    .line 177
    invoke-static {v0}, Lcom/sillytavern/mobile/HelperScriptInstaller;->ok(Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static ok(Z)Ljava/lang/String;
    .registers 4

    .line 40
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 41
    const-string v1, "ok"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 42
    const-string v1, "installed"

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 43
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_14
    .catchall {:try_start_0 .. :try_end_14} :catchall_15

    return-object p0

    .line 44
    :catchall_15
    move-exception p0

    .line 45
    const-string p0, "{\"ok\":true}"

    return-object p0
.end method

.method private static okMsg(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 51
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 52
    const-string v1, "ok"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 53
    const-string v1, "msg"

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 54
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_14
    .catchall {:try_start_0 .. :try_end_14} :catchall_15

    return-object p0

    .line 55
    :catchall_15
    move-exception p0

    .line 56
    const-string p0, "{\"ok\":true}"

    return-object p0
.end method

.method private static readAll(Ljava/io/File;)Ljava/lang/String;
    .registers 7

    .line 70
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 71
    nop

    .line 73
    const/4 v1, 0x0

    :try_start_7
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_c
    .catchall {:try_start_7 .. :try_end_c} :catchall_2c

    .line 74
    const/16 p0, 0x2000

    :try_start_e
    new-array p0, p0, [B

    .line 76
    :goto_10
    invoke-virtual {v2, p0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    if-lez v1, :cond_22

    .line 77
    new-instance v3, Ljava/lang/String;

    const/4 v4, 0x0

    const-string v5, "UTF-8"

    invoke-direct {v3, p0, v4, v1, v5}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_21
    .catchall {:try_start_e .. :try_end_21} :catchall_29

    goto :goto_10

    .line 81
    :cond_22
    nop

    .line 82
    :try_start_23
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    goto :goto_32

    :catchall_27
    move-exception p0

    goto :goto_32

    .line 79
    :catchall_29
    move-exception p0

    move-object v1, v2

    goto :goto_2d

    :catchall_2c
    move-exception p0

    .line 81
    :goto_2d
    if-eqz v1, :cond_32

    .line 82
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_32
    .catchall {:try_start_23 .. :try_end_32} :catchall_27

    .line 85
    :cond_32
    :goto_32
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static scriptId(Lorg/json/JSONObject;)Ljava/lang/String;
    .registers 5

    .line 150
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 151
    :cond_4
    const-string v1, "id"

    const-string v2, ""

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 152
    if-eqz v1, :cond_15

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_15

    return-object v1

    .line 153
    :cond_15
    const-string v1, "name"

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 154
    if-eqz p0, :cond_36

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_36

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "name:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_36
    return-object v0
.end method

.method private static scriptsArray(Lorg/json/JSONObject;)Lorg/json/JSONArray;
    .registers 3

    .line 146
    sget-object v0, Lcom/sillytavern/mobile/HelperScriptInstaller;->HELPER_KEYS:[Ljava/lang/String;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-static {p0, v0}, Lcom/sillytavern/mobile/HelperScriptInstaller;->scriptsArray(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    return-object p0
.end method

.method private static scriptsArray(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONArray;
    .registers 8

    .line 111
    const-string v0, "scripts"

    const-string v1, "global"

    const-string v2, "enabled"

    const-string v3, "script"

    const-string v4, "extension_settings"

    :try_start_a
    invoke-virtual {p0, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    .line 112
    if-nez v5, :cond_18

    .line 113
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    .line 114
    invoke-virtual {p0, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 116
    :cond_18
    invoke-virtual {v5, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 117
    if-nez p0, :cond_26

    .line 118
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    .line 119
    invoke-virtual {v5, p1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 121
    :cond_26
    invoke-virtual {p0, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    .line 122
    if-nez p1, :cond_34

    .line 123
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    .line 124
    invoke-virtual {p0, v3, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 127
    :cond_34
    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 128
    if-nez p0, :cond_42

    .line 129
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    .line 130
    invoke-virtual {p1, v2, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 132
    :cond_42
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_4c

    const/4 v2, 0x1

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 133
    :cond_4c
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 134
    if-nez p0, :cond_5a

    .line 135
    new-instance p0, Lorg/json/JSONArray;

    invoke-direct {p0}, Lorg/json/JSONArray;-><init>()V

    .line 136
    invoke-virtual {p1, v0, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_5a
    .catchall {:try_start_a .. :try_end_5a} :catchall_5b

    .line 138
    :cond_5a
    return-object p0

    .line 139
    :catchall_5b
    move-exception p0

    .line 140
    const/4 p0, 0x0

    return-object p0
.end method

.method private static settingsFile(Ljava/io/File;)Ljava/io/File;
    .registers 4

    .line 62
    new-instance v0, Ljava/io/File;

    const-string v1, "data"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 63
    new-instance v1, Ljava/io/File;

    const-string v2, "default-user"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 64
    new-instance v0, Ljava/io/File;

    const-string v2, "settings.json"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 65
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_1c

    return-object v0

    .line 66
    :cond_1c
    new-instance v0, Ljava/io/File;

    const-string v1, "data/default-user/settings.json"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public static uninstall(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;
    .registers 12

    .line 242
    :try_start_0
    invoke-static {p0}, Lcom/sillytavern/mobile/HelperScriptInstaller;->settingsFile(Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    .line 243
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_11

    const-string p0, "\u5df2\u5220\u9664"

    invoke-static {p0}, Lcom/sillytavern/mobile/HelperScriptInstaller;->okMsg(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 244
    :cond_11
    new-instance v0, Lorg/json/JSONObject;

    invoke-static {p0}, Lcom/sillytavern/mobile/HelperScriptInstaller;->readAll(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 245
    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_1c
    sget-object v3, Lcom/sillytavern/mobile/HelperScriptInstaller;->HELPER_KEYS:[Ljava/lang/String;

    array-length v4, v3

    if-ge v2, v4, :cond_81

    .line 246
    aget-object v3, v3, v2

    invoke-static {v0, v3}, Lcom/sillytavern/mobile/HelperScriptInstaller;->scriptsArray(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    .line 247
    if-nez v3, :cond_2a

    goto :goto_7e

    .line 248
    :cond_2a
    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4}, Lorg/json/JSONArray;-><init>()V

    .line 249
    const/4 v5, 0x0

    :goto_30
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v5, v6, :cond_65

    .line 250
    invoke-virtual {v3, v5}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v6

    .line 251
    instance-of v7, v6, Lorg/json/JSONObject;

    if-eqz v7, :cond_5f

    .line 252
    move-object v7, v6

    check-cast v7, Lorg/json/JSONObject;

    invoke-static {v7}, Lcom/sillytavern/mobile/HelperScriptInstaller;->scriptId(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v7

    .line 253
    if-eqz v7, :cond_5f

    invoke-virtual {v7, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_5e

    move-object v7, v6

    check-cast v7, Lorg/json/JSONObject;

    const-string v8, "name"

    const-string v9, ""

    invoke-virtual {v7, v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_5f

    :cond_5e
    goto :goto_62

    .line 255
    :cond_5f
    invoke-virtual {v4, v6}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 249
    :goto_62
    add-int/lit8 v5, v5, 0x1

    goto :goto_30

    .line 257
    :cond_65
    const-string v3, "extension_settings"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    sget-object v5, Lcom/sillytavern/mobile/HelperScriptInstaller;->HELPER_KEYS:[Ljava/lang/String;

    aget-object v5, v5, v2

    .line 258
    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    const-string v5, "script"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    const-string v5, "scripts"

    invoke-virtual {v3, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 245
    :goto_7e
    add-int/lit8 v2, v2, 0x1

    goto :goto_1c

    .line 260
    :cond_81
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/sillytavern/mobile/HelperScriptInstaller;->writeAll(Ljava/io/File;Ljava/lang/String;)V

    .line 261
    const-string p0, "\u5df2\u5220\u9664\uff0c\u91cd\u542f\u9152\u9986\u751f\u6548"

    invoke-static {p0}, Lcom/sillytavern/mobile/HelperScriptInstaller;->okMsg(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_8e
    .catchall {:try_start_0 .. :try_end_8e} :catchall_8f

    return-object p0

    .line 262
    :catchall_8f
    move-exception p0

    .line 263
    const-string p0, "\u5220\u9664\u5931\u8d25"

    invoke-static {p0}, Lcom/sillytavern/mobile/HelperScriptInstaller;->err(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static writeAll(Ljava/io/File;Ljava/lang/String;)V
    .registers 5

    .line 89
    nop

    .line 91
    const/4 v0, 0x0

    :try_start_2
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    .line 92
    if-eqz v1, :cond_11

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_11

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 93
    :cond_11
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_16
    .catchall {:try_start_2 .. :try_end_16} :catchall_2c

    .line 94
    :try_start_16
    const-string p0, "UTF-8"

    invoke-virtual {p1, p0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/io/FileOutputStream;->write([B)V

    .line 95
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->flush()V
    :try_end_22
    .catchall {:try_start_16 .. :try_end_22} :catchall_29

    .line 98
    nop

    .line 99
    :try_start_23
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    goto :goto_32

    :catchall_27
    move-exception p0

    goto :goto_32

    .line 96
    :catchall_29
    move-exception p0

    move-object v0, v1

    goto :goto_2d

    :catchall_2c
    move-exception p0

    .line 98
    :goto_2d
    if-eqz v0, :cond_32

    .line 99
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_32
    .catchall {:try_start_23 .. :try_end_32} :catchall_27

    .line 102
    :cond_32
    :goto_32
    return-void
.end method
