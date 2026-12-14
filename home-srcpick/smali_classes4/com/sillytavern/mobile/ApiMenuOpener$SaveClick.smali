.class public final Lcom/sillytavern/mobile/ApiMenuOpener$SaveClick;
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
    iput-object p1, p0, Lcom/sillytavern/mobile/ApiMenuOpener$SaveClick;->val$act:Lcom/sillytavern/mobile/HomeActivity;
    iput-object p2, p0, Lcom/sillytavern/mobile/ApiMenuOpener$SaveClick;->val$etUrl:Landroid/widget/EditText;
    iput-object p3, p0, Lcom/sillytavern/mobile/ApiMenuOpener$SaveClick;->val$etModel:Landroid/widget/EditText;
    iput-object p4, p0, Lcom/sillytavern/mobile/ApiMenuOpener$SaveClick;->val$etKey:Landroid/widget/EditText;
    return-void
.end method

.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 7
    :try_start_0
    iget-object v0, p0, Lcom/sillytavern/mobile/ApiMenuOpener$SaveClick;->val$act:Lcom/sillytavern/mobile/HomeActivity;
    invoke-static {v0}, Lcom/sillytavern/mobile/HomeActivity;->access$getBridge$p(Lcom/sillytavern/mobile/HomeActivity;)Lcom/sillytavern/mobile/BackupBridge;
    move-result-object v1   # bridge
    iget-object v2, p0, Lcom/sillytavern/mobile/ApiMenuOpener$SaveClick;->val$etUrl:Landroid/widget/EditText;
    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Ljava/lang/CharSequence;
    move-result-object v2
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v2   # url
    iget-object v3, p0,Lcom/sillytavern/mobile/ApiMenuOpener$SaveClick;->val$etModel:Landroid/widget/EditText;
    invoke-virtual {v3}, Landroid/widget/EditText;->getText()Ljava/lang/CharSequence;
    move-result-object v3
    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v3   # model
    iget-object v4, p0, Lcom/sillytavern/mobile/ApiMenuOpener$SaveClick;->val$etKey:Landroid/widget/EditText;
    invoke-virtual {v4}, Landroid/widget/EditText;->getText()Ljava/lang/CharSequence;
    move-result-object v4
    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v4   # key
    const-string v5, "set_main"
    const-string v6, "openai"
    invoke-virtual {v1, v5, v6}, Lcom/sillytavern/mobile/BackupBridge;->apiSettings(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v6
    const-string v5, "set_source"
    const-string v6, "custom"
    invoke-virtual {v1, v5, v6}, Lcom/sillytavern/mobile/BackupBridge;->apiSettings(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v6
    const-string v5, "set_url"
    invoke-virtual {v1, v5, v2}, Lcom/sillytavern/mobile/BackupBridge;->apiSettings(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    const-string v5, "set_model"
    invoke-virtual {v1, v5, v3}, Lcom/sillytavern/mobile/BackupBridge;->apiSettings(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    const-string v5, "set_key"
    invoke-virtual {v1, v5, v4}, Lcom/sillytavern/mobile/BackupBridge;->apiSettings(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v4
    const-string v5, "API \u914d\u7f6e\u5df2\u4fdd\u5b58\uff0c\u8fdb\u5165\u9152\u9986\u751f\u6548"
    invoke-static {v0, v5}, Lcom/sillytavern/mobile/HomeActivity;->access$toast(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;)V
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
