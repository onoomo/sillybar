.class public final Lcom/sillytavern/mobile/RuntimePaths;
.super Ljava/lang/Object;
.source "RuntimePaths.java"


# static fields
.field private static final ACTIVE:Ljava/lang/String; = "active_instance.txt"

.field private static final DEFAULT_BASE:Ljava/lang/String; = "/sdcard/Android/data/com.sillytavern.mobile/files"

.field public static final FULL_DIR:Ljava/lang/String; = "SillyTavernFull"

.field private static final MARK:Ljava/lang/String; = "runtime_variant.txt"

.field private static final REG:Ljava/lang/String; = "instances.txt"

.field private static final SEP:Ljava/lang/String; = "\t"

.field public static final SLIM_DIR:Ljava/lang/String; = "SillyTavern"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static activeDirName(Ljava/io/File;)Ljava/lang/String;
    .locals 3

    .line 91
    invoke-static {p0}, Lcom/sillytavern/mobile/RuntimePaths;->activeId(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    .line 92
    if-eqz v0, :cond_1

    .line 93
    invoke-static {p0}, Lcom/sillytavern/mobile/RuntimePaths;->readRegistry(Ljava/io/File;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    .line 94
    const/4 v2, 0x0

    aget-object v2, v1, v2

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 p0, 0x3

    aget-object p0, v1, p0

    return-object p0

    .line 95
    :cond_0
    goto :goto_0

    .line 97
    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static activeId(Ljava/io/File;)Ljava/lang/String;
    .locals 2

    .line 86
    new-instance v0, Ljava/io/File;

    const-string v1, "active_instance.txt"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/sillytavern/mobile/RuntimePaths;->readTrim(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static activeVariant(Ljava/io/File;)Ljava/lang/String;
    .locals 4

    .line 102
    invoke-static {p0}, Lcom/sillytavern/mobile/RuntimePaths;->activeId(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    .line 103
    if-eqz v0, :cond_1

    .line 104
    invoke-static {p0}, Lcom/sillytavern/mobile/RuntimePaths;->readRegistry(Ljava/io/File;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/String;

    .line 105
    const/4 v3, 0x0

    aget-object v3, v2, v3

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 p0, 0x2

    aget-object p0, v2, p0

    return-object p0

    .line 106
    :cond_0
    goto :goto_0

    .line 108
    :cond_1
    invoke-static {p0}, Lcom/sillytavern/mobile/RuntimePaths;->isFull(Ljava/io/File;)Z

    move-result p0

    if-eqz p0, :cond_2

    const-string p0, "full"

    goto :goto_1

    :cond_2
    const-string p0, "slim"

    :goto_1
    return-object p0
.end method

.method public static createInstance(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 124
    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 125
    :cond_0
    const-string v0, "full"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_1

    goto :goto_0

    :cond_1
    const-string v0, "slim"

    .line 126
    :goto_0
    invoke-static {p1}, Lcom/sillytavern/mobile/RuntimePaths;->sanitize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 127
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    if-nez p2, :cond_2

    const-string p1, "\u65b0\u5b9e\u4f8b"

    .line 128
    :cond_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "u"

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 129
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "XinMeng_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 130
    invoke-static {p0}, Lcom/sillytavern/mobile/RuntimePaths;->readRegistry(Ljava/io/File;)Ljava/util/List;

    move-result-object v2

    .line 131
    filled-new-array {p2, p1, v0, v1}, [Ljava/lang/String;

    move-result-object p1

    invoke-interface {v2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 132
    invoke-static {p0, v2}, Lcom/sillytavern/mobile/RuntimePaths;->writeRegistry(Ljava/io/File;Ljava/util/List;)V

    .line 133
    return-object p2
.end method

.method public static deleteInstance(Ljava/io/File;Ljava/lang/String;)Z
    .locals 6

    .line 151
    const/4 v0, 0x0

    if-eqz p0, :cond_8

    if-nez p1, :cond_0

    goto/16 :goto_3

    .line 152
    :cond_0
    const-string v1, "slim"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    const-string v1, "full"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_2

    .line 153
    :cond_1
    invoke-static {p0}, Lcom/sillytavern/mobile/RuntimePaths;->activeId(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    .line 154
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    return v0

    .line 155
    :cond_2
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 156
    nop

    .line 157
    invoke-static {p0}, Lcom/sillytavern/mobile/RuntimePaths;->readRegistry(Ljava/io/File;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljava/lang/String;

    .line 158
    aget-object v5, v4, v0

    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    const/4 v3, 0x3

    aget-object v3, v4, v3

    goto :goto_1

    :cond_3
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 159
    :goto_1
    goto :goto_0

    .line 160
    :cond_4
    if-nez v3, :cond_5

    return v0

    .line 161
    :cond_5
    invoke-static {p0, v1}, Lcom/sillytavern/mobile/RuntimePaths;->writeRegistry(Ljava/io/File;Ljava/util/List;)V

    .line 162
    const/16 p1, 0x2f

    invoke-virtual {v3, p1}, Ljava/lang/String;->indexOf(I)I

    move-result p1

    if-gez p1, :cond_6

    const/16 p1, 0x5c

    invoke-virtual {v3, p1}, Ljava/lang/String;->indexOf(I)I

    move-result p1

    if-gez p1, :cond_6

    const-string p1, ".."

    invoke-virtual {v3, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_6

    .line 163
    new-instance p1, Ljava/io/File;

    invoke-direct {p1, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {p1}, Lcom/sillytavern/mobile/RuntimePaths;->deleteQuiet(Ljava/io/File;)V

    .line 165
    :cond_6
    const/4 p0, 0x1

    return p0

    .line 152
    :cond_7
    :goto_2
    return v0

    .line 151
    :cond_8
    :goto_3
    return v0
.end method

.method private static deleteQuiet(Ljava/io/File;)V
    .locals 4

    .line 231
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 232
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 233
    if-eqz v0, :cond_0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    invoke-static {v3}, Lcom/sillytavern/mobile/RuntimePaths;->deleteQuiet(Ljava/io/File;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 235
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->delete()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 236
    :catchall_0
    move-exception p0

    :goto_1
    nop

    .line 237
    return-void
.end method

.method public static dirName(Ljava/io/File;)Ljava/lang/String;
    .locals 0

    .line 57
    invoke-static {p0}, Lcom/sillytavern/mobile/RuntimePaths;->isFull(Ljava/io/File;)Z

    move-result p0

    if-eqz p0, :cond_0

    const-string p0, "SillyTavernFull"

    goto :goto_0

    :cond_0
    const-string p0, "SillyTavern"

    :goto_0
    return-object p0
.end method

.method public static dirNameFor(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 52
    const-string v0, "full"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const-string p0, "SillyTavernFull"

    goto :goto_0

    :cond_0
    const-string p0, "SillyTavern"

    :goto_0
    return-object p0
.end method

.method public static ensureRegistry(Ljava/io/File;)V
    .locals 5

    .line 72
    if-nez p0, :cond_0

    return-void

    .line 73
    :cond_0
    invoke-static {p0}, Lcom/sillytavern/mobile/RuntimePaths;->readRegistry(Ljava/io/File;)Ljava/util/List;

    move-result-object v0

    .line 74
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const-string v2, "full"

    const-string v3, "slim"

    if-eqz v1, :cond_1

    .line 75
    const-string v1, "\u9ed8\u8ba4\u7cbe\u7b80\u7248"

    const-string v4, "SillyTavern"

    filled-new-array {v3, v1, v3, v4}, [Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 76
    const-string v1, "\u9ed8\u8ba4\u5b8c\u6574\u7248"

    const-string v4, "SillyTavernFull"

    filled-new-array {v2, v1, v2, v4}, [Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 77
    invoke-static {p0, v0}, Lcom/sillytavern/mobile/RuntimePaths;->writeRegistry(Ljava/io/File;Ljava/util/List;)V

    .line 79
    :cond_1
    new-instance v0, Ljava/io/File;

    const-string v1, "active_instance.txt"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_3

    .line 80
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/sillytavern/mobile/RuntimePaths;->isFull(Ljava/io/File;)Z

    move-result p0

    if-eqz p0, :cond_2

    goto :goto_0

    :cond_2
    move-object v2, v3

    :goto_0
    invoke-static {v0, v2}, Lcom/sillytavern/mobile/RuntimePaths;->writeTrim(Ljava/io/File;Ljava/lang/String;)V

    .line 82
    :cond_3
    return-void
.end method

.method public static isFull(Ljava/io/File;)Z
    .locals 2

    .line 46
    new-instance v0, Ljava/io/File;

    const-string v1, "runtime_variant.txt"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/sillytavern/mobile/RuntimePaths;->readTrim(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    .line 47
    if-eqz p0, :cond_0

    const-string v0, "full"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static listInstances(Ljava/io/File;)[Ljava/lang/String;
    .locals 8

    .line 113
    invoke-static {p0}, Lcom/sillytavern/mobile/RuntimePaths;->readRegistry(Ljava/io/File;)Ljava/util/List;

    move-result-object p0

    .line 114
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    .line 115
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_0

    .line 116
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    .line 117
    aget-object v4, v3, v1

    const/4 v5, 0x1

    aget-object v5, v3, v5

    const/4 v6, 0x2

    aget-object v6, v3, v6

    const/4 v7, 0x3

    aget-object v3, v3, v7

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, "\t"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v0, v2

    .line 115
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 119
    :cond_0
    return-object v0
.end method

.method private static readRegistry(Ljava/io/File;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            ")",
            "Ljava/util/List<",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 171
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 172
    new-instance v1, Ljava/io/File;

    const-string v2, "instances.txt"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 173
    nop

    .line 175
    const/4 p0, 0x0

    :try_start_0
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/InputStreamReader;

    new-instance v4, Ljava/io/FileInputStream;

    invoke-direct {v4, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const-string v1, "UTF-8"

    invoke-direct {v3, v4, v1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 177
    :cond_0
    :goto_0
    :try_start_1
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_3

    .line 178
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 179
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "#"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    .line 180
    :cond_1
    const-string v1, "\t"

    const/4 v3, -0x1

    invoke-virtual {p0, v1, v3}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p0

    .line 181
    array-length v1, p0

    const/4 v3, 0x4

    if-lt v1, v3, :cond_2

    new-array v1, v3, [Ljava/lang/String;

    const/4 v3, 0x0

    aget-object v4, p0, v3

    aput-object v4, v1, v3

    const/4 v3, 0x1

    aget-object v4, p0, v3

    aput-object v4, v1, v3

    const/4 v3, 0x2

    aget-object v4, p0, v3

    aput-object v4, v1, v3

    const/4 v3, 0x3

    aget-object p0, p0, v3

    aput-object p0, v1, v3

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 182
    :cond_2
    goto :goto_0

    .line 185
    :cond_3
    :try_start_2
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V

    goto :goto_2

    :catchall_0
    move-exception p0

    goto :goto_2

    .line 183
    :catchall_1
    move-exception p0

    move-object p0, v2

    goto :goto_1

    :catchall_2
    move-exception v1

    .line 185
    :goto_1
    if-eqz p0, :cond_4

    invoke-virtual {p0}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 187
    :cond_4
    :goto_2
    return-object v0
.end method

.method private static readTrim(Ljava/io/File;)Ljava/lang/String;
    .locals 4

    .line 207
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_0

    return-object v0

    .line 208
    :cond_0
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const-string p0, "UTF-8"

    invoke-direct {v2, v3, p0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 210
    :try_start_1
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    .line 211
    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0

    .line 210
    :catchall_0
    move-exception p0

    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    throw p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 212
    :catchall_1
    move-exception p0

    return-object v0
.end method

.method public static runtimeDir(Ljava/io/File;)Ljava/io/File;
    .locals 2

    .line 62
    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/io/File;

    const-string v0, "/sdcard/Android/data/com.sillytavern.mobile/files"

    invoke-direct {p0, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 63
    :goto_0
    invoke-static {p0}, Lcom/sillytavern/mobile/RuntimePaths;->activeDirName(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    .line 64
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_2

    :cond_1
    invoke-static {p0}, Lcom/sillytavern/mobile/RuntimePaths;->dirName(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    .line 65
    :cond_2
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v1
.end method

.method private static sanitize(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 223
    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    .line 224
    :cond_0
    const-string v0, "\t"

    const-string v1, " "

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\n"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\r"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 225
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x18

    if-le v0, v1, :cond_1

    const/4 v0, 0x0

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 226
    :cond_1
    return-object p0
.end method

.method public static switchInstance(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 138
    const/4 v0, 0x0

    if-eqz p0, :cond_4

    if-nez p1, :cond_0

    goto :goto_2

    .line 139
    :cond_0
    nop

    .line 140
    invoke-static {p0}, Lcom/sillytavern/mobile/RuntimePaths;->readRegistry(Ljava/io/File;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/String;

    .line 141
    const/4 v3, 0x0

    aget-object v3, v2, v3

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    const/4 v1, 0x2

    aget-object v1, v2, v1

    goto :goto_1

    .line 142
    :cond_1
    goto :goto_0

    .line 140
    :cond_2
    move-object v1, v0

    .line 143
    :goto_1
    if-nez v1, :cond_3

    return-object v0

    .line 144
    :cond_3
    new-instance v0, Ljava/io/File;

    const-string v2, "active_instance.txt"

    invoke-direct {v0, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0, p1}, Lcom/sillytavern/mobile/RuntimePaths;->writeTrim(Ljava/io/File;Ljava/lang/String;)V

    .line 145
    new-instance p1, Ljava/io/File;

    const-string v0, "runtime_variant.txt"

    invoke-direct {p1, p0, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {p1, v1}, Lcom/sillytavern/mobile/RuntimePaths;->writeTrim(Ljava/io/File;Ljava/lang/String;)V

    .line 146
    return-object v1

    .line 138
    :cond_4
    :goto_2
    return-object v0
.end method

.method private static writeRegistry(Ljava/io/File;Ljava/util/List;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/util/List<",
            "[",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 191
    const-string v0, "\t"

    new-instance v1, Ljava/io/File;

    const-string v2, "instances.txt"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 192
    nop

    .line 194
    const/4 p0, 0x0

    :try_start_0
    new-instance v2, Ljava/io/BufferedWriter;

    new-instance v3, Ljava/io/OutputStreamWriter;

    new-instance v4, Ljava/io/FileOutputStream;

    const/4 v5, 0x0

    invoke-direct {v4, v1, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    const-string v1, "UTF-8"

    invoke-direct {v3, v4, v1}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 195
    :try_start_1
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    .line 196
    aget-object v1, p1, v5

    const/4 v3, 0x1

    aget-object v3, p1, v3

    const/4 v4, 0x2

    aget-object v4, p1, v4

    const/4 v6, 0x3

    aget-object p1, p1, v6

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 197
    invoke-virtual {v2}, Ljava/io/BufferedWriter;->newLine()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 198
    goto :goto_0

    .line 201
    :cond_0
    :try_start_2
    invoke-virtual {v2}, Ljava/io/BufferedWriter;->close()V

    goto :goto_2

    :catchall_0
    move-exception p0

    goto :goto_2

    .line 199
    :catchall_1
    move-exception p0

    move-object p0, v2

    goto :goto_1

    :catchall_2
    move-exception p1

    .line 201
    :goto_1
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/io/BufferedWriter;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 203
    :cond_1
    :goto_2
    return-void
.end method

.method private static writeTrim(Ljava/io/File;Ljava/lang/String;)V
    .locals 4

    .line 217
    :try_start_0
    new-instance v0, Ljava/io/BufferedWriter;

    new-instance v1, Ljava/io/OutputStreamWriter;

    new-instance v2, Ljava/io/FileOutputStream;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    const-string p0, "UTF-8"

    invoke-direct {v1, v2, p0}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 218
    :try_start_1
    invoke-virtual {v0, p1}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {v0}, Ljava/io/BufferedWriter;->close()V

    goto :goto_0

    :catchall_0
    move-exception p0

    invoke-virtual {v0}, Ljava/io/BufferedWriter;->close()V

    throw p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 219
    :catchall_1
    move-exception p0

    :goto_0
    nop

    .line 220
    return-void
.end method
