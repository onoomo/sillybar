.class public final Lcom/sillytavern/mobile/MirrorDownload;
.super Ljava/lang/Object;
.source "MirrorDownload.java"


# static fields
.field private static final PREFIXES:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 31
    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "https://gh-proxy.com/"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "https://gh-proxy.org/"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "https://ghfast.top/"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "https://ghproxy.net/"

    aput-object v2, v0, v1

    sput-object v0, Lcom/sillytavern/mobile/MirrorDownload;->PREFIXES:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static candidates(Ljava/io/File;Ljava/lang/String;)[Ljava/lang/String;
    .registers 9

    .line 82
    invoke-static {p0}, Lcom/sillytavern/mobile/MirrorDownload;->readPref(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    .line 83
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-lez v0, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    .line 84
    :goto_f
    sget-object v3, Lcom/sillytavern/mobile/MirrorDownload;->PREFIXES:[Ljava/lang/String;

    array-length v3, v3

    add-int/2addr v3, v2

    add-int/2addr v3, v0

    new-array v2, v3, [Ljava/lang/String;

    .line 85
    nop

    .line 86
    const/4 v3, 0x0

    :goto_18
    sget-object v4, Lcom/sillytavern/mobile/MirrorDownload;->PREFIXES:[Ljava/lang/String;

    array-length v5, v4

    if-ge v1, v5, :cond_38

    add-int/lit8 v5, v3, 0x1

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v4, v4, v1

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    add-int/lit8 v1, v1, 0x1

    move v3, v5

    goto :goto_18

    .line 87
    :cond_38
    if-eqz v0, :cond_50

    add-int/lit8 v0, v3, 0x1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    aput-object p0, v2, v3

    move v3, v0

    .line 88
    :cond_50
    aput-object p1, v2, v3

    .line 89
    return-object v2
.end method

.method public static fetchBytes(Ljava/io/File;Ljava/lang/String;)[B
    .registers 6

    .line 165
    invoke-static {p0, p1}, Lcom/sillytavern/mobile/MirrorDownload;->candidates(Ljava/io/File;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 166
    const/4 v1, 0x0

    :goto_5
    array-length v2, v0

    if-ge v1, v2, :cond_1c

    .line 167
    aget-object v2, v0, v1

    invoke-static {v2}, Lcom/sillytavern/mobile/MirrorDownload;->fetchOnce(Ljava/lang/String;)[B

    move-result-object v2

    .line 168
    if-eqz v2, :cond_19

    array-length v3, v2

    if-lez v3, :cond_19

    .line 169
    aget-object v0, v0, v1

    invoke-static {p0, v0, p1}, Lcom/sillytavern/mobile/MirrorDownload;->rememberPref(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V

    .line 170
    return-object v2

    .line 166
    :cond_19
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    .line 173
    :cond_1c
    const/4 p0, 0x0

    return-object p0
.end method

.method public static fetchJsonOfType(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 9

    .line 126
    invoke-static {p0, p1}, Lcom/sillytavern/mobile/MirrorDownload;->candidates(Ljava/io/File;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 127
    const/4 v1, 0x0

    :goto_5
    array-length v2, v0

    if-ge v1, v2, :cond_39

    .line 128
    aget-object v2, v0, v1

    invoke-static {v2}, Lcom/sillytavern/mobile/MirrorDownload;->fetchOnce(Ljava/lang/String;)[B

    move-result-object v2

    .line 129
    if-eqz v2, :cond_36

    array-length v3, v2

    if-nez v3, :cond_14

    goto :goto_36

    .line 131
    :cond_14
    :try_start_14
    new-instance v3, Ljava/lang/String;

    const-string v4, "UTF-8"

    invoke-direct {v3, v2, v4}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    .line 132
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 133
    const-string v4, "type"

    const-string v5, ""

    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_34

    .line 134
    aget-object v2, v0, v1

    invoke-static {p0, v2, p1}, Lcom/sillytavern/mobile/MirrorDownload;->rememberPref(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_33
    .catchall {:try_start_14 .. :try_end_33} :catchall_35

    .line 135
    return-object v3

    .line 139
    :cond_34
    goto :goto_36

    .line 137
    :catchall_35
    move-exception v2

    .line 127
    :cond_36
    :goto_36
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    .line 141
    :cond_39
    const/4 p0, 0x0

    return-object p0
.end method

.method private static fetchOnce(Ljava/lang/String;)[B
    .registers 7

    .line 94
    nop

    .line 96
    const/4 v0, 0x0

    :try_start_2
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 97
    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;
    :try_end_d
    .catchall {:try_start_2 .. :try_end_d} :catchall_60

    .line 98
    const/4 v1, 0x1

    :try_start_e
    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 99
    const/16 v1, 0x1f40

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 100
    const/16 v1, 0x3a98

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 101
    const-string v1, "User-Agent"

    const-string v2, "Mozilla/5.0 (Linux; Android) SillyTavernMobile"

    invoke-virtual {p0, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 102
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1

    .line 103
    const/16 v2, 0xc8

    if-lt v1, v2, :cond_56

    const/16 v2, 0x12c

    if-lt v1, v2, :cond_2f

    goto :goto_56

    .line 104
    :cond_2f
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    .line 105
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 106
    const/16 v3, 0x2000

    new-array v3, v3, [B

    .line 108
    :goto_3c
    invoke-virtual {v1, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    if-lez v4, :cond_47

    const/4 v5, 0x0

    invoke-virtual {v2, v3, v5, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_3c

    .line 109
    :cond_47
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 110
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0
    :try_end_4e
    .catchall {:try_start_e .. :try_end_4e} :catchall_5e

    .line 114
    if-eqz p0, :cond_55

    .line 115
    :try_start_50
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_53
    .catchall {:try_start_50 .. :try_end_53} :catchall_54

    goto :goto_55

    :catchall_54
    move-exception p0

    .line 110
    :cond_55
    :goto_55
    return-object v0

    .line 114
    :cond_56
    :goto_56
    if-eqz p0, :cond_5d

    .line 115
    :try_start_58
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_5b
    .catchall {:try_start_58 .. :try_end_5b} :catchall_5c

    goto :goto_5d

    :catchall_5c
    move-exception p0

    .line 103
    :cond_5d
    :goto_5d
    return-object v0

    .line 111
    :catchall_5e
    move-exception v1

    goto :goto_62

    :catchall_60
    move-exception p0

    move-object p0, v0

    .line 112
    :goto_62
    nop

    .line 114
    if-eqz p0, :cond_6a

    .line 115
    :try_start_65
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_68
    .catchall {:try_start_65 .. :try_end_68} :catchall_69

    goto :goto_6a

    :catchall_69
    move-exception p0

    .line 112
    :cond_6a
    :goto_6a
    return-object v0
.end method

.method public static fetchText(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 148
    invoke-static {p0, p1}, Lcom/sillytavern/mobile/MirrorDownload;->candidates(Ljava/io/File;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 149
    const/4 v1, 0x0

    :goto_5
    array-length v2, v0

    if-ge v1, v2, :cond_2a

    .line 150
    aget-object v2, v0, v1

    invoke-static {v2}, Lcom/sillytavern/mobile/MirrorDownload;->fetchOnce(Ljava/lang/String;)[B

    move-result-object v2

    .line 151
    if-eqz v2, :cond_27

    array-length v3, v2

    if-lez v3, :cond_27

    .line 152
    aget-object v0, v0, v1

    invoke-static {p0, v0, p1}, Lcom/sillytavern/mobile/MirrorDownload;->rememberPref(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V

    .line 154
    :try_start_18
    new-instance p0, Ljava/lang/String;

    const-string p1, "UTF-8"

    invoke-direct {p0, v2, p1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_1f
    .catchall {:try_start_18 .. :try_end_1f} :catchall_20

    return-object p0

    .line 155
    :catchall_20
    move-exception p0

    .line 156
    new-instance p0, Ljava/lang/String;

    invoke-direct {p0, v2}, Ljava/lang/String;-><init>([B)V

    return-object p0

    .line 149
    :cond_27
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    .line 160
    :cond_2a
    const/4 p0, 0x0

    return-object p0
.end method

.method public static noteSuccess(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 186
    invoke-static {p0, p1, p2}, Lcom/sillytavern/mobile/MirrorDownload;->rememberPref(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V

    .line 187
    return-void
.end method

.method private static prefFile(Ljava/io/File;)Ljava/io/File;
    .registers 3

    .line 39
    new-instance v0, Ljava/io/File;

    const-string v1, "gh_source.txt"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public static readPref(Ljava/io/File;)Ljava/lang/String;
    .registers 5

    .line 44
    nop

    .line 46
    const/4 v0, 0x0

    :try_start_2
    new-instance v1, Ljava/io/FileInputStream;

    invoke-static {p0}, Lcom/sillytavern/mobile/MirrorDownload;->prefFile(Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_b
    .catchall {:try_start_2 .. :try_end_b} :catchall_38

    .line 47
    :try_start_b
    new-instance p0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 48
    const/16 v0, 0x200

    new-array v0, v0, [B

    .line 50
    :goto_14
    invoke-virtual {v1, v0}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_1f

    const/4 v3, 0x0

    invoke-virtual {p0, v0, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_14

    .line 51
    :cond_1f
    new-instance v0, Ljava/lang/String;

    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    const-string v2, "UTF-8"

    invoke-direct {v0, p0, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0
    :try_end_2e
    .catchall {:try_start_b .. :try_end_2e} :catchall_35

    .line 55
    nop

    .line 56
    :try_start_2f
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_32
    .catchall {:try_start_2f .. :try_end_32} :catchall_33

    goto :goto_34

    :catchall_33
    move-exception v0

    .line 51
    :goto_34
    return-object p0

    .line 52
    :catchall_35
    move-exception p0

    move-object v0, v1

    goto :goto_39

    :catchall_38
    move-exception p0

    .line 53
    :goto_39
    :try_start_39
    const-string p0, ""
    :try_end_3b
    .catchall {:try_start_39 .. :try_end_3b} :catchall_43

    .line 55
    if-eqz v0, :cond_42

    .line 56
    :try_start_3d
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_40
    .catchall {:try_start_3d .. :try_end_40} :catchall_41

    goto :goto_42

    :catchall_41
    move-exception v0

    .line 53
    :cond_42
    :goto_42
    return-object p0

    .line 55
    :catchall_43
    move-exception p0

    if-eqz v0, :cond_4b

    .line 56
    :try_start_46
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_49
    .catchall {:try_start_46 .. :try_end_49} :catchall_4a

    goto :goto_4b

    :catchall_4a
    move-exception v0

    .line 58
    :cond_4b
    :goto_4b
    goto :goto_4d

    :goto_4c
    throw p0

    :goto_4d
    goto :goto_4c
.end method

.method private static rememberPref(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 178
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    if-le v0, v1, :cond_21

    invoke-virtual {p1, p2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_21

    .line 179
    const/4 v0, 0x0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    sub-int/2addr v1, p2

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 180
    invoke-static {p0, p1}, Lcom/sillytavern/mobile/MirrorDownload;->writePref(Ljava/io/File;Ljava/lang/String;)V

    .line 182
    :cond_21
    return-void
.end method

.method public static writePref(Ljava/io/File;Ljava/lang/String;)V
    .registers 4

    .line 63
    nop

    .line 65
    const/4 v0, 0x0

    :try_start_2
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-static {p0}, Lcom/sillytavern/mobile/MirrorDownload;->prefFile(Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_b
    .catchall {:try_start_2 .. :try_end_b} :catchall_21

    .line 66
    :try_start_b
    const-string p0, "UTF-8"

    invoke-virtual {p1, p0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/io/FileOutputStream;->write([B)V

    .line 67
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->flush()V
    :try_end_17
    .catchall {:try_start_b .. :try_end_17} :catchall_1e

    .line 70
    nop

    .line 71
    :try_start_18
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    goto :goto_27

    :catchall_1c
    move-exception p0

    goto :goto_27

    .line 68
    :catchall_1e
    move-exception p0

    move-object v0, v1

    goto :goto_22

    :catchall_21
    move-exception p0

    .line 70
    :goto_22
    if-eqz v0, :cond_27

    .line 71
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_27
    .catchall {:try_start_18 .. :try_end_27} :catchall_1c

    .line 74
    :cond_27
    :goto_27
    return-void
.end method
