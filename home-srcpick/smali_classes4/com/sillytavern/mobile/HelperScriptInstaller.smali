.class public final Lcom/sillytavern/mobile/HelperScriptInstaller;
.super Ljava/lang/Object;
.source "HelperScriptInstaller.java"


# direct methods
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
    .registers 10

    .line 167
    const-string v0, "script"

    :try_start_2
    invoke-static {p0, p1, v0}, Lcom/sillytavern/mobile/MirrorDownload;->fetchJsonOfType(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 168
    if-nez p1, :cond_f

    const-string p0, "\u4e0b\u8f7d\u5931\u8d25"

    invoke-static {p0}, Lcom/sillytavern/mobile/HelperScriptInstaller;->err(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 169
    :cond_f
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 170
    const-string p1, "type"

    const-string v2, ""

    invoke-virtual {v1, p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 171
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_29

    const-string p0, "\u4e0d\u662f\u6709\u6548\u7684\u9152\u9986\u52a9\u624b\u811a\u672c"

    invoke-static {p0}, Lcom/sillytavern/mobile/HelperScriptInstaller;->err(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 172
    :cond_29
    invoke-static {v1}, Lcom/sillytavern/mobile/HelperScriptInstaller;->scriptId(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p1

    .line 173
    if-nez p1, :cond_36

    const-string p0, "\u811a\u672c\u7f3a\u5c11 id/name"

    invoke-static {p0}, Lcom/sillytavern/mobile/HelperScriptInstaller;->err(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 175
    :cond_36
    invoke-static {p0}, Lcom/sillytavern/mobile/HelperScriptInstaller;->settingsFile(Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    .line 176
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

    .line 177
    invoke-static {v2}, Lcom/sillytavern/mobile/HelperScriptInstaller;->scriptsArray(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    move-result-object v3

    .line 178
    if-nez v3, :cond_59

    const-string p0, "\u5199\u5165\u811a\u672c\u6570\u7ec4\u5931\u8d25"

    invoke-static {p0}, Lcom/sillytavern/mobile/HelperScriptInstaller;->err(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 181
    :cond_59
    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4}, Lorg/json/JSONArray;-><init>()V

    .line 182
    const/4 v5, 0x0

    :goto_5f
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v5, v6, :cond_83

    .line 183
    invoke-virtual {v3, v5}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v6

    .line 184
    instance-of v7, v6, Lorg/json/JSONObject;

    if-eqz v7, :cond_7d

    .line 185
    move-object v7, v6

    check-cast v7, Lorg/json/JSONObject;

    invoke-static {v7}, Lcom/sillytavern/mobile/HelperScriptInstaller;->scriptId(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v7

    .line 186
    if-eqz v7, :cond_7d

    invoke-virtual {v7, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_7d

    goto :goto_80

    .line 188
    :cond_7d
    invoke-virtual {v4, v6}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 182
    :goto_80
    add-int/lit8 v5, v5, 0x1

    goto :goto_5f

    .line 190
    :cond_83
    const-string p1, "enabled"

    const/4 v3, 0x1

    invoke-virtual {v1, p1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 191
    invoke-virtual {v4, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 193
    const-string p1, "extension_settings"

    invoke-virtual {v2, p1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    .line 194
    const-string v1, "tavern_helper"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "scripts"

    invoke-virtual {p1, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 195
    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/sillytavern/mobile/HelperScriptInstaller;->writeAll(Ljava/io/File;Ljava/lang/String;)V

    .line 197
    const-string p0, "\u5b89\u88c5\u6210\u529f\uff0c\u91cd\u542f\u9152\u9986\u751f\u6548"

    invoke-static {p0}, Lcom/sillytavern/mobile/HelperScriptInstaller;->okMsg(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_ae
    .catchall {:try_start_2 .. :try_end_ae} :catchall_af

    return-object p0

    .line 198
    :catchall_af
    move-exception p0

    .line 199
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
    .registers 7

    .line 144
    const/4 v0, 0x0

    :try_start_1
    invoke-static {p0}, Lcom/sillytavern/mobile/HelperScriptInstaller;->settingsFile(Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    .line 145
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_10

    invoke-static {v0}, Lcom/sillytavern/mobile/HelperScriptInstaller;->ok(Z)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 146
    :cond_10
    new-instance v1, Lorg/json/JSONObject;

    invoke-static {p0}, Lcom/sillytavern/mobile/HelperScriptInstaller;->readAll(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 147
    invoke-static {v1}, Lcom/sillytavern/mobile/HelperScriptInstaller;->scriptsArray(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    move-result-object p0

    .line 148
    if-nez p0, :cond_24

    invoke-static {v0}, Lcom/sillytavern/mobile/HelperScriptInstaller;->ok(Z)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 149
    :cond_24
    const/4 v1, 0x0

    :goto_25
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_5c

    .line 150
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v2

    .line 151
    instance-of v3, v2, Lorg/json/JSONObject;

    if-nez v3, :cond_34

    goto :goto_59

    .line 152
    :cond_34
    move-object v3, v2

    check-cast v3, Lorg/json/JSONObject;

    invoke-static {v3}, Lcom/sillytavern/mobile/HelperScriptInstaller;->scriptId(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v3

    .line 153
    if-eqz v3, :cond_59

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_53

    check-cast v2, Lorg/json/JSONObject;

    const-string v3, "name"

    const-string v4, ""

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_59

    .line 154
    :cond_53
    const/4 p0, 0x1

    invoke-static {p0}, Lcom/sillytavern/mobile/HelperScriptInstaller;->ok(Z)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 149
    :cond_59
    :goto_59
    add-int/lit8 v1, v1, 0x1

    goto :goto_25

    .line 157
    :cond_5c
    invoke-static {v0}, Lcom/sillytavern/mobile/HelperScriptInstaller;->ok(Z)Ljava/lang/String;

    move-result-object p0
    :try_end_60
    .catchall {:try_start_1 .. :try_end_60} :catchall_61

    return-object p0

    .line 158
    :catchall_61
    move-exception p0

    .line 159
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

    .line 134
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 135
    :cond_4
    const-string v1, "id"

    const-string v2, ""

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 136
    if-eqz v1, :cond_15

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_15

    return-object v1

    .line 137
    :cond_15
    const-string v1, "name"

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 138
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
    .registers 6

    .line 107
    const-string v0, "scripts"

    const-string v1, "script"

    const-string v2, "tavern_helper"

    const-string v3, "extension_settings"

    :try_start_8
    invoke-virtual {p0, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    .line 108
    if-nez v4, :cond_16

    .line 109
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    .line 110
    invoke-virtual {p0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 112
    :cond_16
    invoke-virtual {v4, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 113
    if-nez p0, :cond_24

    .line 114
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    .line 115
    invoke-virtual {v4, v2, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 117
    :cond_24
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 118
    if-nez v2, :cond_32

    .line 119
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 120
    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 122
    :cond_32
    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 123
    if-nez p0, :cond_40

    .line 124
    new-instance p0, Lorg/json/JSONArray;

    invoke-direct {p0}, Lorg/json/JSONArray;-><init>()V

    .line 125
    invoke-virtual {v2, v0, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_40
    .catchall {:try_start_8 .. :try_end_40} :catchall_41

    .line 127
    :cond_40
    return-object p0

    .line 128
    :catchall_41
    move-exception p0

    .line 129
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
    .registers 10

    .line 206
    :try_start_0
    invoke-static {p0}, Lcom/sillytavern/mobile/HelperScriptInstaller;->settingsFile(Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    .line 207
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0
    :try_end_8
    .catchall {:try_start_0 .. :try_end_8} :catchall_85

    const-string v1, "\u5df2\u5220\u9664"

    if-nez v0, :cond_11

    :try_start_c
    invoke-static {v1}, Lcom/sillytavern/mobile/HelperScriptInstaller;->okMsg(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 208
    :cond_11
    new-instance v0, Lorg/json/JSONObject;

    invoke-static {p0}, Lcom/sillytavern/mobile/HelperScriptInstaller;->readAll(Ljava/io/File;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 209
    invoke-static {v0}, Lcom/sillytavern/mobile/HelperScriptInstaller;->scriptsArray(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    move-result-object v2

    .line 210
    if-nez v2, :cond_25

    invoke-static {v1}, Lcom/sillytavern/mobile/HelperScriptInstaller;->okMsg(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 211
    :cond_25
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 212
    const/4 v3, 0x0

    :goto_2b
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_60

    .line 213
    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v4

    .line 214
    instance-of v5, v4, Lorg/json/JSONObject;

    if-eqz v5, :cond_5a

    .line 215
    move-object v5, v4

    check-cast v5, Lorg/json/JSONObject;

    invoke-static {v5}, Lcom/sillytavern/mobile/HelperScriptInstaller;->scriptId(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v5

    .line 216
    if-eqz v5, :cond_5a

    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_59

    move-object v5, v4

    check-cast v5, Lorg/json/JSONObject;

    const-string v6, "name"

    const-string v7, ""

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5a

    :cond_59
    goto :goto_5d

    .line 218
    :cond_5a
    invoke-virtual {v1, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 212
    :goto_5d
    add-int/lit8 v3, v3, 0x1

    goto :goto_2b

    .line 220
    :cond_60
    const-string p1, "extension_settings"

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    .line 221
    const-string v2, "tavern_helper"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v2, "script"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v2, "scripts"

    invoke-virtual {p1, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 222
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/sillytavern/mobile/HelperScriptInstaller;->writeAll(Ljava/io/File;Ljava/lang/String;)V

    .line 223
    const-string p0, "\u5df2\u5220\u9664\uff0c\u91cd\u542f\u9152\u9986\u751f\u6548"

    invoke-static {p0}, Lcom/sillytavern/mobile/HelperScriptInstaller;->okMsg(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_84
    .catchall {:try_start_c .. :try_end_84} :catchall_85

    return-object p0

    .line 224
    :catchall_85
    move-exception p0

    .line 225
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
