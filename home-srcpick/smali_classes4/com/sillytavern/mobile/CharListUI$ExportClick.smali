.class final Lcom/sillytavern/mobile/CharListUI$ExportClick;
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
    name = "ExportClick"
.end annotation


# instance fields
.field private final file:Ljava/lang/String;

.field final synthetic this$0:Lcom/sillytavern/mobile/CharListUI;


# direct methods
.method constructor <init>(Lcom/sillytavern/mobile/CharListUI;Ljava/lang/String;)V
    .registers 3

    .line 153
    iput-object p1, p0, Lcom/sillytavern/mobile/CharListUI$ExportClick;->this$0:Lcom/sillytavern/mobile/CharListUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/sillytavern/mobile/CharListUI$ExportClick;->file:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 7

    .line 156
    const-string p1, "\u5bfc\u51fa\u5931\u8d25:"

    :try_start_2
    iget-object v0, p0, Lcom/sillytavern/mobile/CharListUI$ExportClick;->this$0:Lcom/sillytavern/mobile/CharListUI;

    # getter for: Lcom/sillytavern/mobile/CharListUI;->act:Lcom/sillytavern/mobile/HomeActivity;
    invoke-static {v0}, Lcom/sillytavern/mobile/CharListUI;->access$200(Lcom/sillytavern/mobile/CharListUI;)Lcom/sillytavern/mobile/HomeActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/sillytavern/mobile/HomeActivity;->access$getBridge$p(Lcom/sillytavern/mobile/HomeActivity;)Lcom/sillytavern/mobile/BackupBridge;

    move-result-object v0

    iget-object v1, p0, Lcom/sillytavern/mobile/CharListUI$ExportClick;->file:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/sillytavern/mobile/BackupBridge;->exportCard(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 157
    iget-object v1, p0, Lcom/sillytavern/mobile/CharListUI$ExportClick;->this$0:Lcom/sillytavern/mobile/CharListUI;

    # getter for: Lcom/sillytavern/mobile/CharListUI;->act:Lcom/sillytavern/mobile/HomeActivity;
    invoke-static {v1}, Lcom/sillytavern/mobile/CharListUI;->access$200(Lcom/sillytavern/mobile/CharListUI;)Lcom/sillytavern/mobile/HomeActivity;

    move-result-object v1

    invoke-static {v0}, Lcom/sillytavern/mobile/CharListUI;->dec(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/sillytavern/mobile/HomeActivity;->access$parse(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 158
    const-string v1, "ok"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1
    :try_end_27
    .catchall {:try_start_2 .. :try_end_27} :catchall_6f

    const-string v2, ""

    if-eqz v1, :cond_4e

    .line 159
    :try_start_2b
    iget-object v1, p0, Lcom/sillytavern/mobile/CharListUI$ExportClick;->this$0:Lcom/sillytavern/mobile/CharListUI;

    # getter for: Lcom/sillytavern/mobile/CharListUI;->act:Lcom/sillytavern/mobile/HomeActivity;
    invoke-static {v1}, Lcom/sillytavern/mobile/CharListUI;->access$200(Lcom/sillytavern/mobile/CharListUI;)Lcom/sillytavern/mobile/HomeActivity;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u5df2\u5bfc\u51fa\u5230: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "path"

    invoke-virtual {v0, v4, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/sillytavern/mobile/HomeActivity;->access$toast(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;)V

    goto :goto_6e

    .line 161
    :cond_4e
    iget-object v1, p0, Lcom/sillytavern/mobile/CharListUI$ExportClick;->this$0:Lcom/sillytavern/mobile/CharListUI;

    # getter for: Lcom/sillytavern/mobile/CharListUI;->act:Lcom/sillytavern/mobile/HomeActivity;
    invoke-static {v1}, Lcom/sillytavern/mobile/CharListUI;->access$200(Lcom/sillytavern/mobile/CharListUI;)Lcom/sillytavern/mobile/HomeActivity;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "msg"

    invoke-virtual {v0, v4, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/sillytavern/mobile/HomeActivity;->access$toast(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;)V
    :try_end_6e
    .catchall {:try_start_2b .. :try_end_6e} :catchall_6f

    .line 165
    :goto_6e
    goto :goto_92

    .line 163
    :catchall_6f
    move-exception v0

    .line 164
    iget-object v1, p0, Lcom/sillytavern/mobile/CharListUI$ExportClick;->this$0:Lcom/sillytavern/mobile/CharListUI;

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

    .line 166
    :goto_92
    return-void
.end method
