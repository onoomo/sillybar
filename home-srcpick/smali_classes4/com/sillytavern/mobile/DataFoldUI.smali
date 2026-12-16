.class public Lcom/sillytavern/mobile/DataFoldUI;
.super Ljava/lang/Object;
.source "DataFoldUI.java"


# static fields
.field private static final PREF:Ljava/lang/String; = "data_fold_flags"

.field private static act:Landroid/app/Activity;

.field private static dBody:Landroid/widget/LinearLayout;

.field private static dChevron:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Landroid/widget/LinearLayout;
    .registers 1

    .line 23
    sget-object v0, Lcom/sillytavern/mobile/DataFoldUI;->dBody:Landroid/widget/LinearLayout;

    return-object v0
.end method

.method static synthetic access$100(Z)V
    .registers 1

    .line 23
    invoke-static {p0}, Lcom/sillytavern/mobile/DataFoldUI;->applyFold(Z)V

    return-void
.end method

.method static synthetic access$200(Ljava/lang/String;Z)V
    .registers 2

    .line 23
    invoke-static {p0, p1}, Lcom/sillytavern/mobile/DataFoldUI;->setBool(Ljava/lang/String;Z)V

    return-void
.end method

.method private static applyFold(Z)V
    .registers 3

    .line 106
    sget-object v0, Lcom/sillytavern/mobile/DataFoldUI;->dBody:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_d

    if-eqz p0, :cond_8

    const/4 v1, 0x0

    goto :goto_a

    :cond_8
    const/16 v1, 0x8

    :goto_a
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 107
    :cond_d
    sget-object v0, Lcom/sillytavern/mobile/DataFoldUI;->dChevron:Landroid/widget/TextView;

    if-eqz v0, :cond_1b

    if-eqz p0, :cond_16

    const-string p0, "\u2303"

    goto :goto_18

    :cond_16
    const-string p0, "\u2304"

    :goto_18
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 108
    :cond_1b
    return-void
.end method

