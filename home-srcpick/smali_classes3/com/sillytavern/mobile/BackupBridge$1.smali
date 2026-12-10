.class Lcom/sillytavern/mobile/BackupBridge$1;
.super Ljava/lang/Object;
.source "BackupBridge.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sillytavern/mobile/BackupBridge;->probeAsync(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sillytavern/mobile/BackupBridge;

.field final synthetic val$port:I


# direct methods
.method constructor <init>(Lcom/sillytavern/mobile/BackupBridge;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 73
    iput-object p1, p0, Lcom/sillytavern/mobile/BackupBridge$1;->this$0:Lcom/sillytavern/mobile/BackupBridge;

    iput p2, p0, Lcom/sillytavern/mobile/BackupBridge$1;->val$port:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 75
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/sillytavern/mobile/BackupBridge$1;->this$0:Lcom/sillytavern/mobile/BackupBridge;

    iget-object v2, p0, Lcom/sillytavern/mobile/BackupBridge$1;->this$0:Lcom/sillytavern/mobile/BackupBridge;

    iget v3, p0, Lcom/sillytavern/mobile/BackupBridge$1;->val$port:I

    invoke-virtual {v2, v3}, Lcom/sillytavern/mobile/BackupBridge;->probe(I)Z

    move-result v2

    invoke-static {v1, v2}, Lcom/sillytavern/mobile/BackupBridge;->-$$Nest$fputprobeReady(Lcom/sillytavern/mobile/BackupBridge;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 76
    :catchall_0
    move-exception v1

    :try_start_1
    iget-object v1, p0, Lcom/sillytavern/mobile/BackupBridge$1;->this$0:Lcom/sillytavern/mobile/BackupBridge;

    invoke-static {v1, v0}, Lcom/sillytavern/mobile/BackupBridge;->-$$Nest$fputprobeReady(Lcom/sillytavern/mobile/BackupBridge;Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 77
    :goto_0
    iget-object v1, p0, Lcom/sillytavern/mobile/BackupBridge$1;->this$0:Lcom/sillytavern/mobile/BackupBridge;

    invoke-static {v1, v0}, Lcom/sillytavern/mobile/BackupBridge;->-$$Nest$fputprobeBusy(Lcom/sillytavern/mobile/BackupBridge;Z)V

    .line 78
    return-void

    .line 77
    :catchall_1
    move-exception v1

    iget-object v2, p0, Lcom/sillytavern/mobile/BackupBridge$1;->this$0:Lcom/sillytavern/mobile/BackupBridge;

    invoke-static {v2, v0}, Lcom/sillytavern/mobile/BackupBridge;->-$$Nest$fputprobeBusy(Lcom/sillytavern/mobile/BackupBridge;Z)V

    throw v1
.end method
