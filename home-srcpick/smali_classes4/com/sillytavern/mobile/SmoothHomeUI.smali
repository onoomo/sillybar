.class public Lcom/sillytavern/mobile/SmoothHomeUI;
.super Ljava/lang/Object;
.source "SmoothHomeUI.java"


# static fields
.field private static final DEF_CALM:Z = true

.field private static final DEF_FPS:I = 0x1e

.field private static final DEF_LAZY:Z = true

.field private static final DEF_TRUNC:I = 0x1e

.field private static final PREF:Ljava/lang/String; = "smooth_home_flags"

.field private static act:Landroid/app/Activity;

.field private static runtimePath:Ljava/lang/String;

.field private static sRootCard:Landroid/widget/LinearLayout;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()V
    .registers 0

    .line 27
    invoke-static {}, Lcom/sillytavern/mobile/SmoothHomeUI;->recommend()V

    return-void
.end method

.method static synthetic access$100(Ljava/lang/String;Ljava/lang/String;Landroid/widget/TextView;)V
    .registers 3

    .line 27
    invoke-static {p0, p1, p2}, Lcom/sillytavern/mobile/SmoothHomeUI;->showPicker(Ljava/lang/String;Ljava/lang/String;Landroid/widget/TextView;)V

    return-void
.end method

.method static synthetic access$200(Ljava/lang/String;Z)V
    .registers 2

    .line 27
    invoke-static {p0, p1}, Lcom/sillytavern/mobile/SmoothHomeUI;->setBool(Ljava/lang/String;Z)V

    return-void
.end method

.method static synthetic access$300()V
    .registers 0

    .line 27
    invoke-static {}, Lcom/sillytavern/mobile/SmoothHomeUI;->writeFlags()V

    return-void
.end method

