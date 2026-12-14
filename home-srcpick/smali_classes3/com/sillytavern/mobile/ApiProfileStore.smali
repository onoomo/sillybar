.class public final Lcom/sillytavern/mobile/ApiProfileStore;
.super Ljava/lang/Object;
.source "ApiProfileStore.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static asObj(Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 2

    .line 61
    if-eqz p0, :cond_1a

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_d

    goto :goto_1a

    .line 62
    :cond_d
    :try_start_d
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_12
    .catchall {:try_start_d .. :try_end_12} :catchall_13

    return-object v0

    .line 63
    :catchall_13
    move-exception p0

    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    return-object p0

    .line 61
    :cond_1a
    :goto_1a
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    return-object p0
.end method

.method public static delete(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 18

    .line 277
    move-object/from16 v0, p1

    const-string v1, "oai_settings"

    const-string v2, "selectedProfile"

    :try_start_6
    invoke-static/range {p0 .. p0}, Lcom/sillytavern/mobile/ApiProfileStore;->settingsFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    .line 278
    invoke-static/range {p0 .. p0}, Lcom/sillytavern/mobile/ApiProfileStore;->secretsFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v4

    .line 279
    invoke-static {v3}, Lcom/sillytavern/mobile/ApiProfileStore;->readOrEmpty(Ljava/io/File;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/sillytavern/mobile/ApiProfileStore;->asObj(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    .line 280
    invoke-static {v4}, Lcom/sillytavern/mobile/ApiProfileStore;->readOrEmpty(Ljava/io/File;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/sillytavern/mobile/ApiProfileStore;->asObj(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    .line 281
    const-string v7, "extension_settings"

    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    .line 282
    if-nez v7, :cond_28

    const/4 v7, 0x0

    goto :goto_2e

    :cond_28
    const-string v9, "connectionManager"

    invoke-virtual {v7, v9}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    .line 283
    :goto_2e
    if-nez v7, :cond_32

    const/4 v9, 0x0

    goto :goto_38

    :cond_32
    const-string v9, "profiles"

    invoke-virtual {v7, v9}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v9

    .line 284
    :goto_38
    if-nez v9, :cond_41

    const-string v0, "\u672a\u627e\u5230\u8fde\u63a5\u914d\u7f6e\u5217\u8868"

    invoke-static {v0}, Lcom/sillytavern/mobile/ApiProfileStore;->errJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 285
    :cond_41
    nop

    .line 286
    nop

    .line 287
    const/4 v10, 0x0

    const/4 v11, 0x0

    :goto_45
    invoke-virtual {v9}, Lorg/json/JSONArray;->length()I

    move-result v12
    :try_end_49
    .catchall {:try_start_6 .. :try_end_49} :catchall_118

    const-string v13, "id"

    const-string v14, ""

    if-ge v11, v12, :cond_6a

    .line 288
    :try_start_4f
    invoke-virtual {v9, v11}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v12

    .line 289
    if-eqz v12, :cond_67

    invoke-virtual {v12, v13, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v0, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_67

    .line 290
    nop

    .line 291
    const-string v15, "secret-id"

    invoke-virtual {v12, v15, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 292
    goto :goto_6c

    .line 287
    :cond_67
    add-int/lit8 v11, v11, 0x1

    goto :goto_45

    :cond_6a
    const/4 v11, -0x1

    move-object v12, v14

    .line 295
    :goto_6c
    if-gez v11, :cond_75

    const-string v0, "\u672a\u627e\u5230\u8be5\u914d\u7f6e"

    invoke-static {v0}, Lcom/sillytavern/mobile/ApiProfileStore;->errJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 296
    :cond_75
    invoke-virtual {v7, v2, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v0, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 297
    invoke-virtual {v9, v11}, Lorg/json/JSONArray;->remove(I)Ljava/lang/Object;

    .line 298
    const-string v11, "api_key_custom"

    invoke-virtual {v6, v11}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v11

    .line 299
    if-eqz v11, :cond_ad

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v15

    if-lez v15, :cond_ad

    .line 300
    invoke-virtual {v11}, Lorg/json/JSONArray;->length()I

    move-result v15

    add-int/lit8 v15, v15, -0x1

    :goto_94
    if-ltz v15, :cond_ad

    .line 301
    invoke-virtual {v11, v15}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    .line 302
    if-eqz v8, :cond_aa

    invoke-virtual {v8, v13, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v12, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_aa

    invoke-virtual {v11, v15}, Lorg/json/JSONArray;->remove(I)Ljava/lang/Object;

    goto :goto_ad

    .line 300
    :cond_aa
    add-int/lit8 v15, v15, -0x1

    goto :goto_94

    .line 305
    :cond_ad
    :goto_ad
    if-eqz v0, :cond_102

    .line 306
    nop

    .line 307
    nop

    .line 308
    invoke-virtual {v9}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-lez v0, :cond_c4

    invoke-virtual {v9, v10}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    if-eqz v8, :cond_c2

    invoke-virtual {v8, v13, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_c6

    :cond_c2
    move-object v0, v14

    goto :goto_c6

    :cond_c4
    move-object v0, v14

    const/4 v8, 0x0

    .line 309
    :goto_c6
    invoke-virtual {v7, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 310
    if-eqz v8, :cond_102

    .line 311
    const-string v0, "api-url"

    invoke-virtual {v8, v0, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 312
    const-string v2, "model"

    invoke-virtual {v8, v2, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 313
    invoke-virtual {v5, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    .line 314
    if-nez v7, :cond_e5

    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v5, v1, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 315
    :cond_e5
    const-string v1, "chat_completion_source"

    const-string v8, "custom"

    invoke-virtual {v7, v1, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 316
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_f7

    const-string v1, "custom_url"

    invoke-virtual {v7, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 317
    :cond_f7
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_102

    const-string v0, "custom_model"

    invoke-virtual {v7, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 320
    :cond_102
    const/4 v0, 0x2

    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Lcom/sillytavern/mobile/ApiProfileStore;->writeAll(Ljava/io/File;Ljava/lang/String;)V

    .line 321
    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->toString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Lcom/sillytavern/mobile/ApiProfileStore;->writeAll(Ljava/io/File;Ljava/lang/String;)V

    .line 322
    const-string v0, "deleted"

    invoke-static {v0}, Lcom/sillytavern/mobile/ApiProfileStore;->okJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_117
    .catchall {:try_start_4f .. :try_end_117} :catchall_118

    return-object v0

    .line 323
    :catchall_118
    move-exception v0

    .line 324
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sillytavern/mobile/ApiProfileStore;->errJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static enc(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 20
    :try_start_0
    const-string v0, "UTF-8"

    invoke-static {p0, v0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_6
    .catchall {:try_start_0 .. :try_end_6} :catchall_7

    return-object p0

    .line 21
    :catchall_7
    move-exception v0

    return-object p0
.end method

.method private static errJson(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 334
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ok"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v1, "msg"

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sillytavern/mobile/ApiProfileStore;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_18
    .catchall {:try_start_0 .. :try_end_18} :catchall_19

    return-object p0

    .line 335
    :catchall_19
    move-exception p0

    const-string p0, "{\"ok\":false}"

    invoke-static {p0}, Lcom/sillytavern/mobile/ApiProfileStore;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static jq(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 25
    const-string v0, ""

    if-nez p0, :cond_5

    return-object v0

    .line 26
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
    .registers 21

    .line 105
    const-string v0, "model"

    const-string v1, "name"

    const-string v2, "selected"

    const-string v3, "items"

    const-string v4, "ok"

    const-string v5, ""

    :try_start_c
    invoke-static/range {p0 .. p0}, Lcom/sillytavern/mobile/ApiProfileStore;->settingsFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v7

    .line 106
    invoke-static/range {p0 .. p0}, Lcom/sillytavern/mobile/ApiProfileStore;->secretsFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v8

    .line 107
    invoke-static {v7}, Lcom/sillytavern/mobile/ApiProfileStore;->readOrEmpty(Ljava/io/File;)Ljava/lang/String;

    move-result-object v9

    .line 108
    invoke-static {v8}, Lcom/sillytavern/mobile/ApiProfileStore;->readOrEmpty(Ljava/io/File;)Ljava/lang/String;

    move-result-object v8

    .line 109
    invoke-static {v9}, Lcom/sillytavern/mobile/ApiProfileStore;->asObj(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v9

    .line 110
    const-string v10, "extension_settings"

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v9

    .line 111
    const/4 v10, 0x0

    if-nez v9, :cond_2b

    move-object v9, v10

    goto :goto_31

    :cond_2b
    const-string v11, "connectionManager"

    invoke-virtual {v9, v11}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v9

    .line 112
    :goto_31
    if-nez v9, :cond_34

    :goto_33
    goto :goto_3b

    :cond_34
    const-string v10, "profiles"

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v10

    goto :goto_33

    .line 113
    :goto_3b
    new-instance v11, Lorg/json/JSONObject;

    invoke-direct {v11}, Lorg/json/JSONObject;-><init>()V

    .line 114
    invoke-static {v8}, Lcom/sillytavern/mobile/ApiProfileStore;->asObj(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v8

    .line 115
    const-string v12, "api_key_custom"

    invoke-virtual {v8, v12}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v8
    :try_end_4a
    .catchall {:try_start_c .. :try_end_4a} :catchall_122

    .line 116
    const-string v12, "id"

    if-eqz v8, :cond_72

    .line 117
    const/4 v13, 0x0

    :goto_4f
    :try_start_4f
    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    move-result v14

    if-ge v13, v14, :cond_72

    .line 118
    invoke-virtual {v8, v13}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v14

    .line 119
    if-nez v14, :cond_5c

    goto :goto_6f

    .line 120
    :cond_5c
    invoke-virtual {v14, v12, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 121
    const-string v6, "value"

    invoke-virtual {v14, v6, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 122
    invoke-virtual {v15}, Ljava/lang/String;->length()I

    move-result v14

    if-lez v14, :cond_6f

    invoke-virtual {v11, v15, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 117
    :cond_6f
    :goto_6f
    add-int/lit8 v13, v13, 0x1

    goto :goto_4f

    .line 125
    :cond_72
    if-nez v9, :cond_76

    move-object v6, v5

    goto :goto_7c

    :cond_76
    const-string v6, "selectedProfile"

    invoke-virtual {v9, v6, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 126
    :goto_7c
    nop

    .line 127
    new-instance v8, Lorg/json/JSONArray;

    invoke-direct {v8}, Lorg/json/JSONArray;-><init>()V

    .line 128
    if-eqz v10, :cond_fe

    .line 129
    move-object v13, v5

    const/4 v9, 0x0

    :goto_86
    invoke-virtual {v10}, Lorg/json/JSONArray;->length()I

    move-result v14

    if-ge v9, v14, :cond_f9

    .line 130
    invoke-virtual {v10, v9}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v14

    .line 131
    if-nez v14, :cond_9d

    move-object/from16 v19, v1

    move-object/from16 v17, v7

    move-object/from16 p0, v10

    move-object/from16 v18, v11

    move-object/from16 v16, v13

    goto :goto_ec

    .line 132
    :cond_9d
    invoke-virtual {v14, v1, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 133
    move-object/from16 p0, v10

    const-string v10, "api-url"

    invoke-virtual {v14, v10, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 134
    move-object/from16 v16, v13

    invoke-virtual {v14, v0, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 135
    move-object/from16 v17, v7

    const-string v7, "secret-id"

    invoke-virtual {v14, v7, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 136
    invoke-virtual {v11, v7, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 137
    invoke-virtual {v14, v12, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 138
    move-object/from16 v18, v11

    new-instance v11, Lorg/json/JSONObject;

    invoke-direct {v11}, Lorg/json/JSONObject;-><init>()V

    .line 139
    invoke-virtual {v11, v12, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 140
    invoke-virtual {v11, v1, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 141
    move-object/from16 v19, v1

    const-string v1, "url"

    invoke-virtual {v11, v1, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 142
    invoke-virtual {v11, v0, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 143
    const-string v1, "key"

    invoke-virtual {v11, v1, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 144
    invoke-virtual {v8, v11}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 145
    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_ec

    invoke-virtual {v14, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_ec

    move-object v13, v15

    goto :goto_ee

    .line 129
    :cond_ec
    :goto_ec
    move-object/from16 v13, v16

    :goto_ee
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v10, p0

    move-object/from16 v7, v17

    move-object/from16 v11, v18

    move-object/from16 v1, v19

    goto :goto_86

    :cond_f9
    move-object/from16 v17, v7

    move-object/from16 v16, v13

    goto :goto_101

    .line 128
    :cond_fe
    move-object/from16 v17, v7

    move-object v13, v5

    .line 148
    :goto_101
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 149
    const/4 v1, 0x1

    invoke-virtual {v0, v4, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 150
    invoke-virtual {v0, v3, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 151
    invoke-virtual {v0, v2, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 152
    const-string v1, "where"

    invoke-virtual/range {v17 .. v17}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v1, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 153
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sillytavern/mobile/ApiProfileStore;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_121
    .catchall {:try_start_4f .. :try_end_121} :catchall_122

    return-object v0

    .line 154
    :catchall_122
    move-exception v0

    .line 156
    :try_start_123
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 157
    const/4 v6, 0x0

    invoke-virtual {v1, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 158
    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 159
    invoke-virtual {v1, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 160
    const-string v2, "msg"

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 161
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sillytavern/mobile/ApiProfileStore;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_14c
    .catchall {:try_start_123 .. :try_end_14c} :catchall_14d

    return-object v0

    .line 162
    :catchall_14d
    move-exception v0

    .line 163
    const-string v0, "{\"ok\":false}"

    invoke-static {v0}, Lcom/sillytavern/mobile/ApiProfileStore;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static okJson(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 329
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ok"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v1, "msg"

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sillytavern/mobile/ApiProfileStore;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_18
    .catchall {:try_start_0 .. :try_end_18} :catchall_19

    return-object p0

    .line 330
    :catchall_19
    move-exception p0

    const-string p0, "{\"ok\":true}"

    invoke-static {p0}, Lcom/sillytavern/mobile/ApiProfileStore;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static readOrEmpty(Ljava/io/File;)Ljava/lang/String;
    .registers 5

    .line 32
    const-string v0, ""

    :try_start_2
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_9

    return-object v0

    .line 33
    :cond_9
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const-string p0, "UTF-8"

    invoke-direct {v2, v3, p0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_1a
    .catchall {:try_start_2 .. :try_end_1a} :catchall_3c

    .line 35
    :try_start_1a
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 37
    :goto_1f
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_2f

    .line 38
    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0xa

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1f

    .line 40
    :cond_2f
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_33
    .catchall {:try_start_1a .. :try_end_33} :catchall_37

    .line 42
    :try_start_33
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    .line 40
    return-object p0

    .line 42
    :catchall_37
    move-exception p0

    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    .line 43
    throw p0
    :try_end_3c
    .catchall {:try_start_33 .. :try_end_3c} :catchall_3c

    .line 44
    :catchall_3c
    move-exception p0

    return-object v0
.end method

.method public static save(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 24

    .line 171
    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    const-string v3, "oai_settings"

    const-string v4, "custom"

    const-string v5, "connectionManager"

    const-string v6, "extension_settings"

    const-string v7, "id"

    const-string v8, "api_key_custom"

    const-string v9, "msg"

    const-string v10, "ok"

    :try_start_16
    invoke-static/range {p0 .. p0}, Lcom/sillytavern/mobile/ApiProfileStore;->settingsFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v11

    .line 172
    invoke-static/range {p0 .. p0}, Lcom/sillytavern/mobile/ApiProfileStore;->secretsFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v12

    .line 173
    invoke-static {v11}, Lcom/sillytavern/mobile/ApiProfileStore;->readOrEmpty(Ljava/io/File;)Ljava/lang/String;

    move-result-object v13

    .line 174
    invoke-static {v12}, Lcom/sillytavern/mobile/ApiProfileStore;->readOrEmpty(Ljava/io/File;)Ljava/lang/String;

    move-result-object v14

    .line 175
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v15

    invoke-virtual {v15}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v15

    .line 176
    invoke-static {v14}, Lcom/sillytavern/mobile/ApiProfileStore;->asObj(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v14

    .line 177
    invoke-virtual {v14, v8}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v16
    :try_end_36
    .catchall {:try_start_16 .. :try_end_36} :catchall_16e

    .line 178
    if-nez v16, :cond_43

    move-object/from16 v17, v9

    :try_start_3a
    new-instance v9, Lorg/json/JSONArray;

    invoke-direct {v9}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v14, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_47

    :cond_43
    move-object/from16 v17, v9

    move-object/from16 v9, v16

    .line 179
    :goto_47
    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8}, Lorg/json/JSONObject;-><init>()V

    .line 180
    invoke-virtual {v8, v7, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_4f
    .catchall {:try_start_3a .. :try_end_4f} :catchall_169

    .line 181
    move-object/from16 v16, v10

    :try_start_51
    const-string v10, "value"

    move-object/from16 v18, v11

    move-object/from16 v11, p4

    invoke-virtual {v8, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 182
    const-string v10, "label"

    invoke-virtual {v8, v10, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 183
    const-string v10, "active"

    const/4 v11, 0x1

    invoke-virtual {v8, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 184
    invoke-virtual {v9, v8}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 185
    const/4 v8, 0x2

    invoke-virtual {v14, v8}, Lorg/json/JSONObject;->toString(I)Ljava/lang/String;

    move-result-object v9

    invoke-static {v12, v9}, Lcom/sillytavern/mobile/ApiProfileStore;->writeAll(Ljava/io/File;Ljava/lang/String;)V

    .line 186
    invoke-static {v13}, Lcom/sillytavern/mobile/ApiProfileStore;->asObj(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v9

    .line 187
    invoke-virtual {v9, v6}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v10

    .line 188
    if-nez v10, :cond_82

    new-instance v10, Lorg/json/JSONObject;

    invoke-direct {v10}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v9, v6, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 189
    :cond_82
    invoke-virtual {v10, v5}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6
    :try_end_86
    .catchall {:try_start_51 .. :try_end_86} :catchall_165

    .line 190
    const-string v12, "selectedProfile"

    const-string v13, "profiles"

    if-nez v6, :cond_a1

    .line 191
    :try_start_8c
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    .line 192
    new-instance v14, Lorg/json/JSONArray;

    invoke-direct {v14}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v6, v13, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 193
    const-string v14, ""

    invoke-virtual {v6, v12, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 194
    invoke-virtual {v10, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 196
    :cond_a1
    invoke-virtual {v6, v13}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    .line 197
    if-nez v5, :cond_af

    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v6, v13, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 198
    :cond_af
    new-instance v10, Lorg/json/JSONObject;

    invoke-direct {v10}, Lorg/json/JSONObject;-><init>()V

    .line 199
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v13

    invoke-virtual {v13}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v13

    .line 200
    invoke-virtual {v10, v7, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 201
    const-string v7, "mode"

    const-string v14, "cc"

    invoke-virtual {v10, v7, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 202
    const-string v7, "api"

    invoke-virtual {v10, v7, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 203
    const-string v7, "api-url"

    invoke-virtual {v10, v7, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 204
    const-string v7, "model"

    invoke-virtual {v10, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 205
    const-string v7, "preset"

    const-string v14, "Default"

    invoke-virtual {v10, v7, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 206
    const-string v7, "proxy"

    const-string v14, "None"

    invoke-virtual {v10, v7, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 207
    const-string v7, "secret-id"

    invoke-virtual {v10, v7, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 208
    const-string v7, "exclude"

    new-instance v14, Lorg/json/JSONArray;

    invoke-direct {v14}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v10, v7, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 209
    const-string v7, "name"

    invoke-virtual {v10, v7, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 210
    invoke-virtual {v5, v10}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 211
    invoke-virtual {v6, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 212
    const-string v0, "main_api"

    const-string v5, "openai"

    invoke-virtual {v9, v0, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 213
    invoke-virtual {v9, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 214
    if-nez v0, :cond_112

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v9, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 215
    :cond_112
    const-string v3, "chat_completion_source"

    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 216
    const-string v3, "custom_url"

    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 217
    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_127

    const-string v1, "custom_model"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 218
    :cond_127
    invoke-virtual {v9, v8}, Lorg/json/JSONObject;->toString(I)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v1, v18

    invoke-static {v1, v0}, Lcom/sillytavern/mobile/ApiProfileStore;->writeAll(Ljava/io/File;Ljava/lang/String;)V
    :try_end_130
    .catchall {:try_start_8c .. :try_end_130} :catchall_165

    .line 220
    :try_start_130
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V
    :try_end_135
    .catchall {:try_start_130 .. :try_end_135} :catchall_157

    .line 221
    move-object/from16 v2, v16

    :try_start_137
    invoke-virtual {v0, v2, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 222
    const-string v3, "saved"
    :try_end_13c
    .catchall {:try_start_137 .. :try_end_13c} :catchall_155

    move-object/from16 v4, v17

    :try_start_13e
    invoke-virtual {v0, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 223
    const-string v3, "where"

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 224
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sillytavern/mobile/ApiProfileStore;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_152
    .catchall {:try_start_13e .. :try_end_152} :catchall_153

    return-object v0

    .line 225
    :catchall_153
    move-exception v0

    goto :goto_15c

    :catchall_155
    move-exception v0

    goto :goto_15a

    :catchall_157
    move-exception v0

    move-object/from16 v2, v16

    :goto_15a
    move-object/from16 v4, v17

    .line 226
    :goto_15c
    :try_start_15c
    const-string v0, "{\"ok\":true,\"msg\":\"saved\"}"

    invoke-static {v0}, Lcom/sillytavern/mobile/ApiProfileStore;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_162
    .catchall {:try_start_15c .. :try_end_162} :catchall_163

    return-object v0

    .line 228
    :catchall_163
    move-exception v0

    goto :goto_171

    :catchall_165
    move-exception v0

    move-object/from16 v2, v16

    goto :goto_16b

    :catchall_169
    move-exception v0

    move-object v2, v10

    :goto_16b
    move-object/from16 v4, v17

    goto :goto_171

    :catchall_16e
    move-exception v0

    move-object v4, v9

    move-object v2, v10

    .line 230
    :goto_171
    :try_start_171
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 231
    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 232
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 233
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sillytavern/mobile/ApiProfileStore;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_18d
    .catchall {:try_start_171 .. :try_end_18d} :catchall_18e

    return-object v0

    .line 234
    :catchall_18e
    move-exception v0

    .line 235
    const-string v0, "{\"ok\":false}"

    invoke-static {v0}, Lcom/sillytavern/mobile/ApiProfileStore;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static secretsFile(Ljava/lang/String;)Ljava/io/File;
    .registers 4

    .line 95
    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Lcom/sillytavern/mobile/ApiProfileStore;->userDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    const-string v2, "secrets.json"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 96
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_12

    return-object v0

    .line 97
    :cond_12
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 98
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_1e

    return-object v0

    .line 99
    :cond_1e
    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Lcom/sillytavern/mobile/ApiProfileStore;->userDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    invoke-direct {v0, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public static select(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 11

    .line 243
    const-string v0, "oai_settings"

    const-string v1, "extension_settings"

    :try_start_4
    invoke-static {p0}, Lcom/sillytavern/mobile/ApiProfileStore;->settingsFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    .line 244
    invoke-static {p0}, Lcom/sillytavern/mobile/ApiProfileStore;->readOrEmpty(Ljava/io/File;)Ljava/lang/String;

    move-result-object v2

    .line 245
    invoke-static {v2}, Lcom/sillytavern/mobile/ApiProfileStore;->asObj(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 246
    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    .line 247
    if-nez v3, :cond_1e

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v2, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 248
    :cond_1e
    const-string v1, "connectionManager"

    invoke-virtual {v3, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1
    :try_end_24
    .catchall {:try_start_4 .. :try_end_24} :catchall_b6

    .line 249
    const-string v3, "\u672a\u627e\u5230\u8fde\u63a5\u914d\u7f6e\u5217\u8868"

    if-nez v1, :cond_2d

    :try_start_28
    invoke-static {v3}, Lcom/sillytavern/mobile/ApiProfileStore;->errJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 250
    :cond_2d
    const-string v4, "profiles"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    .line 251
    if-nez v4, :cond_3a

    invoke-static {v3}, Lcom/sillytavern/mobile/ApiProfileStore;->errJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 252
    :cond_3a
    const/4 v3, 0x0

    .line 253
    const/4 v5, 0x0

    :goto_3c
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v6
    :try_end_40
    .catchall {:try_start_28 .. :try_end_40} :catchall_b6

    const-string v7, ""

    if-ge v5, v6, :cond_5b

    .line 254
    :try_start_44
    invoke-virtual {v4, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    .line 255
    if-eqz v6, :cond_58

    const-string v8, "id"

    invoke-virtual {v6, v8, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p1, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_58

    move-object v3, v6

    goto :goto_5b

    .line 253
    :cond_58
    add-int/lit8 v5, v5, 0x1

    goto :goto_3c

    .line 257
    :cond_5b
    :goto_5b
    if-nez v3, :cond_64

    const-string p0, "\u672a\u627e\u5230\u8be5\u914d\u7f6e"

    invoke-static {p0}, Lcom/sillytavern/mobile/ApiProfileStore;->errJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 258
    :cond_64
    const-string v4, "selectedProfile"

    invoke-virtual {v1, v4, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 259
    const-string p1, "api-url"

    invoke-virtual {v3, p1, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 260
    const-string v1, "model"

    invoke-virtual {v3, v1, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 261
    const-string v3, "main_api"

    const-string v4, "openai"

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 262
    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    .line 263
    if-nez v3, :cond_8a

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v2, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 264
    :cond_8a
    const-string v0, "chat_completion_source"

    const-string v4, "custom"

    invoke-virtual {v3, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 265
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_9c

    const-string v0, "custom_url"

    invoke-virtual {v3, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 266
    :cond_9c
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_a7

    const-string p1, "custom_model"

    invoke-virtual {v3, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 267
    :cond_a7
    const/4 p1, 0x2

    invoke-virtual {v2, p1}, Lorg/json/JSONObject;->toString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/sillytavern/mobile/ApiProfileStore;->writeAll(Ljava/io/File;Ljava/lang/String;)V

    .line 268
    const-string p0, "selected"

    invoke-static {p0}, Lcom/sillytavern/mobile/ApiProfileStore;->okJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_b5
    .catchall {:try_start_44 .. :try_end_b5} :catchall_b6

    return-object p0

    .line 269
    :catchall_b6
    move-exception p0

    .line 270
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sillytavern/mobile/ApiProfileStore;->errJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static settingsFile(Ljava/lang/String;)Ljava/io/File;
    .registers 4

    .line 88
    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Lcom/sillytavern/mobile/ApiProfileStore;->userDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    const-string v2, "settings.json"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 89
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_12

    return-object v0

    .line 90
    :cond_12
    new-instance v0, Ljava/io/File;

    const-string v1, "data/default-user/settings.json"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method private static userDir(Ljava/lang/String;)Ljava/io/File;
    .registers 12

    .line 68
    new-instance v0, Ljava/io/File;

    const-string v1, "data"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 69
    new-instance p0, Ljava/io/File;

    const-string v1, "default-user"

    invoke-direct {p0, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 70
    new-instance v1, Ljava/io/File;

    const-string v2, "settings.json"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_1c

    return-object p0

    .line 71
    :cond_1c
    const/4 v1, 0x0

    .line 72
    const-wide/16 v3, -0x1

    .line 73
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 74
    if-eqz v0, :cond_4d

    .line 75
    array-length v5, v0

    const/4 v6, 0x0

    :goto_27
    if-ge v6, v5, :cond_4d

    aget-object v7, v0, v6

    .line 76
    if-eqz v7, :cond_4a

    invoke-virtual {v7}, Ljava/io/File;->isDirectory()Z

    move-result v8

    if-nez v8, :cond_34

    goto :goto_4a

    .line 77
    :cond_34
    new-instance v8, Ljava/io/File;

    invoke-direct {v8, v7, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 78
    invoke-virtual {v8}, Ljava/io/File;->isFile()Z

    move-result v9

    if-nez v9, :cond_40

    goto :goto_4a

    .line 79
    :cond_40
    invoke-virtual {v8}, Ljava/io/File;->length()J

    move-result-wide v8

    .line 80
    cmp-long v10, v8, v3

    if-lez v10, :cond_4a

    move-object v1, v7

    move-wide v3, v8

    .line 75
    :cond_4a
    :goto_4a
    add-int/lit8 v6, v6, 0x1

    goto :goto_27

    .line 83
    :cond_4d
    if-eqz v1, :cond_50

    move-object p0, v1

    :cond_50
    return-object p0
.end method

.method private static writeAll(Ljava/io/File;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 49
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    .line 50
    if-eqz v0, :cond_f

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_f

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 51
    :cond_f
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 53
    :try_start_14
    const-string p0, "UTF-8"

    invoke-virtual {p1, p0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_1d
    .catchall {:try_start_14 .. :try_end_1d} :catchall_22

    .line 55
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    .line 56
    nop

    .line 57
    return-void

    .line 55
    :catchall_22
    move-exception p0

    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    .line 56
    throw p0
.end method
