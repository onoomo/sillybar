.class public final Lcom/sillytavern/mobile/ExtInstaller;
.super Ljava/lang/Object;
.source "ExtInstaller.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

# 读取上次成功的下载源前缀
.method private static readPref(Ljava/io/File;)Ljava/lang/String;
    .locals 4

    :try_start_0
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V

    if-nez v1, :cond_have

    const-string v3, ""

    return-object v3

    :cond_have
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    return-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    move-exception v0

    const-string v3, ""

    return-object v3
.end method

# 记住成功的下载源前缀
.method private static writePref(Ljava/io/File;Ljava/lang/String;)V
    .locals 3

    :try_start_0
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const-string v1, "UTF-8"

    invoke-virtual {p1, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/FileOutputStream;->write([B)V

    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    return-void
.end method

# 参数: bridge, 原始URL, 目标目录名, 数据根目录(用于记住下载源)
.method public static install(Lcom/sillytavern/mobile/BackupBridge;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/lang/String;
    .locals 12

    # 非 GitHub 地址(如 gitee)不套镜像, 直接下载
    const-string v2, "github.com"

    invoke-virtual {p1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :goto_is_github

    invoke-virtual {p0, p1, p2}, Lcom/sillytavern/mobile/BackupBridge;->installExtension(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    return-object v2

    :goto_is_github
    # v0 = 候选前缀数组, 共 6 个: [0]=上次成功的源, [1..4]=公共镜像, [5]=直连
    const/4 v0, 0x6

    new-array v0, v0, [Ljava/lang/String;

    # v10 = 偏好文件 (可能为 null)
    const/4 v10, 0x0

    if-nez p3, :goto_nopref

    new-instance v10, Ljava/io/File;

    const-string v2, "gh_source.txt"

    invoke-direct {v10, p3, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v10}, Lcom/sillytavern/mobile/ExtInstaller;->readPref(Ljava/io/File;)Ljava/lang/String;

    move-result-object v2

    goto :goto_putpref

    :goto_nopref
    const-string v2, ""

    :goto_putpref
    const/4 v1, 0x0

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "https://ghfast.top/"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "https://gh-proxy.org/"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "https://ghproxy.net/"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "https://gh-proxy.com/"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, ""

    aput-object v2, v0, v1

    const-string v7, "{\"ok\":false,\"msg\":\"\u6240\u6709\u4e0b\u8f7d\u6e90\u5747\u5931\u8d25\"}"

    array-length v5, v0

    const/4 v1, 0x0

    :goto_loop
    if-ge v1, v5, :goto_done

    aget-object v2, v0, v1

    # v11 保留原始前缀, 成功后写回
    move-object v11, v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :goto_prefix

    # 空前缀: 索引0说明没有记录, 跳过; 其他位置表示直连
    if-eqz v1, :goto_next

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

    # 成功: 记住本次生效的前缀, 下次优先用
    if-eqz v10, :goto_ret_ok

    invoke-static {v10, v11}, Lcom/sillytavern/mobile/ExtInstaller;->writePref(Ljava/io/File;Ljava/lang/String;)V

    :goto_ret_ok
    return-object v7

    :catchall_0
    move-exception v6

    :goto_next
    add-int/lit8 v1, v1, 0x1

    goto :goto_loop

    :goto_done
    return-object v7
.end method
