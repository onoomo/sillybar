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
    .registers 4
    new-instance v0, Lcom/sillytavern/mobile/ApiListUI;
    iget-object v1, p0, Lcom/sillytavern/mobile/ApiMenuOpener$ShowClick;->act:Lcom/sillytavern/mobile/HomeActivity;
    invoke-direct {v0, v1}, Lcom/sillytavern/mobile/ApiListUI;-><init>(Lcom/sillytavern/mobile/HomeActivity;)V
    invoke-virtual {v0}, Lcom/sillytavern/mobile/ApiListUI;->show()V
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
