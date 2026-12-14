.class public final Lcom/sillytavern/mobile/ApiListUI;
.super Ljava/lang/Object;
.source "ApiListUI.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sillytavern/mobile/ApiListUI$SwitchClick;,
        Lcom/sillytavern/mobile/ApiListUI$CopyClick;,
        Lcom/sillytavern/mobile/ApiListUI$DelClick;,
        Lcom/sillytavern/mobile/ApiListUI$ExportClick;
    }
.end annotation


# instance fields
.field private final act:Lcom/sillytavern/mobile/HomeActivity;

.field private box:Landroid/widget/LinearLayout;

.field private dialog:Landroid/app/AlertDialog;


# direct methods
.method public constructor <init>(Lcom/sillytavern/mobile/HomeActivity;)V
    .registers 2

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/sillytavern/mobile/ApiListUI;->act:Lcom/sillytavern/mobile/HomeActivity;

    return-void
.end method

.method static synthetic access$000(Lcom/sillytavern/mobile/ApiListUI;)Lcom/sillytavern/mobile/HomeActivity;
    .registers 1

    .line 18
    iget-object p0, p0, Lcom/sillytavern/mobile/ApiListUI;->act:Lcom/sillytavern/mobile/HomeActivity;

    return-object p0
.end method

.method static synthetic access$100(Lcom/sillytavern/mobile/ApiListUI;)Landroid/app/AlertDialog;
    .registers 1

    .line 18
    iget-object p0, p0, Lcom/sillytavern/mobile/ApiListUI;->dialog:Landroid/app/AlertDialog;

    return-object p0
.end method

.method static synthetic access$200(Lcom/sillytavern/mobile/ApiListUI;Ljava/lang/String;)V
    .registers 2

    .line 18
    invoke-direct {p0, p1}, Lcom/sillytavern/mobile/ApiListUI;->copyText(Ljava/lang/String;)V

    return-void
.end method

