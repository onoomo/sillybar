.class Lcom/sillytavern/mobile/CharListUI$1;
.super Ljava/lang/Object;
.source "CharListUI.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sillytavern/mobile/CharListUI;->show()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sillytavern/mobile/CharListUI;

.field final synthetic val$ctitle:Ljava/lang/String;

.field final synthetic val$detail:Landroid/widget/LinearLayout;

.field final synthetic val$ftitle:Ljava/lang/String;

.field final synthetic val$head:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/sillytavern/mobile/CharListUI;Landroid/widget/LinearLayout;Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 111
    iput-object p1, p0, Lcom/sillytavern/mobile/CharListUI$1;->this$0:Lcom/sillytavern/mobile/CharListUI;

    iput-object p2, p0, Lcom/sillytavern/mobile/CharListUI$1;->val$detail:Landroid/widget/LinearLayout;

    iput-object p3, p0, Lcom/sillytavern/mobile/CharListUI$1;->val$head:Landroid/widget/TextView;

    iput-object p4, p0, Lcom/sillytavern/mobile/CharListUI$1;->val$ftitle:Ljava/lang/String;

    iput-object p5, p0, Lcom/sillytavern/mobile/CharListUI$1;->val$ctitle:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 113
    iget-object p1, p0, Lcom/sillytavern/mobile/CharListUI$1;->val$detail:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result p1

    const/16 v0, 0x8

    if-ne p1, v0, :cond_18

    .line 114
    iget-object p1, p0, Lcom/sillytavern/mobile/CharListUI$1;->val$detail:Landroid/widget/LinearLayout;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 115
    iget-object p1, p0, Lcom/sillytavern/mobile/CharListUI$1;->val$head:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/sillytavern/mobile/CharListUI$1;->val$ftitle:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_24

    .line 117
    :cond_18
    iget-object p1, p0, Lcom/sillytavern/mobile/CharListUI$1;->val$detail:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 118
    iget-object p1, p0, Lcom/sillytavern/mobile/CharListUI$1;->val$head:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/sillytavern/mobile/CharListUI$1;->val$ctitle:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 120
    :goto_24
    return-void
.end method