.method public static build(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    .registers 10

    .line 31
    sput-object p0, Lcom/sillytavern/mobile/DataFoldUI;->act:Landroid/app/Activity;

    .line 36
    const/4 v0, 0x0

    :try_start_3
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 37
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 38
    const/16 v2, 0x10

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 39
    const/high16 v2, 0x41400000    # 12.0f

    invoke-static {v2}, Lcom/sillytavern/mobile/DataFoldUI;->dp(F)I

    move-result v3

    const/high16 v4, 0x41800000    # 16.0f

    invoke-static {v4}, Lcom/sillytavern/mobile/DataFoldUI;->dp(F)I

    move-result v5

    invoke-static {v2}, Lcom/sillytavern/mobile/DataFoldUI;->dp(F)I

    move-result v2

    invoke-static {v4}, Lcom/sillytavern/mobile/DataFoldUI;->dp(F)I

    move-result v4

    invoke-virtual {v1, v3, v5, v2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 40
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 41
    const/high16 v3, 0x41200000    # 10.0f

    invoke-static {v3}, Lcom/sillytavern/mobile/DataFoldUI;->dp(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 42
    invoke-virtual {v2, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 43
    const-string v3, "HAIRLINE"

    const v4, -0xc5c5be

    invoke-static {v3, v4}, Lcom/sillytavern/mobile/DataFoldUI;->c(Ljava/lang/String;I)I

    move-result v3

    const/4 v4, 0x1

    invoke-virtual {v2, v4, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 44
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 45
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v5, -0x2

    invoke-direct {v2, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 47
    const/high16 v6, 0x41600000    # 14.0f

    invoke-static {v6}, Lcom/sillytavern/mobile/DataFoldUI;->dp(F)I

    move-result v6

    iput v6, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 48
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 50
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 51
    const-string v6, "\u6570\u636e\u7ba1\u7406"

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 52
    const/high16 v6, 0x41880000    # 17.0f

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 53
    const-string v6, "INK"

    const v7, -0x171716

    invoke-static {v6, v7}, Lcom/sillytavern/mobile/DataFoldUI;->c(Ljava/lang/String;I)I

    move-result v6

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 54
    sget-object v6, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v2, v6, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 55
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v6, v0, v5, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 57
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 59
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    sput-object v2, Lcom/sillytavern/mobile/DataFoldUI;->dChevron:Landroid/widget/TextView;

    .line 60
    const/high16 v6, 0x41900000    # 18.0f

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 61
    sget-object v2, Lcom/sillytavern/mobile/DataFoldUI;->dChevron:Landroid/widget/TextView;

    const-string v6, "MUTED"

    const v7, -0x75756e

    invoke-static {v6, v7}, Lcom/sillytavern/mobile/DataFoldUI;->c(Ljava/lang/String;I)I

    move-result v6

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 62
    sget-object v2, Lcom/sillytavern/mobile/DataFoldUI;->dChevron:Landroid/widget/TextView;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 64
    sget-object v2, Lcom/sillytavern/mobile/DataFoldUI;->dChevron:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 67
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    sput-object v2, Lcom/sillytavern/mobile/DataFoldUI;->dBody:Landroid/widget/LinearLayout;

    .line 68
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 69
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 71
    const/high16 v3, 0x40800000    # 4.0f

    invoke-static {v3}, Lcom/sillytavern/mobile/DataFoldUI;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 72
    const/high16 v3, 0x40c00000    # 6.0f

    invoke-static {v3}, Lcom/sillytavern/mobile/DataFoldUI;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 73
    sget-object v3, Lcom/sillytavern/mobile/DataFoldUI;->dBody:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 75
    const-string v2, "ui_data_open"

    invoke-static {v2, v4}, Lcom/sillytavern/mobile/DataFoldUI;->getBool(Ljava/lang/String;Z)Z

    move-result v2

    .line 76
    invoke-static {v2}, Lcom/sillytavern/mobile/DataFoldUI;->applyFold(Z)V

    .line 78
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 79
    new-instance v2, Lcom/sillytavern/mobile/DataFoldUI$1;

    invoke-direct {v2}, Lcom/sillytavern/mobile/DataFoldUI$1;-><init>()V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 88
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 89
    sget-object v1, Lcom/sillytavern/mobile/DataFoldUI;->dBody:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    :try_end_f1
    .catchall {:try_start_3 .. :try_end_f1} :catchall_134

    .line 93
    :try_start_f1
    const-string p1, "com.sillytavern.mobile.HomeActivity"

    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    const-string v1, "buildDataSection"

    new-array v2, v4, [Ljava/lang/Class;

    const-class v3, Landroid/widget/LinearLayout;

    aput-object v3, v2, v0

    .line 94
    invoke-virtual {p1, v1, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 95
    invoke-virtual {p1, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 96
    sget-object v1, Lcom/sillytavern/mobile/DataFoldUI;->act:Landroid/app/Activity;

    new-array v2, v4, [Ljava/lang/Object;

    sget-object v3, Lcom/sillytavern/mobile/DataFoldUI;->dBody:Landroid/widget/LinearLayout;

    aput-object v3, v2, v0

    invoke-virtual {p1, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_111
    .catchall {:try_start_f1 .. :try_end_111} :catchall_112

    .line 99
    goto :goto_133

    .line 97
    :catchall_112
    move-exception p1

    .line 98
    :try_start_113
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u6570\u636e\u7ba1\u7406\u52a0\u8f7d\u5931\u8d25:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_131
    .catchall {:try_start_113 .. :try_end_131} :catchall_132

    goto :goto_133

    :catchall_132
    move-exception p0

    .line 102
    :goto_133
    goto :goto_155

    .line 100
    :catchall_134
    move-exception p1

    .line 101
    :try_start_135
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u6570\u636e\u7ba1\u7406UI\u521d\u59cb\u5316\u5931\u8d25:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_153
    .catchall {:try_start_135 .. :try_end_153} :catchall_154

    goto :goto_155

    :catchall_154
    move-exception p0

    .line 103
    :goto_155
    return-void
.end method

.method private static c(Ljava/lang/String;I)I
    .registers 3

    .line 120
    :try_start_0
    const-string v0, "com.sillytavern.mobile.HomeActivity"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 121
    invoke-virtual {v0, p0}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    .line 122
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 123
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result p0
    :try_end_13
    .catchall {:try_start_0 .. :try_end_13} :catchall_14

    return p0

    .line 124
    :catchall_14
    move-exception p0

    return p1
.end method

.method private static dp(F)I
    .registers 2

    .line 129
    :try_start_0
    sget-object v0, Lcom/sillytavern/mobile/DataFoldUI;->act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 130
    mul-float v0, v0, p0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p0
    :try_end_12
    .catchall {:try_start_0 .. :try_end_12} :catchall_13

    return p0

    .line 131
    :catchall_13
    move-exception v0

    float-to-int p0, p0

    return p0
.end method

.method private static getBool(Ljava/lang/String;Z)Z
    .registers 5

    .line 111
    :try_start_0
    sget-object v0, Lcom/sillytavern/mobile/DataFoldUI;->act:Landroid/app/Activity;

    const-string v1, "data_fold_flags"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0, p0, p1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0
    :try_end_d
    .catchall {:try_start_0 .. :try_end_d} :catchall_e

    return p0

    :catchall_e
    move-exception p0

    return p1
.end method

.method private static setBool(Ljava/lang/String;Z)V
    .registers 5

    .line 114
    :try_start_0
    sget-object v0, Lcom/sillytavern/mobile/DataFoldUI;->act:Landroid/app/Activity;

    const-string v1, "data_fold_flags"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, p0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_14
    .catchall {:try_start_0 .. :try_end_14} :catchall_15

    goto :goto_16

    :catchall_15
    move-exception p0

    .line 115
    :goto_16
    return-void
.end method
