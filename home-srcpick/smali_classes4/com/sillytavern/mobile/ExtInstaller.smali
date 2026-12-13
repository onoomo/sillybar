.class public final Lcom/sillytavern/mobile/ExtInstaller;
.super Ljava/lang/Object;
.source "ExtInstaller.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

# 依次尝试 直连 -> gh-proxy.com -> ghfast.top -> gh-proxy.org
# 任一源返回 ok:true 立即返回, 全部失败返回最后一次结果
.method public static install(Lcom/sillytavern/mobile/BackupBridge;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 11

    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "https://ghfast.top/"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "https://gh-proxy.org/"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "https://ghproxy.net/"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "https://gh-proxy.com/"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, ""

    aput-object v2, v0, v1

    const-string v7, "{\"ok\":false,\"msg\":\"\u6240\u6709\u4e0b\u8f7d\u6e90\u5747\u5931\u8d25\"}"

    array-length v5, v0

    const/4 v1, 0x0

    :goto_loop
    if-ge v1, v5, :goto_done

    aget-object v2, v0, v1

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :goto_prefix

    move-object v2, p1

    goto :goto_call

    :goto_prefix
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_call
    invoke-virtual {p0, v2, p2}, Lcom/sillytavern/mobile/BackupBridge;->installExtension(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move-object v7, v3

    :try_start_0
    const-string v6, "UTF-8"

    invoke-static {v3, v6}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8, v6}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v6, "ok"

    const/4 v9, 0x0

    invoke-virtual {v8, v6, v9}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v9
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v9, :goto_next

    return-object v7

    :catchall_0
    move-exception v10

    :goto_next
    add-int/lit8 v1, v1, 0x1

    goto :goto_loop

    :goto_done
    return-object v7
.end method
