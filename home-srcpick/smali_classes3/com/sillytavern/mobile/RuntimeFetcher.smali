.class public final Lcom/sillytavern/mobile/RuntimeFetcher;
.super Ljava/lang/Object;
.source "RuntimeFetcher.java"


# static fields
.field private static final CHUNKS_PER_PART:I = 0x8

.field private static final CONCURRENT_PARTS:I = 0x2

.field private static final CONNECT_TIMEOUT:I = 0xfa0

.field private static final DOWNLOAD_LOCK:Ljava/lang/Object;

.field private static final GH_ROOT:Ljava/lang/String; = "https://raw.githubusercontent.com/onoomo/sillybar/main/packs/"

.field private static final GITEE_ROOT:Ljava/lang/String; = "https://gitee.com/hotulpa/ST-jianjing/raw/master/packs/"

.field private static final MAX_ACTIVE_CONN:I = 0x10

.field private static final MAX_ATTEMPTS:I = 0x6

.field private static final NET_GATE:Ljava/util/concurrent/Semaphore;

.field private static final PART_COUNT:I = 0x31

.field private static final READ_TIMEOUT:I = 0xfa0

.field private static final doneBytes:Ljava/util/concurrent/atomic/AtomicLong;

.field private static expectMd5:Ljava/lang/String;

.field private static full:Z

