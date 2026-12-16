.class Lcom/sillytavern/mobile/CharAlbumImport$2;
.super Ljava/lang/Object;
.source "CharAlbumImport.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sillytavern/mobile/CharAlbumImport;->promptUrl(Landroid/app/Activity;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$et:Landroid/widget/EditText;

.field final synthetic val$runtimePath:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/widget/EditText;Landroid/app/Activity;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 90
    iput-object p1, p0, Lcom/sillytavern/mobile/CharAlbumImport$2;->val$et:Landroid/widget/EditText;

    iput-object p2, p0, Lcom/sillytavern/mobile/CharAlbumImport$2;->val$act:Landroid/app/Activity;

    iput-object p3, p0, Lcom/sillytavern/mobile/CharAlbumImport$2;->val$runtimePath:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    .line 93
    iget-object p1, p0, Lcom/sillytavern/mobile/CharAlbumImport$2;->val$et:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 94
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    const/4 v0, 0x0

    if-nez p2, :cond_21

    .line 95
    iget-object p1, p0, Lcom/sillytavern/mobile/CharAlbumImport$2;->val$act:Landroid/app/Activity;

    const-string p2, "\u8bf7\u8f93\u5165\u7f51\u5740"

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 96
    return-void

    .line 98
    :cond_21
    iget-object p2, p0, Lcom/sillytavern/mobile/CharAlbumImport$2;->val$act:Landroid/app/Activity;

    const-string v1, "\u6b63\u5728\u4e0b\u8f7d\u89d2\u8272\u5361\u2026"

    invoke-static {p2, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p2

    invoke-virtual {p2}, Landroid/widget/Toast;->show()V

    .line 99
    new-instance p2, Ljava/lang/Thread;

    new-instance v0, Lcom/sillytavern/mobile/CharAlbumImport$2$1;

    invoke-direct {v0, p0, p1}, Lcom/sillytavern/mobile/CharAlbumImport$2$1;-><init>(Lcom/sillytavern/mobile/CharAlbumImport$2;Ljava/lang/String;)V

    invoke-direct {p2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 122
    invoke-virtual {p2}, Ljava/lang/Thread;->start()V

    .line 123
    return-void
.end method
