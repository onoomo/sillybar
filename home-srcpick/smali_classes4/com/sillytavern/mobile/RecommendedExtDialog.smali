.class public final Lcom/sillytavern/mobile/RecommendedExtDialog;
.super Ljava/lang/Object;
.source "RecommendedExtDialog.java"


# static fields
.field private static final NAMES:[Ljava/lang/String;

.field private static final URLS:[Ljava/lang/String;

.field private static final DIRS:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    const/4 v0, 0x4

    # ---- NAMES ----
    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0
    const-string v3, "\u9152\u9986\u52a9\u624b (JS-Slash-Runner)"
    aput-object v3, v1, v2

    const/4 v2, 0x1
    const-string v3, "\u5c0f\u767d\u76d2 (LittleWhiteBox)"
    aput-object v3, v1, v2

    const/4 v2, 0x2
    const-string v3, "\u63d0\u793a\u8bcd\u6a21\u677f (ST-Prompt-Template)"
    aput-object v3, v1, v2

    const/4 v2, 0x3
    const-string v3, "\u9ab0\u5b50 (Extension-Dice)"
    aput-object v3, v1, v2

    sput-object v1, Lcom/sillytavern/mobile/RecommendedExtDialog;->NAMES:[Ljava/lang/String;

    # ---- URLS ----
    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0
    const-string v3, "https://github.com/N0VI028/JS-Slash-Runner/archive/refs/heads/main.zip"
    aput-object v3, v1, v2

    const/4 v2, 0x1
    const-string v3, "https://github.com/RT15548/LittleWhiteBox/archive/refs/heads/main.zip"
    aput-object v3, v1, v2

    const/4 v2, 0x2
    const-string v3, "https://github.com/zonde306/ST-Prompt-Template/archive/refs/heads/main.zip"
    aput-object v3, v1, v2

    const/4 v2, 0x3
    const-string v3, "https://github.com/SillyTavern/Extension-Dice/archive/refs/heads/main.zip"
    aput-object v3, v1, v2

    sput-object v1, Lcom/sillytavern/mobile/RecommendedExtDialog;->URLS:[Ljava/lang/String;

    # ---- DIRS ----
    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0
    const-string v3, "JS-Slash-Runner"
    aput-object v3, v1, v2

    const/4 v2, 0x1
    const-string v3, "LittleWhiteBox"
    aput-object v3, v1, v2

    const/4 v2, 0x2
    const-string v3, "ST-Prompt-Template"
    aput-object v3, v1, v2

    const/4 v2, 0x3
    const-string v3, "Extension-Dice"
    aput-object v3, v1, v2

    sput-object v1, Lcom/sillytavern/mobile/RecommendedExtDialog;->DIRS:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static show(Lcom/sillytavern/mobile/HomeActivity;)V
    .locals 6
    .param p0, "activity"    # Lcom/sillytavern/mobile/HomeActivity;

    const/4 v0, 0x4

    new-array v0, v0, [Z

    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "\u63a8\u8350\u6269\u5c55  \uff08\u52fe\u9009\u5b89\u88c5 / \u53d6\u6d88\u5220\u9664\uff09"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    new-instance v2, Lcom/sillytavern/mobile/RecommendedExtDialog$Listener;

    invoke-direct {v2, p0}, Lcom/sillytavern/mobile/RecommendedExtDialog$Listener;-><init>(Lcom/sillytavern/mobile/HomeActivity;)V

    sget-object v3, Lcom/sillytavern/mobile/RecommendedExtDialog;->NAMES:[Ljava/lang/String;

    invoke-virtual {v1, v3, v0, v2}, Landroid/app/AlertDialog$Builder;->setMultiChoiceItems([Ljava/lang/CharSequence;[ZLandroid/content/DialogInterface$OnMultiChoiceClickListener;)Landroid/app/AlertDialog$Builder;

    const-string v3, "\u5173\u95ed"

    check-cast v3, Ljava/lang/CharSequence;

    const/4 v4, 0x0

    check-cast v4, Landroid/content/DialogInterface$OnClickListener;

    invoke-virtual {v1, v3, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v5

    return-void
.end method
