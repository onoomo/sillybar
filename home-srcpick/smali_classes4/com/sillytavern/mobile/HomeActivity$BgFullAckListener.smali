.class final Lcom/sillytavern/mobile/HomeActivity$BgFullAckListener;
.super Ljava/lang/Object;
.source "HomeActivity.kt"


# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field final synthetic this$0:Lcom/sillytavern/mobile/HomeActivity;


# direct methods
.method constructor <init>(Lcom/sillytavern/mobile/HomeActivity;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sillytavern/mobile/HomeActivity;

    iput-object p1, p0, Lcom/sillytavern/mobile/HomeActivity$BgFullAckListener;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 4

    :try_start_0
    new-instance v0, Ljava/io/FileOutputStream;

    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/sillytavern/mobile/HomeActivity$BgFullAckListener;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-virtual {v2}, Lcom/sillytavern/mobile/HomeActivity;->getFilesDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "bg_full_user_ok.txt"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const/4 v1, 0x1

    new-array v1, v1, [B

    const/4 v2, 0x0

    const/16 v3, 0x31

    aput-byte v3, v1, v2

    invoke-virtual {v0, v1}, Ljava/io/FileOutputStream;->write([B)V

    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    return-void
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    move-exception v3

    return-void
.end method
