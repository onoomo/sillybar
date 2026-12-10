.class final Lcom/sillytavern/mobile/HomeActivity$openBackupMenu$1;
.super Lkotlin/jvm/internal/Lambda;
.source "HomeActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sillytavern/mobile/HomeActivity;->openBackupMenu()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Ljava/lang/Integer;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n\u00a2\u0006\u0002\u0008\u0004"
    }
    d2 = {
        "<anonymous>",
        "",
        "which",
        "",
        "invoke"
    }
    k = 0x3
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sillytavern/mobile/HomeActivity;


# direct methods
.method constructor <init>(Lcom/sillytavern/mobile/HomeActivity;)V
    .locals 1

    iput-object p1, p0, Lcom/sillytavern/mobile/HomeActivity$openBackupMenu$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 1654
    move-object v0, p1

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sillytavern/mobile/HomeActivity$openBackupMenu$1;->invoke(I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(I)V
    .locals 2
    .param p1, "which"    # I

    .line 1655
    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 1661
    :pswitch_0
    iget-object v0, p0, Lcom/sillytavern/mobile/HomeActivity$openBackupMenu$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v0}, Lcom/sillytavern/mobile/HomeActivity;->access$doImportShared(Lcom/sillytavern/mobile/HomeActivity;)V

    goto :goto_0

    .line 1660
    :pswitch_1
    iget-object v0, p0, Lcom/sillytavern/mobile/HomeActivity$openBackupMenu$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v0}, Lcom/sillytavern/mobile/HomeActivity;->access$openBackupList(Lcom/sillytavern/mobile/HomeActivity;)V

    goto :goto_0

    .line 1659
    :pswitch_2
    iget-object v0, p0, Lcom/sillytavern/mobile/HomeActivity$openBackupMenu$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v0}, Lcom/sillytavern/mobile/HomeActivity;->access$openRestoreMenu(Lcom/sillytavern/mobile/HomeActivity;)V

    goto :goto_0

    .line 1658
    :pswitch_3
    iget-object v0, p0, Lcom/sillytavern/mobile/HomeActivity$openBackupMenu$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    const-string v1, "full"

    invoke-static {v0, v1}, Lcom/sillytavern/mobile/HomeActivity;->access$doBackup(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;)V

    goto :goto_0

    .line 1657
    :pswitch_4
    iget-object v0, p0, Lcom/sillytavern/mobile/HomeActivity$openBackupMenu$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    const-string v1, "data_config"

    invoke-static {v0, v1}, Lcom/sillytavern/mobile/HomeActivity;->access$doBackup(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;)V

    goto :goto_0

    .line 1656
    :pswitch_5
    iget-object v0, p0, Lcom/sillytavern/mobile/HomeActivity$openBackupMenu$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    const-string v1, "data"

    invoke-static {v0, v1}, Lcom/sillytavern/mobile/HomeActivity;->access$doBackup(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;)V

    .line 1663
    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