.method static synthetic access$400(Ljava/lang/String;I)V
    .registers 2

    .line 27
    invoke-static {p0, p1}, Lcom/sillytavern/mobile/SmoothHomeUI;->setInt(Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic access$500()Landroid/app/Activity;
    .registers 1

    .line 27
    sget-object v0, Lcom/sillytavern/mobile/SmoothHomeUI;->act:Landroid/app/Activity;

    return-object v0
.end method

.method public static build(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .registers 10

    .line 39
    sput-object p0, Lcom/sillytavern/mobile/SmoothHomeUI;->act:Landroid/app/Activity;

    .line 40
    sput-object p2, Lcom/sillytavern/mobile/SmoothHomeUI;->runtimePath:Ljava/lang/String;

    .line 43
    :try_start_4
    new-instance p2, Landroid/widget/TextView;

    invoke-direct {p2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 44
    const-string v0, "\u6d41\u7545\u8bbe\u7f6e"

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 45
    const/high16 v0, 0x41500000    # 13.0f

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 46
    const-string v0, "MUTED"

    const v1, -0x75756e

    invoke-static {v0, v1}, Lcom/sillytavern/mobile/SmoothHomeUI;->c(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 47
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/4 v1, 0x1

    invoke-virtual {p2, v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 48
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v0, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 50
    const/high16 v3, 0x41600000    # 14.0f

    invoke-static {v3}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v3

    iput v3, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 51
    const/high16 v3, 0x40c00000    # 6.0f

    invoke-static {v3}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v4

    iput v4, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 52
    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 53
    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 56
    new-instance p2, Landroid/widget/LinearLayout;

    invoke-direct {p2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 57
    invoke-virtual {p2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 58
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 59
    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {v4}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v0, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 60
    const-string v4, "SHEET_BG"

    const v5, -0xdbdbd7

    invoke-static {v4, v5}, Lcom/sillytavern/mobile/SmoothHomeUI;->c(Ljava/lang/String;I)I

    move-result v4

    invoke-virtual {v0, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 61
    const-string v4, "HAIRLINE"

    const v5, -0xc5c5be

    invoke-static {v4, v5}, Lcom/sillytavern/mobile/SmoothHomeUI;->c(Ljava/lang/String;I)I

    move-result v4

    invoke-virtual {v0, v1, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 62
    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 63
    const/high16 v0, 0x41400000    # 12.0f

    invoke-static {v0}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v4

    invoke-static {v3}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v5

    invoke-static {v0}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v6

    invoke-static {v3}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v3

    invoke-virtual {p2, v4, v5, v6, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 64
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 66
    invoke-virtual {p2, v3}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 67
    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 68
    sput-object p2, Lcom/sillytavern/mobile/SmoothHomeUI;->sRootCard:Landroid/widget/LinearLayout;

    .line 71
    const-string p1, "\u4e00\u6b21\u663e\u793a\u591a\u5c11\u5c42"

    const-string v3, "trunc"

    invoke-static {p1, v3}, Lcom/sillytavern/mobile/SmoothHomeUI;->pickerRow(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 72
    invoke-static {}, Lcom/sillytavern/mobile/SmoothHomeUI;->divider()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 74
    const-string p1, "\u51fa\u5b57\u5237\u65b0\u9891\u7387"

    const-string v3, "fps"

    invoke-static {p1, v3}, Lcom/sillytavern/mobile/SmoothHomeUI;->pickerRow(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 75
    invoke-static {}, Lcom/sillytavern/mobile/SmoothHomeUI;->divider()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 77
    const-string p1, "\u7701\u7535\u6a21\u5f0f"

    const-string v3, "calm"

    invoke-static {p1, v3}, Lcom/sillytavern/mobile/SmoothHomeUI;->switchRow(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 78
    invoke-static {}, Lcom/sillytavern/mobile/SmoothHomeUI;->divider()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 80
    const-string p1, "\u8fdc\u5904\u697c\u5c42\u5148\u4e0d\u6392\u7248"

    const-string v3, "lazy"

    invoke-static {p1, v3}, Lcom/sillytavern/mobile/SmoothHomeUI;->switchRow(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 81
    invoke-static {}, Lcom/sillytavern/mobile/SmoothHomeUI;->divider()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 83
    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 84
    const-string v3, "\u4e00\u952e\u63a8\u8350"

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 85
    const/high16 v3, 0x41700000    # 15.0f

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 86
    const-string v3, "ACCENT"

    const v5, -0x1f75a5

    invoke-static {v3, v5}, Lcom/sillytavern/mobile/SmoothHomeUI;->c(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 87
    const/16 v3, 0x11

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 88
    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {v3}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v5

    invoke-static {v0}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v6

    invoke-static {v3}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v3

    invoke-static {v0}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v0

    invoke-virtual {p1, v5, v6, v3, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 89
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 91
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 92
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 93
    new-instance v0, Lcom/sillytavern/mobile/SmoothHomeUI$1;

    invoke-direct {v0}, Lcom/sillytavern/mobile/SmoothHomeUI$1;-><init>()V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 97
    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 99
    invoke-static {p2}, Lcom/sillytavern/mobile/SmoothHomeUI;->refreshCard(Landroid/widget/LinearLayout;)V
    :try_end_12c
    .catchall {:try_start_4 .. :try_end_12c} :catchall_12d

    .line 102
    goto :goto_14f

    .line 100
    :catchall_12d
    move-exception p1

    .line 101
    :try_start_12e
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u6d41\u7545\u8bbe\u7f6eUI\u521d\u59cb\u5316\u5931\u8d25:"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_14d
    .catchall {:try_start_12e .. :try_end_14d} :catchall_14e

    goto :goto_14f

    :catchall_14e
    move-exception p0

    .line 103
    :goto_14f
    return-void
.end method

.method private static c(Ljava/lang/String;I)I
    .registers 3

    .line 295
    :try_start_0
    const-string v0, "com.sillytavern.mobile.HomeActivity"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 296
    invoke-virtual {v0, p0}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    .line 297
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 298
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result p0
    :try_end_13
    .catchall {:try_start_0 .. :try_end_13} :catchall_14

    return p0

    .line 299
    :catchall_14
    move-exception p0

    return p1
.end method

.method private static divider()Landroid/view/View;
    .registers 4

    .line 159
    new-instance v0, Landroid/view/View;

    sget-object v1, Lcom/sillytavern/mobile/SmoothHomeUI;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 160
    const-string v1, "HAIRLINE"

    const v2, -0xc5c5be

    invoke-static {v1, v2}, Lcom/sillytavern/mobile/SmoothHomeUI;->c(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 161
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 163
    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 164
    return-object v0
.end method

.method private static dp(F)I
    .registers 2

    .line 304
    :try_start_0
    sget-object v0, Lcom/sillytavern/mobile/SmoothHomeUI;->act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 305
    mul-float v0, v0, p0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p0
    :try_end_12
    .catchall {:try_start_0 .. :try_end_12} :catchall_13

    return p0

    .line 306
    :catchall_13
    move-exception v0

    float-to-int p0, p0

    return p0
.end method

.method private static fpsText(I)Ljava/lang/String;
    .registers 2

    .line 248
    const/16 v0, 0x1e

    if-lt p0, v0, :cond_7

    const-string p0, "\u6d41\u7545(30)"

    return-object p0

    .line 249
    :cond_7
    const/16 v0, 0x14

    if-lt p0, v0, :cond_e

    const-string p0, "\u5747\u8861(20)"

    return-object p0

    .line 250
    :cond_e
    const-string p0, "\u7701\u7535(10)"

    return-object p0
.end method

.method private static getBool(Ljava/lang/String;Z)Z
    .registers 3

    .line 286
    :try_start_0
    invoke-static {}, Lcom/sillytavern/mobile/SmoothHomeUI;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0, p0, p1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0
    :try_end_8
    .catchall {:try_start_0 .. :try_end_8} :catchall_9

    return p0

    :catchall_9
    move-exception p0

    return p1
.end method

.method private static getInt(Ljava/lang/String;I)I
    .registers 3

    .line 280
    :try_start_0
    invoke-static {}, Lcom/sillytavern/mobile/SmoothHomeUI;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0, p0, p1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0
    :try_end_8
    .catchall {:try_start_0 .. :try_end_8} :catchall_9

    return p0

    :catchall_9
    move-exception p0

    return p1
.end method

.method private static pickerRow(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;
    .registers 7

    .line 107
    new-instance v0, Landroid/widget/TextView;

    sget-object v1, Lcom/sillytavern/mobile/SmoothHomeUI;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 108
    const/high16 v1, 0x41700000    # 15.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 109
    const-string v1, "INK"

    const v2, -0x171716

    invoke-static {v1, v2}, Lcom/sillytavern/mobile/SmoothHomeUI;->c(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 110
    const/high16 v1, 0x40800000    # 4.0f

    invoke-static {v1}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v2

    const/high16 v3, 0x41400000    # 12.0f

    invoke-static {v3}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v4

    invoke-static {v1}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v1

    invoke-static {v3}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v3

    invoke-virtual {v0, v2, v4, v1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 111
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 113
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 114
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 115
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "trunc"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/16 v4, 0x1e

    if-eqz v3, :cond_5e

    invoke-static {v2, v4}, Lcom/sillytavern/mobile/SmoothHomeUI;->getInt(Ljava/lang/String;I)I

    move-result v2

    invoke-static {v2}, Lcom/sillytavern/mobile/SmoothHomeUI;->truncText(I)Ljava/lang/String;

    move-result-object v2

    goto :goto_68

    :cond_5e
    const-string v2, "fps"

    invoke-static {v2, v4}, Lcom/sillytavern/mobile/SmoothHomeUI;->getInt(Ljava/lang/String;I)I

    move-result v2

    invoke-static {v2}, Lcom/sillytavern/mobile/SmoothHomeUI;->fpsText(I)Ljava/lang/String;

    move-result-object v2

    :goto_68
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 116
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 117
    new-instance v1, Lcom/sillytavern/mobile/SmoothHomeUI$2;

    invoke-direct {v1, p1, p0, v0}, Lcom/sillytavern/mobile/SmoothHomeUI$2;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/widget/TextView;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 121
    return-object v0
.end method

.method private static prefs()Landroid/content/SharedPreferences;
    .registers 3

    .line 277
    sget-object v0, Lcom/sillytavern/mobile/SmoothHomeUI;->act:Landroid/app/Activity;

    const-string v1, "smooth_home_flags"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method private static recommend()V
    .registers 3

    .line 212
    const-string v0, "trunc"

    const/16 v1, 0x1e

    invoke-static {v0, v1}, Lcom/sillytavern/mobile/SmoothHomeUI;->setInt(Ljava/lang/String;I)V

    .line 213
    const-string v0, "fps"

    invoke-static {v0, v1}, Lcom/sillytavern/mobile/SmoothHomeUI;->setInt(Ljava/lang/String;I)V

    .line 214
    const-string v0, "calm"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sillytavern/mobile/SmoothHomeUI;->setBool(Ljava/lang/String;Z)V

    .line 215
    const-string v0, "lazy"

    invoke-static {v0, v1}, Lcom/sillytavern/mobile/SmoothHomeUI;->setBool(Ljava/lang/String;Z)V

    .line 216
    invoke-static {}, Lcom/sillytavern/mobile/SmoothHomeUI;->writeFlags()V

    .line 217
    sget-object v0, Lcom/sillytavern/mobile/SmoothHomeUI;->act:Landroid/app/Activity;

    const-string v1, "\u5df2\u8bbe\u4e3a\u63a8\u8350\u503c\uff1a30\u5c42 / \u6d41\u7545\u51fa\u5b57 / \u7701\u7535\u5f00 / \u8fdc\u5904\u4e0d\u6392\u7248"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 219
    sget-object v0, Lcom/sillytavern/mobile/SmoothHomeUI;->sRootCard:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_2d

    invoke-static {v0}, Lcom/sillytavern/mobile/SmoothHomeUI;->refreshCard(Landroid/widget/LinearLayout;)V

    .line 220
    :cond_2d
    sget-object v0, Lcom/sillytavern/mobile/SmoothHomeUI;->sRootCard:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_34

    invoke-static {v0}, Lcom/sillytavern/mobile/SmoothHomeUI;->syncSwitchStates(Landroid/widget/LinearLayout;)V

    .line 221
    :cond_34
    return-void
.end method

.method private static refreshCard(Landroid/widget/LinearLayout;)V
    .registers 5

    .line 169
    const-string v0, "trunc"

    const/16 v1, 0x1e

    invoke-static {v0, v1}, Lcom/sillytavern/mobile/SmoothHomeUI;->getInt(Ljava/lang/String;I)I

    move-result v2

    invoke-static {v2}, Lcom/sillytavern/mobile/SmoothHomeUI;->truncText(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "\u4e00\u6b21\u663e\u793a\u591a\u5c11\u5c42"

    invoke-static {p0, v0, v3, v2}, Lcom/sillytavern/mobile/SmoothHomeUI;->setPickerText(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 170
    const-string v0, "fps"

    invoke-static {v0, v1}, Lcom/sillytavern/mobile/SmoothHomeUI;->getInt(Ljava/lang/String;I)I

    move-result v1

    invoke-static {v1}, Lcom/sillytavern/mobile/SmoothHomeUI;->fpsText(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u51fa\u5b57\u5237\u65b0\u9891\u7387"

    invoke-static {p0, v0, v2, v1}, Lcom/sillytavern/mobile/SmoothHomeUI;->setPickerText(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 171
    return-void
.end method

.method private static setBool(Ljava/lang/String;Z)V
    .registers 3

    .line 289
    :try_start_0
    invoke-static {}, Lcom/sillytavern/mobile/SmoothHomeUI;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, p0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_f
    .catchall {:try_start_0 .. :try_end_f} :catchall_10

    goto :goto_11

    :catchall_10
    move-exception p0

    .line 290
    :goto_11
    return-void
.end method

.method private static setInt(Ljava/lang/String;I)V
    .registers 3

    .line 283
    :try_start_0
    invoke-static {}, Lcom/sillytavern/mobile/SmoothHomeUI;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, p0, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_f
    .catchall {:try_start_0 .. :try_end_f} :catchall_10

    goto :goto_11

    :catchall_10
    move-exception p0

    .line 284
    :goto_11
    return-void
.end method

.method private static setPickerText(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 8

    .line 174
    const/4 v0, 0x0

    :goto_1
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_38

    .line 175
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 176
    instance-of v2, v1, Landroid/widget/TextView;

    if-eqz v2, :cond_35

    invoke-virtual {v1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_35

    .line 177
    check-cast v1, Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 174
    :cond_35
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 180
    :cond_38
    return-void
.end method

.method private static showPicker(Ljava/lang/String;Ljava/lang/String;Landroid/widget/TextView;)V
    .registers 13

    .line 184
    const-string v0, "trunc"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_10

    .line 185
    const/4 v1, 0x5

    new-array v1, v1, [I

    fill-array-data v1, :array_72

    move-object v4, v1

    goto :goto_17

    .line 186
    :cond_10
    const/4 v1, 0x3

    new-array v1, v1, [I

    fill-array-data v1, :array_80

    move-object v4, v1

    .line 187
    :goto_17
    array-length v1, v4

    new-array v1, v1, [Ljava/lang/String;

    .line 188
    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_1c
    array-length v5, v4

    if-ge v3, v5, :cond_37

    .line 189
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2c

    aget v5, v4, v3

    invoke-static {v5}, Lcom/sillytavern/mobile/SmoothHomeUI;->truncText(I)Ljava/lang/String;

    move-result-object v5

    goto :goto_32

    :cond_2c
    aget v5, v4, v3

    invoke-static {v5}, Lcom/sillytavern/mobile/SmoothHomeUI;->fpsText(I)Ljava/lang/String;

    move-result-object v5

    :goto_32
    aput-object v5, v1, v3

    .line 188
    add-int/lit8 v3, v3, 0x1

    goto :goto_1c

    .line 191
    :cond_37
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    const/16 v0, 0x1e

    invoke-static {p0, v0}, Lcom/sillytavern/mobile/SmoothHomeUI;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 192
    nop

    .line 193
    const/4 v8, 0x0

    :goto_42
    array-length v3, v4

    if-ge v2, v3, :cond_4d

    aget v3, v4, v2

    if-ne v3, v0, :cond_4a

    move v8, v2

    :cond_4a
    add-int/lit8 v2, v2, 0x1

    goto :goto_42

    .line 194
    :cond_4d
    nop

    .line 195
    new-instance v0, Landroid/app/AlertDialog$Builder;

    sget-object v2, Lcom/sillytavern/mobile/SmoothHomeUI;->act:Landroid/app/Activity;

    invoke-direct {v0, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 196
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v9, Lcom/sillytavern/mobile/SmoothHomeUI$4;

    move-object v2, v9

    move-object v3, p0

    move-object v5, p2

    move-object v6, p1

    move-object v7, v1

    invoke-direct/range {v2 .. v7}, Lcom/sillytavern/mobile/SmoothHomeUI$4;-><init>(Ljava/lang/String;[ILandroid/widget/TextView;Ljava/lang/String;[Ljava/lang/String;)V

    .line 197
    invoke-virtual {v0, v1, v8, v9}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const/4 p1, 0x0

    .line 207
    const-string p2, "\u53d6\u6d88"

    invoke-virtual {p0, p2, p1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 208
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 209
    return-void

    :array_72
    .array-data 4
        0x3e7
        0x64
        0x32
        0x1e
        0x14
    .end array-data

    :array_80
    .array-data 4
        0x1e
        0x14
        0xa
    .end array-data
.end method

.method private static switchRow(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;
    .registers 8

    .line 126
    new-instance v0, Landroid/widget/LinearLayout;

    sget-object v1, Lcom/sillytavern/mobile/SmoothHomeUI;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 127
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 128
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 129
    const/high16 v2, 0x40800000    # 4.0f

    invoke-static {v2}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v3

    const/high16 v4, 0x41000000    # 8.0f

    invoke-static {v4}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v5

    invoke-static {v2}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v2

    invoke-static {v4}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v4

    invoke-virtual {v0, v3, v5, v2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 130
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 132
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 134
    new-instance v2, Landroid/widget/TextView;

    sget-object v3, Lcom/sillytavern/mobile/SmoothHomeUI;->act:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 135
    invoke-virtual {v2, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 136
    const/high16 p0, 0x41700000    # 15.0f

    invoke-virtual {v2, p0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 137
    const-string p0, "INK"

    const v3, -0x171716

    invoke-static {p0, v3}, Lcom/sillytavern/mobile/SmoothHomeUI;->c(Ljava/lang/String;I)I

    move-result p0

    invoke-virtual {v2, p0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 138
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {p0, v1, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 140
    invoke-virtual {v2, p0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 141
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 143
    new-instance p0, Landroid/widget/Switch;

    sget-object v1, Lcom/sillytavern/mobile/SmoothHomeUI;->act:Landroid/app/Activity;

    invoke-direct {p0, v1}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    .line 144
    const-string v1, "calm"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    const/4 v1, 0x1

    invoke-static {p1, v1}, Lcom/sillytavern/mobile/SmoothHomeUI;->getBool(Ljava/lang/String;Z)Z

    move-result v1

    .line 145
    invoke-virtual {p0, v1}, Landroid/widget/Switch;->setChecked(Z)V

    .line 146
    invoke-virtual {p0, p1}, Landroid/widget/Switch;->setTag(Ljava/lang/Object;)V

    .line 147
    new-instance v1, Lcom/sillytavern/mobile/SmoothHomeUI$3;

    invoke-direct {v1, p1}, Lcom/sillytavern/mobile/SmoothHomeUI$3;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 154
    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 155
    return-object v0
.end method

.method private static syncSwitchStates(Landroid/widget/LinearLayout;)V
    .registers 8

    .line 225
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_54

    .line 226
    invoke-virtual {p0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 227
    instance-of v3, v2, Landroid/widget/Switch;

    const/4 v4, 0x1

    if-eqz v3, :cond_33

    .line 228
    invoke-virtual {v2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 229
    const-string v5, "calm"

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_25

    check-cast v2, Landroid/widget/Switch;

    invoke-virtual {v2, v4}, Landroid/widget/Switch;->setChecked(Z)V

    goto :goto_50

    .line 230
    :cond_25
    const-string v5, "lazy"

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_50

    check-cast v2, Landroid/widget/Switch;

    invoke-virtual {v2, v4}, Landroid/widget/Switch;->setChecked(Z)V

    goto :goto_50

    .line 231
    :cond_33
    instance-of v3, v2, Landroid/widget/LinearLayout;

    if-eqz v3, :cond_50

    .line 232
    check-cast v2, Landroid/widget/LinearLayout;

    .line 233
    const/4 v3, 0x0

    :goto_3a
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v5

    if-ge v3, v5, :cond_51

    .line 234
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    .line 235
    instance-of v6, v5, Landroid/widget/Switch;

    if-eqz v6, :cond_4d

    .line 236
    check-cast v5, Landroid/widget/Switch;

    invoke-virtual {v5, v4}, Landroid/widget/Switch;->setChecked(Z)V

    .line 233
    :cond_4d
    add-int/lit8 v3, v3, 0x1

    goto :goto_3a

    .line 231
    :cond_50
    :goto_50
    nop

    .line 225
    :cond_51
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 241
    :cond_54
    return-void
.end method

.method private static truncText(I)Ljava/lang/String;
    .registers 2

    .line 244
    const/16 v0, 0x3e7

    if-lt p0, v0, :cond_7

    const-string p0, "\u5168\u90e8"

    goto :goto_1a

    :cond_7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " \u5c42"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_1a
    return-object p0
.end method

.method private static writeFlags()V
    .registers 8

    .line 256
    const-string v0, "\","

    :try_start_2
    new-instance v1, Ljava/io/File;

    sget-object v2, Lcom/sillytavern/mobile/SmoothHomeUI;->runtimePath:Ljava/lang/String;

    const-string v3, "public"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 257
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-nez v2, :cond_14

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 258
    :cond_14
    new-instance v2, Ljava/io/File;

    const-string v3, "smooth_flags.json"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 259
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 260
    const/16 v3, 0x7b

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 261
    const-string v3, "\"trunc\":\""

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "trunc"

    const/16 v5, 0x1e

    invoke-static {v4, v5}, Lcom/sillytavern/mobile/SmoothHomeUI;->getInt(Ljava/lang/String;I)I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 262
    const-string v3, "\"fps\":\""

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "fps"

    invoke-static {v4, v5}, Lcom/sillytavern/mobile/SmoothHomeUI;->getInt(Ljava/lang/String;I)I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 263
    const-string v3, "\"calm\":\""

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "calm"

    const/4 v5, 0x1

    invoke-static {v4, v5}, Lcom/sillytavern/mobile/SmoothHomeUI;->getBool(Ljava/lang/String;Z)Z

    move-result v4
    :try_end_5a
    .catchall {:try_start_2 .. :try_end_5a} :catchall_a3

    const-string v6, "1"

    const-string v7, "0"

    if-eqz v4, :cond_62

    move-object v4, v6

    goto :goto_63

    :cond_62
    move-object v4, v7

    :goto_63
    :try_start_63
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 264
    const-string v0, "\"lazy\":\""

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "lazy"

    invoke-static {v3, v5}, Lcom/sillytavern/mobile/SmoothHomeUI;->getBool(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_79

    goto :goto_7a

    :cond_79
    move-object v6, v7

    :goto_7a
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "\""

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 265
    const/16 v0, 0x7d

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 266
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_8d
    .catchall {:try_start_63 .. :try_end_8d} :catchall_a3

    .line 268
    :try_start_8d
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "UTF-8"

    invoke-virtual {v1, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_9a
    .catchall {:try_start_8d .. :try_end_9a} :catchall_9e

    .line 270
    :try_start_9a
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    .line 271
    goto :goto_a4

    .line 270
    :catchall_9e
    move-exception v1

    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    .line 271
    throw v1
    :try_end_a3
    .catchall {:try_start_9a .. :try_end_a3} :catchall_a3

    .line 272
    :catchall_a3
    move-exception v0

    :goto_a4
    nop

    .line 273
    return-void
.end method
