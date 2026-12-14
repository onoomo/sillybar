.class final Lcom/sillytavern/mobile/CharListUI$ExportAllClick;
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
    name = "ExportAllClick"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sillytavern/mobile/CharListUI;


# direct methods
.method private constructor <init>(Lcom/sillytavern/mobile/CharListUI;)V
    .registers 2

    .line 190
    iput-object p1, p0, Lcom/sillytavern/mobile/CharListUI$ExportAllClick;->this$0:Lcom/sillytavern/mobile/CharListUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sillytavern/mobile/CharListUI;Lcom/sillytavern/mobile/CharListUI$1;)V
    .registers 3

    .line 190
    invoke-direct {p0, p1}, Lcom/sillytavern/mobile/CharListUI$ExportAllClick;-><init>(Lcom/sillytavern/mobile/CharListUI;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 8

    .line 193
    const-string p1, "\u5bfc\u51fa\u5931\u8d25:"

    :try_start_2
    iget-object v0, p0, Lcom/sillytavern/mobile/CharListUI$ExportAllClick;->this$0:Lcom/sillytavern/mobile/CharListUI;

    # getter for: Lcom/sillytavern/mobile/CharListUI;->act:Lcom/sillytavern/mobile/HomeActivity;
    invoke-static {v0}, Lcom/sillytavern/mobile/CharListUI;->access$200(Lcom/sillytavern/mobile/CharListUI;)Lcom/sillytavern/mobile/HomeActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/sillytavern/mobile/HomeActivity;->access$getBridge$p(Lcom/sillytavern/mobile/HomeActivity;)Lcom/sillytavern/mobile/BackupBridge;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sillytavern/mobile/BackupBridge;->exportAllCards()Ljava/lang/String;

    move-result-object v0

    .line 194
    iget-object v1, p0, Lcom/sillytavern/mobile/CharListUI$ExportAllClick;->this$0:Lcom/sillytavern/mobile/CharListUI;

    # getter for: Lcom/sillytavern/mobile/CharListUI;->act:Lcom/sillytavern/mobile/HomeActivity;
    invoke-static {v1}, Lcom/sillytavern/mobile/CharListUI;->access$200(Lcom/sillytavern/mobile/CharListUI;)Lcom/sillytavern/mobile/HomeActivity;

    move-result-object v1

    invoke-static {v0}, Lcom/sillytavern/mobile/CharListUI;->dec(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/sillytavern/mobile/HomeActivity;->access$parse(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 195
    const-string v1, "ok"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1
    :try_end_25
    .catchall {:try_start_2 .. :try_end_25} :catchall_7d

    const-string v3, ""

    if-eqz v1, :cond_5c

    .line 196
    :try_start_29
    iget-object v1, p0, Lcom/sillytavern/mobile/CharListUI$ExportAllClick;->this$0:Lcom/sillytavern/mobile/CharListUI;

    # getter for: Lcom/sillytavern/mobile/CharListUI;->act:Lcom/sillytavern/mobile/HomeActivity;
    invoke-static {v1}, Lcom/sillytavern/mobile/CharListUI;->access$200(Lcom/sillytavern/mobile/CharListUI;)Lcom/sillytavern/mobile/HomeActivity;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u5df2\u5bfc\u51fa "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "count"

    invoke-virtual {v0, v5, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " \u4e2a\u89d2\u8272\u5361\u5230: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "path"

    invoke-virtual {v0, v4, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/sillytavern/mobile/HomeActivity;->access$toast(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;)V

    goto :goto_7c

    .line 198
    :cond_5c
    iget-object v1, p0, Lcom/sillytavern/mobile/CharListUI$ExportAllClick;->this$0:Lcom/sillytavern/mobile/CharListUI;

    # getter for: Lcom/sillytavern/mobile/CharListUI;->act:Lcom/sillytavern/mobile/HomeActivity;
    invoke-static {v1}, Lcom/sillytavern/mobile/CharListUI;->access$200(Lcom/sillytavern/mobile/CharListUI;)Lcom/sillytavern/mobile/HomeActivity;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "msg"

    invoke-virtual {v0, v4, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/sillytavern/mobile/HomeActivity;->access$toast(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;)V
    :try_end_7c
    .catchall {:try_start_29 .. :try_end_7c} :catchall_7d

    .line 202
    :goto_7c
    goto :goto_a0

    .line 200
    :catchall_7d
    move-exception v0

    .line 201
    iget-object v1, p0, Lcom/sillytavern/mobile/CharListUI$ExportAllClick;->this$0:Lcom/sillytavern/mobile/CharListUI;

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

    .line 203
    :goto_a0
    return-void
.end method
