.class Lcom/sillytavern/mobile/SmoothHomeUI$1;
.super Ljava/lang/Object;
.source "SmoothHomeUI.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sillytavern/mobile/SmoothHomeUI;->build(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 89
    # getter for: Lcom/sillytavern/mobile/SmoothHomeUI;->sBody:Landroid/widget/LinearLayout;
    invoke-static {}, Lcom/sillytavern/mobile/SmoothHomeUI;->access$000()Landroid/widget/LinearLayout;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result p1

    if-eqz p1, :cond_c

    const/4 p1, 0x1

    goto :goto_d

    :cond_c
    const/4 p1, 0x0

    .line 90
    :goto_d
    # invokes: Lcom/sillytavern/mobile/SmoothHomeUI;->applyFold(Z)V
    invoke-static {p1}, Lcom/sillytavern/mobile/SmoothHomeUI;->access$100(Z)V

    .line 91
    const-string v0, "smooth_open"

    # invokes: Lcom/sillytavern/mobile/SmoothHomeUI;->setBool(Ljava/lang/String;Z)V
    invoke-static {v0, p1}, Lcom/sillytavern/mobile/SmoothHomeUI;->access$200(Ljava/lang/String;Z)V

    .line 92
    return-void
.end method
