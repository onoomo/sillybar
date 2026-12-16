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

    .line 93
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 95
    # invokes: Lcom/sillytavern/mobile/SmoothHomeUI;->recommend()V
    invoke-static {}, Lcom/sillytavern/mobile/SmoothHomeUI;->access$000()V

    return-void
.end method
