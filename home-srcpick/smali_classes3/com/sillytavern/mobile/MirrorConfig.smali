.class public Lcom/sillytavern/mobile/MirrorConfig;
.super Ljava/lang/Object;
.source "MirrorConfig.java"


# static fields
.field private static pref:I


# direct methods
.method public static load(Ljava/io/File;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {}
    .end annotation

    const/4 v0, 0x0

    sput v0, Lcom/sillytavern/mobile/MirrorConfig;->pref:I

    :try_start_0
    new-instance v0, Ljava/io/File;

    const-string v1, "download_source.txt"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-virtual {v1}, Ljava/io/FileInputStream;->read()I

    move-result v2

    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    const/16 v3, 0x30

    if-lt v2, v3, :cond_0

    const/16 v3, 0x35

    if-gt v2, v3, :cond_0

    add-int/lit8 v2, v2, -0x30

    sput v2, Lcom/sillytavern/mobile/MirrorConfig;->pref:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    goto :goto_0

    :catchall_0
    move-exception v0

    :goto_0
    return-void
.end method


# [探测最快源] 对各镜像 base URL 发 HEAD 测连接延迟，按延迟升序重排；
# 全程 try/catch，任何异常/超时都保留原顺序，绝不影响下载可用性。
.method public static probeFastest([Ljava/lang/String;)[Ljava/lang/String;
    .locals 12
    array-length v0, p0

    const/4 v1, 0x2

    if-lt v0, v1, :cond_fail

    new-array v1, v0, [J

    const/4 v2, 0x0

    :goto_loop
    if-ge v2, v0, :cond_done

    aget-object v3, p0, v2

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    :try_start_1
    new-instance v7, Ljava/net/URL;

    invoke-direct {v7, v3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v7

    check-cast v7, Ljava/net/HttpURLConnection;

    const/16 v8, 0x320

    invoke-virtual {v7, v8}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v8, 0x320

    invoke-virtual {v7, v8}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const-string v8, "HEAD"

    invoke-virtual {v7, v8}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->getResponseCode()I

    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :catch_done

    :catch_1
    move-exception v7

    :catch_done
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v7

    sub-long v7, v7, v4

    aput-wide v7, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_loop

    :cond_done
    new-array v2, v0, [Ljava/lang/Integer;

    const/4 v3, 0x0

    :goto_idx
    if-ge v3, v0, :cond_sort

    new-instance v4, Ljava/lang/Integer;

    invoke-direct {v4, v3}, Ljava/lang/Integer;-><init>(I)V

    aput-object v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_idx

    :cond_sort
    new-instance v3, Lcom/sillytavern/mobile/MirrorConfig$1;

    invoke-direct {v3, v1}, Lcom/sillytavern/mobile/MirrorConfig$1;-><init>([J)V

    invoke-static {v2, v3}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    new-array v3, v0, [Ljava/lang/String;

    const/4 v4, 0x0

    :goto_out
    if-ge v4, v0, :cond_ret

    aget-object v5, v2, v4

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    aget-object v5, p0, v5

    aput-object v5, v3, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_out

    :cond_ret
    return-object v3

    :cond_fail
    return-object p0
.end method

.method public static mixOffset(I)I
    .locals 2

    sget v0, Lcom/sillytavern/mobile/MirrorConfig;->pref:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    rem-int/lit8 v0, p0, 0x4

    return v0
.end method

.method public static reorder([Ljava/lang/String;)[Ljava/lang/String;
    .locals 7

    const/4 v0, 0x4
    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0
    aget-object v1, p0, v1

    const/4 v2, 0x1
    aget-object v2, p0, v2

    const/4 v3, 0x2
    aget-object v3, p0, v3

    const-string v4, "https://gh-proxy.com/"
    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v5
    if-eqz v5, :cond_nostrip
    invoke-virtual {v4}, Ljava/lang/String;->length()I
    move-result v5
    invoke-virtual {v2, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v4
    goto :goto_stripped

    :cond_nostrip
    move-object v4, v2

    :goto_stripped
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V
    const-string v6, "https://gh-proxy.org/"
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v6

    sget v5, Lcom/sillytavern/mobile/MirrorConfig;->pref:I

    const/4 p0, 0x1
    if-eq v5, p0, :cond_mix

    const/4 p0, 0x3
    if-eq v5, p0, :cond_github

    const/4 p0, 0x4
    if-eq v5, p0, :cond_ghproxy

    const/4 p0, 0x5
    if-eq v5, p0, :cond_ghfast

    const/4 p0, 0x0
    aput-object v1, v0, p0
    const/4 p0, 0x1
    aput-object v2, v0, p0
    const/4 p0, 0x2
    aput-object v3, v0, p0
    const/4 p0, 0x3
    aput-object v4, v0, p0
    goto :goto_done

    :cond_github
    const/4 p0, 0x0
    aput-object v4, v0, p0
    const/4 p0, 0x1
    aput-object v2, v0, p0
    const/4 p0, 0x2
    aput-object v3, v0, p0
    const/4 p0, 0x3
    aput-object v1, v0, p0
    goto :goto_done

    :cond_ghproxy
    const/4 p0, 0x0
    aput-object v2, v0, p0
    const/4 p0, 0x1
    aput-object v4, v0, p0
    const/4 p0, 0x2
    aput-object v3, v0, p0
    const/4 p0, 0x3
    aput-object v1, v0, p0
    goto :goto_done

    :cond_ghfast
    const/4 p0, 0x0
    aput-object v3, v0, p0
    const/4 p0, 0x1
    aput-object v2, v0, p0
    const/4 p0, 0x2
    aput-object v4, v0, p0
    const/4 p0, 0x3
    aput-object v1, v0, p0
    goto :goto_done

    :cond_mix
    const/4 p0, 0x0
    aput-object v2, v0, p0
    const/4 p0, 0x1
    aput-object v3, v0, p0
    const/4 p0, 0x2
    aput-object v4, v0, p0
    const/4 p0, 0x3
    aput-object v6, v0, p0

    :goto_done
    return-object v0
.end method
