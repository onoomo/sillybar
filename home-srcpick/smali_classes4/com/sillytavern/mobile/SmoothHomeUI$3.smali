.class Lcom/sillytavern/mobile/SmoothHomeUI$3;
.super Ljava/lang/Object;
.source "SmoothHomeUI.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sillytavern/mobile/SmoothHomeUI;->switchBlock(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$key:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 221
    iput-object p1, p0, Lcom/sillytavern/mobile/SmoothHomeUI$3;->val$key:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .registers 3

    .line 224
    iget-object p1, p0, Lcom/sillytavern/mobile/SmoothHomeUI$3;->val$key:Ljava/lang/String;

    # invokes: Lcom/sillytavern/mobile/SmoothHomeUI;->setBool(Ljava/lang/String;Z)V
    invoke-static {p1, p2}, Lcom/sillytavern/mobile/SmoothHomeUI;->access$200(Ljava/lang/String;Z)V

    .line 225
    # invokes: Lcom/sillytavern/mobile/SmoothHomeUI;->writeFlags()V
    invoke-static {}, Lcom/sillytavern/mobile/SmoothHomeUI;->access$400()V

    .line 226
    return-void
.end method
