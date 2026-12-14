.class public final Lcom/sillytavern/mobile/ApiMenuOpener$ShowClick;
.super Ljava/lang/Object;
.implements Landroid/content/DialogInterface$OnClickListener;

.field final synthetic val$act:Lcom/sillytavern/mobile/HomeActivity;
.field final synthetic val$etUrl:Landroid/widget/EditText;
.field final synthetic val$etModel:Landroid/widget/EditText;
.field final synthetic val$etKey:Landroid/widget/EditText;

.method constructor <init>(Lcom/sillytavern/mobile/HomeActivity;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;)V
    .locals 0
    .param p1    # Lcom/sillytavern/mobile/HomeActivity;
    .param p2    # Landroid/widget/EditText;
    .param p3    # Landroid/widget/EditText;
    .param p4    # Landroid/widget/EditText;
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/sillytavern/mobile/ApiMenuOpener$ShowClick;->val$act:Lcom/sillytavern/mobile/HomeActivity;
    iput-object p2, p0, Lcom/sillytavern/mobile/ApiMenuOpener$ShowClick;->val$etUrl:Landroid/widget/EditText;
    iput-object p3, p0, Lcom/sillytavern/mobile/ApiMenuOpener$ShowClick;->val$etModel:Landroid/widget/EditText;
    iput-object p4, p0, Lcom/sillytavern/mobile/ApiMenuOpener$ShowClick;->val$etKey:Landroid/widget/EditText;
    return-void
.end method

.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 13
    :try_start_0
    iget-object v0, p0, Lcom/sillytavern/mobile/ApiMenuOpener$ShowClick;->val$act:Lcom/sillytavern/mobile/HomeActivity;
    invoke-static {v0}, Lcom/sillytavern/mobile/HomeActivity;->access$getBridge$p(Lcom/sillytavern/mobile/HomeActivity;)Lcom/sillytavern/mobile/BackupBridge;
    move-result-object v1
    const-string v2, "get"
    const-string v3, ""
    invoke-virtual {v1, v2, v3}, Lcom/sillytavern/mobile/BackupBridge;->apiSettings(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v4
    invoke-static {v0, v4}, Lcom/sillytavern/mobile/HomeActivity;->access$parse(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v5
    const-string v11, "url"
    invoke-virtual {v5, v11, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v6
    const-string v11, "model"
    invoke-virtual {v5, v11, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v7
    const-string v11, "key"
    invoke-virtual {v5, v11, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v8
    const-string v11, "main_api"
    invoke-virtual {v5, v11, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v9
    const-string v11, "source"
    invoke-virtual {v5, v11, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v10

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z
    move-result v11
    if-nez v11, :cond_notempty
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z
    move-result v11
    if-nez v11, :cond_notempty
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z
    move-result v11
    if-nez v11, :cond_notempty
    const-string v11, "\u6682\u65e0\u5df2\u4fdd\u5b58\u7684 API \u914d\u7f6e\uff08\u5148\u4e0b\u8f7d\u9152\u9986\u5e76\u5728\u6b64\u4fdd\u5b58\uff09"
    invoke-static {v0, v11}, Lcom/sillytavern/mobile/HomeActivity;->access$toast(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;)V
    return-void

    :cond_notempty
    iget-object v11, p0, Lcom/sillytavern/mobile/ApiMenuOpener$ShowClick;->val$etUrl:Landroid/widget/EditText;
    move-object v12, v6
    check-cast v12, Ljava/lang/CharSequence;
    invoke-virtual {v11, v12}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
    iget-object v11, p0, Lcom/sillytavern/mobile/ApiMenuOpener$ShowClick;->val$etModel:Landroid/widget/EditText;
    move-object v12, v7
    check-cast v12, Ljava/lang/CharSequence;
    invoke-virtual {v11, v12}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
    iget-object v11, p0, Lcom/sillytavern/mobile/ApiMenuOpener$ShowClick;->val$etKey:Landroid/widget/EditText;
    move-object v12, v8
    check-cast v12, Ljava/lang/CharSequence;
    invoke-virtual {v11, v12}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const-string v11, "\u5df2\u8f7d\u5165\u5df2\u4fdd\u5b58\u7684 API \u914d\u7f6e"
    invoke-static {v0, v11}, Lcom/sillytavern/mobile/HomeActivity;->access$toast(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;)V

    invoke-static {v8}, Lcom/sillytavern/mobile/ApiMenuOpener$ShowClick;->maskKey(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v12
    invoke-static {v9, v10, v6, v7, v12}, Lcom/sillytavern/mobile/ApiMenuOpener$ShowClick;->message(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v12

    new-instance v11, Landroid/app/AlertDialog$Builder;
    invoke-direct {v11, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V
    const-string v9, "\u5f53\u524d API"
    invoke-virtual {v11, v9}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    move-result-object v11
    move-object v10, v12
    check-cast v10, Ljava/lang/CharSequence;
    invoke-virtual {v11, v10}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    move-result-object v11
    const/4 v9, 0x0
    check-cast v9, Landroid/content/DialogInterface$OnClickListener;
    const-string v10, "\u5173\u95ed"
    invoke-virtual {v11, v10, v9}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    move-result-object v11
    invoke-virtual {v11}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;
    move-result-object v11
    invoke-virtual {v11}, Landroid/app/Dialog;->show()V
    return-void
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    move-exception v0
    const-string v1, "\u8bfb\u53d6 API \u5931\u8d25"
    iget-object v2, p0, Lcom/sillytavern/mobile/ApiMenuOpener$ShowClick;->val$act:Lcom/sillytavern/mobile/HomeActivity;
    invoke-static {v2, v1}, Lcom/sillytavern/mobile/HomeActivity;->access$toast(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;)V
    return-void
.end method

.method private static maskKey(Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    invoke-virtual {p0}, Ljava/lang/String;->length()I
    move-result v0
    const/16 v1, 0x8
    if-ge v0, v1, :cond_short
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
    const/4 v2, 0x0
    const/16 v3, 0x6
    invoke-virtual {p0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, "****"
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    return-object v1
    :cond_short
    const-string v1, "****"
    return-object v1
.end method

.method private static message(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "\u4e3b\u63a5\u53e3\uff1a"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const/16 v1, 0xa
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "\u6765\u6e90\uff1a"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const/16 v1, 0xa
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "\u7aef\u70b9\uff1a"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const/16 v1, 0xa
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "\u6a21\u578b\uff1a"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const/16 v1, 0xa
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "\u5bc6\u94a5\uff1a"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
