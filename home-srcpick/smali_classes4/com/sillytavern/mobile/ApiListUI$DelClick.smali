.class final Lcom/sillytavern/mobile/ApiListUI$DelClick;
.super Ljava/lang/Object;
.source "ApiListUI.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sillytavern/mobile/ApiListUI;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "DelClick"
.end annotation


# instance fields
.field private final id:Ljava/lang/String;

.field private final name:Ljava/lang/String;

.field final synthetic this$0:Lcom/sillytavern/mobile/ApiListUI;


# direct methods
.method constructor <init>(Lcom/sillytavern/mobile/ApiListUI;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 192
    iput-object p1, p0, Lcom/sillytavern/mobile/ApiListUI$DelClick;->this$0:Lcom/sillytavern/mobile/ApiListUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/sillytavern/mobile/ApiListUI$DelClick;->id:Ljava/lang/String;

    iput-object p3, p0, Lcom/sillytavern/mobile/ApiListUI$DelClick;->name:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 7

    .line 195
    const-string p1, "\u5220\u9664\u5931\u8d25:"

    :try_start_2
    iget-object v0, p0, Lcom/sillytavern/mobile/ApiListUI$DelClick;->this$0:Lcom/sillytavern/mobile/ApiListUI;

    # getter for: Lcom/sillytavern/mobile/ApiListUI;->act:Lcom/sillytavern/mobile/HomeActivity;
    invoke-static {v0}, Lcom/sillytavern/mobile/ApiListUI;->access$000(Lcom/sillytavern/mobile/ApiListUI;)Lcom/sillytavern/mobile/HomeActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/sillytavern/mobile/HomeActivity;->access$getBridge$p(Lcom/sillytavern/mobile/HomeActivity;)Lcom/sillytavern/mobile/BackupBridge;

    move-result-object v0

    iget-object v1, p0, Lcom/sillytavern/mobile/ApiListUI$DelClick;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/sillytavern/mobile/BackupBridge;->deleteProfile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 196
    iget-object v1, p0, Lcom/sillytavern/mobile/ApiListUI$DelClick;->this$0:Lcom/sillytavern/mobile/ApiListUI;

    # getter for: Lcom/sillytavern/mobile/ApiListUI;->act:Lcom/sillytavern/mobile/HomeActivity;
    invoke-static {v1}, Lcom/sillytavern/mobile/ApiListUI;->access$000(Lcom/sillytavern/mobile/ApiListUI;)Lcom/sillytavern/mobile/HomeActivity;

    move-result-object v1

    invoke-static {v0}, Lcom/sillytavern/mobile/ApiListUI;->dec(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/sillytavern/mobile/HomeActivity;->access$parse(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 197
    const-string v1, "ok"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_68

    .line 198
    iget-object v0, p0, Lcom/sillytavern/mobile/ApiListUI$DelClick;->this$0:Lcom/sillytavern/mobile/ApiListUI;

    # getter for: Lcom/sillytavern/mobile/ApiListUI;->act:Lcom/sillytavern/mobile/HomeActivity;
    invoke-static {v0}, Lcom/sillytavern/mobile/ApiListUI;->access$000(Lcom/sillytavern/mobile/ApiListUI;)Lcom/sillytavern/mobile/HomeActivity;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5df2\u5220\u9664\u300c"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/sillytavern/mobile/ApiListUI$DelClick;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u300d\uff0c\u6b63\u5728\u91cd\u542f\u9152\u9986"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sillytavern/mobile/HomeActivity;->access$toast(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;)V

    .line 199
    iget-object v0, p0, Lcom/sillytavern/mobile/ApiListUI$DelClick;->this$0:Lcom/sillytavern/mobile/ApiListUI;

    # getter for: Lcom/sillytavern/mobile/ApiListUI;->dialog:Landroid/app/AlertDialog;
    invoke-static {v0}, Lcom/sillytavern/mobile/ApiListUI;->access$100(Lcom/sillytavern/mobile/ApiListUI;)Landroid/app/AlertDialog;

    move-result-object v0

    if-eqz v0, :cond_5e

    iget-object v0, p0, Lcom/sillytavern/mobile/ApiListUI$DelClick;->this$0:Lcom/sillytavern/mobile/ApiListUI;

    # getter for: Lcom/sillytavern/mobile/ApiListUI;->dialog:Landroid/app/AlertDialog;
    invoke-static {v0}, Lcom/sillytavern/mobile/ApiListUI;->access$100(Lcom/sillytavern/mobile/ApiListUI;)Landroid/app/AlertDialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    .line 200
    :cond_5e
    iget-object v0, p0, Lcom/sillytavern/mobile/ApiListUI$DelClick;->this$0:Lcom/sillytavern/mobile/ApiListUI;

    # getter for: Lcom/sillytavern/mobile/ApiListUI;->act:Lcom/sillytavern/mobile/HomeActivity;
    invoke-static {v0}, Lcom/sillytavern/mobile/ApiListUI;->access$000(Lcom/sillytavern/mobile/ApiListUI;)Lcom/sillytavern/mobile/HomeActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sillytavern/mobile/HomeActivity;->restartRuntime()V

    goto :goto_8a

    .line 202
    :cond_68
    iget-object v1, p0, Lcom/sillytavern/mobile/ApiListUI$DelClick;->this$0:Lcom/sillytavern/mobile/ApiListUI;

    # getter for: Lcom/sillytavern/mobile/ApiListUI;->act:Lcom/sillytavern/mobile/HomeActivity;
    invoke-static {v1}, Lcom/sillytavern/mobile/ApiListUI;->access$000(Lcom/sillytavern/mobile/ApiListUI;)Lcom/sillytavern/mobile/HomeActivity;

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
    :try_end_8a
    .catchall {:try_start_2 .. :try_end_8a} :catchall_8b

    .line 206
    :goto_8a
    goto :goto_ae

    .line 204
    :catchall_8b
    move-exception v0

    .line 205
    iget-object v1, p0, Lcom/sillytavern/mobile/ApiListUI$DelClick;->this$0:Lcom/sillytavern/mobile/ApiListUI;

    # getter for: Lcom/sillytavern/mobile/ApiListUI;->act:Lcom/sillytavern/mobile/HomeActivity;
    invoke-static {v1}, Lcom/sillytavern/mobile/ApiListUI;->access$000(Lcom/sillytavern/mobile/ApiListUI;)Lcom/sillytavern/mobile/HomeActivity;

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

    .line 207
    :goto_ae
    return-void
.end method
