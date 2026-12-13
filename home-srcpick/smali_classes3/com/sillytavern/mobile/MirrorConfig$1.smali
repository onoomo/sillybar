.class final Lcom/sillytavern/mobile/MirrorConfig$1;
.super Ljava/lang/Object;
.source "MirrorConfig.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sillytavern/mobile/MirrorConfig;->probeFastest([Ljava/lang/String;)[Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Ljava/lang/Integer;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic val$latencies:[J


# direct methods
.method constructor <init>([J)V
    .locals 0

    .param p1, "val$latencies"    # [J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/sillytavern/mobile/MirrorConfig$1;->val$latencies:[J

    return-void
.end method


# virtual methods
.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 2

    invoke-virtual {p0, p1, p2}, Lcom/sillytavern/mobile/MirrorConfig$1;->compare(Ljava/lang/Integer;Ljava/lang/Integer;)I

    move-result v0

    return v0
.end method

.method public final compare(Ljava/lang/Integer;Ljava/lang/Integer;)I
    .locals 4

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iget-object v2, p0, Lcom/sillytavern/mobile/MirrorConfig$1;->val$latencies:[J

    aget-wide v2, v2, v0

    iget-object v3, p0, Lcom/sillytavern/mobile/MirrorConfig$1;->val$latencies:[J

    aget-wide v0, v3, v1

    cmp-long v2, v2, v0

    if-gez v2, :cond_lt

    const/4 v2, -0x1

    return v2

    :cond_lt
    cmp-long v2, v2, v0

    if-lez v2, :cond_gt

    const/4 v2, 0x1

    return v2

    :cond_gt
    const/4 v2, 0x0

    return v2
.end method
