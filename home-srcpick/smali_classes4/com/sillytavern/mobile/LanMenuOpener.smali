.class public final Lcom/sillytavern/mobile/LanMenuOpener;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;


# [输入法] 透明预热 MainActivity(:node) 常驻在首页之上并持有窗口焦点,
# 首页 HomeActivity 处于 paused, 其弹窗里的 EditText 拿不到输入焦点, 输入法被系统丢弃。
# 用户已验证: "进入酒馆后返回首页"再输入是正常的 —— 因为返回时 onBackPressed 用
# REORDER_TO_FRONT 把首页提到栈顶, 焦点回到首页。这里延迟到焦点转移完成后再弹窗,
# 复现同一状态, 不依赖 SHOW_FORCED / 反复重试之类输入法 hack。
.field private final act:Lcom/sillytavern/mobile/HomeActivity;


.method public constructor <init>(Lcom/sillytavern/mobile/HomeActivity;)V
    .locals 0
    .param p1, "act"    # Lcom/sillytavern/mobile/HomeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/sillytavern/mobile/LanMenuOpener;->act:Lcom/sillytavern/mobile/HomeActivity;

    return-void
.end method


.method public final run()V
    .locals 1

    iget-object v0, p0, Lcom/sillytavern/mobile/LanMenuOpener;->act:Lcom/sillytavern/mobile/HomeActivity;

    if-nez v0, :cond_open

    return-void

    :cond_open
    invoke-static {v0}, Lcom/sillytavern/mobile/HomeActivity;->access$openLanMenu(Lcom/sillytavern/mobile/HomeActivity;)V

    return-void
.end method
