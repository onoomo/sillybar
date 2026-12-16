.class public final Lcom/sillytavern/mobile/CharListUI;
.super Ljava/lang/Object;
.source "CharListUI.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sillytavern/mobile/CharListUI$ExportClick;,
        Lcom/sillytavern/mobile/CharListUI$DelClick;,
        Lcom/sillytavern/mobile/CharListUI$ExportAllClick;,
        Lcom/sillytavern/mobile/CharListUI$ImportClick;
    }
.end annotation


# instance fields
.field private final act:Lcom/sillytavern/mobile/HomeActivity;

.field private dialog:Landroid/app/AlertDialog;


# direct methods
.method public constructor <init>(Lcom/sillytavern/mobile/HomeActivity;)V
    .registers 2

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/sillytavern/mobile/CharListUI;->act:Lcom/sillytavern/mobile/HomeActivity;

    return-void
.end method

.method static synthetic access$200(Lcom/sillytavern/mobile/CharListUI;)Lcom/sillytavern/mobile/HomeActivity;
    .registers 1

    .line 16
    iget-object p0, p0, Lcom/sillytavern/mobile/CharListUI;->act:Lcom/sillytavern/mobile/HomeActivity;

    return-object p0
.end method

.method static synthetic access$300(Lcom/sillytavern/mobile/CharListUI;)Landroid/app/AlertDialog;
    .registers 1

    .line 16
    iget-object p0, p0, Lcom/sillytavern/mobile/CharListUI;->dialog:Landroid/app/AlertDialog;

    return-object p0
.end method

