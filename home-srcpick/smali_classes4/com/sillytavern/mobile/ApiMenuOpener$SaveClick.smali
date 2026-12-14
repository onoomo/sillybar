.class public final Lcom/sillytavern/mobile/ApiMenuOpener$SaveClick;
.super Ljava/lang/Object;
.implements Landroid/content/DialogInterface$OnClickListener;

.field final synthetic val$act:Lcom/sillytavern/mobile/HomeActivity;
.field final synthetic val$etUrl:Landroid/widget/EditText;
.field final synthetic val$etModel:Landroid/widget/EditText;
.field final synthetic val$etKey:Landroid/widget/EditText;
.field final synthetic val$etName:Landroid/widget/EditText;

.method constructor <init>(Lcom/sillytavern/mobile/HomeActivity;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/sillytavern/mobile/ApiMenuOpener$SaveClick;->val$act:Lcom/sillytavern/mobile/HomeActivity;
    iput-object p2, p0, Lcom/sillytavern/mobile/ApiMenuOpener$SaveClick;->val$etUrl:Landroid/widget/EditText;
    iput-object p3, p0, Lcom/sillytavern/mobile/ApiMenuOpener$SaveClick;->val$etModel:Landroid/widget/EditText;
    iput-object p4, p0, Lcom/sillytavern/mobile/ApiMenuOpener$SaveClick;->val$etKey:Landroid/widget/EditText;
    iput-object p5, p0, Lcom/sillytavern/mobile/ApiMenuOpener$SaveClick;->val$etName:Landroid/widget/EditText;
    return-void
.end method

.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 9
    :try_start_0
    iget-object v0, p0, Lcom/sillytavern/mobile/ApiMenuOpener$SaveClick;->val$act:Lcom/sillytavern/mobile/HomeActivity;
    invoke-static {v0}, Lcom/sillytavern/mobile/HomeActivity;->access$getBridge$p(Lcom/sillytavern/mobile/HomeActivity;)Lcom/sillytavern/mobile/BackupBridge;
    move-result-object v1

    iget-object v2, p0, Lcom/sillytavern/mobile/ApiMenuOpener$SaveClick;->val$etName:Landroid/widget/EditText;
    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Ljava/lang/CharSequence;
    move-result-object v2
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I
    move-result v3
    if-lez v3, :cond_default_name
    goto :cond_name_ready
    :cond_default_name
    const-string v2, "custom - Default"
    :cond_name_ready

    iget-object v3, p0, Lcom/sillytavern/mobile/ApiMenuOpener$SaveClick;->val$etUrl:Landroid/widget/EditText;
    invoke-virtual {v3}, Landroid/widget/EditText;->getText()Ljava/lang/CharSequence;
    move-result-object v3
    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v3

    iget-object v4, p0, Lcom/sillytavern/mobile/ApiMenuOpener$SaveClick;->val$etModel:Landroid/widget/EditText;
    invoke-virtual {v4}, Landroid/widget/EditText;->getText()Ljava/lang/CharSequence;
    move-result-object v4
    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v4

    iget-object v5, p0, Lcom/sillytavern/mobile/ApiMenuOpener$SaveClick;->val$etKey:Landroid/widget/EditText;
    invoke-virtual {v5}, Landroid/widget/EditText;->getText()Ljava/lang/CharSequence;
    move-result-object v5
    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v5

    invoke-virtual {v1, v2, v3, v4, v5}, Lcom/sillytavern/mobile/BackupBridge;->saveProfile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v6

    invoke-static {v0, v6}, Lcom/sillytavern/mobile/HomeActivity;->access$parse(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v6
    const-string v7, "msg"
    const-string v8, ""
    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v8
    const-string v7, "ok"
    const/4 v2, 0x0
    invoke-virtual {v6, v7, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z
    move-result v6

    if-eqz v6, :cond_fail
    const-string v7, "\u5df2\u4fdd\u5b58\uff0c\u6b63\u5728\u91cd\u542f\u9152\u9986\u4f7f\u914d\u7f6e\u751f\u6548"
    invoke-static {v0, v7}, Lcom/sillytavern/mobile/HomeActivity;->access$toast(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;)V
    invoke-virtual {v0}, Lcom/sillytavern/mobile/HomeActivity;->restartRuntime()V
    return-void
    :cond_fail
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V
    const-string v6, "\u4fdd\u5b58\u5931\u8d25\uff1a"
    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v7
    invoke-static {v0, v7}, Lcom/sillytavern/mobile/HomeActivity;->access$toast(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;)V
    return-void
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    move-exception v0
    const-string v1, "API \u4fdd\u5b58\u5931\u8d25"
    iget-object v2, p0, Lcom/sillytavern/mobile/ApiMenuOpener$SaveClick;->val$act:Lcom/sillytavern/mobile/HomeActivity;
    invoke-static {v2, v1}, Lcom/sillytavern/mobile/HomeActivity;->access$toast(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;)V
    return-void
.end method
