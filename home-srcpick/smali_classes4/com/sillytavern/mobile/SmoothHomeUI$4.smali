.class Lcom/sillytavern/mobile/SmoothHomeUI$4;
.super Ljava/lang/Object;
.source "SmoothHomeUI.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sillytavern/mobile/SmoothHomeUI;->optionRow(Ljava/lang/String;[I[Ljava/lang/String;I)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$idx:I

.field final synthetic val$key:Ljava/lang/String;

.field final synthetic val$row:Landroid/widget/LinearLayout;

.field final synthetic val$vals:[I


# direct methods
.method constructor <init>(Ljava/lang/String;[IILandroid/widget/LinearLayout;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 264
    iput-object p1, p0, Lcom/sillytavern/mobile/SmoothHomeUI$4;->val$key:Ljava/lang/String;

    iput-object p2, p0, Lcom/sillytavern/mobile/SmoothHomeUI$4;->val$vals:[I

    iput p3, p0, Lcom/sillytavern/mobile/SmoothHomeUI$4;->val$idx:I

    iput-object p4, p0, Lcom/sillytavern/mobile/SmoothHomeUI$4;->val$row:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 267
    iget-object p1, p0, Lcom/sillytavern/mobile/SmoothHomeUI$4;->val$key:Ljava/lang/String;

    iget-object v0, p0, Lcom/sillytavern/mobile/SmoothHomeUI$4;->val$vals:[I

    iget v1, p0, Lcom/sillytavern/mobile/SmoothHomeUI$4;->val$idx:I

    aget v0, v0, v1

    # invokes: Lcom/sillytavern/mobile/SmoothHomeUI;->setInt(Ljava/lang/String;I)V
    invoke-static {p1, v0}, Lcom/sillytavern/mobile/SmoothHomeUI;->access$500(Ljava/lang/String;I)V

    .line 268
    # invokes: Lcom/sillytavern/mobile/SmoothHomeUI;->writeFlags()V
    invoke-static {}, Lcom/sillytavern/mobile/SmoothHomeUI;->access$400()V

    .line 269
    iget-object p1, p0, Lcom/sillytavern/mobile/SmoothHomeUI$4;->val$row:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/sillytavern/mobile/SmoothHomeUI$4;->val$key:Ljava/lang/String;

    # invokes: Lcom/sillytavern/mobile/SmoothHomeUI;->updateOptions(Landroid/widget/LinearLayout;Ljava/lang/String;)V
    invoke-static {p1, v0}, Lcom/sillytavern/mobile/SmoothHomeUI;->access$600(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 270
    return-void
.end method
