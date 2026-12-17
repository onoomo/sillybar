.class public final Lcom/sillytavern/mobile/HomeActivity$ReadyDelay;
.super Ljava/lang/Object;
.source "HomeActivity.kt"


# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sillytavern/mobile/HomeActivity$startBootPolling$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ReadyDelay"
.end annotation


# instance fields
.field private prevMb:J

.field private sampleCount:I

.field private stableCount:I

.field private readyPending:I

# [v1.9.21] 累计观察到的 >3MB 内存波动次数（>=2 才允许认定平稳，证明前端真的在加载）
.field private sawChange:I

# [v1.9.25] 启动基线内存（首次采样值）。用于按"相对基线的累计偏离"识别渐进加载，
# 取代原"相邻采样跳变>3MB"——后者无法捕获渐进上涨，导致 sawChange 卡在门槛下不放行。
.field private baseMb:J

.field final synthetic $st:Lorg/json/JSONObject;

.field final synthetic this$0:Lcom/sillytavern/mobile/HomeActivity;


# direct methods
.method public constructor <init>(Lcom/sillytavern/mobile/HomeActivity;Lorg/json/JSONObject;)V
    .locals 3
    .param p1, "activity"    # Lcom/sillytavern/mobile/HomeActivity;
    .param p2, "st"    # Lorg/json/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/sillytavern/mobile/HomeActivity$ReadyDelay;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    iput-object p2, p0, Lcom/sillytavern/mobile/HomeActivity$ReadyDelay;->$st:Lorg/json/JSONObject;

    # v0 = int（两个计数值）；v1/v2 = long（prevMb），严格分开
    const/4 v0, 0x0

    iput v0, p0, Lcom/sillytavern/mobile/HomeActivity$ReadyDelay;->sampleCount:I

    iput v0, p0, Lcom/sillytavern/mobile/HomeActivity$ReadyDelay;->stableCount:I

    # readyPending / sawChange 默认 false（v0 此时仍为 0）
    iput v0, p0, Lcom/sillytavern/mobile/HomeActivity$ReadyDelay;->readyPending:I

    iput v0, p0, Lcom/sillytavern/mobile/HomeActivity$ReadyDelay;->sawChange:I

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/sillytavern/mobile/HomeActivity$ReadyDelay;->prevMb:J

    # [v1.9.25] baseMb 基线初始化为 0，首次采样时置为当时内存
    iput-wide v1, p0, Lcom/sillytavern/mobile/HomeActivity$ReadyDelay;->baseMb:J

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 15

    # ============ 寄存器类型分区（严禁跨区复用）============
    #   v0      : object  home（全程不变）
    #   v1      : int     bootTickerRunning
    #   v2 /v3  : long    curMb
    #   v4 /v5  : long    prevMb
    #   v6 /v7  : long    diff
    #   v8 /v9  : long    临时常量（0 / 3 / 500ms）
    #   v10     : int     sampleCount
    #   v11     : int     stableCount
    #   v12     : int     临时 int 常量（3 / 20 / 0 / 1）
    #   v13     : object  临时控件（TextView / Button / Handler）
    #   v14     : object  临时字符串（CharSequence）
    #   p0=v15  : object  this（Runnable）；v1 守卫后释放，复用为 cmp-long 结果
    # 上一版 VerifyError：iget-wide v4 占 v4/v5，随后把 v5 当 int 用 →
    # v5 同时是 Long(Low Half) 和 Integer，被 verifier 拒绝。本版按上表隔离。

    # ---- 守卫：已停止/重启则不切换 ----
    iget-object v0, p0, Lcom/sillytavern/mobile/HomeActivity$ReadyDelay;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v0}, Lcom/sillytavern/mobile/HomeActivity;->access$getBootTickerRunning$p(Lcom/sillytavern/mobile/HomeActivity;)Z

    move-result v1

    # 守卫：bootTickerRunning==false（已停止/重启）才放弃切换。
    # 上一版误写为 if-nez（运行时返回、停止时执行），方向颠倒导致
    # 正常冷启动后 run() 每次首行即返回，永不采样/调度 → 永久卡「准备中」。
    if-eqz v1, :cond_done

    # ---- [前端数据就绪信号] 优先检查 runtimeBase/data_ready.flag ----
    # 酒馆前端在 APP_READY（firstLoadInit 含 getCharacters 全部完成）后由 JS 桥
    # 写此标记。检测到即立即放行：快手机数据 1~2 秒就绪就进，无需等满固定延迟；
    # 未检测到则继续走下面的内存稳定判定 + 固定延迟 + 超时兜底。
    # 用 v13(File)/v14(HomeActivity) 临时寄存器，此段在采样前，不与 long 区冲突。
    # [修复 v1.9.18] 原为 if-nez，方向写反：文件"存在"反而跳去等内存、"不存在"反而放行，
    # 与意图相反，导致数据未就绪就放行(空框架)。改为 if-eqz：文件不存在(v13=0)才跳到
    # cond_readyflag_absent 采样；文件存在(v13!=0)则顺序 goto cond_set_ready 立即放行。
    new-instance v13, Ljava/io/File;

    iget-object v14, p0, Lcom/sillytavern/mobile/HomeActivity$ReadyDelay;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v14}, Lcom/sillytavern/mobile/HomeActivity;->access$getRuntimeBase$p(Lcom/sillytavern/mobile/HomeActivity;)Ljava/io/File;

    move-result-object v14

    const-string v12, "data_ready.flag"

    invoke-direct {v13, v14, v12}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v13}, Ljava/io/File;->isFile()Z

    move-result v13

    # [v1.9.24] 不再凭 data_ready.flag 直接放行：实测前端 APP_READY（欢迎页渲染）
    # 触发时角色数据仍在后台加载（内存随后还会明显上涨），flag 捷径会绕过
    # "2次波动+2次平稳+800ms复核"判定，导致"没2次平稳就准备好"、点进去空框架。
    # 现统一：无论 flag 是否存在，都必须走下面的内存平稳判定才放行。
    goto :cond_readyflag_absent

    :cond_readyflag_absent

    # ---- [稳定后延迟500ms] 若已进入 pending，本次调度到期直接切换 ----
    # 用独立 int 寄存器 v11，避免与守卫 boolean 的 v1 混型
    iget v11, p0, Lcom/sillytavern/mobile/HomeActivity$ReadyDelay;->readyPending:I

    if-eqz v11, :cond_begin_sample

    # [v1.9.22] pending 到期不直接放行，先复核这 800ms 内内存是否真的平稳
    goto :cond_pending_recheck

    :cond_begin_sample
    # ---- curMb → v2/v3 ----
    invoke-static {v0}, Lcom/sillytavern/mobile/HomeActivity;->access$memoryMb(Lcom/sillytavern/mobile/HomeActivity;)J

    move-result-wide v2

    # ---- prevMb → v4/v5 ----
    iget-wide v4, p0, Lcom/sillytavern/mobile/HomeActivity$ReadyDelay;->prevMb:J

    # ---- sampleCount → v10 ----
    iget v10, p0, Lcom/sillytavern/mobile/HomeActivity$ReadyDelay;->sampleCount:I

    # 首次采样无参照 → 不计稳定
    if-eqz v10, :cond_first

    # ---- diff = abs(cur - prev) → v6/v7 ----
    sub-long v6, v2, v4

    const-wide/16 v8, 0x0

    cmp-long v1, v6, v8

    # [修复 v1.9.26] 原为 if-gez：差值>=0 时反而去取负，导致 diff 恒 <=0，
    # 相邻波动永远被判"平稳"，cond_changed 永不进入。正确：差值为负才取负。
    if-lez v1, :cond_abs_neg

    goto :cond_abs_done

    :cond_abs_neg
    neg-long v6, v6

    :cond_abs_done
    # ---- [v1.9.25] 相对启动基线的偏离，识别"渐进加载" ----
    # 渐进上涨(188→190→194→195)每次相邻 diff<3MB，旧逻辑看不到波动、sawChange
    # 永远卡在门槛下 → 稳定了也不放行。改用：dev=abs(curMb - baseMb)，
    # 只要相对基线累计偏离 >=1MB 即视为"前端确实加载过"，把 sawChange 置为达标(2)。
    # v4/v5 复用存 baseMb（prevMb 已在 sub-long 用完）；v8/v9 存 dev。
    iget-wide v4, p0, Lcom/sillytavern/mobile/HomeActivity$ReadyDelay;->baseMb:J

    sub-long v8, v2, v4

    const-wide/16 v4, 0x0

    cmp-long v1, v8, v4

    # [修复 v1.9.26] 原为 if-gez：差值为正时反而取负，dev 恒 <=0，基线偏离判定失效。
    # 正确：差值为负才取负。
    if-ltz v1, :cond_dev_neg

    goto :cond_dev_done

    :cond_dev_neg
    neg-long v8, v8

    :cond_dev_done
    # [v1.9.28] dev(v8) >= 1MB ?（原为 4MB）
    # 阈值放宽到 1MB：只要内存相对启动基线有过 1MB 以上的偏离，就确认前端确实
    # 加载过数据，不要求大幅波动。配合"1 次平稳 + 0.8 秒到期复核"仍能挡住
    # 前端尚未开始的假平稳（内存完全不动时 dev≈0）。
    const/16 v12, 0x1

    int-to-long v4, v12

    cmp-long v1, v8, v4

    # [修复 v1.9.26] 原为 if-gez：dev>=阈值（真加载）反而跳过置位，dev<阈值（假平稳）
    # 反而去置位，方向完全颠倒。正确：dev<阈值 才跳过置位，dev>=阈值 落到 cond_loaded。
    if-ltz v1, :cond_check_adjacent

    :cond_loaded
    # 相对基线偏离已达阈值(1MB)：确认前端加载过，sawChange 置达标(2)，已达标则跳过
    iget v11, p0, Lcom/sillytavern/mobile/HomeActivity$ReadyDelay;->sawChange:I

    const/4 v12, 0x2

    if-ge v11, v12, :cond_check_adjacent

    const/4 v11, 0x2

    iput v11, p0, Lcom/sillytavern/mobile/HomeActivity$ReadyDelay;->sawChange:I

    :cond_check_adjacent
    # ---- 相邻阈值 3MB → v8/v9（重算，v8 上面被 dev 占用）----
    const/16 v12, 0x3

    int-to-long v8, v12

    cmp-long v1, v6, v8

    # diff>3MB → 本轮在明显变化：cond_changed（清零平稳计数）
    if-gtz v1, :cond_changed

    :cond_stable
    # diff<=3MB（平稳）。但只有"先累计观察到 >=2 次波动"之后的平稳才算数；
    # 否则是前端尚未开始加载的"假平稳"，直接放行就是"正在初始化"空框架(图1)。
    iget v11, p0, Lcom/sillytavern/mobile/HomeActivity$ReadyDelay;->sawChange:I

    const/4 v12, 0x2

    if-lt v11, v12, :cond_no_change_yet

    iget v11, p0, Lcom/sillytavern/mobile/HomeActivity$ReadyDelay;->stableCount:I

    add-int/lit8 v11, v11, 0x1

    iput v11, p0, Lcom/sillytavern/mobile/HomeActivity$ReadyDelay;->stableCount:I

    goto :cond_record

    :cond_changed
    # [v1.9.25] 相邻 diff>3MB：本轮仍在明显变化，清零平稳计数即可。
    # sawChange 改为纯"是否确认加载"标志（0/2），由基线偏离判定，此处不再累加。
    const/4 v11, 0x0

    iput v11, p0, Lcom/sillytavern/mobile/HomeActivity$ReadyDelay;->stableCount:I

    goto :cond_record

    :cond_no_change_yet
    # 还没观察到内存变化 → 前端多半还没开始加载，这次"平稳"不计入就绪
    const/4 v11, 0x0

    iput v11, p0, Lcom/sillytavern/mobile/HomeActivity$ReadyDelay;->stableCount:I

    goto :cond_record

    :cond_first
    # [v1.9.25] 首次采样：把当前内存记为启动基线 baseMb（v2/v3=curMb）
    iput-wide v2, p0, Lcom/sillytavern/mobile/HomeActivity$ReadyDelay;->baseMb:J

    const/4 v11, 0x0

    iput v11, p0, Lcom/sillytavern/mobile/HomeActivity$ReadyDelay;->stableCount:I

    :cond_record
    # ---- 记录本次采样 ----
    iput-wide v2, p0, Lcom/sillytavern/mobile/HomeActivity$ReadyDelay;->prevMb:J

    add-int/lit8 v10, v10, 0x1

    iput v10, p0, Lcom/sillytavern/mobile/HomeActivity$ReadyDelay;->sampleCount:I

    # ---- [v1.9.31] 连续 2 轮采样（每轮 500ms）平稳即达标，达标后无延迟直接放行 ----
    # 首次采样仅建立 prevMb 参照、不计稳定。之后波动在阈值内即 stableCount+1，
    # 累计到 2 次连续平稳就立即开放"进入酒馆"，不再走 0.8 秒 pending 延迟与到期复核。
    # 中途只要出现一次 >3MB 波动，stableCount 立即清零重来。
    # 加载确认仍要求相对启动基线偏离 >=1MB，避免前端尚未开始的假平稳直接放行。
    # 3MB 波动阈值本身不变。
    iget v11, p0, Lcom/sillytavern/mobile/HomeActivity$ReadyDelay;->stableCount:I

    const/4 v12, 0x2

    if-lt v11, v12, :cond_check_timeout

    # [v1.9.30] 达标不再进入 pending 延迟，直接切换为"已就绪"
    goto :cond_set_ready

    :cond_pending_recheck
    # [v1.9.22] 800ms 到期后复核：这段时间内内存是否真的平稳。
    # 若期间又发生 >3MB 波动（前端还在加载角色数据），作废本次 pending，
    # 重新等待"波动后再平稳"，杜绝"还没平稳就放行"导致的初始化空框架(图1)。
    # 采样当前内存
    invoke-static {v0}, Lcom/sillytavern/mobile/HomeActivity;->access$memoryMb(Lcom/sillytavern/mobile/HomeActivity;)J

    move-result-wide v2

    # 与进入 pending 时的基线内存比较（prevMb 在 cond_record 已更新）
    iget-wide v4, p0, Lcom/sillytavern/mobile/HomeActivity$ReadyDelay;->prevMb:J

    sub-long v6, v2, v4

    const-wide/16 v8, 0x0

    cmp-long v1, v6, v8

    # [修复 v1.9.26] 原为 if-gez：差值为正时反而取负，复核用的 diff 恒 <=0。
    if-ltz v1, :cond_pr_abs_neg

    goto :cond_pr_abs_done

    :cond_pr_abs_neg
    neg-long v6, v6

    :cond_pr_abs_done
    const/16 v12, 0x3

    int-to-long v8, v12

    cmp-long v1, v6, v8

    # [修复 v1.9.26] 原为 if-gtz，方向写反：diff>3MB（又波动）反而跳去放行、
    # diff<=3MB（真平稳）反而撤销 pending 重等 —— 这会让"稳定了也进不去"：
    # 每次达标进 pending，到期复核发现平稳→撤销→清零→再达标→再撤销，无限循环，
    # 20 秒超时也永远走不到（超时只在 stableCount<2 时检查）。
    # 正确：diff<=3MB（平稳）才放行；diff>3MB（又波动）顺序落到下面撤销重等。
    if-lez v1, :cond_set_ready

    # diff>3MB：期间又波动 → 撤销 pending，重新等平稳
    const/4 v11, 0x0

    iput v11, p0, Lcom/sillytavern/mobile/HomeActivity$ReadyDelay;->readyPending:I

    # [v1.9.25] 复核期间又波动：清零 stableCount 重新等；sawChange(加载确认)保留
    const/4 v11, 0x0

    iput v11, p0, Lcom/sillytavern/mobile/HomeActivity$ReadyDelay;->stableCount:I

    # 更新基线内存
    iput-wide v2, p0, Lcom/sillytavern/mobile/HomeActivity$ReadyDelay;->prevMb:J

    # 回到 500ms 后再采样
    goto :cond_wait

    :cond_set_ready
    # 标题
    invoke-static {v0}, Lcom/sillytavern/mobile/HomeActivity;->access$getStatusTitle$p(Lcom/sillytavern/mobile/HomeActivity;)Landroid/widget/TextView;

    move-result-object v13

    if-eqz v13, :cond_title_done

    const-string v14, "\u5df2\u5c31\u7eea \u00b7 \u70b9\u8fdb\u5165\u542f\u52a8"

    check-cast v14, Ljava/lang/CharSequence;

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_title_done
    # 按钮
    invoke-static {v0}, Lcom/sillytavern/mobile/HomeActivity;->access$getEnterBtn$p(Lcom/sillytavern/mobile/HomeActivity;)Landroid/widget/Button;

    move-result-object v13

    if-eqz v13, :cond_done

    const-string v14, "\u8fdb\u5165\u9152\u9986"

    check-cast v14, Ljava/lang/CharSequence;

    invoke-virtual {v13, v14}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/4 v12, 0x1

    invoke-virtual {v13, v12}, Landroid/widget/Button;->setEnabled(Z)V

    return-void

    :cond_check_timeout
    # [v1.9.41] 采样间隔 500ms，10 次约 5 秒仍不稳定 → 强制放行
    # 原 40 次(20秒)过长：本次启动内存增量达不到 1MB 门槛时，内存已平稳却
    # 卡在 sawChange 上一直不放行，只能干等满 20 秒，造成"时长忽长忽短"。
    # 压到 10 次(约5秒)：真实平稳仍在 2~3 秒快速放行，最长不再超过约 5 秒。
    const/16 v12, 0xa

    if-lt v10, v12, :cond_wait

    # [v1.9.30] 超时兜底同样无延迟直接放行
    goto :cond_set_ready

    :cond_to_pending
    # [动态就绪版] 内存已稳定但前端就绪信号未到时的兜底：延迟 800ms 再切换。
    # 正常快机由 data_ready.flag 信号在 1~2 秒直接放行，不会走到这段延迟。
    const/4 v12, 0x1

    iput v12, p0, Lcom/sillytavern/mobile/HomeActivity$ReadyDelay;->readyPending:I

    invoke-static {v0}, Lcom/sillytavern/mobile/HomeActivity;->access$getBootHandler$p(Lcom/sillytavern/mobile/HomeActivity;)Landroid/os/Handler;

    move-result-object v13

    const-wide/16 v8, 0x320

    invoke-virtual {v13, p0, v8, v9}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_wait
    # ---- 未稳定：500ms 后再采样（v1.9.31，2 轮 × 500ms）----
    invoke-static {v0}, Lcom/sillytavern/mobile/HomeActivity;->access$getBootHandler$p(Lcom/sillytavern/mobile/HomeActivity;)Landroid/os/Handler;

    move-result-object v13

    const-wide/16 v8, 0x1f4

    invoke-virtual {v13, p0, v8, v9}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_done
    return-void
.end method
