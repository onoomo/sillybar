.class Lcom/sillytavern/mobile/RuntimeFetcher$1;
.super Ljava/lang/Object;
.source "RuntimeFetcher.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sillytavern/mobile/RuntimeFetcher;->doEnsureRuntime(Ljava/io/File;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic val$chunk:I

.field final synthetic val$idx:Ljava/lang/Integer;

.field final synthetic val$partsDir:Ljava/io/File;


# direct methods
.method constructor <init>(Ljava/lang/Integer;ILjava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 192
    iput-object p1, p0, Lcom/sillytavern/mobile/RuntimeFetcher$1;->val$idx:Ljava/lang/Integer;

    iput p2, p0, Lcom/sillytavern/mobile/RuntimeFetcher$1;->val$chunk:I

    iput-object p3, p0, Lcom/sillytavern/mobile/RuntimeFetcher$1;->val$partsDir:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic call()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 192
    invoke-virtual {p0}, Lcom/sillytavern/mobile/RuntimeFetcher$1;->call()Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method

.method public call()Ljava/lang/Void;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 194
    iget-object v0, p0, Lcom/sillytavern/mobile/RuntimeFetcher$1;->val$idx:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget v1, p0, Lcom/sillytavern/mobile/RuntimeFetcher$1;->val$chunk:I

    iget-object v2, p0, Lcom/sillytavern/mobile/RuntimeFetcher$1;->val$partsDir:Ljava/io/File;

    invoke-static {v0, v1, v2}, Lcom/sillytavern/mobile/RuntimeFetcher;->-$$Nest$smdownloadChunk(IILjava/io/File;)V

    .line 195
    const/4 v0, 0x0

    return-object v0
.end method
