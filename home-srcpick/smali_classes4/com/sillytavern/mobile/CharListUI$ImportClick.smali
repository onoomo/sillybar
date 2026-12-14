.class final Lcom/sillytavern/mobile/CharListUI$ImportClick;
.super Ljava/lang/Object;
.source "CharListUI.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sillytavern/mobile/CharListUI;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "ImportClick"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sillytavern/mobile/CharListUI;


# direct methods
.method private constructor <init>(Lcom/sillytavern/mobile/CharListUI;)V
    .registers 2

    .line 206
    iput-object p1, p0, Lcom/sillytavern/mobile/CharListUI$ImportClick;->this$0:Lcom/sillytavern/mobile/CharListUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sillytavern/mobile/CharListUI;Lcom/sillytavern/mobile/CharListUI$1;)V
    .registers 3

    .line 206
    invoke-direct {p0, p1}, Lcom/sillytavern/mobile/CharListUI$ImportClick;-><init>(Lcom/sillytavern/mobile/CharListUI;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 7

    .line 209
    const-string p1, "\u5bfc\u5165\u5931\u8d25:"

    :try_start_2
    iget-object v0, p0, Lcom/sillytavern/mobile/CharListUI$ImportClick;->this$0:Lcom/sillytavern/mobile/CharListUI;

    # getter for: Lcom/sillytavern/mobile/CharListUI;->act:Lcom/sillytavern/mobile/HomeActivity;
    invoke-static {v0}, Lcom/sillytavern/mobile/CharListUI;->access$200(Lcom/sillytavern/mobile/CharListUI;)Lcom/sillytavern/mobile/HomeActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/sillytavern/mobile/HomeActivity;->access$getBridge$p(Lcom/sillytavern/mobile/HomeActivity;)Lcom/sillytavern/mobile/BackupBridge;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sillytavern/mobile/BackupBridge;->importCards()Ljava/lang/String;

    move-result-object v0

    .line 210
    iget-object v1, p0, Lcom/sillytavern/mobile/CharListUI$ImportClick;->this$0:Lcom/sillytavern/mobile/CharListUI;

    # getter for: Lcom/sillytavern/mobile/CharListUI;->act:Lcom/sillytavern/mobile/HomeActivity;
    invoke-static {v1}, Lcom/sillytavern/mobile/CharListUI;->access$200(Lcom/sillytavern/mobile/CharListUI;)Lcom/sillytavern/mobile/HomeActivity;

    move-result-object v1

    invoke-static {v0}, Lcom/sillytavern/mobile/CharListUI;->dec(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/sillytavern/mobile/HomeActivity;->access$parse(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 211
    const-string v1, "ok"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_6a

    .line 212
    const-string v1, "count"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    .line 213
    iget-object v1, p0, Lcom/sillytavern/mobile/CharListUI$ImportClick;->this$0:Lcom/sillytavern/mobile/CharListUI;

    # getter for: Lcom/sillytavern/mobile/CharListUI;->act:Lcom/sillytavern/mobile/HomeActivity;
    invoke-static {v1}, Lcom/sillytavern/mobile/CharListUI;->access$200(Lcom/sillytavern/mobile/CharListUI;)Lcom/sillytavern/mobile/HomeActivity;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u5df2\u5bfc\u5165 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u4e2a\u89d2\u8272\u5361\uff0c\u6b63\u5728\u91cd\u542f\u9152\u9986\u52a0\u8f7d"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/sillytavern/mobile/HomeActivity;->access$toast(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;)V

    .line 214
    iget-object v0, p0, Lcom/sillytavern/mobile/CharListUI$ImportClick;->this$0:Lcom/sillytavern/mobile/CharListUI;

    # getter for: Lcom/sillytavern/mobile/CharListUI;->dialog:Landroid/app/AlertDialog;
    invoke-static {v0}, Lcom/sillytavern/mobile/CharListUI;->access$300(Lcom/sillytavern/mobile/CharListUI;)Landroid/app/AlertDialog;

    move-result-object v0

    if-eqz v0, :cond_60

    iget-object v0, p0, Lcom/sillytavern/mobile/CharListUI$ImportClick;->this$0:Lcom/sillytavern/mobile/CharListUI;

    # getter for: Lcom/sillytavern/mobile/CharListUI;->dialog:Landroid/app/AlertDialog;
    invoke-static {v0}, Lcom/sillytavern/mobile/CharListUI;->access$300(Lcom/sillytavern/mobile/CharListUI;)Landroid/app/AlertDialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    .line 215
    :cond_60
    iget-object v0, p0, Lcom/sillytavern/mobile/CharListUI$ImportClick;->this$0:Lcom/sillytavern/mobile/CharListUI;

    # getter for: Lcom/sillytavern/mobile/CharListUI;->act:Lcom/sillytavern/mobile/HomeActivity;
    invoke-static {v0}, Lcom/sillytavern/mobile/CharListUI;->access$200(Lcom/sillytavern/mobile/CharListUI;)Lcom/sillytavern/mobile/HomeActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sillytavern/mobile/HomeActivity;->restartRuntime()V

    .line 216
    goto :goto_8c

    .line 217
    :cond_6a
    iget-object v1, p0, Lcom/sillytavern/mobile/CharListUI$ImportClick;->this$0:Lcom/sillytavern/mobile/CharListUI;

    # getter for: Lcom/sillytavern/mobile/CharListUI;->act:Lcom/sillytavern/mobile/HomeActivity;
    invoke-static {v1}, Lcom/sillytavern/mobile/CharListUI;->access$200(Lcom/sillytavern/mobile/CharListUI;)Lcom/sillytavern/mobile/HomeActivity;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "msg"

    const-string v4, ""

    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/sillytavern/mobile/HomeActivity;->access$toast(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;)V
    :try_end_8c
    .catchall {:try_start_2 .. :try_end_8c} :catchall_8d

    .line 221
    :goto_8c
    goto :goto_b0

    .line 219
    :catchall_8d
    move-exception v0

    .line 220
    iget-object v1, p0, Lcom/sillytavern/mobile/CharListUI$ImportClick;->this$0:Lcom/sillytavern/mobile/CharListUI;

    # getter for: Lcom/sillytavern/mobile/CharListUI;->act:Lcom/sillytavern/mobile/HomeActivity;
    invoke-static {v1}, Lcom/sillytavern/mobile/CharListUI;->access$200(Lcom/sillytavern/mobile/CharListUI;)Lcom/sillytavern/mobile/HomeActivity;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/sillytavern/mobile/HomeActivity;->access$toast(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;)V

    .line 222
    :goto_b0
    return-void
.end method
