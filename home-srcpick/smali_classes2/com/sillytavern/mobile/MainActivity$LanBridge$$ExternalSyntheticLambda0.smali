.class public final synthetic Lcom/sillytavern/mobile/MainActivity$LanBridge$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/sillytavern/mobile/MainActivity$LanBridge;


# direct methods
.method public synthetic constructor <init>(Lcom/sillytavern/mobile/MainActivity$LanBridge;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/sillytavern/mobile/MainActivity$LanBridge$$ExternalSyntheticLambda0;->f$0:Lcom/sillytavern/mobile/MainActivity$LanBridge;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/sillytavern/mobile/MainActivity$LanBridge$$ExternalSyntheticLambda0;->f$0:Lcom/sillytavern/mobile/MainActivity$LanBridge;

    invoke-virtual {v0}, Lcom/sillytavern/mobile/MainActivity$LanBridge;->lambda$requestStoragePermission$0$com-sillytavern-mobile-MainActivity$LanBridge()V

    return-void
.end method
