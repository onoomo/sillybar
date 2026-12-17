.class public final Lcom/sillytavern/mobile/HomeActivity$startBootPolling$1;
.super Ljava/lang/Object;
.source "HomeActivity.kt"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sillytavern/mobile/HomeActivity;->startBootPolling()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000f\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H\u0016"
    }
    d2 = {
        "com/sillytavern/mobile/HomeActivity$startBootPolling$1",
        "Ljava/lang/Runnable;",
        "run",
        ""
    }
    k = 0x1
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
    .locals 0
    .param p1, "$receiver"    # Lcom/sillytavern/mobile/HomeActivity;

    iput-object p1, p0, Lcom/sillytavern/mobile/HomeActivity$startBootPolling$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    .line 1112
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 22

    .line 1114
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/sillytavern/mobile/HomeActivity$startBootPolling$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v1}, Lcom/sillytavern/mobile/HomeActivity;->access$getBootPolling$p(Lcom/sillytavern/mobile/HomeActivity;)Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    .line 1115
    :cond_0
    iget-object v1, v0, Lcom/sillytavern/mobile/HomeActivity$startBootPolling$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v1}, Lcom/sillytavern/mobile/HomeActivity;->access$getBootAttempts$p(Lcom/sillytavern/mobile/HomeActivity;)I

    move-result v2

    const/4 v3, 0x1

    add-int/2addr v2, v3

    invoke-static {v1, v2}, Lcom/sillytavern/mobile/HomeActivity;->access$setBootAttempts$p(Lcom/sillytavern/mobile/HomeActivity;I)V

    .line 1116
    iget-object v1, v0, Lcom/sillytavern/mobile/HomeActivity$startBootPolling$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v1}, Lcom/sillytavern/mobile/HomeActivity;->access$readBootStatus(Lcom/sillytavern/mobile/HomeActivity;)Lorg/json/JSONObject;

    move-result-object v1

    .line 1119
    .local v1, "st":Lorg/json/JSONObject;
    const-string v2, "port"

    const/16 v4, 0x1ffe

    invoke-virtual {v1, v2, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    .line 1120
    .local v2, "probePort":I
    iget-object v4, v0, Lcom/sillytavern/mobile/HomeActivity$startBootPolling$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v4}, Lcom/sillytavern/mobile/HomeActivity;->access$getBridge$p(Lcom/sillytavern/mobile/HomeActivity;)Lcom/sillytavern/mobile/BackupBridge;

    move-result-object v4

    if-eqz v4, :cond_1

    invoke-virtual {v4, v2}, Lcom/sillytavern/mobile/BackupBridge;->probeAsync(I)V

    .line 1123
    :cond_1
    iget-object v4, v0, Lcom/sillytavern/mobile/HomeActivity$startBootPolling$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v4}, Lcom/sillytavern/mobile/HomeActivity;->access$getDownloadInProgress$p(Lcom/sillytavern/mobile/HomeActivity;)Z

    move-result v4

    const/4 v5, 0x0

    if-nez v4, :cond_4

    .line 1124
    const-string v4, "ready"

    invoke-virtual {v1, v4, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    if-eq v4, v3, :cond_3

    iget-object v4, v0, Lcom/sillytavern/mobile/HomeActivity$startBootPolling$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v4}, Lcom/sillytavern/mobile/HomeActivity;->access$getBridge$p(Lcom/sillytavern/mobile/HomeActivity;)Lcom/sillytavern/mobile/BackupBridge;

    move-result-object v4

    if-eqz v4, :cond_2

    invoke-virtual {v4}, Lcom/sillytavern/mobile/BackupBridge;->probeReady()Z

    move-result v4

    if-ne v4, v3, :cond_2

    move v4, v3

    goto :goto_0

    :cond_2
    move v4, v5

    :goto_0
    if-eqz v4, :cond_4

    :cond_3
    move v4, v3

    goto :goto_1

    :cond_4
    move v4, v5

    .line 1123
    :goto_1
    nop

    .line 1130
    .local v4, "backendReady":Z
    const-wide/16 v6, 0x0

    const-string v8, "\u8fdb\u5165\u9152\u9986"

    const/high16 v9, 0x40a00000    # 5.0f

    const/16 v10, 0x8

    if-eqz v4, :cond_c

    .line 1131
    iget-object v11, v0, Lcom/sillytavern/mobile/HomeActivity$startBootPolling$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v11, v5}, Lcom/sillytavern/mobile/HomeActivity;->access$setBootPolling$p(Lcom/sillytavern/mobile/HomeActivity;Z)V

    .line 1132
    iget-object v11, v0, Lcom/sillytavern/mobile/HomeActivity$startBootPolling$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v11, v3}, Lcom/sillytavern/mobile/HomeActivity;->access$setServerReady$p(Lcom/sillytavern/mobile/HomeActivity;Z)V

    .line 1133
    iget-object v3, v0, Lcom/sillytavern/mobile/HomeActivity$startBootPolling$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v3}, Lcom/sillytavern/mobile/HomeActivity;->access$getStatusProgress$p(Lcom/sillytavern/mobile/HomeActivity;)Landroid/widget/TextView;

    move-result-object v3

    if-eqz v3, :cond_5

    invoke-virtual {v3, v10}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1134
    :cond_5
    iget-object v3, v0, Lcom/sillytavern/mobile/HomeActivity$startBootPolling$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v3}, Lcom/sillytavern/mobile/HomeActivity;->access$getEnterHint$p(Lcom/sillytavern/mobile/HomeActivity;)Landroid/widget/TextView;

    move-result-object v3

    if-eqz v3, :cond_6

    invoke-virtual {v3, v10}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1135
    :cond_6
    iget-object v3, v0, Lcom/sillytavern/mobile/HomeActivity$startBootPolling$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v3}, Lcom/sillytavern/mobile/HomeActivity;->access$getStatusDot$p(Lcom/sillytavern/mobile/HomeActivity;)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_7

    iget-object v10, v0, Lcom/sillytavern/mobile/HomeActivity$startBootPolling$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {}, Lcom/sillytavern/mobile/HomeActivity;->access$getOK$cp()I

    move-result v11

    invoke-static {v10, v11, v5, v9}, Lcom/sillytavern/mobile/HomeActivity;->access$shape(Lcom/sillytavern/mobile/HomeActivity;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    check-cast v5, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v3, v5}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1136
    :cond_7
    const-string v3, "bootMs"

    invoke-virtual {v1, v3, v6, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v9

    .line 1138
    .local v9, "bootMs":J
    iget-object v3, v0, Lcom/sillytavern/mobile/HomeActivity$startBootPolling$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v3}, Lcom/sillytavern/mobile/HomeActivity;->access$getStatusTitle$p(Lcom/sillytavern/mobile/HomeActivity;)Landroid/widget/TextView;

    move-result-object v3

    if-eqz v3, :cond_9

    # [准备中] 服务就绪瞬间先显示「准备中」，由 ReadyDelay 轮询内存判定稳定后
    # 切换为「已就绪 · 点进入启动」（连续 3 次波动<=3MB；10 秒超时兜底）
    const-string v5, "\u51c6\u5907\u4e2d"

    :goto_2
    check-cast v5, Ljava/lang/CharSequence;

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1139
    :cond_9
    iget-object v3, v0, Lcom/sillytavern/mobile/HomeActivity$startBootPolling$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v3}, Lcom/sillytavern/mobile/HomeActivity;->access$getStatusDetail$p(Lcom/sillytavern/mobile/HomeActivity;)Landroid/widget/TextView;

    move-result-object v3

    if-eqz v3, :cond_a

    # [准备中] 详情显示运行时数据：已运行 X 分钟 · 内存 X MB / 上限 X MB
    iget-object v11, v0, Lcom/sillytavern/mobile/HomeActivity$startBootPolling$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v11, v1}, Lcom/sillytavern/mobile/HomeActivity;->access$runtimeDetail(Lcom/sillytavern/mobile/HomeActivity;Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1140
    :cond_a
    iget-object v3, v0, Lcom/sillytavern/mobile/HomeActivity$startBootPolling$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v3}, Lcom/sillytavern/mobile/HomeActivity;->access$getEnterBtn$p(Lcom/sillytavern/mobile/HomeActivity;)Landroid/widget/Button;

    move-result-object v3

    if-eqz v3, :cond_b

    # [准备中] 按钮禁用并提示（不得改 v4：backendReady 需保持原值供外层恢复）
    const-string v8, "\u8fdb\u5165\u9152\u9986\uff08\u51c6\u5907\u4e2d\uff09"

    check-cast v8, Ljava/lang/CharSequence;

    invoke-virtual {v3, v8}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/4 v11, 0x0

    invoke-virtual {v3, v11}, Landroid/widget/Button;->setEnabled(Z)V

    .line 1142
    :cond_b
    iget-object v3, v0, Lcom/sillytavern/mobile/HomeActivity$startBootPolling$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    # ===== [自动进入酒馆] 服务就绪时由主进程读开关决定是否自动进入（确定性触发）=====
    invoke-static {v3}, Lcom/sillytavern/mobile/HomeActivity;->access$getPrefs$p(Lcom/sillytavern/mobile/HomeActivity;)Landroid/content/SharedPreferences;

    move-result-object v11

    if-eqz v11, :cond_auto_enter_done

    const-string v12, "auto_enter_v2"

    const/4 v13, 0x0

    invoke-interface {v11, v12, v13}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v11

    if-eqz v11, :cond_auto_enter_done

    # 一次性标记，避免重复拉起
    new-instance v11, Ljava/io/File;

    invoke-virtual {v3}, Lcom/sillytavern/mobile/HomeActivity;->getFilesDir()Ljava/io/File;

    move-result-object v12

    const-string v13, "auto_entered.flag"

    invoke-direct {v11, v12, v13}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v11}, Ljava/io/File;->isFile()Z

    move-result v12

    if-nez v12, :cond_auto_enter_done

    :try_start_auto_enter
    const-string v12, "1"

    const/4 v14, 0x0

    const/4 v13, 0x2

    invoke-static {v11, v12, v14, v13, v14}, Lkotlin/io/FilesKt;->writeText$default(Ljava/io/File;Ljava/lang/String;Ljava/nio/charset/Charset;ILjava/lang/Object;)V
    :try_end_auto_enter
    .catchall {:try_start_auto_enter .. :try_end_auto_enter} :catchall_auto_enter

    goto :cond_auto_enter_do

    :catchall_auto_enter
    move-exception v11

    :cond_auto_enter_do
    invoke-static {v3}, Lcom/sillytavern/mobile/HomeActivity;->access$doOpenTavern(Lcom/sillytavern/mobile/HomeActivity;)V

    :cond_auto_enter_done
    # ===== 自动进入逻辑结束 =====
    nop    # [消除冷启动闪屏] 后台状态变化不再把首页重新拉到前台

    .line 1143
    iget-object v3, v0, Lcom/sillytavern/mobile/HomeActivity$startBootPolling$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v3, v1}, Lcom/sillytavern/mobile/HomeActivity;->access$startRuntimeTicker(Lcom/sillytavern/mobile/HomeActivity;Lorg/json/JSONObject;)V

    # [准备中→已就绪] 由 ReadyDelay 周期采样内存，判定稳定后解除「准备中」并恢复按钮
    invoke-static {v3}, Lcom/sillytavern/mobile/HomeActivity;->access$getBootHandler$p(Lcom/sillytavern/mobile/HomeActivity;)Landroid/os/Handler;

    move-result-object v11

    new-instance v12, Lcom/sillytavern/mobile/HomeActivity$ReadyDelay;

    invoke-direct {v12, v3, v1}, Lcom/sillytavern/mobile/HomeActivity$ReadyDelay;-><init>(Lcom/sillytavern/mobile/HomeActivity;Lorg/json/JSONObject;)V

    check-cast v12, Ljava/lang/Runnable;

    # [v1.9.30] 首次采样延迟 300ms（原为 500ms），与 ReadyDelay 内部采样间隔一致
    const-wide/16 v13, 0x12c

    invoke-virtual {v11, v12, v13, v14}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    move-object/from16 v17, v1

    move/from16 v20, v2

    move/from16 v19, v4

    .end local v9    # "bootMs":J
    goto/16 :goto_7

    .line 1146
    :cond_c
    iget-object v3, v0, Lcom/sillytavern/mobile/HomeActivity$startBootPolling$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v3}, Lcom/sillytavern/mobile/HomeActivity;->access$readDownloadStatus(Lcom/sillytavern/mobile/HomeActivity;)Lorg/json/JSONObject;

    move-result-object v3

    .line 1147
    .local v3, "dl":Lorg/json/JSONObject;
    const-string v11, "state"

    const-string v12, ""

    invoke-virtual {v3, v11, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 1148
    .local v11, "dlState":Ljava/lang/String;
    const-string v12, "downloading"

    invoke-static {v11, v12}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    const-string v13, "merging"

    if-nez v12, :cond_1c

    invoke-static {v11, v13}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_d

    goto/16 :goto_3

    .line 1166
    :cond_d
    const-string v6, "error"

    invoke-static {v11, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_13

    .line 1167
    iget-object v6, v0, Lcom/sillytavern/mobile/HomeActivity$startBootPolling$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v6}, Lcom/sillytavern/mobile/HomeActivity;->access$getStatusProgress$p(Lcom/sillytavern/mobile/HomeActivity;)Landroid/widget/TextView;

    move-result-object v6

    if-eqz v6, :cond_e

    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1168
    :cond_e
    iget-object v6, v0, Lcom/sillytavern/mobile/HomeActivity$startBootPolling$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v6}, Lcom/sillytavern/mobile/HomeActivity;->access$getStatusDot$p(Lcom/sillytavern/mobile/HomeActivity;)Landroid/view/View;

    move-result-object v6

    if-eqz v6, :cond_f

    iget-object v7, v0, Lcom/sillytavern/mobile/HomeActivity$startBootPolling$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {}, Lcom/sillytavern/mobile/HomeActivity;->access$getDANGER$cp()I

    move-result v10

    invoke-static {v7, v10, v5, v9}, Lcom/sillytavern/mobile/HomeActivity;->access$shape(Lcom/sillytavern/mobile/HomeActivity;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    check-cast v7, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v6, v7}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1169
    :cond_f
    iget-object v6, v0, Lcom/sillytavern/mobile/HomeActivity$startBootPolling$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v6}, Lcom/sillytavern/mobile/HomeActivity;->access$getStatusTitle$p(Lcom/sillytavern/mobile/HomeActivity;)Landroid/widget/TextView;

    move-result-object v6

    if-eqz v6, :cond_10

    const-string v7, "\u4e0b\u8f7d\u5931\u8d25"

    check-cast v7, Ljava/lang/CharSequence;

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1170
    :cond_10
    iget-object v6, v0, Lcom/sillytavern/mobile/HomeActivity$startBootPolling$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v6}, Lcom/sillytavern/mobile/HomeActivity;->access$getStatusDetail$p(Lcom/sillytavern/mobile/HomeActivity;)Landroid/widget/TextView;

    move-result-object v6

    if-eqz v6, :cond_11

    const-string v7, "label"

    const-string v9, "\u8bf7\u68c0\u67e5\u7f51\u7edc\u540e\u91cd\u8bd5"

    invoke-virtual {v3, v7, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    check-cast v7, Ljava/lang/CharSequence;

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1171
    :cond_11
    iget-object v6, v0, Lcom/sillytavern/mobile/HomeActivity$startBootPolling$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v6}, Lcom/sillytavern/mobile/HomeActivity;->access$getEnterBtn$p(Lcom/sillytavern/mobile/HomeActivity;)Landroid/widget/Button;

    move-result-object v6

    if-eqz v6, :cond_12

    check-cast v8, Ljava/lang/CharSequence;

    invoke-virtual {v6, v8}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 1172
    :cond_12
    iget-object v6, v0, Lcom/sillytavern/mobile/HomeActivity$startBootPolling$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v6, v5}, Lcom/sillytavern/mobile/HomeActivity;->access$setBootPolling$p(Lcom/sillytavern/mobile/HomeActivity;Z)V

    .line 1173
    iget-object v5, v0, Lcom/sillytavern/mobile/HomeActivity$startBootPolling$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    nop    # [消除冷启动闪屏] 后台状态变化不再把首页重新拉到前台

    move-object/from16 v17, v1

    move/from16 v20, v2

    move/from16 v19, v4

    goto/16 :goto_7

    .line 1174
    :cond_13
    iget-object v6, v0, Lcom/sillytavern/mobile/HomeActivity$startBootPolling$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v6}, Lcom/sillytavern/mobile/HomeActivity;->access$getBootAttempts$p(Lcom/sillytavern/mobile/HomeActivity;)I

    move-result v6

    const/16 v7, 0x28

    const-wide/16 v12, 0x5dc

    if-ne v6, v7, :cond_19

    .line 1176
    iget-object v6, v0, Lcom/sillytavern/mobile/HomeActivity$startBootPolling$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v6}, Lcom/sillytavern/mobile/HomeActivity;->access$getStatusProgress$p(Lcom/sillytavern/mobile/HomeActivity;)Landroid/widget/TextView;

    move-result-object v6

    if-eqz v6, :cond_14

    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1177
    :cond_14
    iget-object v6, v0, Lcom/sillytavern/mobile/HomeActivity$startBootPolling$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v6}, Lcom/sillytavern/mobile/HomeActivity;->access$getStatusDot$p(Lcom/sillytavern/mobile/HomeActivity;)Landroid/view/View;

    move-result-object v6

    if-eqz v6, :cond_15

    iget-object v7, v0, Lcom/sillytavern/mobile/HomeActivity$startBootPolling$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {}, Lcom/sillytavern/mobile/HomeActivity;->access$getWARN$cp()I

    move-result v10

    invoke-static {v7, v10, v5, v9}, Lcom/sillytavern/mobile/HomeActivity;->access$shape(Lcom/sillytavern/mobile/HomeActivity;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    check-cast v5, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v6, v5}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1178
    :cond_15
    iget-object v5, v0, Lcom/sillytavern/mobile/HomeActivity$startBootPolling$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v5}, Lcom/sillytavern/mobile/HomeActivity;->access$getStatusTitle$p(Lcom/sillytavern/mobile/HomeActivity;)Landroid/widget/TextView;

    move-result-object v5

    if-eqz v5, :cond_16

    const-string v6, "\u4ecd\u5728\u540e\u53f0\u542f\u52a8"

    check-cast v6, Ljava/lang/CharSequence;

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1179
    :cond_16
    iget-object v5, v0, Lcom/sillytavern/mobile/HomeActivity$startBootPolling$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v5}, Lcom/sillytavern/mobile/HomeActivity;->access$getStatusDetail$p(Lcom/sillytavern/mobile/HomeActivity;)Landroid/widget/TextView;

    move-result-object v5

    if-eqz v5, :cond_17

    const-string v6, "\u9996\u6b21\u9700\u8054\u7f51\u4e0b\u8f7d\u8fd0\u884c\u73af\u5883\uff0c\u53ef\u70b9\u300c\u8fdb\u5165\u9152\u9986\u300d\u67e5\u770b\u8fdb\u5ea6"

    check-cast v6, Ljava/lang/CharSequence;

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1180
    :cond_17
    iget-object v5, v0, Lcom/sillytavern/mobile/HomeActivity$startBootPolling$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v5}, Lcom/sillytavern/mobile/HomeActivity;->access$getEnterBtn$p(Lcom/sillytavern/mobile/HomeActivity;)Landroid/widget/Button;

    move-result-object v5

    if-eqz v5, :cond_18

    check-cast v8, Ljava/lang/CharSequence;

    invoke-virtual {v5, v8}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 1182
    :cond_18
    iget-object v5, v0, Lcom/sillytavern/mobile/HomeActivity$startBootPolling$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    nop    # [消除冷启动闪屏] 后台状态变化不再把首页重新拉到前台

    .line 1183
    iget-object v5, v0, Lcom/sillytavern/mobile/HomeActivity$startBootPolling$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v5}, Lcom/sillytavern/mobile/HomeActivity;->access$getBootHandler$p(Lcom/sillytavern/mobile/HomeActivity;)Landroid/os/Handler;

    move-result-object v5

    move-object v6, v0

    check-cast v6, Ljava/lang/Runnable;

    invoke-virtual {v5, v6, v12, v13}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    move-object/from16 v17, v1

    move/from16 v20, v2

    move/from16 v19, v4

    goto/16 :goto_7

    .line 1184
    :cond_19
    iget-object v6, v0, Lcom/sillytavern/mobile/HomeActivity$startBootPolling$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v6}, Lcom/sillytavern/mobile/HomeActivity;->access$getBootAttempts$p(Lcom/sillytavern/mobile/HomeActivity;)I

    move-result v6

    const/16 v7, 0x190

    if-lt v6, v7, :cond_1b

    .line 1186
    iget-object v6, v0, Lcom/sillytavern/mobile/HomeActivity$startBootPolling$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v6, v5}, Lcom/sillytavern/mobile/HomeActivity;->access$setBootPolling$p(Lcom/sillytavern/mobile/HomeActivity;Z)V

    .line 1187
    iget-object v5, v0, Lcom/sillytavern/mobile/HomeActivity$startBootPolling$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v5}, Lcom/sillytavern/mobile/HomeActivity;->access$getEnterBtn$p(Lcom/sillytavern/mobile/HomeActivity;)Landroid/widget/Button;

    move-result-object v5

    if-eqz v5, :cond_1a

    check-cast v8, Ljava/lang/CharSequence;

    invoke-virtual {v5, v8}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    :cond_1a
    move-object/from16 v17, v1

    move/from16 v20, v2

    move/from16 v19, v4

    goto/16 :goto_7

    .line 1189
    :cond_1b
    iget-object v5, v0, Lcom/sillytavern/mobile/HomeActivity$startBootPolling$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v5}, Lcom/sillytavern/mobile/HomeActivity;->access$getBootHandler$p(Lcom/sillytavern/mobile/HomeActivity;)Landroid/os/Handler;

    move-result-object v5

    move-object v6, v0

    check-cast v6, Ljava/lang/Runnable;

    invoke-virtual {v5, v6, v12, v13}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    move-object/from16 v17, v1

    move/from16 v20, v2

    move/from16 v19, v4

    goto/16 :goto_7

    .line 1149
    :cond_1c
    :goto_3
    invoke-static {v11, v13}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1d

    const/16 v8, 0x5f

    goto :goto_4

    :cond_1d
    const-string v8, "pct"

    invoke-virtual {v3, v8, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v8

    .line 1150
    .local v8, "pct":I
    :goto_4
    const-string v10, "done"

    invoke-virtual {v3, v10, v6, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v6

    .line 1151
    .local v6, "done":J
    const-string v10, "total"

    const-wide/16 v14, 0x1

    invoke-virtual {v3, v10, v14, v15}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v14

    .line 1152
    .local v14, "total":J
    long-to-double v9, v6

    const-wide/high16 v16, 0x4130000000000000L    # 1048576.0

    div-double v9, v9, v16

    .line 1153
    .local v9, "mb":D
    move-object/from16 v18, v13

    long-to-double v12, v14

    div-double v12, v12, v16

    .line 1154
    .local v12, "totalMb":D
    iget-object v5, v0, Lcom/sillytavern/mobile/HomeActivity$startBootPolling$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v5}, Lcom/sillytavern/mobile/HomeActivity;->access$getStatusDot$p(Lcom/sillytavern/mobile/HomeActivity;)Landroid/view/View;

    move-result-object v5

    if-eqz v5, :cond_1e

    move-object/from16 v17, v1

    .end local v1    # "st":Lorg/json/JSONObject;
    .local v17, "st":Lorg/json/JSONObject;
    iget-object v1, v0, Lcom/sillytavern/mobile/HomeActivity$startBootPolling$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    move/from16 v20, v2

    .end local v2    # "probePort":I
    .local v20, "probePort":I
    invoke-static {}, Lcom/sillytavern/mobile/HomeActivity;->access$getWARN$cp()I

    move-result v2

    move-object/from16 v21, v3

    move/from16 v19, v4

    const/high16 v3, 0x40a00000    # 5.0f

    const/4 v4, 0x0

    .end local v3    # "dl":Lorg/json/JSONObject;
    .end local v4    # "backendReady":Z
    .local v19, "backendReady":Z
    .local v21, "dl":Lorg/json/JSONObject;
    invoke-static {v1, v2, v4, v3}, Lcom/sillytavern/mobile/HomeActivity;->access$shape(Lcom/sillytavern/mobile/HomeActivity;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    check-cast v1, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v5, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_5

    .end local v17    # "st":Lorg/json/JSONObject;
    .end local v19    # "backendReady":Z
    .end local v20    # "probePort":I
    .end local v21    # "dl":Lorg/json/JSONObject;
    .restart local v1    # "st":Lorg/json/JSONObject;
    .restart local v2    # "probePort":I
    .restart local v3    # "dl":Lorg/json/JSONObject;
    .restart local v4    # "backendReady":Z
    :cond_1e
    move-object/from16 v17, v1

    move/from16 v20, v2

    move-object/from16 v21, v3

    move/from16 v19, v4

    .line 1155
    .end local v1    # "st":Lorg/json/JSONObject;
    .end local v2    # "probePort":I
    .end local v3    # "dl":Lorg/json/JSONObject;
    .end local v4    # "backendReady":Z
    .restart local v17    # "st":Lorg/json/JSONObject;
    .restart local v19    # "backendReady":Z
    .restart local v20    # "probePort":I
    .restart local v21    # "dl":Lorg/json/JSONObject;
    :goto_5
    move-object/from16 v1, v18

    invoke-static {v11, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    const/16 v2, 0x25

    if-eqz v1, :cond_20

    .line 1156
    iget-object v1, v0, Lcom/sillytavern/mobile/HomeActivity$startBootPolling$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v1}, Lcom/sillytavern/mobile/HomeActivity;->access$getStatusTitle$p(Lcom/sillytavern/mobile/HomeActivity;)Landroid/widget/TextView;

    move-result-object v1

    if-eqz v1, :cond_1f

    const-string v3, "\u8fd0\u884c\u73af\u5883\u4e0b\u8f7d\u5b8c\u6210\uff0c\u6b63\u5728\u6821\u9a8c\u2026"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1157
    :cond_1f
    iget-object v1, v0, Lcom/sillytavern/mobile/HomeActivity$startBootPolling$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v1}, Lcom/sillytavern/mobile/HomeActivity;->access$getStatusDetail$p(Lcom/sillytavern/mobile/HomeActivity;)Landroid/widget/TextView;

    move-result-object v1

    if-eqz v1, :cond_22

    const-string v3, "\u5373\u5c06\u542f\u52a8\u9152\u9986\u670d\u52a1"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_6

    .line 1159
    :cond_20
    iget-object v1, v0, Lcom/sillytavern/mobile/HomeActivity$startBootPolling$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v1}, Lcom/sillytavern/mobile/HomeActivity;->access$getStatusTitle$p(Lcom/sillytavern/mobile/HomeActivity;)Landroid/widget/TextView;

    move-result-object v1

    if-eqz v1, :cond_21

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u9996\u6b21\u542f\u52a8 \u00b7 \u6b63\u5728\u4e0b\u8f7d\u8fd0\u884c\u73af\u5883 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1160
    :cond_21
    iget-object v1, v0, Lcom/sillytavern/mobile/HomeActivity$startBootPolling$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v1}, Lcom/sillytavern/mobile/HomeActivity;->access$getStatusDetail$p(Lcom/sillytavern/mobile/HomeActivity;)Landroid/widget/TextView;

    move-result-object v1

    if-eqz v1, :cond_22

    sget-object v3, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    invoke-static {v9, v10}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    invoke-static {v12, v13}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    filled-new-array {v3, v4}, [Ljava/lang/Object;

    move-result-object v3

    const/4 v4, 0x2

    invoke-static {v3, v4}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v3

    const-string v4, "%.1f / %.1f MB \u00b7 1\u5206\u7247\u00d78\u7ebf\u7a0b\u00b7\u65ad\u70b9\u7eed\u4f20"

    invoke-static {v4, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "format(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1162
    :cond_22
    :goto_6
    iget-object v1, v0, Lcom/sillytavern/mobile/HomeActivity$startBootPolling$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v1}, Lcom/sillytavern/mobile/HomeActivity;->access$getStatusProgress$p(Lcom/sillytavern/mobile/HomeActivity;)Landroid/widget/TextView;

    move-result-object v1

    if-eqz v1, :cond_23

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, v0, Lcom/sillytavern/mobile/HomeActivity$startBootPolling$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v4, v8}, Lcom/sillytavern/mobile/HomeActivity;->access$progressBar(Lcom/sillytavern/mobile/HomeActivity;I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "  "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1163
    :cond_23
    iget-object v1, v0, Lcom/sillytavern/mobile/HomeActivity$startBootPolling$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v1}, Lcom/sillytavern/mobile/HomeActivity;->access$getStatusProgress$p(Lcom/sillytavern/mobile/HomeActivity;)Landroid/widget/TextView;

    move-result-object v1

    if-eqz v1, :cond_24

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1164
    :cond_24
    iget-object v1, v0, Lcom/sillytavern/mobile/HomeActivity$startBootPolling$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v1}, Lcom/sillytavern/mobile/HomeActivity;->access$getEnterBtn$p(Lcom/sillytavern/mobile/HomeActivity;)Landroid/widget/Button;

    move-result-object v1

    if-eqz v1, :cond_25

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u8fdb\u5165\u9152\u9986\uff08\u4e0b\u8f7d\u4e2d "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "%\uff09"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 1165
    :cond_25
    iget-object v1, v0, Lcom/sillytavern/mobile/HomeActivity$startBootPolling$1;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v1}, Lcom/sillytavern/mobile/HomeActivity;->access$getBootHandler$p(Lcom/sillytavern/mobile/HomeActivity;)Landroid/os/Handler;

    move-result-object v1

    move-object v2, v0

    check-cast v2, Ljava/lang/Runnable;

    const-wide/16 v3, 0x4b0

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1192
    .end local v6    # "done":J
    .end local v8    # "pct":I
    .end local v9    # "mb":D
    .end local v11    # "dlState":Ljava/lang/String;
    .end local v12    # "totalMb":D
    .end local v14    # "total":J
    .end local v21    # "dl":Lorg/json/JSONObject;
    :goto_7
    return-void
.end method
