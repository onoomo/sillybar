.class public final Lcom/sillytavern/mobile/ApiMenuOpener$ShowClick;
.super Ljava/lang/Object;
.source "ApiMenuOpener.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field private final act:Lcom/sillytavern/mobile/HomeActivity;

.field private final etKey:Landroid/widget/EditText;

.field private final etModel:Landroid/widget/EditText;

.field private final etName:Landroid/widget/EditText;

.field private final etUrl:Landroid/widget/EditText;


# direct methods
.method public constructor <init>(Lcom/sillytavern/mobile/HomeActivity;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;)V
    .registers 6

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    iput-object p1, p0, Lcom/sillytavern/mobile/ApiMenuOpener$ShowClick;->act:Lcom/sillytavern/mobile/HomeActivity;

    .line 21
    iput-object p2, p0, Lcom/sillytavern/mobile/ApiMenuOpener$ShowClick;->etUrl:Landroid/widget/EditText;

    .line 22
    iput-object p3, p0, Lcom/sillytavern/mobile/ApiMenuOpener$ShowClick;->etModel:Landroid/widget/EditText;

    .line 23
    iput-object p4, p0, Lcom/sillytavern/mobile/ApiMenuOpener$ShowClick;->etKey:Landroid/widget/EditText;

    .line 24
    iput-object p5, p0, Lcom/sillytavern/mobile/ApiMenuOpener$ShowClick;->etName:Landroid/widget/EditText;

    .line 25
    return-void
.end method

.method static mask(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 28
    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    .line 29
    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x8

    const-string v2, "****"

    if-ge v0, v1, :cond_10

    return-object v2

    .line 30
    :cond_10
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    const/4 v3, 0x6

    invoke-virtual {p0, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 9

    .line 36
    const-string p1, ""

    :try_start_2
    iget-object p2, p0, Lcom/sillytavern/mobile/ApiMenuOpener$ShowClick;->act:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {p2}, Lcom/sillytavern/mobile/HomeActivity;->access$getBridge$p(Lcom/sillytavern/mobile/HomeActivity;)Lcom/sillytavern/mobile/BackupBridge;

    move-result-object p2

    .line 37
    invoke-virtual {p2}, Lcom/sillytavern/mobile/BackupBridge;->listProfiles()Ljava/lang/String;

    move-result-object p2

    .line 38
    iget-object v0, p0, Lcom/sillytavern/mobile/ApiMenuOpener$ShowClick;->act:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v0, p2}, Lcom/sillytavern/mobile/HomeActivity;->access$parse(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    .line 39
    const-string v0, "items"

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 40
    if-eqz v0, :cond_ad

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-nez v1, :cond_22

    goto/16 :goto_ad

    .line 44
    :cond_22
    const-string v1, "selected"

    invoke-virtual {p2, v1, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 45
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 46
    const/4 v2, 0x0

    :goto_2e
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_8c

    .line 47
    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    .line 48
    const-string v4, "name"

    invoke-virtual {v3, v4, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 49
    const-string v5, "["

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 50
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 51
    const-string v5, "]"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 52
    invoke-virtual {v4, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_56

    const-string v4, "(\u5f53\u524d)"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 53
    :cond_56
    const-string v4, "\n\u7aef\u70b9:"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 54
    const-string v4, "url"

    invoke-virtual {v3, v4, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 55
    const-string v4, "\n\u6a21\u578b:"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 56
    const-string v4, "model"

    invoke-virtual {v3, v4, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 57
    const-string v4, "\n\u5bc6\u94a5:"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 58
    const-string v4, "key"

    invoke-virtual {v3, v4, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/sillytavern/mobile/ApiMenuOpener$ShowClick;->mask(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 59
    const-string v3, "\n\n"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 46
    add-int/lit8 v2, v2, 0x1

    goto :goto_2e

    .line 61
    :cond_8c
    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object p2, p0, Lcom/sillytavern/mobile/ApiMenuOpener$ShowClick;->act:Lcom/sillytavern/mobile/HomeActivity;

    invoke-direct {p1, p2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 62
    const-string p2, "\u5df2\u6709 API \u914d\u7f6e"

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 63
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 64
    const-string p2, "\u5173\u95ed"

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 65
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    .line 68
    goto :goto_d6

    .line 41
    :cond_ad
    :goto_ad
    iget-object p1, p0, Lcom/sillytavern/mobile/ApiMenuOpener$ShowClick;->act:Lcom/sillytavern/mobile/HomeActivity;

    const-string p2, "\u6682\u65e0\u5df2\u4fdd\u5b58\u7684\u8fde\u63a5\u914d\u7f6e\uff08\u5148\u5728\u9152\u9986\u4fdd\u5b58\uff0c\u6216\u7528\u4fdd\u5b58\u6309\u94ae\u65b0\u5efa\uff09"

    invoke-static {p1, p2}, Lcom/sillytavern/mobile/HomeActivity;->access$toast(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;)V
    :try_end_b4
    .catchall {:try_start_2 .. :try_end_b4} :catchall_b5

    .line 42
    return-void

    .line 66
    :catchall_b5
    move-exception p1

    .line 67
    iget-object p2, p0, Lcom/sillytavern/mobile/ApiMenuOpener$ShowClick;->act:Lcom/sillytavern/mobile/HomeActivity;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u8bfb\u53d6 API \u5931\u8d25:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/sillytavern/mobile/HomeActivity;->access$toast(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;)V

    .line 69
    :goto_d6
    return-void
.end method

.method touch()Ljava/lang/String;
    .registers 3

    .line 72
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/sillytavern/mobile/ApiMenuOpener$ShowClick;->etUrl:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/sillytavern/mobile/ApiMenuOpener$ShowClick;->etModel:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/sillytavern/mobile/ApiMenuOpener$ShowClick;->etKey:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/sillytavern/mobile/ApiMenuOpener$ShowClick;->etName:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