.field private static mirrors:[Ljava/lang/String;

.field private static partPrefix:Ljava/lang/String;

.field private static partsDirName:Ljava/lang/String;

.field private static volatile progressFile:Ljava/io/File;

.field private static totalSize:J

.field private static variantLabel:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$smdownloadChunk(IILjava/io/File;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/sillytavern/mobile/RuntimeFetcher;->downloadChunk(IILjava/io/File;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 4

    .line 39
    new-instance v0, Ljava/util/concurrent/Semaphore;

    const/16 v1, 0x10

    invoke-direct {v0, v1}, Ljava/util/concurrent/Semaphore;-><init>(I)V

    sput-object v0, Lcom/sillytavern/mobile/RuntimeFetcher;->NET_GATE:Ljava/util/concurrent/Semaphore;

    .line 44
    const/4 v0, 0x0

    sput-boolean v0, Lcom/sillytavern/mobile/RuntimeFetcher;->full:Z

    .line 45
    const-string v0, "runtime-1.19.1-slim.part"

    sput-object v0, Lcom/sillytavern/mobile/RuntimeFetcher;->partPrefix:Ljava/lang/String;

    .line 46
    const-string v0, "355f709388acce1fbcadf5fe21af5c8e"

    sput-object v0, Lcom/sillytavern/mobile/RuntimeFetcher;->expectMd5:Ljava/lang/String;

    .line 47
    const-wide/32 v0, 0x29036e4

    sput-wide v0, Lcom/sillytavern/mobile/RuntimeFetcher;->totalSize:J

    .line 48
    const-string v0, "runtime_parts"

    sput-object v0, Lcom/sillytavern/mobile/RuntimeFetcher;->partsDirName:Ljava/lang/String;

    .line 49
    const-string v0, "\u7ea649MB"

    sput-object v0, Lcom/sillytavern/mobile/RuntimeFetcher;->variantLabel:Ljava/lang/String;

    .line 50
    const/4 v0, 0x0

    sput-object v0, Lcom/sillytavern/mobile/RuntimeFetcher;->mirrors:[Ljava/lang/String;

    .line 53
    new-instance v1, Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 v2, 0x0

    invoke-direct {v1, v2, v3}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    sput-object v1, Lcom/sillytavern/mobile/RuntimeFetcher;->doneBytes:Ljava/util/concurrent/atomic/AtomicLong;

    .line 54
    sput-object v0, Lcom/sillytavern/mobile/RuntimeFetcher;->progressFile:Ljava/io/File;

    .line 57
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/sillytavern/mobile/RuntimeFetcher;->DOWNLOAD_LOCK:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static applyVariant(Ljava/io/File;)V
    .locals 4

    .line 63
    invoke-virtual {p0}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p0

    .line 64
    const/4 v0, 0x0

    sput-boolean v0, Lcom/sillytavern/mobile/RuntimeFetcher;->full:Z

    invoke-static {p0}, Lcom/sillytavern/mobile/MirrorConfig;->load(Ljava/io/File;)V

    .line 66
    :try_start_0
    new-instance v0, Ljava/io/File;

    const-string v1, "runtime_variant.txt"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 67
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_0

    .line 68
    new-instance p0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const-string v0, "UTF-8"

    invoke-direct {v1, v2, v0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {p0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 70
    :try_start_1
    invoke-virtual {p0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {p0}, Ljava/io/BufferedReader;->close()V

    .line 71
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v0, "full"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    sput-boolean p0, Lcom/sillytavern/mobile/RuntimeFetcher;->full:Z

    goto :goto_0

    .line 70
    :catchall_0
    move-exception v0

    invoke-virtual {p0}, Ljava/io/BufferedReader;->close()V

    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 73
    :catchall_1
    move-exception p0

    :cond_0
    :goto_0
    nop

    .line 75
    sget-boolean p0, Lcom/sillytavern/mobile/RuntimeFetcher;->full:Z

    if-eqz p0, :cond_1

    .line 76
    const-string p0, "runtime-1.19.1-full.part"

    sput-object p0, Lcom/sillytavern/mobile/RuntimeFetcher;->partPrefix:Ljava/lang/String;

    .line 77
    const-string p0, "2cbe6cb4eaa9557bd0109d53ee5cd1f4"

    sput-object p0, Lcom/sillytavern/mobile/RuntimeFetcher;->expectMd5:Ljava/lang/String;

    .line 78
    const-wide/32 v0, 0x5105674

    sput-wide v0, Lcom/sillytavern/mobile/RuntimeFetcher;->totalSize:J

    .line 79
    const-string p0, "runtime_parts_full"

    sput-object p0, Lcom/sillytavern/mobile/RuntimeFetcher;->partsDirName:Ljava/lang/String;

    .line 80
    const-string p0, "\u7ea681MB"

    sput-object p0, Lcom/sillytavern/mobile/RuntimeFetcher;->variantLabel:Ljava/lang/String;

    goto :goto_1

    .line 82
    :cond_1
    const-string p0, "runtime-1.19.1-slim.part"

    sput-object p0, Lcom/sillytavern/mobile/RuntimeFetcher;->partPrefix:Ljava/lang/String;

    .line 83
    const-string p0, "355f709388acce1fbcadf5fe21af5c8e"

    sput-object p0, Lcom/sillytavern/mobile/RuntimeFetcher;->expectMd5:Ljava/lang/String;

    .line 84
    const-wide/32 v0, 0x29036e4

    sput-wide v0, Lcom/sillytavern/mobile/RuntimeFetcher;->totalSize:J

    .line 85
    const-string p0, "runtime_parts"

    sput-object p0, Lcom/sillytavern/mobile/RuntimeFetcher;->partsDirName:Ljava/lang/String;

    .line 86
    const-string p0, "\u7ea649MB"

    sput-object p0, Lcom/sillytavern/mobile/RuntimeFetcher;->variantLabel:Ljava/lang/String;

    .line 88
    :goto_1
    sget-boolean p0, Lcom/sillytavern/mobile/RuntimeFetcher;->full:Z

    if-eqz p0, :cond_2

    const-string p0, "runtime-1.19.1-full/"

    goto :goto_2

    :cond_2
    const-string p0, "runtime-1.19.1-slim/"

    .line 89
    :goto_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "https://gitee.com/hotulpa/ST-jianjing/raw/master/packs/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 90
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "https://raw.githubusercontent.com/onoomo/sillybar/main/packs/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 91
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "https://gh-proxy.com/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "https://ghfast.top/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {v0, v1, p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sillytavern/mobile/MirrorConfig;->reorder([Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    # [探测最快源] 按实测延迟重排(全程兜底,失败保持原顺序)
    invoke-static {p0}, Lcom/sillytavern/mobile/MirrorConfig;->probeFastest([Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/sillytavern/mobile/RuntimeFetcher;->mirrors:[Ljava/lang/String;

    .line 96
    return-void
.end method

.method private static assemblePart(ILjava/io/File;)V
    .locals 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 397
    move-object/from16 v0, p1

    sget-object v1, Lcom/sillytavern/mobile/RuntimeFetcher;->partPrefix:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "%03d"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static/range {p0 .. p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 398
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 399
    invoke-static/range {p0 .. p0}, Lcom/sillytavern/mobile/RuntimeFetcher;->expectedPartSize(I)J

    move-result-wide v3

    .line 400
    new-instance v5, Ljava/io/BufferedOutputStream;

    new-instance v6, Ljava/io/FileOutputStream;

    invoke-direct {v6, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const/high16 v7, 0x10000

    invoke-direct {v5, v6, v7}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V

    .line 402
    :try_start_0
    new-array v6, v7, [B
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 403
    const/4 v8, 0x0

    move v9, v8

    :goto_0
    const/16 v10, 0x8

    const-string v11, ")"

    const-string v12, "!="

    if-ge v9, v10, :cond_4

    .line 404
    :try_start_1
    new-instance v10, Ljava/io/File;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, ".c"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-direct {v10, v0, v13}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 405
    invoke-static {v3, v4, v9}, Lcom/sillytavern/mobile/RuntimeFetcher;->chunkNeed(JI)J

    move-result-wide v13

    .line 406
    invoke-virtual {v10}, Ljava/io/File;->isFile()Z

    move-result v15

    if-eqz v15, :cond_2

    invoke-virtual {v10}, Ljava/io/File;->length()J

    move-result-wide v15

    cmp-long v15, v15, v13

    if-eqz v15, :cond_0

    goto :goto_2

    .line 410
    :cond_0
    new-instance v11, Ljava/io/BufferedInputStream;

    new-instance v12, Ljava/io/FileInputStream;

    invoke-direct {v12, v10}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v11, v12, v7}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 411
    :goto_1
    :try_start_2
    invoke-virtual {v11, v6}, Ljava/io/InputStream;->read([B)I

    move-result v10

    if-lez v10, :cond_1

    invoke-virtual {v5, v6, v8, v10}, Ljava/io/OutputStream;->write([BII)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    .line 412
    :cond_1
    :try_start_3
    invoke-virtual {v11}, Ljava/io/InputStream;->close()V

    .line 403
    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    .line 412
    :catchall_0
    move-exception v0

    invoke-virtual {v11}, Ljava/io/InputStream;->close()V

    throw v0

    .line 407
    :cond_2
    :goto_2
    new-instance v0, Ljava/io/IOException;

    .line 408
    invoke-virtual {v10}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual {v10}, Ljava/io/File;->length()J

    move-result-wide v1

    goto :goto_3

    :cond_3
    const-wide/16 v1, -0x1

    :goto_3
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u5757 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u4e0d\u5b8c\u6574("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 414
    :cond_4
    invoke-virtual {v5}, Ljava/io/OutputStream;->close()V

    .line 415
    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v5

    cmp-long v5, v5, v3

    if-nez v5, :cond_5

    .line 418
    invoke-static {v0, v1}, Lcom/sillytavern/mobile/RuntimeFetcher;->cleanBlockFiles(Ljava/io/File;Ljava/lang/String;)V

    .line 419
    return-void

    .line 416
    :cond_5
    new-instance v0, Ljava/io/IOException;

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v1

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u5206\u7247\u62fc\u63a5\u5927\u5c0f\u5f02\u5e38("

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 414
    :catchall_1
    move-exception v0

    invoke-virtual {v5}, Ljava/io/OutputStream;->close()V

    throw v0
.end method

.method private static chunkNeed(JI)J
    .locals 9

    .line 380
    int-to-long v0, p2

    mul-long/2addr v0, p0

    const-wide/16 v2, 0x8

    div-long/2addr v0, v2

    .line 381
    const/4 v4, 0x7

    const-wide/16 v5, 0x1

    if-ne p2, v4, :cond_0

    goto :goto_0

    :cond_0
    add-int/lit8 p2, p2, 0x1

    int-to-long v7, p2

    mul-long/2addr p0, v7

    div-long/2addr p0, v2

    :goto_0
    sub-long/2addr p0, v5

    .line 382
    sub-long/2addr p0, v0

    add-long/2addr p0, v5

    return-wide p0
.end method

.method private static cleanBlockFiles(Ljava/io/File;Ljava/lang/String;)V
    .locals 4

    .line 387
    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0x8

    if-ge v0, v1, :cond_2

    .line 388
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".c"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 389
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 390
    :cond_0
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".pos"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 391
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 387
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 393
    :cond_2
    return-void
.end method

.method private static cleanParts(Ljava/io/File;)V
    .locals 4

    .line 516
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    .line 517
    if-eqz p0, :cond_1

    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p0, v1

    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 518
    :cond_1
    return-void
.end method

.method private static copyFile(Ljava/io/File;Ljava/io/File;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 541
    new-instance v0, Ljava/io/BufferedInputStream;

    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    .line 542
    new-instance p0, Ljava/io/BufferedOutputStream;

    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {p0, v1}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 544
    const/high16 p1, 0x10000

    :try_start_0
    new-array p1, p1, [B

    .line 546
    :goto_0
    invoke-virtual {v0, p1}, Ljava/io/InputStream;->read([B)I

    move-result v1

    if-lez v1, :cond_0

    const/4 v2, 0x0

    invoke-virtual {p0, p1, v2, v1}, Ljava/io/OutputStream;->write([BII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 547
    :cond_0
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V

    .line 548
    return-void

    .line 547
    :catchall_0
    move-exception p1

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V

    throw p1
.end method

.method private static doEnsureRuntime(Ljava/io/File;)V
    .locals 24
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 122
    move-object/from16 v1, p0

    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    .line 123
    if-eqz v2, :cond_1

    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 124
    :cond_0
    new-instance v0, Ljava/io/IOException;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u65e0\u6cd5\u521b\u5efa\u76ee\u5f55: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 127
    :cond_1
    :goto_0
    new-instance v3, Ljava/io/File;

    sget-boolean v0, Lcom/sillytavern/mobile/RuntimeFetcher;->full:Z

    if-eqz v0, :cond_2

    const-string v0, "runtime_full.zip"

    goto :goto_1

    :cond_2
    const-string v0, "runtime_slim.zip"

    :goto_1
    invoke-direct {v3, v2, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 128
    new-instance v0, Ljava/io/File;

    const-string v4, "download_status.json"

    invoke-direct {v0, v2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v0, Lcom/sillytavern/mobile/RuntimeFetcher;->progressFile:Ljava/io/File;

    .line 131
    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->isFile()Z

    move-result v0

    const/16 v4, 0x64

    const-string v5, "done"

    if-eqz v0, :cond_3

    invoke-static/range {p0 .. p0}, Lcom/sillytavern/mobile/RuntimeFetcher;->md5Matches(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 132
    const-string v0, "\u8fd0\u884c\u73af\u5883\u5df2\u5c31\u7eea"

    invoke-static {v5, v4, v0}, Lcom/sillytavern/mobile/RuntimeFetcher;->writeProgress(Ljava/lang/String;ILjava/lang/String;)V

    .line 133
    return-void

    .line 136
    :cond_3
    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-static {v3}, Lcom/sillytavern/mobile/RuntimeFetcher;->md5Matches(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 137
    sget-boolean v0, Lcom/sillytavern/mobile/RuntimeFetcher;->full:Z

    if-eqz v0, :cond_4

    const-string v0, "\u5b8c\u6574"

    goto :goto_2

    :cond_4
    const-string v0, "\u7cbe\u7b80"

    :goto_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u547d\u4e2d"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\u7248\u7f13\u5b58\uff0c\u76f4\u63a5\u590d\u7528"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sillytavern/mobile/RuntimeFetcher;->log(Ljava/lang/String;)V

    .line 138
    invoke-static {v3, v1}, Lcom/sillytavern/mobile/RuntimeFetcher;->copyFile(Ljava/io/File;Ljava/io/File;)V

    .line 139
    const-string v0, "\u8fd0\u884c\u73af\u5883\u5df2\u5c31\u7eea\uff08\u7f13\u5b58\u590d\u7528\uff09"

    invoke-static {v5, v4, v0}, Lcom/sillytavern/mobile/RuntimeFetcher;->writeProgress(Ljava/lang/String;ILjava/lang/String;)V

    .line 140
    return-void

    .line 142
    :cond_5
    sget-object v0, Lcom/sillytavern/mobile/RuntimeFetcher;->doneBytes:Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 v6, 0x0

    invoke-virtual {v0, v6, v7}, Ljava/util/concurrent/atomic/AtomicLong;->set(J)V

    .line 143
    sget-object v0, Lcom/sillytavern/mobile/RuntimeFetcher;->variantLabel:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u51c6\u5907\u4e0b\u8f7d\u8fd0\u884c\u73af\u5883"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v6, "downloading"

    const/4 v7, 0x0

    invoke-static {v6, v7, v0}, Lcom/sillytavern/mobile/RuntimeFetcher;->writeProgress(Ljava/lang/String;ILjava/lang/String;)V

    .line 145
    new-instance v6, Ljava/io/File;

    sget-object v0, Lcom/sillytavern/mobile/RuntimeFetcher;->partsDirName:Ljava/lang/String;

    invoke-direct {v6, v2, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 146
    invoke-virtual {v6}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_7

    invoke-virtual {v6}, Ljava/io/File;->mkdirs()Z

    move-result v0

    if-eqz v0, :cond_6

    goto :goto_3

    .line 147
    :cond_6
    new-instance v0, Ljava/io/IOException;

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u65e0\u6cd5\u521b\u5efa\u5206\u7247\u76ee\u5f55: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 150
    :cond_7
    :goto_3
    invoke-virtual {v6}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 151
    if-eqz v0, :cond_9

    array-length v8, v0

    move v9, v7

    :goto_4
    if-ge v9, v8, :cond_9

    aget-object v10, v0, v9

    .line 152
    invoke-virtual {v10}, Ljava/io/File;->isFile()Z

    move-result v11

    if-eqz v11, :cond_8

    invoke-virtual {v10}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v11

    const-string v12, ".pos"

    invoke-virtual {v11, v12}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_8

    invoke-virtual {v10}, Ljava/io/File;->delete()Z

    .line 151
    :cond_8
    add-int/lit8 v9, v9, 0x1

    goto :goto_4

    .line 157
    :cond_9
    nop

    .line 158
    move v0, v7

    move v8, v0

    :goto_5
    const-string v9, "!="

    const-string v10, "\u5206\u7247 "

    const/16 v11, 0x31

    if-ge v0, v11, :cond_c

    .line 159
    invoke-static {v6, v0}, Lcom/sillytavern/mobile/RuntimeFetcher;->partFile(Ljava/io/File;I)Ljava/io/File;

    move-result-object v11

    .line 160
    invoke-static {v0}, Lcom/sillytavern/mobile/RuntimeFetcher;->expectedPartSize(I)J

    move-result-wide v12

    .line 161
    invoke-virtual {v11}, Ljava/io/File;->isFile()Z

    move-result v14

    if-eqz v14, :cond_a

    invoke-virtual {v11}, Ljava/io/File;->length()J

    move-result-wide v14

    cmp-long v14, v14, v12

    if-nez v14, :cond_a

    .line 162
    add-int/lit8 v8, v8, 0x1

    .line 163
    sget-object v9, Lcom/sillytavern/mobile/RuntimeFetcher;->doneBytes:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v9, v12, v13}, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J

    goto :goto_6

    .line 164
    :cond_a
    invoke-virtual {v11}, Ljava/io/File;->isFile()Z

    move-result v14

    if-eqz v14, :cond_b

    .line 165
    invoke-virtual {v11}, Ljava/io/File;->length()J

    move-result-wide v14

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v10, " \u5927\u5c0f\u4e0d\u7b26("

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v9, ")\uff0c\u91cd\u65b0\u4e0b\u8f7d"

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/sillytavern/mobile/RuntimeFetcher;->log(Ljava/lang/String;)V

    .line 166
    invoke-virtual {v11}, Ljava/io/File;->delete()Z

    .line 158
    :cond_b
    :goto_6
    add-int/lit8 v0, v0, 0x1

    const/16 v4, 0x64

    goto :goto_5

    .line 169
    :cond_c
    sget-object v0, Lcom/sillytavern/mobile/RuntimeFetcher;->variantLabel:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "\u4e0b\u8f7d\u8fd0\u884c\u73af\u5883"

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sillytavern/mobile/RuntimeFetcher;->publishProgress(Ljava/lang/String;)V

    .line 170
    sget-boolean v0, Lcom/sillytavern/mobile/RuntimeFetcher;->full:Z

    const-string v4, "full"

    const-string v12, "slim"

    if-eqz v0, :cond_d

    move-object v0, v4

    goto :goto_7

    :cond_d
    move-object v0, v12

    :goto_7
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "\u5206\u7247\u6821\u9a8c\u5b8c\u6210: \u590d\u7528 "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v13, " \u7247, \u7248\u672c="

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sillytavern/mobile/RuntimeFetcher;->log(Ljava/lang/String;)V

    .line 172
    const/16 v0, 0x10

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v8

    .line 174
    move v0, v7

    .line 175
    :goto_8
    if-ge v0, v11, :cond_18

    .line 176
    :try_start_0
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    move v14, v0

    .line 177
    :goto_9
    if-ge v14, v11, :cond_10

    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v0

    const/4 v15, 0x1

    if-ge v0, v15, :cond_10

    .line 178
    invoke-static {v6, v14}, Lcom/sillytavern/mobile/RuntimeFetcher;->partFile(Ljava/io/File;I)Ljava/io/File;

    move-result-object v0

    .line 179
    invoke-static {v14}, Lcom/sillytavern/mobile/RuntimeFetcher;->expectedPartSize(I)J

    move-result-wide v16

    .line 180
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v15

    if-eqz v15, :cond_e

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v18

    cmp-long v0, v18, v16

    if-eqz v0, :cond_f

    :cond_e
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v13, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 181
    :cond_f
    add-int/lit8 v14, v14, 0x1

    .line 182
    goto :goto_9

    .line 183
    :cond_10
    invoke-interface {v13}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_11

    move-object/from16 v19, v4

    goto/16 :goto_12

    .line 184
    :cond_11
    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v0

    goto :goto_a

    .line 188
    :goto_a
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 189
    invoke-interface {v13}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_13

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    move-object/from16 v11, v17

    check-cast v11, Ljava/lang/Integer;

    .line 190
    const/4 v15, 0x0

    :goto_c
    move-object/from16 v19, v0

    const/16 v0, 0x8

    if-ge v15, v0, :cond_12

    .line 191
    nop

    .line 192
    new-instance v0, Lcom/sillytavern/mobile/RuntimeFetcher$1;

    invoke-direct {v0, v11, v15, v6}, Lcom/sillytavern/mobile/RuntimeFetcher$1;-><init>(Ljava/lang/Integer;ILjava/io/File;)V

    invoke-interface {v8, v0}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object v0

    invoke-interface {v7, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 190
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v0, v19

    goto :goto_c

    .line 199
    :cond_12
    move-object/from16 v0, v19

    const/16 v11, 0x31

    const/4 v15, 0x1

    goto :goto_b

    .line 200
    :cond_13
    const/4 v11, 0x0

    :goto_d
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-ge v11, v0, :cond_14

    .line 202
    :try_start_1
    invoke-interface {v7, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/concurrent/Future;

    invoke-static {v0}, Lcom/sillytavern/mobile/RuntimeFetcher;->awaitChunkFuture(Ljava/util/concurrent/Future;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 205
    move-object/from16 v19, v4

    goto :goto_e

    .line 203
    :catchall_0
    move-exception v0

    .line 204
    :try_start_2
    invoke-static {v0}, Lcom/sillytavern/mobile/RuntimeFetcher;->safeMsg(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v19, v4

    const-string v4, "\u5206\u5757\u4efb\u52a1\u5f02\u5e38(\u4ea4\u7531\u62fc\u63a5/\u5355\u6d41\u515c\u5e95): "

    invoke-virtual {v15, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sillytavern/mobile/RuntimeFetcher;->log(Ljava/lang/String;)V

    .line 200
    :goto_e
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v4, v19

    goto :goto_d

    .line 208
    :cond_14
    move-object/from16 v19, v4

    invoke-interface {v13}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_f
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_17

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Ljava/lang/Integer;

    .line 209
    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {v6, v0}, Lcom/sillytavern/mobile/RuntimeFetcher;->partFile(Ljava/io/File;I)Ljava/io/File;

    move-result-object v11

    .line 210
    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {v0}, Lcom/sillytavern/mobile/RuntimeFetcher;->expectedPartSize(I)J

    move-result-wide v20

    .line 211
    invoke-virtual {v11}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_15

    invoke-virtual {v11}, Ljava/io/File;->length()J

    move-result-wide v22
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    cmp-long v0, v22, v20

    if-nez v0, :cond_15

    goto :goto_f

    .line 213
    :cond_15
    :try_start_3
    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {v0, v6}, Lcom/sillytavern/mobile/RuntimeFetcher;->assemblePart(ILjava/io/File;)V

    .line 214
    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v0
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    const/4 v13, 0x1

    add-int/2addr v0, v13

    :try_start_4
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v15, "/49 \u62fc\u63a5\u5b8c\u6210"

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sillytavern/mobile/RuntimeFetcher;->log(Ljava/lang/String;)V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 220
    goto :goto_11

    .line 215
    :catch_0
    move-exception v0

    goto :goto_10

    :catch_1
    move-exception v0

    const/4 v13, 0x1

    .line 216
    :goto_10
    :try_start_5
    invoke-static {v0}, Lcom/sillytavern/mobile/RuntimeFetcher;->safeMsg(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v15

    const-string v13, " \u62fc\u63a5\u5931\u8d25("

    invoke-virtual {v15, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v13, ")\uff0c\u6539\u5355\u6d41\u91cd\u4e0b"

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sillytavern/mobile/RuntimeFetcher;->log(Ljava/lang/String;)V

    .line 217
    sget-object v0, Lcom/sillytavern/mobile/RuntimeFetcher;->partPrefix:Ljava/lang/String;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v13, "%03d"

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v13

    invoke-static {v0, v13}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Lcom/sillytavern/mobile/RuntimeFetcher;->cleanBlockFiles(Ljava/io/File;Ljava/lang/String;)V

    .line 218
    invoke-virtual {v11}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-virtual {v11}, Ljava/io/File;->delete()Z

    .line 219
    :cond_16
    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {v0, v6}, Lcom/sillytavern/mobile/RuntimeFetcher;->downloadPartWhole(ILjava/io/File;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 221
    :goto_11
    goto/16 :goto_f

    .line 222
    :cond_17
    nop

    .line 175
    :goto_12
    move v0, v14

    move-object/from16 v4, v19

    const/4 v7, 0x0

    const/16 v11, 0x31

    goto/16 :goto_8

    .line 224
    :catchall_1
    move-exception v0

    invoke-interface {v8}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 225
    throw v0

    .line 224
    :cond_18
    move-object/from16 v19, v4

    invoke-interface {v8}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 225
    nop

    .line 227
    const/4 v0, 0x0

    :goto_13
    const-string v4, ")"

    const/16 v7, 0x31

    if-ge v0, v7, :cond_1c

    .line 228
    invoke-static {v6, v0}, Lcom/sillytavern/mobile/RuntimeFetcher;->partFile(Ljava/io/File;I)Ljava/io/File;

    move-result-object v7

    .line 229
    invoke-static {v0}, Lcom/sillytavern/mobile/RuntimeFetcher;->expectedPartSize(I)J

    move-result-wide v13

    .line 230
    invoke-virtual {v7}, Ljava/io/File;->isFile()Z

    move-result v8

    if-eqz v8, :cond_1a

    invoke-virtual {v7}, Ljava/io/File;->length()J

    move-result-wide v20

    cmp-long v8, v20, v13

    if-eqz v8, :cond_19

    goto :goto_14

    .line 227
    :cond_19
    add-int/lit8 v0, v0, 0x1

    goto :goto_13

    .line 231
    :cond_1a
    :goto_14
    new-instance v1, Ljava/io/IOException;

    .line 232
    invoke-virtual {v7}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_1b

    invoke-virtual {v7}, Ljava/io/File;->length()J

    move-result-wide v2

    goto :goto_15

    :cond_1b
    const-wide/16 v2, -0x1

    :goto_15
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, " \u5927\u5c0f\u5f02\u5e38("

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 235
    :cond_1c
    const/16 v0, 0x5c

    const-string v7, "\u5408\u5e76\u4e0e\u6821\u9a8c\u4e2d\u2026"

    const-string v8, "merging"

    invoke-static {v8, v0, v7}, Lcom/sillytavern/mobile/RuntimeFetcher;->writeProgress(Ljava/lang/String;ILjava/lang/String;)V

    .line 237
    new-instance v0, Ljava/io/File;

    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ".download"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v0, v7}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 238
    new-instance v7, Ljava/io/BufferedOutputStream;

    new-instance v8, Ljava/io/FileOutputStream;

    invoke-direct {v8, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const/high16 v9, 0x10000

    invoke-direct {v7, v8, v9}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V

    .line 240
    :try_start_6
    new-array v8, v9, [B

    .line 241
    const/4 v10, 0x0

    :goto_16
    const/16 v11, 0x31

    if-ge v10, v11, :cond_1e

    .line 242
    new-instance v13, Ljava/io/BufferedInputStream;

    new-instance v14, Ljava/io/FileInputStream;

    invoke-static {v6, v10}, Lcom/sillytavern/mobile/RuntimeFetcher;->partFile(Ljava/io/File;I)Ljava/io/File;

    move-result-object v15

    invoke-direct {v14, v15}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v13, v14, v9}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    .line 245
    :goto_17
    :try_start_7
    invoke-virtual {v13, v8}, Ljava/io/InputStream;->read([B)I

    move-result v14

    if-lez v14, :cond_1d

    const/4 v15, 0x0

    invoke-virtual {v7, v8, v15, v14}, Ljava/io/OutputStream;->write([BII)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    goto :goto_17

    .line 246
    :cond_1d
    :try_start_8
    invoke-virtual {v13}, Ljava/io/InputStream;->close()V

    .line 241
    add-int/lit8 v10, v10, 0x1

    goto :goto_16

    .line 246
    :catchall_2
    move-exception v0

    invoke-virtual {v13}, Ljava/io/InputStream;->close()V

    throw v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_6

    .line 248
    :cond_1e
    invoke-virtual {v7}, Ljava/io/OutputStream;->close()V

    .line 250
    invoke-static {v0}, Lcom/sillytavern/mobile/RuntimeFetcher;->md5Of(Ljava/io/File;)Ljava/lang/String;

    move-result-object v7

    .line 251
    sget-object v8, Lcom/sillytavern/mobile/RuntimeFetcher;->expectMd5:Ljava/lang/String;

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_25

    .line 258
    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_1f

    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->delete()Z

    .line 259
    :cond_1f
    invoke-virtual {v0, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v4

    if-nez v4, :cond_20

    invoke-static {v0, v1}, Lcom/sillytavern/mobile/RuntimeFetcher;->copyFile(Ljava/io/File;Ljava/io/File;)V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 260
    :cond_20
    invoke-static {v6}, Lcom/sillytavern/mobile/RuntimeFetcher;->cleanParts(Ljava/io/File;)V

    .line 261
    sget-boolean v0, Lcom/sillytavern/mobile/RuntimeFetcher;->full:Z

    if-eqz v0, :cond_21

    move-object/from16 v0, v19

    goto :goto_18

    :cond_21
    move-object v0, v12

    :goto_18
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u8fd0\u884c\u73af\u5883\u4e0b\u8f7d\u5b8c\u6210\uff0cMD5 \u6821\u9a8c\u901a\u8fc7, \u7248\u672c="

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sillytavern/mobile/RuntimeFetcher;->log(Ljava/lang/String;)V

    .line 264
    :try_start_9
    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_22

    invoke-static {v3}, Lcom/sillytavern/mobile/RuntimeFetcher;->md5Matches(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_23

    :cond_22
    invoke-static {v1, v3}, Lcom/sillytavern/mobile/RuntimeFetcher;->copyFile(Ljava/io/File;Ljava/io/File;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    .line 265
    :cond_23
    goto :goto_19

    :catchall_3
    move-exception v0

    invoke-static {v0}, Lcom/sillytavern/mobile/RuntimeFetcher;->safeMsg(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u5199\u7f13\u5b58\u5931\u8d25(\u4e0d\u5f71\u54cd\u672c\u6b21): "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sillytavern/mobile/RuntimeFetcher;->log(Ljava/lang/String;)V

    .line 268
    :goto_19
    :try_start_a
    new-instance v1, Ljava/io/FileOutputStream;

    new-instance v0, Ljava/io/File;

    const-string v3, "runtime_variant_done.txt"

    invoke-direct {v0, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-direct {v1, v0, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    .line 269
    :try_start_b
    sget-boolean v0, Lcom/sillytavern/mobile/RuntimeFetcher;->full:Z

    if-eqz v0, :cond_24

    move-object/from16 v4, v19

    goto :goto_1a

    :cond_24
    move-object v4, v12

    :goto_1a
    const-string v0, "UTF-8"

    invoke-virtual {v4, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    :try_start_c
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    goto :goto_1b

    :catchall_4
    move-exception v0

    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    throw v0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_5

    .line 270
    :catchall_5
    move-exception v0

    :goto_1b
    nop

    .line 271
    const-string v0, "\u4e0b\u8f7d\u5b8c\u6210"

    const/16 v1, 0x64

    invoke-static {v5, v1, v0}, Lcom/sillytavern/mobile/RuntimeFetcher;->writeProgress(Ljava/lang/String;ILjava/lang/String;)V

    .line 272
    invoke-static {}, Lcom/sillytavern/mobile/SplashProgress;->done()V

    .line 273
    return-void

    .line 252
    :cond_25
    sget-object v1, Lcom/sillytavern/mobile/RuntimeFetcher;->expectMd5:Ljava/lang/String;

    .line 253
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v2

    sget-wide v8, Lcom/sillytavern/mobile/RuntimeFetcher;->totalSize:J

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "MD5\u4e0d\u7b26! \u5b9e\u9645="

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, " \u671f\u671b="

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, " \u5408\u5e76\u5927\u5c0f="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "(\u671f\u671b"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 252
    invoke-static {v1}, Lcom/sillytavern/mobile/RuntimeFetcher;->log(Ljava/lang/String;)V

    .line 254
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 255
    invoke-static {v6}, Lcom/sillytavern/mobile/RuntimeFetcher;->cleanParts(Ljava/io/File;)V

    .line 256
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u8fd0\u884c\u73af\u5883\u4e0b\u8f7d\u6821\u9a8c\u5931\u8d25(MD5\u4e0d\u7b26)\uff0c\u8bf7\u68c0\u67e5\u7f51\u7edc\u540e\u91cd\u8bd5"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 248
    :catchall_6
    move-exception v0

    invoke-virtual {v7}, Ljava/io/OutputStream;->close()V

    throw v0
.end method

.method private static downloadChunk(IILjava/io/File;)V
    .locals 29
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 291
    move/from16 v1, p0

    move/from16 v2, p1

    sget-object v0, Lcom/sillytavern/mobile/RuntimeFetcher;->partPrefix:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "%03d"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static/range {p0 .. p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v0, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 292
    invoke-static/range {p0 .. p0}, Lcom/sillytavern/mobile/RuntimeFetcher;->expectedPartSize(I)J

    move-result-wide v4

    .line 293
    int-to-long v6, v2

    mul-long/2addr v6, v4

    const-wide/16 v8, 0x8

    div-long/2addr v6, v8

    .line 295
    const/4 v0, 0x7

    const-wide/16 v10, 0x1

    if-ne v2, v0, :cond_0

    sub-long/2addr v4, v10

    goto :goto_0

    .line 296
    :cond_0
    add-int/lit8 v0, v2, 0x1

    int-to-long v12, v0

    mul-long/2addr v4, v12

    div-long/2addr v4, v8

    sub-long/2addr v4, v10

    .line 297
    :goto_0
    sub-long v8, v4, v6

    add-long/2addr v8, v10

    .line 299
    new-instance v12, Ljava/io/File;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v13, ".c"

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v13, p2

    invoke-direct {v12, v13, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 300
    invoke-virtual {v12}, Ljava/io/File;->isFile()Z

    move-result v0

    const-wide/16 v13, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {v12}, Ljava/io/File;->length()J

    move-result-wide v15

    goto :goto_1

    :cond_1
    move-wide v15, v13

    .line 301
    :goto_1
    cmp-long v0, v15, v13

    if-ltz v0, :cond_2

    cmp-long v0, v15, v8

    if-lez v0, :cond_3

    :cond_2
    invoke-virtual {v12}, Ljava/io/File;->delete()Z

    move-wide v15, v13

    .line 303
    :cond_3
    nop

    .line 304
    sget-object v0, Lcom/sillytavern/mobile/RuntimeFetcher;->mirrors:[Ljava/lang/String;

    array-length v10, v0

    .line 305
    invoke-static {v2}, Lcom/sillytavern/mobile/MirrorConfig;->mixOffset(I)I

    move-result v11

    nop

    nop

    .line 306
    const/4 v0, 0x0

    const/4 v14, 0x0

    :goto_2
    const-string v13, "/"

    move-object/from16 v19, v0

    const/4 v0, 0x6

    if-ge v14, v0, :cond_1b

    .line 307
    invoke-virtual {v12}, Ljava/io/File;->isFile()Z

    move-result v19

    if-eqz v19, :cond_4

    invoke-virtual {v12}, Ljava/io/File;->length()J

    move-result-wide v19

    goto :goto_3

    :cond_4
    const-wide/16 v19, 0x0

    .line 308
    :goto_3
    cmp-long v21, v19, v8

    if-lez v21, :cond_5

    invoke-virtual {v12}, Ljava/io/File;->delete()Z

    const-wide/16 v19, 0x0

    .line 309
    :cond_5
    cmp-long v21, v19, v8

    if-nez v21, :cond_6

    sget-object v0, Lcom/sillytavern/mobile/RuntimeFetcher;->doneBytes:Ljava/util/concurrent/atomic/AtomicLong;

    sub-long/2addr v8, v15

    invoke-virtual {v0, v8, v9}, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J

    return-void

    .line 310
    :cond_6
    add-long v1, v6, v19

    .line 311
    move-wide/from16 v21, v6

    sub-long v6, v8, v19

    .line 312
    sget-object v19, Lcom/sillytavern/mobile/RuntimeFetcher;->mirrors:[Ljava/lang/String;

    add-int v20, v11, v14

    rem-int v20, v20, v10

    aget-object v0, v19, v20

    .line 313
    move/from16 v20, v10

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 314
    nop

    .line 315
    nop

    .line 316
    nop

    .line 318
    :try_start_0
    sget-object v10, Lcom/sillytavern/mobile/RuntimeFetcher;->NET_GATE:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v10}, Ljava/util/concurrent/Semaphore;->acquire()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_c
    .catchall {:try_start_0 .. :try_end_0} :catchall_d

    .line 319
    nop

    .line 320
    :try_start_1
    new-instance v10, Ljava/net/URL;

    invoke-direct {v10, v0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Ljava/net/HttpURLConnection;
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_b
    .catchall {:try_start_1 .. :try_end_1} :catchall_c

    .line 321
    const/16 v0, 0xfa0

    :try_start_2
    invoke-virtual {v10, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 322
    const/16 v0, 0xfa0

    invoke-virtual {v10, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_a
    .catchall {:try_start_2 .. :try_end_2} :catchall_b

    .line 323
    move-object/from16 v23, v3

    const/4 v3, 0x1

    :try_start_3
    invoke-virtual {v10, v3}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 324
    const-string v0, "Range"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_9
    .catchall {:try_start_3 .. :try_end_3} :catchall_a

    move/from16 v24, v11

    :try_start_4
    const-string v11, "bytes="

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v11, "-"

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v10, v0, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 325
    const-string v0, "User-Agent"

    const-string v3, "Mozilla/5.0 (Linux; Android) SillyTavernMobile"

    invoke-virtual {v10, v0, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 326
    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_8
    .catchall {:try_start_4 .. :try_end_4} :catchall_9

    .line 327
    const/16 v3, 0xce

    if-eq v0, v3, :cond_8

    const/16 v11, 0xc8

    if-ne v0, v11, :cond_7

    goto :goto_6

    :cond_7
    :try_start_5
    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "HTTP "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 361
    :catchall_0
    move-exception v0

    move-wide/from16 v25, v4

    :goto_4
    const/4 v1, 0x0

    const/4 v2, 0x0

    const-wide/16 v17, 0x0

    goto/16 :goto_16

    .line 359
    :catch_0
    move-exception v0

    move-object v3, v0

    move-wide/from16 v25, v4

    :goto_5
    const/4 v1, 0x0

    const/4 v2, 0x0

    const-wide/16 v17, 0x0

    goto/16 :goto_17

    .line 328
    :cond_8
    :goto_6
    :try_start_6
    new-instance v11, Ljava/io/BufferedInputStream;

    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v3
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_8
    .catchall {:try_start_6 .. :try_end_6} :catchall_9

    move-wide/from16 v25, v4

    const/high16 v4, 0x10000

    :try_start_7
    invoke-direct {v11, v3, v4}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_8

    .line 329
    nop

    .line 330
    const/16 v3, 0xce

    if-ne v0, v3, :cond_b

    .line 331
    :try_start_8
    const-string v0, "Content-Range"

    invoke-virtual {v10, v0}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 332
    if-eqz v3, :cond_a

    const-string v0, "bytes "

    invoke-virtual {v3, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 333
    const/16 v0, 0x2d

    invoke-virtual {v3, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_1
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    .line 334
    nop

    .line 335
    const/4 v5, 0x6

    :try_start_9
    invoke-virtual {v3, v5, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v27
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    goto :goto_7

    :catchall_1
    move-exception v0

    const-wide/16 v27, -0x1

    .line 336
    :goto_7
    const-wide/16 v17, 0x0

    cmp-long v0, v27, v17

    if-ltz v0, :cond_a

    cmp-long v0, v27, v1

    if-nez v0, :cond_9

    goto :goto_8

    :cond_9
    :try_start_a
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u65ad\u70b9\u6821\u9a8c\u5931\u8d25: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_1
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    .line 338
    :cond_a
    :goto_8
    const-wide/16 v1, 0x0

    goto :goto_9

    .line 361
    :catchall_2
    move-exception v0

    goto :goto_4

    .line 359
    :catch_1
    move-exception v0

    move-object v3, v0

    goto :goto_5

    .line 339
    :cond_b
    nop

    .line 341
    :goto_9
    const-wide/16 v17, 0x0

    cmp-long v0, v1, v17

    if-lez v0, :cond_e

    .line 342
    :try_start_b
    invoke-virtual {v11, v1, v2}, Ljava/io/InputStream;->skip(J)J

    move-result-wide v27

    .line 343
    cmp-long v0, v27, v17

    if-gtz v0, :cond_d

    invoke-virtual {v11}, Ljava/io/InputStream;->read()I

    move-result v0
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_2
    .catchall {:try_start_b .. :try_end_b} :catchall_3

    if-gez v0, :cond_c

    goto :goto_c

    :cond_c
    const-wide/16 v27, 0x1

    .line 344
    :cond_d
    sub-long v1, v1, v27

    .line 345
    goto :goto_9

    .line 361
    :catchall_3
    move-exception v0

    const/4 v1, 0x0

    :goto_a
    const/4 v2, 0x0

    goto/16 :goto_16

    .line 359
    :catch_2
    move-exception v0

    move-object v3, v0

    const/4 v1, 0x0

    :goto_b
    const/4 v2, 0x0

    goto/16 :goto_17

    .line 346
    :cond_e
    :goto_c
    :try_start_c
    new-instance v1, Ljava/io/BufferedOutputStream;

    new-instance v0, Ljava/io/FileOutputStream;

    const/4 v2, 0x1

    invoke-direct {v0, v12, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    invoke-direct {v1, v0, v4}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_c} :catch_6
    .catchall {:try_start_c .. :try_end_c} :catchall_7

    .line 347
    :try_start_d
    new-array v0, v4, [B

    .line 349
    move-wide/from16 v3, v17

    .line 350
    :goto_d
    cmp-long v5, v3, v6

    if-gez v5, :cond_f

    invoke-virtual {v11, v0}, Ljava/io/InputStream;->read([B)I

    move-result v2
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_d} :catch_5
    .catchall {:try_start_d .. :try_end_d} :catchall_6

    if-lez v2, :cond_f

    .line 351
    const/4 v5, 0x0

    :try_start_e
    invoke-virtual {v1, v0, v5, v2}, Ljava/io/OutputStream;->write([BII)V
    :try_end_e
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_e} :catch_3
    .catchall {:try_start_e .. :try_end_e} :catchall_6

    .line 352
    move-wide/from16 v27, v6

    int-to-long v5, v2

    add-long/2addr v3, v5

    move-wide/from16 v6, v27

    const/4 v2, 0x1

    goto :goto_d

    .line 359
    :catch_3
    move-exception v0

    move-object v3, v0

    goto :goto_b

    .line 350
    :cond_f
    move-wide/from16 v27, v6

    const/4 v2, 0x0

    .line 354
    :try_start_f
    invoke-virtual {v1}, Ljava/io/OutputStream;->flush()V

    .line 355
    if-nez v5, :cond_11

    .line 356
    sget-object v0, Lcom/sillytavern/mobile/RuntimeFetcher;->doneBytes:Ljava/util/concurrent/atomic/AtomicLong;

    sub-long v3, v8, v15

    invoke-virtual {v0, v3, v4}, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J

    .line 357
    sget-object v0, Lcom/sillytavern/mobile/RuntimeFetcher;->variantLabel:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u4e0b\u8f7d\u8fd0\u884c\u73af\u5883"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sillytavern/mobile/RuntimeFetcher;->publishProgress(Ljava/lang/String;)V
    :try_end_f
    .catch Ljava/io/IOException; {:try_start_f .. :try_end_f} :catch_4
    .catchall {:try_start_f .. :try_end_f} :catchall_5

    .line 364
    :try_start_10
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_4

    goto :goto_e

    :catchall_4
    move-exception v0

    .line 365
    :goto_e
    if-eqz v10, :cond_10

    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 366
    :cond_10
    sget-object v0, Lcom/sillytavern/mobile/RuntimeFetcher;->NET_GATE:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v0}, Ljava/util/concurrent/Semaphore;->release()V

    .line 358
    return-void

    .line 355
    :cond_11
    :try_start_11
    new-instance v0, Ljava/io/IOException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u5206\u5757\u8fde\u63a5\u4e2d\u65ad "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move-wide/from16 v4, v27

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\uff0c\u5df2\u4ece\u65ad\u70b9\u7eed\u5b58"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_11
    .catch Ljava/io/IOException; {:try_start_11 .. :try_end_11} :catch_4
    .catchall {:try_start_11 .. :try_end_11} :catchall_5

    .line 361
    :catchall_5
    move-exception v0

    goto :goto_16

    .line 359
    :catch_4
    move-exception v0

    goto :goto_f

    .line 361
    :catchall_6
    move-exception v0

    goto/16 :goto_a

    .line 359
    :catch_5
    move-exception v0

    const/4 v2, 0x0

    :goto_f
    move-object v3, v0

    goto :goto_17

    .line 361
    :catchall_7
    move-exception v0

    const/4 v2, 0x0

    goto :goto_12

    .line 359
    :catch_6
    move-exception v0

    const/4 v2, 0x0

    goto :goto_15

    .line 361
    :catchall_8
    move-exception v0

    goto :goto_11

    .line 359
    :catch_7
    move-exception v0

    goto :goto_14

    .line 361
    :catchall_9
    move-exception v0

    move-wide/from16 v25, v4

    goto :goto_11

    .line 359
    :catch_8
    move-exception v0

    move-wide/from16 v25, v4

    goto :goto_14

    .line 361
    :catchall_a
    move-exception v0

    goto :goto_10

    .line 359
    :catch_9
    move-exception v0

    goto :goto_13

    .line 361
    :catchall_b
    move-exception v0

    move-object/from16 v23, v3

    :goto_10
    move-wide/from16 v25, v4

    move/from16 v24, v11

    :goto_11
    const/4 v2, 0x0

    const-wide/16 v17, 0x0

    :goto_12
    const/4 v1, 0x0

    goto :goto_16

    .line 359
    :catch_a
    move-exception v0

    move-object/from16 v23, v3

    :goto_13
    move-wide/from16 v25, v4

    move/from16 v24, v11

    :goto_14
    const/4 v2, 0x0

    const-wide/16 v17, 0x0

    :goto_15
    move-object v3, v0

    const/4 v1, 0x0

    goto :goto_17

    .line 361
    :catchall_c
    move-exception v0

    move-object/from16 v23, v3

    move-wide/from16 v25, v4

    move/from16 v24, v11

    const/4 v2, 0x0

    const-wide/16 v17, 0x0

    const/4 v1, 0x0

    const/4 v10, 0x0

    :goto_16
    const/16 v19, 0x1

    goto :goto_18

    .line 359
    :catch_b
    move-exception v0

    move-object/from16 v23, v3

    move-wide/from16 v25, v4

    move/from16 v24, v11

    const/4 v2, 0x0

    const-wide/16 v17, 0x0

    move-object v3, v0

    const/4 v1, 0x0

    const/4 v10, 0x0

    :goto_17
    const/16 v19, 0x1

    goto :goto_1c

    .line 361
    :catchall_d
    move-exception v0

    move-object/from16 v23, v3

    move-wide/from16 v25, v4

    move/from16 v24, v11

    const/4 v2, 0x0

    const-wide/16 v17, 0x0

    move/from16 v19, v2

    const/4 v1, 0x0

    const/4 v10, 0x0

    .line 362
    :goto_18
    :try_start_12
    new-instance v3, Ljava/io/IOException;

    invoke-static {v0}, Lcom/sillytavern/mobile/RuntimeFetcher;->safeMsg(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u5206\u5757\u5f02\u5e38: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_f

    .line 364
    if-eqz v1, :cond_12

    :try_start_13
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_e

    goto :goto_19

    :catchall_e
    move-exception v0

    .line 365
    :cond_12
    :goto_19
    if-eqz v10, :cond_13

    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 366
    :cond_13
    if-eqz v19, :cond_19

    :goto_1a
    sget-object v0, Lcom/sillytavern/mobile/RuntimeFetcher;->NET_GATE:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v0}, Ljava/util/concurrent/Semaphore;->release()V

    goto :goto_1e

    .line 364
    :catchall_f
    move-exception v0

    move-object v2, v0

    if-eqz v1, :cond_14

    :try_start_14
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_10

    goto :goto_1b

    :catchall_10
    move-exception v0

    .line 365
    :cond_14
    :goto_1b
    if-eqz v10, :cond_15

    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 366
    :cond_15
    if-eqz v19, :cond_16

    sget-object v0, Lcom/sillytavern/mobile/RuntimeFetcher;->NET_GATE:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v0}, Ljava/util/concurrent/Semaphore;->release()V

    .line 367
    :cond_16
    throw v2

    .line 359
    :catch_c
    move-exception v0

    move-object/from16 v23, v3

    move-wide/from16 v25, v4

    move/from16 v24, v11

    const/4 v2, 0x0

    const-wide/16 v17, 0x0

    move-object v3, v0

    move/from16 v19, v2

    const/4 v1, 0x0

    const/4 v10, 0x0

    .line 360
    :goto_1c
    nop

    .line 364
    if-eqz v1, :cond_17

    :try_start_15
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_11

    goto :goto_1d

    :catchall_11
    move-exception v0

    .line 365
    :cond_17
    :goto_1d
    if-eqz v10, :cond_18

    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 366
    :cond_18
    if-eqz v19, :cond_19

    goto :goto_1a

    .line 368
    :cond_19
    :goto_1e
    const/4 v0, 0x5

    if-ge v14, v0, :cond_1a

    .line 369
    const-wide/16 v0, 0x96

    const-wide/16 v4, 0x1

    shl-long v6, v4, v14

    mul-long/2addr v6, v0

    const-wide/16 v0, 0x960

    invoke-static {v6, v7, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v6

    const-wide/high16 v10, 0x405e000000000000L    # 120.0

    mul-double/2addr v6, v10

    double-to-long v6, v6

    add-long/2addr v0, v6

    .line 370
    :try_start_16
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_16
    .catch Ljava/lang/InterruptedException; {:try_start_16 .. :try_end_16} :catch_d

    goto :goto_1f

    :catch_d
    move-exception v0

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    move-object v0, v3

    goto :goto_20

    .line 368
    :cond_1a
    const-wide/16 v4, 0x1

    .line 306
    :goto_1f
    add-int/lit8 v14, v14, 0x1

    move/from16 v1, p0

    move/from16 v2, p1

    move-object v0, v3

    move/from16 v10, v20

    move-wide/from16 v6, v21

    move-object/from16 v3, v23

    move/from16 v11, v24

    move-wide/from16 v4, v25

    goto/16 :goto_2

    :cond_1b
    const-wide/16 v17, 0x0

    move-object/from16 v0, v19

    .line 373
    :goto_20
    new-instance v1, Ljava/io/IOException;

    .line 374
    invoke-virtual {v12}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_1c

    invoke-virtual {v12}, Ljava/io/File;->length()J

    move-result-wide v2

    goto :goto_21

    :cond_1c
    move-wide/from16 v2, v17

    .line 375
    :goto_21
    if-nez v0, :cond_1d

    const-string v0, "unknown"

    goto :goto_22

    :cond_1d
    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    :goto_22
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u5206\u7247 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    move/from16 v5, p0

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " \u5757 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    move/from16 v5, p1

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " \u4e0b\u8f7d\u5931\u8d25(\u65ad\u70b9 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "): "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private static downloadPartWhole(ILjava/io/File;)V
    .locals 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 422
    move/from16 v1, p0

    move-object/from16 v2, p1

    sget-object v0, Lcom/sillytavern/mobile/RuntimeFetcher;->partPrefix:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "%03d"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static/range {p0 .. p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v0, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 423
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 424
    invoke-static/range {p0 .. p0}, Lcom/sillytavern/mobile/RuntimeFetcher;->expectedPartSize(I)J

    move-result-wide v5

    .line 425
    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v7

    goto :goto_0

    :cond_0
    const-wide/16 v7, 0x0

    .line 426
    :goto_0
    nop

    .line 427
    sget-object v0, Lcom/sillytavern/mobile/RuntimeFetcher;->mirrors:[Ljava/lang/String;

    array-length v9, v0

    .line 428
    const/4 v10, 0x0

    .line 429
    const/4 v0, 0x0

    const/4 v13, 0x0

    :goto_1
    const/4 v14, 0x6

    const-string v15, "\u5206\u7247 "

    if-ge v13, v14, :cond_e

    .line 430
    sget-object v0, Lcom/sillytavern/mobile/RuntimeFetcher;->mirrors:[Ljava/lang/String;

    add-int v14, v10, v13

    rem-int/2addr v14, v9

    aget-object v0, v0, v14

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 431
    nop

    .line 432
    nop

    .line 434
    :try_start_0
    sget-object v14, Lcom/sillytavern/mobile/RuntimeFetcher;->NET_GATE:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v14}, Ljava/util/concurrent/Semaphore;->acquire()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_5
    .catchall {:try_start_0 .. :try_end_0} :catchall_7

    .line 435
    nop

    .line 436
    const/4 v14, 0x1

    :try_start_1
    new-instance v11, Ljava/net/URL;

    invoke-direct {v11, v0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    move-object v11, v0

    check-cast v11, Ljava/net/HttpURLConnection;
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_4
    .catchall {:try_start_1 .. :try_end_1} :catchall_6

    .line 437
    const/16 v0, 0xfa0

    :try_start_2
    invoke-virtual {v11, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 438
    const/16 v0, 0xfa0

    invoke-virtual {v11, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 439
    invoke-virtual {v11, v14}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 440
    const-string v0, "User-Agent"

    const-string v14, "Mozilla/5.0 (Linux; Android) SillyTavernMobile"

    invoke-virtual {v11, v0, v14}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 441
    invoke-virtual {v11}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    .line 442
    const/16 v14, 0xc8

    if-ne v0, v14, :cond_4

    .line 443
    new-instance v14, Ljava/io/BufferedInputStream;

    invoke-virtual {v11}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    const/high16 v12, 0x10000

    invoke-direct {v14, v0, v12}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    .line 444
    new-instance v12, Ljava/io/BufferedOutputStream;

    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_3
    .catchall {:try_start_2 .. :try_end_2} :catchall_5

    move/from16 v17, v9

    const/high16 v9, 0x10000

    :try_start_3
    invoke-direct {v12, v0, v9}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 446
    :try_start_4
    new-array v0, v9, [B

    .line 448
    :goto_2
    invoke-virtual {v14, v0}, Ljava/io/InputStream;->read([B)I

    move-result v9
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    if-lez v9, :cond_1

    move/from16 v16, v10

    const/4 v10, 0x0

    :try_start_5
    invoke-virtual {v12, v0, v10, v9}, Ljava/io/OutputStream;->write([BII)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    move/from16 v10, v16

    goto :goto_2

    .line 449
    :catchall_0
    move-exception v0

    goto/16 :goto_3

    :cond_1
    move/from16 v16, v10

    const/4 v10, 0x0

    :try_start_6
    invoke-virtual {v14}, Ljava/io/InputStream;->close()V

    invoke-virtual {v12}, Ljava/io/OutputStream;->close()V

    .line 450
    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v18

    cmp-long v0, v18, v5

    if-nez v0, :cond_3

    .line 451
    invoke-static {v2, v3}, Lcom/sillytavern/mobile/RuntimeFetcher;->cleanBlockFiles(Ljava/io/File;Ljava/lang/String;)V

    .line 452
    sget-object v0, Lcom/sillytavern/mobile/RuntimeFetcher;->doneBytes:Ljava/util/concurrent/atomic/AtomicLong;
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    move-object v9, v11

    sub-long v10, v5, v7

    :try_start_7
    invoke-virtual {v0, v10, v11}, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J

    .line 453
    sget-object v0, Lcom/sillytavern/mobile/RuntimeFetcher;->variantLabel:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "\u4e0b\u8f7d\u8fd0\u884c\u73af\u5883"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sillytavern/mobile/RuntimeFetcher;->publishProgress(Ljava/lang/String;)V

    .line 454
    add-int/lit8 v0, v1, 0x1

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v10, "/49 \u5b8c\u6210(\u5355\u6d41)"

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sillytavern/mobile/RuntimeFetcher;->log(Ljava/lang/String;)V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_2
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    .line 463
    if-eqz v9, :cond_2

    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 464
    :cond_2
    sget-object v0, Lcom/sillytavern/mobile/RuntimeFetcher;->NET_GATE:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v0}, Ljava/util/concurrent/Semaphore;->release()V

    .line 455
    return-void

    .line 450
    :cond_3
    move-object v9, v11

    :try_start_8
    new-instance v0, Ljava/io/IOException;

    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v10

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "\u5206\u7247\u5927\u5c0f\u5f02\u5e38("

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "!="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, ")"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v0, v10}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 459
    :catchall_1
    move-exception v0

    goto :goto_5

    .line 456
    :catch_0
    move-exception v0

    goto :goto_7

    .line 449
    :catchall_2
    move-exception v0

    move/from16 v16, v10

    :goto_3
    move-object v9, v11

    invoke-virtual {v14}, Ljava/io/InputStream;->close()V

    invoke-virtual {v12}, Ljava/io/OutputStream;->close()V

    throw v0

    .line 459
    :catchall_3
    move-exception v0

    goto :goto_4

    .line 456
    :catch_1
    move-exception v0

    goto :goto_6

    .line 442
    :cond_4
    move/from16 v17, v9

    move/from16 v16, v10

    move-object v9, v11

    new-instance v10, Ljava/io/IOException;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "HTTP "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v10, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v10
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_2
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    .line 459
    :catchall_4
    move-exception v0

    move-object v11, v9

    goto :goto_8

    .line 456
    :catch_2
    move-exception v0

    move-object v11, v9

    goto :goto_9

    .line 459
    :catchall_5
    move-exception v0

    move/from16 v17, v9

    :goto_4
    move/from16 v16, v10

    :goto_5
    move-object v9, v11

    goto :goto_8

    .line 456
    :catch_3
    move-exception v0

    move/from16 v17, v9

    :goto_6
    move/from16 v16, v10

    :goto_7
    move-object v9, v11

    goto :goto_9

    .line 459
    :catchall_6
    move-exception v0

    move/from16 v17, v9

    move/from16 v16, v10

    const/4 v11, 0x0

    :goto_8
    const/4 v14, 0x1

    goto :goto_a

    .line 456
    :catch_4
    move-exception v0

    move/from16 v17, v9

    move/from16 v16, v10

    const/4 v11, 0x0

    :goto_9
    const/4 v14, 0x1

    goto :goto_b

    .line 459
    :catchall_7
    move-exception v0

    move/from16 v17, v9

    move/from16 v16, v10

    const/4 v11, 0x0

    const/4 v14, 0x0

    .line 460
    :goto_a
    :try_start_9
    new-instance v9, Ljava/io/IOException;

    invoke-static {v0}, Lcom/sillytavern/mobile/RuntimeFetcher;->safeMsg(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v10

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5355\u6d41\u5f02\u5e38: "

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v9, v2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 461
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-virtual {v4}, Ljava/io/File;->delete()Z
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_8

    .line 463
    :cond_5
    if-eqz v11, :cond_6

    invoke-virtual {v11}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 464
    :cond_6
    if-eqz v14, :cond_a

    sget-object v0, Lcom/sillytavern/mobile/RuntimeFetcher;->NET_GATE:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v0}, Ljava/util/concurrent/Semaphore;->release()V

    goto :goto_c

    .line 456
    :catch_5
    move-exception v0

    move/from16 v17, v9

    move/from16 v16, v10

    const/4 v11, 0x0

    const/4 v14, 0x0

    .line 457
    :goto_b
    nop

    .line 458
    :try_start_a
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-virtual {v4}, Ljava/io/File;->delete()Z
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_8

    .line 463
    :cond_7
    if-eqz v11, :cond_8

    invoke-virtual {v11}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 464
    :cond_8
    if-eqz v14, :cond_9

    sget-object v2, Lcom/sillytavern/mobile/RuntimeFetcher;->NET_GATE:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v2}, Ljava/util/concurrent/Semaphore;->release()V

    .line 466
    :cond_9
    move-object v9, v0

    :cond_a
    :goto_c
    const/4 v0, 0x5

    if-ge v13, v0, :cond_b

    .line 467
    const-wide/16 v10, 0x1

    shl-long/2addr v10, v13

    const-wide/16 v18, 0x96

    mul-long v10, v10, v18

    move-object v12, v3

    const-wide/16 v2, 0x960

    invoke-static {v10, v11, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v10

    const-wide/high16 v18, 0x405e000000000000L    # 120.0

    mul-double v10, v10, v18

    double-to-long v10, v10

    add-long/2addr v2, v10

    .line 468
    :try_start_b
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_b
    .catch Ljava/lang/InterruptedException; {:try_start_b .. :try_end_b} :catch_6

    goto :goto_d

    :catch_6
    move-exception v0

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    move-object v0, v9

    goto :goto_e

    .line 466
    :cond_b
    move-object v12, v3

    .line 429
    :goto_d
    add-int/lit8 v13, v13, 0x1

    move-object/from16 v2, p1

    move-object v0, v9

    move-object v3, v12

    move/from16 v10, v16

    move/from16 v9, v17

    goto/16 :goto_1

    .line 463
    :catchall_8
    move-exception v0

    if-eqz v11, :cond_c

    invoke-virtual {v11}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 464
    :cond_c
    if-eqz v14, :cond_d

    sget-object v1, Lcom/sillytavern/mobile/RuntimeFetcher;->NET_GATE:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v1}, Ljava/util/concurrent/Semaphore;->release()V

    .line 465
    :cond_d
    throw v0

    .line 471
    :cond_e
    :goto_e
    new-instance v2, Ljava/io/IOException;

    if-nez v0, :cond_f

    const-string v0, "unknown"

    goto :goto_f

    :cond_f
    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    :goto_f
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " \u4e0b\u8f7d\u5931\u8d25: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public static ensureRuntime(Ljava/io/File;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 106
    sget-object v0, Lcom/sillytavern/mobile/RuntimeFetcher;->DOWNLOAD_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 108
    const/4 v1, -0x1

    :try_start_0
    invoke-static {p0}, Lcom/sillytavern/mobile/RuntimeFetcher;->applyVariant(Ljava/io/File;)V

    .line 109
    invoke-static {p0}, Lcom/sillytavern/mobile/RuntimeFetcher;->doEnsureRuntime(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 117
    nop

    .line 118
    :try_start_1
    monitor-exit v0

    .line 119
    return-void

    .line 113
    :catchall_0
    move-exception p0

    .line 114
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u81f4\u547d\u9519\u8bef: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/sillytavern/mobile/RuntimeFetcher;->log(Ljava/lang/String;)V

    .line 115
    const-string v2, "error"

    invoke-static {p0}, Lcom/sillytavern/mobile/RuntimeFetcher;->safeMsg(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u4e0b\u8f7d\u5931\u8d25: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v1, v3}, Lcom/sillytavern/mobile/RuntimeFetcher;->writeProgress(Ljava/lang/String;ILjava/lang/String;)V

    .line 116
    new-instance v1, Ljava/io/IOException;

    invoke-static {p0}, Lcom/sillytavern/mobile/RuntimeFetcher;->safeMsg(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u8fd0\u884c\u73af\u5883\u4e0b\u8f7d\u5931\u8d25: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 110
    :catch_0
    move-exception p0

    .line 111
    const-string v2, "error"

    invoke-static {p0}, Lcom/sillytavern/mobile/RuntimeFetcher;->safeMsg(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u4e0b\u8f7d\u5931\u8d25: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v1, v3}, Lcom/sillytavern/mobile/RuntimeFetcher;->writeProgress(Ljava/lang/String;ILjava/lang/String;)V

    .line 112
    throw p0

    .line 118
    :catchall_1
    move-exception p0

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    throw p0
.end method

.method private static escape(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 497
    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    .line 498
    :cond_0
    const-string v0, "\\"

    const-string v1, "\\\\"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\""

    const-string v1, "\\\""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static expectedPartSize(I)J
    .locals 6

    .line 280
    sget-wide v0, Lcom/sillytavern/mobile/RuntimeFetcher;->totalSize:J

    const-wide/16 v2, 0x31

    div-long/2addr v0, v2

    .line 281
    sget-wide v4, Lcom/sillytavern/mobile/RuntimeFetcher;->totalSize:J

    rem-long/2addr v4, v2

    .line 282
    int-to-long v2, p0

    cmp-long p0, v2, v4

    if-gez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    int-to-long v2, p0

    add-long/2addr v0, v2

    return-wide v0
.end method

.method public static log(Ljava/lang/String;)V
    .locals 3

    .line 508
    :try_start_0
    new-instance v0, Ljava/io/FileWriter;

    const-string v1, "/sdcard/Download/sillybar_download.log"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Ljava/io/FileWriter;-><init>(Ljava/lang/String;Z)V

    .line 509
    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v1}, Ljava/util/Date;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "\n"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/FileWriter;->write(Ljava/lang/String;)V

    .line 510
    invoke-virtual {v0}, Ljava/io/FileWriter;->flush()V

    .line 511
    invoke-virtual {v0}, Ljava/io/FileWriter;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 512
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 513
    return-void
.end method

.method private static md5Matches(Ljava/io/File;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 537
    sget-object v0, Lcom/sillytavern/mobile/RuntimeFetcher;->expectMd5:Ljava/lang/String;

    invoke-static {p0}, Lcom/sillytavern/mobile/RuntimeFetcher;->md5Of(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private static md5Of(Ljava/io/File;)Ljava/lang/String;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 522
    :try_start_0
    const-string v0, "MD5"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    .line 523
    new-instance v1, Ljava/io/BufferedInputStream;

    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const/high16 p0, 0x10000

    invoke-direct {v1, v2, p0}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 525
    :try_start_1
    new-array p0, p0, [B

    .line 527
    :goto_0
    invoke-virtual {v1, p0}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, 0x0

    if-lez v2, :cond_0

    invoke-virtual {v0, p0, v3, v2}, Ljava/security/MessageDigest;->update([BII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 528
    :cond_0
    :try_start_2
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 529
    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p0

    .line 530
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 531
    array-length v1, p0

    move v2, v3

    :goto_1
    if-ge v2, v1, :cond_1

    aget-byte v4, p0, v2

    const-string v5, "%02x"

    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/Object;

    and-int/lit16 v4, v4, 0xff

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v6, v3

    invoke-static {v5, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 532
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 528
    :catchall_0
    move-exception p0

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    throw p0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 533
    :catch_0
    move-exception p0

    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method private static partFile(Ljava/io/File;I)Ljava/io/File;
    .locals 3

    .line 276
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/sillytavern/mobile/RuntimeFetcher;->partPrefix:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "%03d"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v1, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private static publishProgress(Ljava/lang/String;)V
    .locals 4

    .line 475
    sget-object v0, Lcom/sillytavern/mobile/RuntimeFetcher;->doneBytes:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    .line 476
    const-wide/16 v2, 0x64

    mul-long/2addr v0, v2

    sget-wide v2, Lcom/sillytavern/mobile/RuntimeFetcher;->totalSize:J

    div-long/2addr v0, v2

    long-to-int v0, v0

    .line 477
    const/16 v1, 0x64

    if-le v0, v1, :cond_0

    move v0, v1

    .line 478
    :cond_0
    invoke-static {v0, p0}, Lcom/sillytavern/mobile/SplashProgress;->setProgress(ILjava/lang/String;)V

    .line 479
    const-string v1, "downloading"

    invoke-static {v1, v0, p0}, Lcom/sillytavern/mobile/RuntimeFetcher;->writeProgress(Ljava/lang/String;ILjava/lang/String;)V

    .line 480
    return-void
.end method

.method private static safeMsg(Ljava/lang/Throwable;)Ljava/lang/String;
    .locals 1

    .line 502
    if-nez p0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    .line 503
    :goto_0
    if-nez v0, :cond_2

    if-nez p0, :cond_1

    const-string v0, "unknown"

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    :cond_2
    :goto_1
    return-object v0
.end method

.method private static writeProgress(Ljava/lang/String;ILjava/lang/String;)V
    .locals 10

    .line 483
    sget-object v0, Lcom/sillytavern/mobile/RuntimeFetcher;->progressFile:Ljava/io/File;

    .line 484
    if-nez v0, :cond_0

    return-void

    .line 486
    :cond_0
    :try_start_0
    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 487
    :cond_1
    sget-object v1, Lcom/sillytavern/mobile/RuntimeFetcher;->doneBytes:Ljava/util/concurrent/atomic/AtomicLong;

    .line 488
    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v1

    sget-wide v3, Lcom/sillytavern/mobile/RuntimeFetcher;->totalSize:J

    .line 489
    sget-boolean v5, Lcom/sillytavern/mobile/RuntimeFetcher;->full:Z

    if-eqz v5, :cond_2

    const-string v5, "full"

    goto :goto_0

    :cond_2
    const-string v5, "slim"

    .line 490
    :goto_0
    invoke-static {p2}, Lcom/sillytavern/mobile/RuntimeFetcher;->escape(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "{\"state\":\""

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v8, "\",\"pct\":"

    invoke-virtual {p0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ",\"done\":"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ",\"total\":"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ",\"variant\":\""

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\",\"label\":\""

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\",\"ts\":"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "}"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 491
    new-instance p1, Ljava/io/FileOutputStream;

    const/4 p2, 0x0

    invoke-direct {p1, v0, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 492
    :try_start_1
    const-string p2, "UTF-8"

    invoke-virtual {p0, p2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V

    goto :goto_1

    :catchall_0
    move-exception p0

    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V

    throw p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 493
    :catchall_1
    move-exception p0

    :goto_1
    nop

    .line 494
    return-void
.end method

.method private static awaitChunkFuture(Ljava/util/concurrent/Future;)V
    .locals 3

    :try_start_0
    const-wide/16 v0, 0x2d
    sget-object v2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;
    invoke-interface {p0, v0, v1, v2}, Ljava/util/concurrent/Future;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_0 .. :try_end_0} :catch_timeout
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_other

    return-void

    :catch_timeout
    move-exception v0
    const/4 v0, 0x1
    invoke-interface {p0, v0}, Ljava/util/concurrent/Future;->cancel(Z)Z
    const-string v0, "分片等待超时45s,已取消交由兜底,其它线程继续"
    invoke-static {v0}, Lcom/sillytavern/mobile/RuntimeFetcher;->log(Ljava/lang/String;)V
    return-void

    :catch_other
    move-exception v0
    invoke-static {v0}, Lcom/sillytavern/mobile/RuntimeFetcher;->safeMsg(Ljava/lang/Throwable;)Ljava/lang/String;
    move-result-object v0
    return-void
.end method
