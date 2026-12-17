.class public final Lcom/sillytavern/mobile/HelperScriptInstaller;
.super Ljava/lang/Object;
.source "HelperScriptInstaller.java"


# static fields
.field private static final HELPER_KEYS:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 158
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

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static consumeQueue(Ljava/io/File;)Ljava/lang/String;
    .registers 4

    .line 144
    const-string v0, "{\"ops\":[]}"

    :try_start_2
    invoke-static {p0}, Lcom/sillytavern/mobile/HelperScriptInstaller;->queueFile(Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    .line 145
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_d

    return-object v0

    .line 146
    :cond_d
    invoke-static {p0}, Lcom/sillytavern/mobile/HelperScriptInstaller;->readAll(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1
    :try_end_11
    .catchall {:try_start_2 .. :try_end_11} :catchall_36

    .line 147
    :try_start_11
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_22

    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    move-result v2

    if-nez v2, :cond_22

    invoke-virtual {p0}, Ljava/io/File;->deleteOnExit()V
    :try_end_20
    .catchall {:try_start_11 .. :try_end_20} :catchall_21

    goto :goto_22

    :catchall_21
    move-exception p0

    .line 148
    :cond_22
    :goto_22
    if-eqz v1, :cond_35

    :try_start_24
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-nez p0, :cond_2f

    goto :goto_35

    .line 149
    :cond_2f
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_34
    .catchall {:try_start_24 .. :try_end_34} :catchall_36

    .line 150
    return-object v1

    .line 148
    :cond_35
    :goto_35
    return-object v0

    .line 151
    :catchall_36
    move-exception p0

    .line 152
    return-object v0
.end method

.method private static emptyQueue()Lorg/json/JSONObject;
    .registers 3

    .line 112
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 113
    :try_start_5
    const-string v1, "ops"

    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_f
    .catchall {:try_start_5 .. :try_end_f} :catchall_10

    goto :goto_11

    :catchall_10
    move-exception v1

    .line 114
    :goto_11
    return-object v0
.end method

.method private static err(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 31
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 32
    const-string v1, "ok"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 33
    const-string v1, "msg"

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 34
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_14
    .catchall {:try_start_0 .. :try_end_14} :catchall_15

    return-object p0

    .line 35
    :catchall_15
    move-exception p0

    .line 36
    const-string p0, "{\"ok\":false,\"msg\":\"error\"}"

    return-object p0
.end method

.method public static install(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;
    .registers 15

    .line 232
    const-string v0, "op"

    const-string v1, "ops"

    const-string v2, ""

    const-string v3, "script"

    :try_start_8
    invoke-static {p0, p1, v3}, Lcom/sillytavern/mobile/MirrorDownload;->fetchJsonOfType(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 233
    if-nez p1, :cond_15

    const-string p0, "\u4e0b\u8f7d\u5931\u8d25"

    invoke-static {p0}, Lcom/sillytavern/mobile/HelperScriptInstaller;->err(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 234
    :cond_15
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 235
    const-string p1, "type"

    invoke-virtual {v4, p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2d

    const-string p0, "\u4e0d\u662f\u6709\u6548\u7684\u9152\u9986\u52a9\u624b\u811a\u672c"

    invoke-static {p0}, Lcom/sillytavern/mobile/HelperScriptInstaller;->err(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 236
    :cond_2d
    invoke-static {v4}, Lcom/sillytavern/mobile/HelperScriptInstaller;->scriptId(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p1

    .line 237
    if-nez p1, :cond_3a

    const-string p0, "\u811a\u672c\u7f3a\u5c11 id/name"

    invoke-static {p0}, Lcom/sillytavern/mobile/HelperScriptInstaller;->err(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 238
    :cond_3a
    const-string v5, "enabled"

    const/4 v6, 0x1

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 240
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    .line 241
    const-string v6, "install"

    invoke-virtual {v5, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 242
    invoke-virtual {v5, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 244
    invoke-static {p0}, Lcom/sillytavern/mobile/HelperScriptInstaller;->readQueue(Ljava/io/File;)Lorg/json/JSONObject;

    move-result-object v4

    .line 245
    invoke-virtual {v4, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    .line 246
    if-nez v6, :cond_5f

    new-instance v6, Lorg/json/JSONArray;

    invoke-direct {v6}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v4, v1, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 248
    :cond_5f
    new-instance v7, Lorg/json/JSONArray;

    invoke-direct {v7}, Lorg/json/JSONArray;-><init>()V

    .line 249
    const/4 v8, 0x0

    :goto_65
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-ge v8, v9, :cond_aa

    .line 250
    invoke-virtual {v6, v8}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v9

    .line 251
    instance-of v10, v9, Lorg/json/JSONObject;

    if-eqz v10, :cond_a4

    .line 252
    move-object v10, v9

    check-cast v10, Lorg/json/JSONObject;

    .line 253
    invoke-virtual {v10, v3}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v11

    instance-of v11, v11, Lorg/json/JSONObject;

    if-eqz v11, :cond_8b

    invoke-virtual {v10, v3}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lorg/json/JSONObject;

    invoke-static {v11, p1}, Lcom/sillytavern/mobile/HelperScriptInstaller;->matches(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_8b

    goto :goto_a7

    .line 254
    :cond_8b
    const-string v11, "uninstall"

    invoke-virtual {v10, v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_a4

    const-string v11, "id"

    invoke-virtual {v10, v11, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {p1, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_a4

    goto :goto_a7

    .line 256
    :cond_a4
    invoke-virtual {v7, v9}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 249
    :goto_a7
    add-int/lit8 v8, v8, 0x1

    goto :goto_65

    .line 258
    :cond_aa
    invoke-virtual {v7, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 259
    invoke-virtual {v4, v1, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 260
    invoke-static {p0, v4}, Lcom/sillytavern/mobile/HelperScriptInstaller;->writeQueue(Ljava/io/File;Lorg/json/JSONObject;)V

    .line 262
    const-string p0, "\u5df2\u6392\u5165\u5b89\u88c5\u961f\u5217\uff0c\u8fdb\u5165\u9152\u9986\u540e\u81ea\u52a8\u751f\u6548\uff08\u65e0\u9700\u91cd\u542f\uff09"

    invoke-static {p0}, Lcom/sillytavern/mobile/HelperScriptInstaller;->okMsg(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_b9
    .catchall {:try_start_8 .. :try_end_b9} :catchall_ba

    return-object p0

    .line 263
    :catchall_ba
    move-exception p0

    .line 264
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
    .registers 12

    .line 180
    const-string v0, ""

    const/4 v1, 0x0

    :try_start_3
    invoke-static {p0}, Lcom/sillytavern/mobile/HelperScriptInstaller;->readQueue(Ljava/io/File;)Lorg/json/JSONObject;

    move-result-object v2

    .line 181
    const-string v3, "ops"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_d6

    .line 182
    const/4 v3, 0x0

    .line 183
    const-string v4, "script"

    const/4 v5, 0x1

    if-eqz v2, :cond_64

    .line 184
    :try_start_13
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v6

    sub-int/2addr v6, v5

    :goto_18
    if-ltz v6, :cond_64

    .line 185
    invoke-virtual {v2, v6}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v7

    .line 186
    instance-of v8, v7, Lorg/json/JSONObject;

    if-nez v8, :cond_23

    goto :goto_61

    .line 187
    :cond_23
    check-cast v7, Lorg/json/JSONObject;

    .line 188
    const-string v8, "op"

    invoke-virtual {v7, v8, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 189
    const-string v9, "install"

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_4a

    invoke-virtual {v7, v4}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    instance-of v9, v9, Lorg/json/JSONObject;

    if-eqz v9, :cond_4a

    .line 190
    invoke-virtual {v7, v4}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lorg/json/JSONObject;

    invoke-static {v9, p1}, Lcom/sillytavern/mobile/HelperScriptInstaller;->matches(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_4a

    .line 191
    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 192
    goto :goto_64

    .line 194
    :cond_4a
    const-string v9, "uninstall"

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_61

    const-string v8, "id"

    invoke-virtual {v7, v8, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_61

    .line 195
    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 196
    goto :goto_64

    .line 184
    :cond_61
    :goto_61
    add-int/lit8 v6, v6, -0x1

    goto :goto_18

    .line 200
    :cond_64
    :goto_64
    if-eqz v3, :cond_6f

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    invoke-static {p0}, Lcom/sillytavern/mobile/HelperScriptInstaller;->ok(Z)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 203
    :cond_6f
    invoke-static {p0}, Lcom/sillytavern/mobile/HelperScriptInstaller;->settingsFile(Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    .line 204
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_7e

    invoke-static {v1}, Lcom/sillytavern/mobile/HelperScriptInstaller;->ok(Z)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 205
    :cond_7e
    new-instance v0, Lorg/json/JSONObject;

    invoke-static {p0}, Lcom/sillytavern/mobile/HelperScriptInstaller;->readAll(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 206
    const/4 p0, 0x0

    :goto_88
    sget-object v2, Lcom/sillytavern/mobile/HelperScriptInstaller;->HELPER_KEYS:[Ljava/lang/String;

    array-length v3, v2

    if-ge p0, v3, :cond_d1

    .line 207
    const-string v3, "extension_settings"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    .line 208
    if-nez v3, :cond_96

    goto :goto_ce

    .line 209
    :cond_96
    aget-object v2, v2, p0

    invoke-virtual {v3, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 210
    if-nez v2, :cond_9f

    goto :goto_ce

    .line 211
    :cond_9f
    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 212
    if-nez v2, :cond_a6

    goto :goto_ce

    .line 213
    :cond_a6
    const-string v3, "scripts"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    .line 214
    if-nez v2, :cond_af

    goto :goto_ce

    .line 215
    :cond_af
    const/4 v3, 0x0

    :goto_b0
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v3, v6, :cond_ce

    .line 216
    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v6

    .line 217
    instance-of v7, v6, Lorg/json/JSONObject;

    if-eqz v7, :cond_cb

    check-cast v6, Lorg/json/JSONObject;

    invoke-static {v6, p1}, Lcom/sillytavern/mobile/HelperScriptInstaller;->matches(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_cb

    invoke-static {v5}, Lcom/sillytavern/mobile/HelperScriptInstaller;->ok(Z)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 215
    :cond_cb
    add-int/lit8 v3, v3, 0x1

    goto :goto_b0

    .line 206
    :cond_ce
    :goto_ce
    add-int/lit8 p0, p0, 0x1

    goto :goto_88

    .line 220
    :cond_d1
    invoke-static {v1}, Lcom/sillytavern/mobile/HelperScriptInstaller;->ok(Z)Ljava/lang/String;

    move-result-object p0
    :try_end_d5
    .catchall {:try_start_13 .. :try_end_d5} :catchall_d6

    return-object p0

    .line 221
    :catchall_d6
    move-exception p0

    .line 222
    invoke-static {v1}, Lcom/sillytavern/mobile/HelperScriptInstaller;->ok(Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static matches(Lorg/json/JSONObject;Ljava/lang/String;)Z
    .registers 5

    .line 169
    const/4 v0, 0x0

    if-eqz p0, :cond_20

    if-nez p1, :cond_6

    goto :goto_20

    .line 170
    :cond_6
    invoke-static {p0}, Lcom/sillytavern/mobile/HelperScriptInstaller;->scriptId(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1e

    const-string v1, "name"

    const-string v2, ""

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1f

    :cond_1e
    const/4 v0, 0x1

    :cond_1f
    return v0

    .line 169
    :cond_20
    :goto_20
    return v0
.end method

.method private static ok(Z)Ljava/lang/String;
    .registers 4

    .line 42
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 43
    const-string v1, "ok"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 44
    const-string v1, "installed"

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 45
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_14
    .catchall {:try_start_0 .. :try_end_14} :catchall_15

    return-object p0

    .line 46
    :catchall_15
    move-exception p0

    .line 47
    const-string p0, "{\"ok\":true}"

    return-object p0
.end method

.method private static okMsg(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 53
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 54
    const-string v1, "ok"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 55
    const-string v1, "msg"

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 56
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_14
    .catchall {:try_start_0 .. :try_end_14} :catchall_15

    return-object p0

    .line 57
    :catchall_15
    move-exception p0

    .line 58
    const-string p0, "{\"ok\":true}"

    return-object p0
.end method

.method private static queueFile(Ljava/io/File;)Ljava/io/File;
    .registers 3

    .line 73
    new-instance v0, Ljava/io/File;

    const-string v1, "data/default-user/helper_scripts_pending.json"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private static readAll(Ljava/io/File;)Ljava/lang/String;
    .registers 7

    .line 77
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 78
    nop

    .line 80
    const/4 v1, 0x0

    :try_start_7
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_c
    .catchall {:try_start_7 .. :try_end_c} :catchall_2c

    .line 81
    const/16 p0, 0x2000

    :try_start_e
    new-array p0, p0, [B

    .line 83
    :goto_10
    invoke-virtual {v2, p0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    if-lez v1, :cond_22

    .line 84
    new-instance v3, Ljava/lang/String;

    const/4 v4, 0x0

    const-string v5, "UTF-8"

    invoke-direct {v3, p0, v4, v1, v5}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_21
    .catchall {:try_start_e .. :try_end_21} :catchall_29

    goto :goto_10

    .line 88
    :cond_22
    nop

    .line 89
    :try_start_23
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    goto :goto_32

    :catchall_27
    move-exception p0

    goto :goto_32

    .line 86
    :catchall_29
    move-exception p0

    move-object v1, v2

    goto :goto_2d

    :catchall_2c
    move-exception p0

    .line 88
    :goto_2d
    if-eqz v1, :cond_32

    .line 89
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_32
    .catchall {:try_start_23 .. :try_end_32} :catchall_27

    .line 92
    :cond_32
    :goto_32
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static readQueue(Ljava/io/File;)Lorg/json/JSONObject;
    .registers 3

    .line 119
    const-string v0, "ops"

    :try_start_2
    invoke-static {p0}, Lcom/sillytavern/mobile/HelperScriptInstaller;->queueFile(Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    .line 120
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_11

    invoke-static {}, Lcom/sillytavern/mobile/HelperScriptInstaller;->emptyQueue()Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 121
    :cond_11
    invoke-static {p0}, Lcom/sillytavern/mobile/HelperScriptInstaller;->readAll(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    .line 122
    if-eqz p0, :cond_3e

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_22

    goto :goto_3e

    .line 123
    :cond_22
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 124
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_35

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    instance-of p0, p0, Lorg/json/JSONArray;

    if-nez p0, :cond_3d

    :cond_35
    new-instance p0, Lorg/json/JSONArray;

    invoke-direct {p0}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v1, v0, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 125
    :cond_3d
    return-object v1

    .line 122
    :cond_3e
    :goto_3e
    invoke-static {}, Lcom/sillytavern/mobile/HelperScriptInstaller;->emptyQueue()Lorg/json/JSONObject;

    move-result-object p0
    :try_end_42
    .catchall {:try_start_2 .. :try_end_42} :catchall_43

    return-object p0

    .line 126
    :catchall_43
    move-exception p0

    .line 127
    invoke-static {}, Lcom/sillytavern/mobile/HelperScriptInstaller;->emptyQueue()Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method private static scriptId(Lorg/json/JSONObject;)Ljava/lang/String;
    .registers 5

    .line 161
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 162
    :cond_4
    const-string v1, "id"

    const-string v2, ""

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 163
    if-eqz v1, :cond_15

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_15

    return-object v1

    .line 164
    :cond_15
    const-string v1, "name"

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 165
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

.method private static settingsFile(Ljava/io/File;)Ljava/io/File;
    .registers 4

    .line 64
    new-instance v0, Ljava/io/File;

    const-string v1, "data"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 65
    new-instance v1, Ljava/io/File;

    const-string v2, "default-user"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 66
    new-instance v0, Ljava/io/File;

    const-string v2, "settings.json"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 67
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_1c

    return-object v0

    .line 68
    :cond_1c
    new-instance v0, Ljava/io/File;

    const-string v1, "data/default-user/settings.json"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public static uninstall(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;
    .registers 18

    .line 271
    move-object/from16 v0, p1

    const-string v1, "script"

    const-string v2, "id"

    const-string v3, "uninstall"

    const-string v4, ""

    const-string v5, "ops"

    const-string v6, "op"

    :try_start_e
    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    .line 272
    invoke-virtual {v7, v6, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 273
    invoke-virtual {v7, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 275
    invoke-static/range {p0 .. p0}, Lcom/sillytavern/mobile/HelperScriptInstaller;->readQueue(Ljava/io/File;)Lorg/json/JSONObject;

    move-result-object v8

    .line 276
    invoke-virtual {v8, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v9

    .line 277
    if-nez v9, :cond_2b

    new-instance v9, Lorg/json/JSONArray;

    invoke-direct {v9}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v8, v5, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 278
    :cond_2b
    new-instance v10, Lorg/json/JSONArray;

    invoke-direct {v10}, Lorg/json/JSONArray;-><init>()V

    .line 279
    const/4 v11, 0x0

    :goto_31
    invoke-virtual {v9}, Lorg/json/JSONArray;->length()I

    move-result v12

    if-ge v11, v12, :cond_7e

    .line 280
    invoke-virtual {v9, v11}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v12

    .line 281
    instance-of v13, v12, Lorg/json/JSONObject;

    if-eqz v13, :cond_78

    .line 282
    move-object v13, v12

    check-cast v13, Lorg/json/JSONObject;

    .line 283
    const-string v14, "install"

    invoke-virtual {v13, v6, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_63

    invoke-virtual {v13, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v14

    instance-of v14, v14, Lorg/json/JSONObject;

    if-eqz v14, :cond_63

    .line 284
    invoke-virtual {v13, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lorg/json/JSONObject;

    invoke-static {v14, v0}, Lcom/sillytavern/mobile/HelperScriptInstaller;->matches(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_63

    goto :goto_7b

    .line 285
    :cond_63
    invoke-virtual {v13, v6, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v3, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_78

    invoke-virtual {v13, v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v0, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_78

    goto :goto_7b

    .line 287
    :cond_78
    invoke-virtual {v10, v12}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 279
    :goto_7b
    add-int/lit8 v11, v11, 0x1

    goto :goto_31

    .line 289
    :cond_7e
    invoke-virtual {v10, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 290
    invoke-virtual {v8, v5, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 291
    move-object/from16 v0, p0

    invoke-static {v0, v8}, Lcom/sillytavern/mobile/HelperScriptInstaller;->writeQueue(Ljava/io/File;Lorg/json/JSONObject;)V

    .line 292
    const-string v0, "\u5df2\u6392\u5165\u5220\u9664\u961f\u5217\uff0c\u8fdb\u5165\u9152\u9986\u540e\u81ea\u52a8\u79fb\u9664"

    invoke-static {v0}, Lcom/sillytavern/mobile/HelperScriptInstaller;->okMsg(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_8f
    .catchall {:try_start_e .. :try_end_8f} :catchall_90

    return-object v0

    .line 293
    :catchall_90
    move-exception v0

    .line 294
    const-string v0, "\u5220\u9664\u5931\u8d25"

    invoke-static {v0}, Lcom/sillytavern/mobile/HelperScriptInstaller;->err(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static writeAll(Ljava/io/File;Ljava/lang/String;)V
    .registers 5

    .line 96
    nop

    .line 98
    const/4 v0, 0x0

    :try_start_2
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    .line 99
    if-eqz v1, :cond_11

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_11

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 100
    :cond_11
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_16
    .catchall {:try_start_2 .. :try_end_16} :catchall_2c

    .line 101
    :try_start_16
    const-string p0, "UTF-8"

    invoke-virtual {p1, p0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/io/FileOutputStream;->write([B)V

    .line 102
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->flush()V
    :try_end_22
    .catchall {:try_start_16 .. :try_end_22} :catchall_29

    .line 105
    nop

    .line 106
    :try_start_23
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    goto :goto_32

    :catchall_27
    move-exception p0

    goto :goto_32

    .line 103
    :catchall_29
    move-exception p0

    move-object v0, v1

    goto :goto_2d

    :catchall_2c
    move-exception p0

    .line 105
    :goto_2d
    if-eqz v0, :cond_32

    .line 106
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_32
    .catchall {:try_start_23 .. :try_end_32} :catchall_27

    .line 109
    :cond_32
    :goto_32
    return-void
.end method

.method private static writeQueue(Ljava/io/File;Lorg/json/JSONObject;)V
    .registers 2

    .line 133
    :try_start_0
    invoke-static {p0}, Lcom/sillytavern/mobile/HelperScriptInstaller;->queueFile(Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/sillytavern/mobile/HelperScriptInstaller;->writeAll(Ljava/io/File;Ljava/lang/String;)V
    :try_end_b
    .catchall {:try_start_0 .. :try_end_b} :catchall_c

    goto :goto_d

    .line 134
    :catchall_c
    move-exception p0

    :goto_d
    nop

    .line 135
    return-void
.end method
