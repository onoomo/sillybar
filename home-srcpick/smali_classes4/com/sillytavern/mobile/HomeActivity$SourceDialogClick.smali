.class final Lcom/sillytavern/mobile/HomeActivity$SourceDialogClick;
.super Ljava/lang/Object;
.source "HomeActivity.kt"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sillytavern/mobile/HomeActivity;->openDownloadSourceMenu()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sillytavern/mobile/HomeActivity;


# direct methods
.method constructor <init>(Lcom/sillytavern/mobile/HomeActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/sillytavern/mobile/HomeActivity$SourceDialogClick;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    iget-object v0, p0, Lcom/sillytavern/mobile/HomeActivity$SourceDialogClick;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v0, p2}, Lcom/sillytavern/mobile/HomeActivity;->access$saveDownloadSource(Lcom/sillytavern/mobile/HomeActivity;I)V

    return-void
.end method
