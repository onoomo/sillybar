.class public final Lcom/sillytavern/mobile/ApiMenuOpener;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;

.field private final act:Lcom/sillytavern/mobile/HomeActivity;

.method public constructor <init>(Lcom/sillytavern/mobile/HomeActivity;)V
    .locals 0
    .param p1, "act"    # Lcom/sillytavern/mobile/HomeActivity;
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/sillytavern/mobile/ApiMenuOpener;->act:Lcom/sillytavern/mobile/HomeActivity;
    return-void
.end method

.method public final run()V
    .locals 15
    iget-object v0, p0, Lcom/sillytavern/mobile/ApiMenuOpener;->act:Lcom/sillytavern/mobile/HomeActivity;
    if-nez v0, :cond_begin
    return-void
    :cond_begin
    invoke-static {v0}, Lcom/sillytavern/mobile/HomeActivity;->access$getBridge$p(Lcom/sillytavern/mobile/HomeActivity;)Lcom/sillytavern/mobile/BackupBridge;
    move-result-object v1
    const-string v2, "get"
    const-string v3, ""
    invoke-virtual {v1, v2, v3}, Lcom/sillytavern/mobile/BackupBridge;->apiSettings(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-static {v0, v1}, Lcom/sillytavern/mobile/HomeActivity;->access$parse(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v1
    const-string v2, "url"
    const-string v3, ""
    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v10   # curUrl
    const-string v3, "model"
    invoke-virtual {v1, v3, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v11   # curModel
    const-string v4, "key"
    invoke-virtual {v1, v4, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v12   # curKey
    new-instance v5, Landroid/widget/LinearLayout;
    move-object v6, v0
    check-cast v6, Landroid/content/Context;
    invoke-direct {v5, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v6, 0x1
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/high16 v6, 0x40c00000    # 6.0f
    invoke-static {v0, v6}, Lcom/sillytavern/mobile/ApiMenuOpener;->dp(Lcom/sillytavern/mobile/HomeActivity;F)I
    move-result v6
    const/4 v7, 0x0
    invoke-virtual {v5, v6, v6, v6, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V
    new-instance v2, Landroid/widget/TextView;
    move-object v3, v0
    check-cast v3, Landroid/content/Context;
    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    const-string v3, "\u6765\u6e90\uff1a\u81ea\u5b9a\u4e49\uff08\u517c\u5bb9 OpenAI\uff09\uff0c\u4fdd\u5b58\u65f6\u81ea\u52a8\u8bbe\u7f6e"
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/high16 v3, 0x41700000    # 15.0f
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V
    const v3, 0xffe9e9ed
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V
    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    move-object v3, v0
    check-cast v3, Landroid/content/Context;
    const-string v4, "\u81ea\u5b9a\u4e49\u7aef\u70b9\uff08\u57fa\u7840 URL\uff09"
    invoke-static {v3, v4, v10}, Lcom/sillytavern/mobile/ApiMenuOpener;->mkEt(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;
    move-result-object v6
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    const-string v4, "\u6a21\u578b\u540d"
    invoke-static {v3, v4, v11}, Lcom/sillytavern/mobile/ApiMenuOpener;->mkEt(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;
    move-result-object v7
    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    const-string v4, "\u81ea\u5b9a\u4e49 API \u5bc6\u94a5\uff08\u53ef\u9009\uff09"
    invoke-static {v3, v4, v12}, Lcom/sillytavern/mobile/ApiMenuOpener;->mkEt(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;
    move-result-object v8
    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    const-string v4, "\u914d\u7f6e\u540d\u79f0\uff08\u5982\uff1acustom - Default\uff09"
    const-string v10, ""
    invoke-static {v3, v4, v10}, Lcom/sillytavern/mobile/ApiMenuOpener;->mkEt(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;
    move-result-object v10
    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    new-instance v9, Landroid/app/AlertDialog$Builder;
    invoke-direct {v9, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V
    const-string v4, "API \u7ba1\u7406"
    invoke-virtual {v9, v4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    invoke-virtual {v9, v5}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;
    move-object v11, v0
    move-object v12, v6
    move-object v13, v7
    move-object v14, v8
    move-object v1, v11
    move-object v2, v12
    move-object v3, v13
    move-object v4, v14
    move-object v5, v10
    new-instance v0, Lcom/sillytavern/mobile/ApiMenuOpener$SaveClick;
    invoke-direct/range {v0 .. v5}, Lcom/sillytavern/mobile/ApiMenuOpener$SaveClick;-><init>(Lcom/sillytavern/mobile/HomeActivity;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;)V
    check-cast v0, Landroid/content/DialogInterface$OnClickListener;
    const-string v13, "\u4fdd\u5b58"
    invoke-virtual {v9, v13, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    move-object v1, v11
    move-object v2, v12
    move-object v3, v13
    move-object v4, v14
    move-object v5, v10
    new-instance v0, Lcom/sillytavern/mobile/ApiMenuOpener$ShowClick;
    invoke-direct/range {v0 .. v5}, Lcom/sillytavern/mobile/ApiMenuOpener$ShowClick;-><init>(Lcom/sillytavern/mobile/HomeActivity;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;)V
    check-cast v0, Landroid/content/DialogInterface$OnClickListener;
    const-string v13, "\u663e\u793a\u5df2\u6709API"
    invoke-virtual {v9, v13, v0}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    const/4 v14, 0x0
    check-cast v14, Landroid/content/DialogInterface$OnClickListener;
    const-string v13, "\u53d6\u6d88"
    invoke-virtual {v9, v13, v14}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    invoke-virtual {v9}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;
    move-result-object v9
    invoke-virtual {v9}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;
    move-result-object v13
    if-eqz v13, :cond_show
    const v14, 0x20008
    invoke-virtual {v13, v14}, Landroid/view/Window;->clearFlags(I)V
    const/16 v14, 0x11
    invoke-virtual {v13, v14}, Landroid/view/Window;->setSoftInputMode(I)V
    :cond_show
    invoke-virtual {v9}, Landroid/app/Dialog;->show()V
    return-void
.end method

.method private static dp(Lcom/sillytavern/mobile/HomeActivity;F)I
    .locals 2
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
    mul-float v0, v0, p1
    float-to-int v0, v0
    return v0
.end method

.method private static mkEt(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;
    .locals 2
    new-instance v0, Landroid/widget/EditText;
    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V
    move-object v1, p1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V
    move-object v1, p2
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
    const/high16 v1, 0x41600000    # 14.0f
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTextSize(F)V
    const v1, 0xffe9e9ed
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTextColor(I)V
    const v1, 0xff9e9e9e
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHintTextColor(I)V
    return-object v0
.end method
