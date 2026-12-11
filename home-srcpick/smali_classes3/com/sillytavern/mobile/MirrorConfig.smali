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
