.class Lcom/sillytavern/mobile/DataFoldUI$1;
.super Ljava/lang/Object;
.source "DataFoldUI.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sillytavern/mobile/DataFoldUI;->build(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 79
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 82
    # getter for: Lcom/sillytavern/mobile/DataFoldUI;->dBody:Landroid/widget/LinearLayout;
    invoke-static {}, Lcom/sillytavern/mobile/DataFoldUI;->access$000()Landroid/widget/LinearLayout;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result p1

    if-eqz p1, :cond_c

    const/4 p1, 0x1

    goto :goto_d

    :cond_c
    const/4 p1, 0x0

    .line 83
    :goto_d
    # invokes: Lcom/sillytavern/mobile/DataFoldUI;->applyFold(Z)V
    invoke-static {p1}, Lcom/sillytavern/mobile/DataFoldUI;->access$100(Z)V

    .line 84
    const-string v0, "ui_data_open"

    # invokes: Lcom/sillytavern/mobile/DataFoldUI;->setBool(Ljava/lang/String;Z)V
    invoke-static {v0, p1}, Lcom/sillytavern/mobile/DataFoldUI;->access$200(Ljava/lang/String;Z)V

    .line 85
    return-void
.end method
