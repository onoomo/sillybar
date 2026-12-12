.class final Lcom/sillytavern/mobile/HomeActivity$buildLanSection$1;
.super Lkotlin/jvm/internal/Lambda;
.source "HomeActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sillytavern/mobile/HomeActivity;->buildLanSection(Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function0<",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0008\n\u0000\n\u0002\u0010\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n\u00a2\u0006\u0002\u0008\u0002"
    }
    d2 = {
        "<anonymous>",
        "",
        "invoke"
    }
    k = 0x3
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sillytavern/mobile/HomeActivity;


# direct methods
.method constructor <init>(Lcom/sillytavern/mobile/HomeActivity;)V
    .locals 1

    iput-object p1, p0, Lcom/sillytavern/mobile/HomeActivity$buildLanSection$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 1298
    invoke-virtual {p0}, Lcom/sillytavern/mobile/HomeActivity$buildLanSection$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 6

    .line 1298
    iget-object v0, p0, Lcom/sillytavern/mobile/HomeActivity$buildLanSection$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    # [输入法根因] 透明预热 MainActivity 压在首页之上并持有窗口焦点, 首页弹窗的 EditText
    # 拿不到输入焦点 -> 输入法被系统丢弃; 用户已验证"进酒馆再返回"后能输入, 因为返回时
    # onBackPressed 用 REORDER_TO_FRONT 把首页提到栈顶, 焦点回到首页。点击时主动做同样的事:
    # 先把首页提到栈顶让 MainActivity 让出焦点, 延迟 400ms 等焦点转移完成后再弹窗。
    new-instance v1, Landroid/content/Intent;

    const-class v2, Lcom/sillytavern/mobile/HomeActivity;

    invoke-direct {v1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v2, 0x20000

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {v0, v1}, Lcom/sillytavern/mobile/HomeActivity;->startActivity(Landroid/content/Intent;)V

    # 延迟弹窗, 等窗口焦点从 MainActivity 转移到首页完成
    new-instance v1, Lcom/sillytavern/mobile/LanMenuOpener;

    invoke-direct {v1, v0}, Lcom/sillytavern/mobile/LanMenuOpener;-><init>(Lcom/sillytavern/mobile/HomeActivity;)V

    invoke-virtual {v0}, Lcom/sillytavern/mobile/HomeActivity;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v3

    const-wide/16 v4, 0x190

    invoke-virtual {v3, v1, v4, v5}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