.method private copyText(Ljava/lang/String;)V
    .registers 5

    .line 161
    :try_start_0
    iget-object v0, p0, Lcom/sillytavern/mobile/ApiListUI;->act:Lcom/sillytavern/mobile/HomeActivity;

    const-string v1, "clipboard"

    invoke-virtual {v0, v1}, Lcom/sillytavern/mobile/HomeActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    .line 162
    const-string v1, "api"

    invoke-static {v1, p1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 163
    iget-object p1, p0, Lcom/sillytavern/mobile/ApiListUI;->act:Lcom/sillytavern/mobile/HomeActivity;

    const-string v0, "\u5df2\u590d\u5236\u5230\u526a\u8d34\u677f"

    invoke-static {p1, v0}, Lcom/sillytavern/mobile/HomeActivity;->access$toast(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;)V
    :try_end_1a
    .catchall {:try_start_0 .. :try_end_1a} :catchall_1b

    .line 166
    goto :goto_3c

    .line 164
    :catchall_1b
    move-exception p1

    .line 165
    iget-object v0, p0, Lcom/sillytavern/mobile/ApiListUI;->act:Lcom/sillytavern/mobile/HomeActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u590d\u5236\u5931\u8d25:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/sillytavern/mobile/HomeActivity;->access$toast(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;)V

    .line 167
    :goto_3c
    return-void
.end method

.method static dec(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 27
    :try_start_0
    const-string v0, "UTF-8"

    invoke-static {p0, v0}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_6
    .catchall {:try_start_0 .. :try_end_6} :catchall_7

    return-object p0

    .line 28
    :catchall_7
    move-exception v0

    return-object p0
.end method

.method static dp(Landroid/content/Context;F)I
    .registers 2

    .line 38
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float p0, p0, p1

    float-to-int p0, p0

    return p0
.end method

.method static mask(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 32
    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    .line 33
    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x8

    const-string v2, "****"

    if-ge v0, v1, :cond_10

    return-object v2

    .line 34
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
.method public show()V
    .registers 25

    .line 43
    move-object/from16 v7, p0

    const-string v0, ""

    :try_start_4
    iget-object v1, v7, Lcom/sillytavern/mobile/ApiListUI;->act:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v1}, Lcom/sillytavern/mobile/HomeActivity;->access$getBridge$p(Lcom/sillytavern/mobile/HomeActivity;)Lcom/sillytavern/mobile/BackupBridge;

    move-result-object v1

    .line 44
    invoke-virtual {v1}, Lcom/sillytavern/mobile/BackupBridge;->listProfiles()Ljava/lang/String;

    move-result-object v1

    .line 45
    iget-object v2, v7, Lcom/sillytavern/mobile/ApiListUI;->act:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v1}, Lcom/sillytavern/mobile/ApiListUI;->dec(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/sillytavern/mobile/HomeActivity;->access$parse(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 46
    const-string v2, "items"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v8

    .line 47
    if-eqz v8, :cond_28b

    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-nez v2, :cond_28

    goto/16 :goto_28b

    .line 51
    :cond_28
    const-string v2, "selected"

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 53
    new-instance v10, Landroid/widget/ScrollView;

    iget-object v1, v7, Lcom/sillytavern/mobile/ApiListUI;->act:Lcom/sillytavern/mobile/HomeActivity;

    invoke-direct {v10, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 54
    const/4 v11, 0x1

    invoke-virtual {v10, v11}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 55
    const/4 v12, 0x0

    invoke-virtual {v10, v12}, Landroid/widget/ScrollView;->setScrollbarFadingEnabled(Z)V

    .line 56
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, v7, Lcom/sillytavern/mobile/ApiListUI;->act:Lcom/sillytavern/mobile/HomeActivity;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, v7, Lcom/sillytavern/mobile/ApiListUI;->box:Landroid/widget/LinearLayout;

    .line 57
    invoke-virtual {v1, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 58
    iget-object v1, v7, Lcom/sillytavern/mobile/ApiListUI;->act:Lcom/sillytavern/mobile/HomeActivity;

    const/high16 v13, 0x41000000    # 8.0f

    invoke-static {v1, v13}, Lcom/sillytavern/mobile/ApiListUI;->dp(Landroid/content/Context;F)I

    move-result v1

    .line 59
    iget-object v2, v7, Lcom/sillytavern/mobile/ApiListUI;->box:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1, v1, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 60
    iget-object v1, v7, Lcom/sillytavern/mobile/ApiListUI;->box:Landroid/widget/LinearLayout;

    invoke-virtual {v10, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 62
    const/4 v14, 0x0

    :goto_5c
    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    move-result v1

    const/4 v2, -0x1

    const/4 v15, -0x2

    if-ge v14, v1, :cond_23f

    .line 63
    invoke-virtual {v8, v14}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    .line 64
    if-nez v1, :cond_77

    move-object/from16 v19, v0

    move-object/from16 v20, v8

    move-object/from16 v18, v9

    move-object/from16 v23, v10

    const/4 v8, 0x0

    const/high16 v16, 0x41000000    # 8.0f

    goto/16 :goto_22f

    .line 65
    :cond_77
    const-string v3, "id"

    invoke-virtual {v1, v3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 66
    const-string v3, "name"

    invoke-virtual {v1, v3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 67
    const-string v3, "url"

    invoke-virtual {v1, v3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 68
    const-string v3, "model"

    invoke-virtual {v1, v3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 69
    const-string v13, "key"

    invoke-virtual {v1, v13, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 70
    invoke-virtual {v5, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v17

    .line 72
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v12, v7, Lcom/sillytavern/mobile/ApiListUI;->act:Lcom/sillytavern/mobile/HomeActivity;

    invoke-direct {v1, v12}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 73
    invoke-virtual {v1, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 74
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v12, v2, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 76
    iget-object v2, v7, Lcom/sillytavern/mobile/ApiListUI;->act:Lcom/sillytavern/mobile/HomeActivity;

    const/high16 v15, 0x41200000    # 10.0f

    invoke-static {v2, v15}, Lcom/sillytavern/mobile/ApiListUI;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, v12, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 77
    invoke-virtual {v1, v12}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 78
    const v2, -0xdbdbd8

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 79
    iget-object v2, v7, Lcom/sillytavern/mobile/ApiListUI;->act:Lcom/sillytavern/mobile/HomeActivity;

    const/high16 v12, 0x41400000    # 12.0f

    invoke-static {v2, v12}, Lcom/sillytavern/mobile/ApiListUI;->dp(Landroid/content/Context;F)I

    move-result v2

    iget-object v11, v7, Lcom/sillytavern/mobile/ApiListUI;->act:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v11, v15}, Lcom/sillytavern/mobile/ApiListUI;->dp(Landroid/content/Context;F)I

    move-result v11

    iget-object v15, v7, Lcom/sillytavern/mobile/ApiListUI;->act:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v15, v12}, Lcom/sillytavern/mobile/ApiListUI;->dp(Landroid/content/Context;F)I

    move-result v12

    iget-object v15, v7, Lcom/sillytavern/mobile/ApiListUI;->act:Lcom/sillytavern/mobile/HomeActivity;

    move-object/from16 v19, v0

    const/high16 v0, 0x41200000    # 10.0f

    invoke-static {v15, v0}, Lcom/sillytavern/mobile/ApiListUI;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-virtual {v1, v2, v11, v12, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 81
    new-instance v0, Landroid/widget/TextView;

    iget-object v2, v7, Lcom/sillytavern/mobile/ApiListUI;->act:Lcom/sillytavern/mobile/HomeActivity;

    invoke-direct {v0, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 82
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "\u25b8  "

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    if-eqz v17, :cond_f7

    const-string v11, "\uff08\u5f53\u524d\uff09"

    goto :goto_f9

    :cond_f7
    move-object/from16 v11, v19

    :goto_f9
    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 83
    const v2, -0x161613

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 84
    const/high16 v2, 0x41800000    # 16.0f

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 85
    const/4 v2, 0x0

    invoke-virtual {v0, v2, v2, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 86
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 88
    new-instance v11, Landroid/widget/LinearLayout;

    iget-object v2, v7, Lcom/sillytavern/mobile/ApiListUI;->act:Lcom/sillytavern/mobile/HomeActivity;

    invoke-direct {v11, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 89
    const/4 v12, 0x1

    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 90
    const/16 v2, 0x8

    invoke-virtual {v11, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 91
    iget-object v2, v7, Lcom/sillytavern/mobile/ApiListUI;->act:Lcom/sillytavern/mobile/HomeActivity;

    const/high16 v15, 0x41000000    # 8.0f

    invoke-static {v2, v15}, Lcom/sillytavern/mobile/ApiListUI;->dp(Landroid/content/Context;F)I

    move-result v2

    const/4 v15, 0x0

    invoke-virtual {v11, v15, v2, v15, v15}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 93
    new-instance v2, Landroid/widget/TextView;

    iget-object v15, v7, Lcom/sillytavern/mobile/ApiListUI;->act:Lcom/sillytavern/mobile/HomeActivity;

    invoke-direct {v2, v15}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 94
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "\u7aef\u70b9: "

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v15, "\n\u6a21\u578b: "

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v15, "\n\u5bc6\u94a5: "

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-static {v13}, Lcom/sillytavern/mobile/ApiListUI;->mask(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v2, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 95
    const v12, -0x464641

    invoke-virtual {v2, v12}, Landroid/widget/TextView;->setTextColor(I)V

    .line 96
    const/high16 v12, 0x41600000    # 14.0f

    invoke-virtual {v2, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 97
    invoke-virtual {v11, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 99
    new-instance v12, Landroid/widget/LinearLayout;

    iget-object v2, v7, Lcom/sillytavern/mobile/ApiListUI;->act:Lcom/sillytavern/mobile/HomeActivity;

    invoke-direct {v12, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 100
    const/4 v2, 0x0

    invoke-virtual {v12, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 101
    iget-object v15, v7, Lcom/sillytavern/mobile/ApiListUI;->act:Lcom/sillytavern/mobile/HomeActivity;

    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {v15, v2}, Lcom/sillytavern/mobile/ApiListUI;->dp(Landroid/content/Context;F)I

    move-result v15

    const/4 v2, 0x0

    invoke-virtual {v12, v2, v15, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 103
    new-instance v2, Landroid/widget/Button;

    iget-object v15, v7, Lcom/sillytavern/mobile/ApiListUI;->act:Lcom/sillytavern/mobile/HomeActivity;

    invoke-direct {v2, v15}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 104
    const-string v15, "\u5207\u6362"

    invoke-virtual {v2, v15}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 105
    new-instance v15, Lcom/sillytavern/mobile/ApiListUI$SwitchClick;

    invoke-direct {v15, v7, v6}, Lcom/sillytavern/mobile/ApiListUI$SwitchClick;-><init>(Lcom/sillytavern/mobile/ApiListUI;Ljava/lang/String;)V

    invoke-virtual {v2, v15}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 106
    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    move-object/from16 v18, v9

    const/high16 v9, 0x3f800000    # 1.0f

    move-object/from16 v20, v1

    move-object/from16 v21, v3

    const/4 v1, -0x2

    const/4 v3, 0x0

    invoke-direct {v15, v3, v1, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 107
    invoke-virtual {v2, v15}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 108
    invoke-virtual {v12, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 110
    new-instance v15, Landroid/widget/Button;

    iget-object v1, v7, Lcom/sillytavern/mobile/ApiListUI;->act:Lcom/sillytavern/mobile/HomeActivity;

    invoke-direct {v15, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 111
    const-string v1, "\u590d\u5236"

    invoke-virtual {v15, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 112
    new-instance v3, Lcom/sillytavern/mobile/ApiListUI$CopyClick;

    move-object/from16 v2, v20

    move-object v1, v3

    move-object/from16 v22, v2

    const/high16 v16, 0x41000000    # 8.0f

    move-object/from16 v2, p0

    move-object v9, v3

    move-object/from16 v20, v21

    move-object v3, v5

    move-object/from16 v23, v10

    move-object v10, v5

    move-object/from16 v5, v20

    move-object/from16 v20, v8

    move-object v8, v6

    move-object v6, v13

    invoke-direct/range {v1 .. v6}, Lcom/sillytavern/mobile/ApiListUI$CopyClick;-><init>(Lcom/sillytavern/mobile/ApiListUI;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v15, v9}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 113
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, -0x2

    const/4 v4, 0x0

    invoke-direct {v1, v4, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v15, v1}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 114
    invoke-virtual {v12, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 116
    new-instance v1, Landroid/widget/Button;

    iget-object v2, v7, Lcom/sillytavern/mobile/ApiListUI;->act:Lcom/sillytavern/mobile/HomeActivity;

    invoke-direct {v1, v2}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 117
    const-string v2, "\u5220\u9664"

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 118
    new-instance v2, Lcom/sillytavern/mobile/ApiListUI$DelClick;

    invoke-direct {v2, v7, v8, v10}, Lcom/sillytavern/mobile/ApiListUI$DelClick;-><init>(Lcom/sillytavern/mobile/ApiListUI;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 119
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, -0x2

    const/4 v8, 0x0

    invoke-direct {v2, v8, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 120
    invoke-virtual {v12, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 122
    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 123
    move-object/from16 v9, v22

    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 125
    nop

    .line 126
    new-instance v12, Lcom/sillytavern/mobile/ApiListUI$1;

    move-object v1, v12

    move-object/from16 v2, p0

    move-object v3, v11

    move-object v4, v0

    move-object v5, v10

    move/from16 v6, v17

    invoke-direct/range {v1 .. v6}, Lcom/sillytavern/mobile/ApiListUI$1;-><init>(Lcom/sillytavern/mobile/ApiListUI;Landroid/widget/LinearLayout;Landroid/widget/TextView;Ljava/lang/String;Z)V

    invoke-virtual {v0, v12}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 138
    iget-object v0, v7, Lcom/sillytavern/mobile/ApiListUI;->box:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 62
    :goto_22f
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v9, v18

    move-object/from16 v0, v19

    move-object/from16 v8, v20

    move-object/from16 v10, v23

    const/4 v11, 0x1

    const/4 v12, 0x0

    const/high16 v13, 0x41000000    # 8.0f

    goto/16 :goto_5c

    .line 141
    :cond_23f
    move-object/from16 v20, v8

    move-object/from16 v23, v10

    new-instance v0, Landroid/widget/Button;

    iget-object v1, v7, Lcom/sillytavern/mobile/ApiListUI;->act:Lcom/sillytavern/mobile/HomeActivity;

    invoke-direct {v0, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 142
    const-string v1, "\u5168\u90e8\u5bfc\u51fa"

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 143
    new-instance v1, Lcom/sillytavern/mobile/ApiListUI$ExportClick;

    move-object/from16 v3, v20

    invoke-direct {v1, v7, v3}, Lcom/sillytavern/mobile/ApiListUI$ExportClick;-><init>(Lcom/sillytavern/mobile/ApiListUI;Lorg/json/JSONArray;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 144
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 146
    iget-object v1, v7, Lcom/sillytavern/mobile/ApiListUI;->box:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 148
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, v7, Lcom/sillytavern/mobile/ApiListUI;->act:Lcom/sillytavern/mobile/HomeActivity;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "\u5df2\u6709 API \u914d\u7f6e"

    .line 149
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 150
    move-object/from16 v1, v23

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u5173\u95ed"

    const/4 v2, 0x0

    .line 151
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 152
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    iput-object v0, v7, Lcom/sillytavern/mobile/ApiListUI;->dialog:Landroid/app/AlertDialog;

    .line 153
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 156
    goto :goto_2b4

    .line 48
    :cond_28b
    :goto_28b
    iget-object v0, v7, Lcom/sillytavern/mobile/ApiListUI;->act:Lcom/sillytavern/mobile/HomeActivity;

    const-string v1, "\u6682\u65e0\u5df2\u4fdd\u5b58\u7684\u8fde\u63a5\u914d\u7f6e\uff08\u5148\u5728\u9152\u9986\u4fdd\u5b58\uff0c\u6216\u7528\u4fdd\u5b58\u6309\u94ae\u65b0\u5efa\uff09"

    invoke-static {v0, v1}, Lcom/sillytavern/mobile/HomeActivity;->access$toast(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;)V
    :try_end_292
    .catchall {:try_start_4 .. :try_end_292} :catchall_293

    .line 49
    return-void

    .line 154
    :catchall_293
    move-exception v0

    .line 155
    iget-object v1, v7, Lcom/sillytavern/mobile/ApiListUI;->act:Lcom/sillytavern/mobile/HomeActivity;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u8bfb\u53d6 API \u5931\u8d25:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/sillytavern/mobile/HomeActivity;->access$toast(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;)V

    .line 157
    :goto_2b4
    return-void
.end method
