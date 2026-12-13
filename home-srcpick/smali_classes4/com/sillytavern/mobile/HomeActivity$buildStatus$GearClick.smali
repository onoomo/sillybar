.class final Lcom/sillytavern/mobile/HomeActivity$buildStatus$GearClick;
.super Ljava/lang/Object;
.source "HomeActivity.kt"

# interfaces
.implements Landroid/view/View$OnClickListener;

# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sillytavern/mobile/HomeActivity;->buildStatus(Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

# instance fields
.field final synthetic this$0:Lcom/sillytavern/mobile/HomeActivity;

# direct methods
.method constructor <init>(Lcom/sillytavern/mobile/HomeActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/sillytavern/mobile/HomeActivity$buildStatus$GearClick;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 1
    .param p1, "v"    # Landroid/view/View;

    # [基础模式] 打开齿轮弹窗
    iget-object v0, p0, Lcom/sillytavern/mobile/HomeActivity$buildStatus$GearClick;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-virtual {v0}, Lcom/sillytavern/mobile/HomeActivity;->openBasicGearMenu()V

    return-void
.end method
