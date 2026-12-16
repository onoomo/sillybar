.class Lcom/sillytavern/mobile/SmoothHomeUI$2;
.super Ljava/lang/Object;
.source "SmoothHomeUI.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sillytavern/mobile/SmoothHomeUI;->pickerRow(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$key:Ljava/lang/String;

.field final synthetic val$label:Ljava/lang/String;

.field final synthetic val$tv:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Landroid/widget/TextView;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 117
    iput-object p1, p0, Lcom/sillytavern/mobile/SmoothHomeUI$2;->val$key:Ljava/lang/String;

    iput-object p2, p0, Lcom/sillytavern/mobile/SmoothHomeUI$2;->val$label:Ljava/lang/String;

    iput-object p3, p0, Lcom/sillytavern/mobile/SmoothHomeUI$2;->val$tv:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 119
    iget-object p1, p0, Lcom/sillytavern/mobile/SmoothHomeUI$2;->val$key:Ljava/lang/String;

    iget-object v0, p0, Lcom/sillytavern/mobile/SmoothHomeUI$2;->val$label:Ljava/lang/String;

    iget-object v1, p0, Lcom/sillytavern/mobile/SmoothHomeUI$2;->val$tv:Landroid/widget/TextView;

    # invokes: Lcom/sillytavern/mobile/SmoothHomeUI;->showPicker(Ljava/lang/String;Ljava/lang/String;Landroid/widget/TextView;)V
    invoke-static {p1, v0, v1}, Lcom/sillytavern/mobile/SmoothHomeUI;->access$100(Ljava/lang/String;Ljava/lang/String;Landroid/widget/TextView;)V

    return-void
.end method