.method static dec(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 24
    :try_start_0
    const-string v0, "UTF-8"

    invoke-static {p0, v0}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_6
    .catchall {:try_start_0 .. :try_end_6} :catchall_7

    return-object p0

    .line 25
    :catchall_7
    move-exception v0

    return-object p0
.end method

.method static dp(Landroid/content/Context;F)I
    .registers 2

    .line 29
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float p0, p0, p1

    float-to-int p0, p0

    return p0
.end method


# virtual methods
.method public show()V
    .registers 24

    .line 34
    move-object/from16 v7, p0

    const-string v0, "\u25b8  "

    const-string v8, "KB)"

    const-string v9, "  ("

    const-string v10, ""

    :try_start_a
    iget-object v1, v7, Lcom/sillytavern/mobile/CharListUI;->act:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v1}, Lcom/sillytavern/mobile/HomeActivity;->access$getBridge$p(Lcom/sillytavern/mobile/HomeActivity;)Lcom/sillytavern/mobile/BackupBridge;

    move-result-object v1

    .line 35
    invoke-virtual {v1}, Lcom/sillytavern/mobile/BackupBridge;->listCards()Ljava/lang/String;

    move-result-object v1

    .line 36
    iget-object v2, v7, Lcom/sillytavern/mobile/CharListUI;->act:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v1}, Lcom/sillytavern/mobile/CharListUI;->dec(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/sillytavern/mobile/HomeActivity;->access$parse(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 37
    const-string v2, "items"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v11

    .line 39
    new-instance v12, Landroid/widget/ScrollView;

    iget-object v1, v7, Lcom/sillytavern/mobile/CharListUI;->act:Lcom/sillytavern/mobile/HomeActivity;

    invoke-direct {v12, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 40
    const/4 v13, 0x1

    invoke-virtual {v12, v13}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 41
    const/4 v14, 0x0

    invoke-virtual {v12, v14}, Landroid/widget/ScrollView;->setScrollbarFadingEnabled(Z)V

    .line 42
    new-instance v15, Landroid/widget/LinearLayout;

    iget-object v1, v7, Lcom/sillytavern/mobile/CharListUI;->act:Lcom/sillytavern/mobile/HomeActivity;

    invoke-direct {v15, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 43
    invoke-virtual {v15, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 44
    iget-object v1, v7, Lcom/sillytavern/mobile/CharListUI;->act:Lcom/sillytavern/mobile/HomeActivity;

    const/high16 v6, 0x41000000    # 8.0f

    invoke-static {v1, v6}, Lcom/sillytavern/mobile/CharListUI;->dp(Landroid/content/Context;F)I

    move-result v1

    .line 45
    invoke-virtual {v15, v1, v1, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 46
    invoke-virtual {v12, v15}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 48
    if-eqz v11, :cond_244

    invoke-virtual {v11}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-nez v1, :cond_5c

    move-object/from16 v20, v12

    move-object v1, v15

    const/4 v11, -0x2

    const v12, -0x161613

    goto/16 :goto_24b

    .line 55
    :cond_5c
    const/4 v2, 0x0

    :goto_5d
    invoke-virtual {v11}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v2, v1, :cond_23f

    .line 56
    invoke-virtual {v11, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    .line 57
    if-nez v1, :cond_7a

    move/from16 v17, v2

    move-object/from16 v21, v10

    move-object/from16 v19, v11

    move-object/from16 v20, v12

    move-object v1, v15

    const/4 v11, -0x2

    const v12, -0x161613

    const/high16 v16, 0x41000000    # 8.0f

    goto/16 :goto_230

    .line 58
    :cond_7a
    const-string v6, "file"

    invoke-virtual {v1, v6, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 59
    const-string v5, "name"

    invoke-virtual {v1, v5, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 60
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v17

    if-nez v17, :cond_8d

    move-object v5, v6

    .line 61
    :cond_8d
    const-string v3, "desc"

    invoke-virtual {v1, v3, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 62
    const-string v4, "size"

    invoke-virtual {v1, v4, v14}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    .line 64
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v14, v7, Lcom/sillytavern/mobile/CharListUI;->act:Lcom/sillytavern/mobile/HomeActivity;

    invoke-direct {v4, v14}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 65
    invoke-virtual {v4, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 66
    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    move/from16 v18, v2

    const/4 v2, -0x2

    const/4 v13, -0x1

    invoke-direct {v14, v13, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 68
    iget-object v2, v7, Lcom/sillytavern/mobile/CharListUI;->act:Lcom/sillytavern/mobile/HomeActivity;

    const/high16 v13, 0x41200000    # 10.0f

    invoke-static {v2, v13}, Lcom/sillytavern/mobile/CharListUI;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, v14, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 69
    invoke-virtual {v4, v14}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 70
    const v2, -0xdbdbd8

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 71
    iget-object v2, v7, Lcom/sillytavern/mobile/CharListUI;->act:Lcom/sillytavern/mobile/HomeActivity;

    const/high16 v14, 0x41400000    # 12.0f

    invoke-static {v2, v14}, Lcom/sillytavern/mobile/CharListUI;->dp(Landroid/content/Context;F)I

    move-result v2

    iget-object v14, v7, Lcom/sillytavern/mobile/CharListUI;->act:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v14, v13}, Lcom/sillytavern/mobile/CharListUI;->dp(Landroid/content/Context;F)I

    move-result v14

    iget-object v13, v7, Lcom/sillytavern/mobile/CharListUI;->act:Lcom/sillytavern/mobile/HomeActivity;

    move-object/from16 v21, v10

    const/high16 v10, 0x41400000    # 12.0f

    invoke-static {v13, v10}, Lcom/sillytavern/mobile/CharListUI;->dp(Landroid/content/Context;F)I

    move-result v10

    iget-object v13, v7, Lcom/sillytavern/mobile/CharListUI;->act:Lcom/sillytavern/mobile/HomeActivity;

    move-object/from16 v19, v11

    const/high16 v11, 0x41200000    # 10.0f

    invoke-static {v13, v11}, Lcom/sillytavern/mobile/CharListUI;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-virtual {v4, v2, v14, v10, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 73
    new-instance v10, Landroid/widget/TextView;

    iget-object v2, v7, Lcom/sillytavern/mobile/CharListUI;->act:Lcom/sillytavern/mobile/HomeActivity;

    invoke-direct {v10, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 74
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v10, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 75
    const v11, -0x161613

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 76
    const/high16 v2, 0x41800000    # 16.0f

    invoke-virtual {v10, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 77
    invoke-virtual {v4, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 79
    new-instance v13, Landroid/widget/LinearLayout;

    iget-object v2, v7, Lcom/sillytavern/mobile/CharListUI;->act:Lcom/sillytavern/mobile/HomeActivity;

    invoke-direct {v13, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 80
    const/4 v14, 0x1

    invoke-virtual {v13, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 81
    const/16 v2, 0x8

    invoke-virtual {v13, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 82
    iget-object v2, v7, Lcom/sillytavern/mobile/CharListUI;->act:Lcom/sillytavern/mobile/HomeActivity;

    const/high16 v11, 0x41000000    # 8.0f

    invoke-static {v2, v11}, Lcom/sillytavern/mobile/CharListUI;->dp(Landroid/content/Context;F)I

    move-result v2

    const/4 v11, 0x0

    invoke-virtual {v13, v11, v2, v11, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 84
    new-instance v2, Landroid/widget/TextView;

    iget-object v11, v7, Lcom/sillytavern/mobile/CharListUI;->act:Lcom/sillytavern/mobile/HomeActivity;

    invoke-direct {v2, v11}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 85
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "\u6587\u4ef6: "

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v14, "\n\u7b80\u4ecb: "

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v14

    if-lez v14, :cond_158

    goto :goto_15a

    :cond_158
    const-string v3, "\uff08\u65e0\uff09"

    :goto_15a
    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 86
    const v3, -0x464641

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 87
    const/high16 v3, 0x41600000    # 14.0f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 88
    invoke-virtual {v13, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 90
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, v7, Lcom/sillytavern/mobile/CharListUI;->act:Lcom/sillytavern/mobile/HomeActivity;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 91
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 92
    iget-object v11, v7, Lcom/sillytavern/mobile/CharListUI;->act:Lcom/sillytavern/mobile/HomeActivity;

    const/high16 v14, 0x41000000    # 8.0f

    invoke-static {v11, v14}, Lcom/sillytavern/mobile/CharListUI;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-virtual {v2, v3, v11, v3, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 94
    new-instance v3, Landroid/widget/Button;

    iget-object v11, v7, Lcom/sillytavern/mobile/CharListUI;->act:Lcom/sillytavern/mobile/HomeActivity;

    invoke-direct {v3, v11}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 95
    const-string v11, "\u5bfc\u51fa"

    invoke-virtual {v3, v11}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 96
    new-instance v11, Lcom/sillytavern/mobile/CharListUI$ExportClick;

    invoke-direct {v11, v7, v6}, Lcom/sillytavern/mobile/CharListUI$ExportClick;-><init>(Lcom/sillytavern/mobile/CharListUI;Ljava/lang/String;)V

    invoke-virtual {v3, v11}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 97
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x3f800000    # 1.0f

    move-object/from16 v20, v12

    move-object/from16 v22, v15

    const/4 v12, -0x2

    const/4 v15, 0x0

    invoke-direct {v11, v15, v12, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v11}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 98
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 100
    new-instance v3, Landroid/widget/Button;

    iget-object v11, v7, Lcom/sillytavern/mobile/CharListUI;->act:Lcom/sillytavern/mobile/HomeActivity;

    invoke-direct {v3, v11}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 101
    const-string v11, "\u5220\u9664"

    invoke-virtual {v3, v11}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 102
    new-instance v11, Lcom/sillytavern/mobile/CharListUI$DelClick;

    invoke-direct {v11, v7, v6, v5}, Lcom/sillytavern/mobile/CharListUI$DelClick;-><init>(Lcom/sillytavern/mobile/CharListUI;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3, v11}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 103
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    const/4 v12, 0x0

    invoke-direct {v6, v12, v11, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v6}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 104
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 106
    invoke-virtual {v13, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 107
    invoke-virtual {v4, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 109
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u25be  "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 110
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    .line 111
    new-instance v15, Lcom/sillytavern/mobile/CharListUI$1;

    move-object v1, v15

    move/from16 v17, v18

    move-object/from16 v2, p0

    move-object v3, v13

    move-object v13, v4

    const/4 v5, -0x1

    move-object v4, v10

    const v12, -0x161613

    move-object v5, v6

    const/high16 v16, 0x41000000    # 8.0f

    move-object v6, v14

    invoke-direct/range {v1 .. v6}, Lcom/sillytavern/mobile/CharListUI$1;-><init>(Lcom/sillytavern/mobile/CharListUI;Landroid/widget/LinearLayout;Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v10, v15}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 122
    move-object/from16 v1, v22

    invoke-virtual {v1, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 55
    :goto_230
    add-int/lit8 v2, v17, 0x1

    move-object v15, v1

    move-object/from16 v11, v19

    move-object/from16 v12, v20

    move-object/from16 v10, v21

    const/high16 v6, 0x41000000    # 8.0f

    const/4 v13, 0x1

    const/4 v14, 0x0

    goto/16 :goto_5d

    :cond_23f
    move-object/from16 v20, v12

    move-object v1, v15

    const/4 v11, -0x2

    goto :goto_263

    .line 48
    :cond_244
    move-object/from16 v20, v12

    move-object v1, v15

    const/4 v11, -0x2

    const v12, -0x161613

    .line 49
    :goto_24b
    new-instance v0, Landroid/widget/TextView;

    iget-object v2, v7, Lcom/sillytavern/mobile/CharListUI;->act:Lcom/sillytavern/mobile/HomeActivity;

    invoke-direct {v0, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 50
    const-string v2, "\u6682\u65e0\u89d2\u8272\u5361\u3002\u53ef\u5728\u9152\u9986\u521b\u5efa\uff0c\u6216\u7528\u4e0b\u65b9\u300c\u5bfc\u5165\u89d2\u8272\u300d\u4ece\u624b\u673a\u5bfc\u5165 PNG \u89d2\u8272\u5361\u3002"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 51
    invoke-virtual {v0, v12}, Landroid/widget/TextView;->setTextColor(I)V

    .line 52
    const/high16 v2, 0x41700000    # 15.0f

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 53
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 54
    nop

    .line 126
    :goto_263
    new-instance v0, Landroid/widget/Button;

    iget-object v2, v7, Lcom/sillytavern/mobile/CharListUI;->act:Lcom/sillytavern/mobile/HomeActivity;

    invoke-direct {v0, v2}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 127
    const-string v2, "\u5168\u90e8\u5bfc\u51fa"

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 128
    new-instance v2, Lcom/sillytavern/mobile/CharListUI$ExportAllClick;

    const/4 v3, 0x0

    invoke-direct {v2, v7, v3}, Lcom/sillytavern/mobile/CharListUI$ExportAllClick;-><init>(Lcom/sillytavern/mobile/CharListUI;Lcom/sillytavern/mobile/CharListUI$1;)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 129
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v2, v4, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 131
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 133
    new-instance v0, Landroid/widget/Button;

    iget-object v2, v7, Lcom/sillytavern/mobile/CharListUI;->act:Lcom/sillytavern/mobile/HomeActivity;

    invoke-direct {v0, v2}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 134
    const-string v2, "\u5bfc\u5165\u89d2\u8272"

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 135
    new-instance v2, Lcom/sillytavern/mobile/CharListUI$ImportClick;

    invoke-direct {v2, v7, v3}, Lcom/sillytavern/mobile/CharListUI$ImportClick;-><init>(Lcom/sillytavern/mobile/CharListUI;Lcom/sillytavern/mobile/CharListUI$1;)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 136
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v4, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 138
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    # ===== [删除角色] 第三按钮：打开删除菜单(删角色卡/连同世界书) =====
    new-instance v0, Landroid/widget/Button;

    iget-object v2, v7, Lcom/sillytavern/mobile/CharListUI;->act:Lcom/sillytavern/mobile/HomeActivity;

    invoke-direct {v0, v2}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v2, "\u5220\u9664\u89d2\u8272"

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    new-instance v2, Lcom/sillytavern/mobile/CharListUI$DeleteMenuClick;

    const/4 v3, 0x0

    invoke-direct {v2, v7, v3}, Lcom/sillytavern/mobile/CharListUI$DeleteMenuClick;-><init>(Lcom/sillytavern/mobile/CharListUI;Lcom/sillytavern/mobile/CharListUI$1;)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v4, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 140
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, v7, Lcom/sillytavern/mobile/CharListUI;->act:Lcom/sillytavern/mobile/HomeActivity;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "\u89d2\u8272\u7ba1\u7406\uff08\u9152\u9986\u89d2\u8272\uff09"

    .line 141
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 142
    move-object/from16 v1, v20

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u5173\u95ed"

    .line 143
    invoke-virtual {v0, v1, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 144
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    iput-object v0, v7, Lcom/sillytavern/mobile/CharListUI;->dialog:Landroid/app/AlertDialog;

    .line 145
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V
    :try_end_2c5
    .catchall {:try_start_a .. :try_end_2c5} :catchall_2c6

    .line 148
    goto :goto_2e7

    .line 146
    :catchall_2c6
    move-exception v0

    .line 147
    iget-object v1, v7, Lcom/sillytavern/mobile/CharListUI;->act:Lcom/sillytavern/mobile/HomeActivity;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u8bfb\u53d6\u89d2\u8272\u5361\u5931\u8d25:"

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

    .line 149
    :goto_2e7
    return-void
.end method
