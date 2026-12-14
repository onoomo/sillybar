.class Lcom/sillytavern/mobile/ApiListUI$1;
.super Ljava/lang/Object;
.source "ApiListUI.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sillytavern/mobile/ApiListUI;->show()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sillytavern/mobile/ApiListUI;

.field final synthetic val$detail:Landroid/widget/LinearLayout;

.field final synthetic val$fhead:Landroid/widget/TextView;

.field final synthetic val$isCur:Z

.field final synthetic val$name:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/sillytavern/mobile/ApiListUI;Landroid/widget/LinearLayout;Landroid/widget/TextView;Ljava/lang/String;Z)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 126
    iput-object p1, p0, Lcom/sillytavern/mobile/ApiListUI$1;->this$0:Lcom/sillytavern/mobile/ApiListUI;

    iput-object p2, p0, Lcom/sillytavern/mobile/ApiListUI$1;->val$detail:Landroid/widget/LinearLayout;

    iput-object p3, p0, Lcom/sillytavern/mobile/ApiListUI$1;->val$fhead:Landroid/widget/TextView;

    iput-object p4, p0, Lcom/sillytavern/mobile/ApiListUI$1;->val$name:Ljava/lang/String;

    iput-boolean p5, p0, Lcom/sillytavern/mobile/ApiListUI$1;->val$isCur:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 6

    .line 129
    iget-object p1, p0, Lcom/sillytavern/mobile/ApiListUI$1;->val$detail:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result p1

    const-string v0, "\uff08\u5f53\u524d\uff09"

    const-string v1, ""

    const/16 v2, 0x8

    if-ne p1, v2, :cond_39

    .line 130
    iget-object p1, p0, Lcom/sillytavern/mobile/ApiListUI$1;->val$detail:Landroid/widget/LinearLayout;

    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 131
    iget-object p1, p0, Lcom/sillytavern/mobile/ApiListUI$1;->val$fhead:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u25be  "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/sillytavern/mobile/ApiListUI$1;->val$name:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-boolean v3, p0, Lcom/sillytavern/mobile/ApiListUI$1;->val$isCur:Z

    if-eqz v3, :cond_2c

    goto :goto_2d

    :cond_2c
    move-object v0, v1

    :goto_2d
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_62

    .line 133
    :cond_39
    iget-object p1, p0, Lcom/sillytavern/mobile/ApiListUI$1;->val$detail:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 134
    iget-object p1, p0, Lcom/sillytavern/mobile/ApiListUI$1;->val$fhead:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u25b8  "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/sillytavern/mobile/ApiListUI$1;->val$name:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-boolean v3, p0, Lcom/sillytavern/mobile/ApiListUI$1;->val$isCur:Z

    if-eqz v3, :cond_56

    goto :goto_57

    :cond_56
    move-object v0, v1

    :goto_57
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 136
    :goto_62
    return-void
.end method
