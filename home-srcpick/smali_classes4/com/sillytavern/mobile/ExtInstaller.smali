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
    # [统一镜像] v0 = MirrorDownload.candidates(runtimeBase, url)：完整 URL 数组
    #   （上次成功源 + 公共镜像 + 直连；镜像列表只在 MirrorDownload 维护）
    invoke-static {p3, p1}, Lcom/sillytavern/mobile/MirrorDownload;->candidates(Ljava/io/File;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const-string v7, "{\"ok\":false,\"msg\":\"\u6240\u6709\u4e0b\u8f7d\u6e90\u5747\u5931\u8d25\"}"

    array-length v5, v0

    const/4 v1, 0x0

    :goto_loop
    if-ge v1, v5, :goto_done

    aget-object v2, v0, v1

    # v2 已是完整 URL（前缀已由 MirrorDownload 拼好），直接下载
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

    # 成功: 用公共镜像器记住本次生效的镜像前缀, 下次所有安装器都优先用
    invoke-static {p3, v2, p1}, Lcom/sillytavern/mobile/MirrorDownload;->noteSuccess(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V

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
