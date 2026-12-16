.class Lcom/sillytavern/mobile/SmoothHomeUI$4;
.super Ljava/lang/Object;
.source "SmoothHomeUI.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sillytavern/mobile/SmoothHomeUI;->showPicker(Ljava/lang/String;Ljava/lang/String;Landroid/widget/TextView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$fn:[Ljava/lang/String;

.field final synthetic val$key:Ljava/lang/String;

.field final synthetic val$label:Ljava/lang/String;

.field final synthetic val$tv:Landroid/widget/TextView;

.field final synthetic val$vals:[I


# direct methods
.method constructor <init>(Ljava/lang/String;[ILandroid/widget/TextView;Ljava/lang/String;[Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 197
    iput-object p1, p0, Lcom/sillytavern/mobile/SmoothHomeUI$4;->val$key:Ljava/lang/String;

    iput-object p2, p0, Lcom/sillytavern/mobile/SmoothHomeUI$4;->val$vals:[I

    iput-object p3, p0, Lcom/sillytavern/mobile/SmoothHomeUI$4;->val$tv:Landroid/widget/TextView;

    iput-object p4, p0, Lcom/sillytavern/mobile/SmoothHomeUI$4;->val$label:Ljava/lang/String;

    iput-object p5, p0, Lcom/sillytavern/mobile/SmoothHomeUI$4;->val$fn:[Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 7

    .line 200
    const-string v0, "\uff1a"

    iget-object v1, p0, Lcom/sillytavern/mobile/SmoothHomeUI$4;->val$key:Ljava/lang/String;

    iget-object v2, p0, Lcom/sillytavern/mobile/SmoothHomeUI$4;->val$vals:[I

    aget v2, v2, p2

    # invokes: Lcom/sillytavern/mobile/SmoothHomeUI;->setInt(Ljava/lang/String;I)V
    invoke-static {v1, v2}, Lcom/sillytavern/mobile/SmoothHomeUI;->access$400(Ljava/lang/String;I)V

    .line 201
    # invokes: Lcom/sillytavern/mobile/SmoothHomeUI;->writeFlags()V
    invoke-static {}, Lcom/sillytavern/mobile/SmoothHomeUI;->access$300()V

    .line 202
    :try_start_e
    iget-object v1, p0, Lcom/sillytavern/mobile/SmoothHomeUI$4;->val$tv:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/sillytavern/mobile/SmoothHomeUI$4;->val$label:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/sillytavern/mobile/SmoothHomeUI$4;->val$fn:[Ljava/lang/String;

    aget-object v3, v3, p2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_2e
    .catchall {:try_start_e .. :try_end_2e} :catchall_2f

    goto :goto_30

    :catchall_2f
    move-exception v1

    .line 203
    :goto_30
    # getter for: Lcom/sillytavern/mobile/SmoothHomeUI;->act:Landroid/app/Activity;
    invoke-static {}, Lcom/sillytavern/mobile/SmoothHomeUI;->access$500()Landroid/app/Activity;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/sillytavern/mobile/SmoothHomeUI$4;->val$label:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/sillytavern/mobile/SmoothHomeUI$4;->val$fn:[Ljava/lang/String;

    aget-object p2, v2, p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    invoke-static {v1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p2

    invoke-virtual {p2}, Landroid/widget/Toast;->show()V

    .line 204
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 205
    return-void
.end method
