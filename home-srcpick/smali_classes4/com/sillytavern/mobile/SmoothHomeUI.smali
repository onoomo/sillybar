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

.field private static sBody:Landroid/widget/LinearLayout;

.field private static sChevron:Landroid/widget/TextView;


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
    sget-object v0, Lcom/sillytavern/mobile/SmoothHomeUI;->sBody:Landroid/widget/LinearLayout;

    return-object v0
.end method

.method static synthetic access$100(Z)V
    .registers 1

    .line 23
    invoke-static {p0}, Lcom/sillytavern/mobile/SmoothHomeUI;->applyFold(Z)V

    return-void
.end method

.method static synthetic access$200(Ljava/lang/String;Z)V
    .registers 2

    .line 23
    invoke-static {p0, p1}, Lcom/sillytavern/mobile/SmoothHomeUI;->setBool(Ljava/lang/String;Z)V

    return-void
.end method

.method static synthetic access$300()V
    .registers 0

    .line 23
    invoke-static {}, Lcom/sillytavern/mobile/SmoothHomeUI;->recommend()V

    return-void
.end method

.method static synthetic access$400()V
    .registers 0

    .line 23
    invoke-static {}, Lcom/sillytavern/mobile/SmoothHomeUI;->writeFlags()V

    return-void
.end method

.method static synthetic access$500(Ljava/lang/String;I)V
    .registers 2

    .line 23
    invoke-static {p0, p1}, Lcom/sillytavern/mobile/SmoothHomeUI;->setInt(Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic access$600(Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .registers 2

    .line 23
    invoke-static {p0, p1}, Lcom/sillytavern/mobile/SmoothHomeUI;->updateOptions(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    return-void
.end method

.method private static applyFold(Z)V
    .registers 3

    .line 105
    sget-object v0, Lcom/sillytavern/mobile/SmoothHomeUI;->sBody:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_d

    if-eqz p0, :cond_8

    const/4 v1, 0x0

    goto :goto_a

    :cond_8
    const/16 v1, 0x8

    :goto_a
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 106
    :cond_d
    sget-object v0, Lcom/sillytavern/mobile/SmoothHomeUI;->sChevron:Landroid/widget/TextView;

    if-eqz v0, :cond_1b

    if-eqz p0, :cond_16

    const-string p0, "\u2303"

    goto :goto_18

    :cond_16
    const-string p0, "\u2304"

    :goto_18
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 107
    :cond_1b
    return-void
.end method

.method public static build(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .registers 10

    .line 37
    sput-object p0, Lcom/sillytavern/mobile/SmoothHomeUI;->act:Landroid/app/Activity;

    .line 38
    sput-object p2, Lcom/sillytavern/mobile/SmoothHomeUI;->runtimePath:Ljava/lang/String;

    .line 43
    const/4 p2, 0x0

    :try_start_5
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 44
    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 45
    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 46
    const/high16 v1, 0x41400000    # 12.0f

    invoke-static {v1}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v2

    const/high16 v3, 0x41800000    # 16.0f

    invoke-static {v3}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v4

    invoke-static {v1}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v1

    invoke-static {v3}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v3

    invoke-virtual {v0, v2, v4, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 47
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 48
    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {v2}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 49
    invoke-virtual {v1, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 50
    const-string v2, "HAIRLINE"

    const v3, -0xc5c5be

    invoke-static {v2, v3}, Lcom/sillytavern/mobile/SmoothHomeUI;->c(Ljava/lang/String;I)I

    move-result v2

    const/4 v3, 0x1

    invoke-virtual {v1, v3, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 51
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 52
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v4, -0x2

    invoke-direct {v1, v2, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 54
    const/high16 v5, 0x41600000    # 14.0f

    invoke-static {v5}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v5

    iput v5, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 55
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 57
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 58
    const-string v5, "\u6d41\u7545\u8bbe\u7f6e"

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 59
    const/high16 v5, 0x41880000    # 17.0f

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 60
    const-string v5, "INK"

    const v6, -0x171716

    invoke-static {v5, v6}, Lcom/sillytavern/mobile/SmoothHomeUI;->c(Ljava/lang/String;I)I

    move-result v5

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 61
    sget-object v5, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v1, v5, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 62
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v5, p2, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 64
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 66
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/sillytavern/mobile/SmoothHomeUI;->sChevron:Landroid/widget/TextView;

    .line 67
    const/high16 v5, 0x41900000    # 18.0f

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 68
    sget-object v1, Lcom/sillytavern/mobile/SmoothHomeUI;->sChevron:Landroid/widget/TextView;

    const-string v5, "MUTED"

    const v6, -0x75756e

    invoke-static {v5, v6}, Lcom/sillytavern/mobile/SmoothHomeUI;->c(Ljava/lang/String;I)I

    move-result v5

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 69
    sget-object v1, Lcom/sillytavern/mobile/SmoothHomeUI;->sChevron:Landroid/widget/TextView;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 71
    sget-object v1, Lcom/sillytavern/mobile/SmoothHomeUI;->sChevron:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 74
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/sillytavern/mobile/SmoothHomeUI;->sBody:Landroid/widget/LinearLayout;

    .line 75
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 76
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v2, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 78
    const/high16 v2, 0x40800000    # 4.0f

    invoke-static {v2}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 79
    const/high16 v2, 0x40c00000    # 6.0f

    invoke-static {v2}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 80
    sget-object v2, Lcom/sillytavern/mobile/SmoothHomeUI;->sBody:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 82
    const-string v1, "smooth_open"

    invoke-static {v1, v3}, Lcom/sillytavern/mobile/SmoothHomeUI;->getBool(Ljava/lang/String;Z)Z

    move-result v1

    .line 83
    invoke-static {v1}, Lcom/sillytavern/mobile/SmoothHomeUI;->applyFold(Z)V

    .line 85
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 86
    new-instance v1, Lcom/sillytavern/mobile/SmoothHomeUI$1;

    invoke-direct {v1}, Lcom/sillytavern/mobile/SmoothHomeUI$1;-><init>()V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 95
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 96
    sget-object v0, Lcom/sillytavern/mobile/SmoothHomeUI;->sBody:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 98
    invoke-static {}, Lcom/sillytavern/mobile/SmoothHomeUI;->buildBody()V
    :try_end_f6
    .catchall {:try_start_5 .. :try_end_f6} :catchall_f7

    .line 101
    goto :goto_118

    .line 99
    :catchall_f7
    move-exception p1

    .line 100
    :try_start_f8
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u6d41\u7545\u8bbe\u7f6eUI\u521d\u59cb\u5316\u5931\u8d25:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_116
    .catchall {:try_start_f8 .. :try_end_116} :catchall_117

    goto :goto_118

    :catchall_117
    move-exception p0

    .line 102
    :goto_118
    return-void
.end method

.method private static buildBody()V
    .registers 12

    .line 110
    sget-object v0, Lcom/sillytavern/mobile/SmoothHomeUI;->sBody:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 112
    new-instance v0, Landroid/widget/LinearLayout;

    sget-object v1, Lcom/sillytavern/mobile/SmoothHomeUI;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 113
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 114
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 115
    const/high16 v3, 0x41200000    # 10.0f

    invoke-static {v3}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 116
    const-string v3, "SHEET_BG"

    const v4, -0xdbdbd7

    invoke-static {v3, v4}, Lcom/sillytavern/mobile/SmoothHomeUI;->c(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 117
    const-string v3, "HAIRLINE"

    const v4, -0xc5c5be

    invoke-static {v3, v4}, Lcom/sillytavern/mobile/SmoothHomeUI;->c(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v2, v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 118
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 119
    const/high16 v2, 0x41400000    # 12.0f

    invoke-static {v2}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v3

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-static {v4}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v5

    invoke-static {v2}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v6

    invoke-static {v4}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v4

    invoke-virtual {v0, v3, v5, v6, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 120
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 123
    const/4 v3, 0x5

    new-array v6, v3, [I

    fill-array-data v6, :array_154

    new-array v3, v3, [Ljava/lang/String;

    const-string v7, "20 \u5c42"

    const/4 v8, 0x0

    aput-object v7, v3, v8

    const-string v7, "30 \u5c42"

    aput-object v7, v3, v1

    const-string v7, "50 \u5c42"

    const/4 v9, 0x2

    aput-object v7, v3, v9

    const-string v7, "100 \u5c42"

    const/4 v10, 0x3

    aput-object v7, v3, v10

    const/4 v7, 0x4

    const-string v11, "\u5168\u90e8"

    aput-object v11, v3, v7

    .line 126
    const-string v7, "trunc"

    const/16 v11, 0x1e

    invoke-static {v7, v6, v3, v11}, Lcom/sillytavern/mobile/SmoothHomeUI;->optionRow(Ljava/lang/String;[I[Ljava/lang/String;I)Landroid/view/View;

    move-result-object v3

    .line 123
    const-string v6, "\u804a\u5929\u91cc\u4e00\u6b21\u663e\u793a\u591a\u5c11\u5c42"

    const-string v7, "\u5c42\u6570\u8d8a\u591a\u8d8a\u5361\uff08\u6bcf\u5c42\u7684\u72b6\u6001\u680f\u3001\u524d\u7aef\u90fd\u8981\u753b\uff09\u3002\u624b\u673a\u5efa\u8bae 30 \u5c42\uff1b\u5f80\u4e0a\u7ffb\u5230\u5934\u70b9\u201c\u663e\u793a\u66f4\u591a\u6d88\u606f\u201d\u8fd8\u80fd\u770b\u66f4\u65e9\u7684\u3002"

    invoke-static {v6, v7, v3}, Lcom/sillytavern/mobile/SmoothHomeUI;->itemBlock(Ljava/lang/String;Ljava/lang/String;Landroid/view/View;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 128
    invoke-static {}, Lcom/sillytavern/mobile/SmoothHomeUI;->divider()Landroid/view/View;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 130
    new-array v3, v10, [I

    fill-array-data v3, :array_162

    new-array v6, v10, [Ljava/lang/String;

    const-string v7, "\u6d41\u7545"

    aput-object v7, v6, v8

    const-string v7, "\u5747\u8861"

    aput-object v7, v6, v1

    const-string v7, "\u7701\u7535"

    aput-object v7, v6, v9

    .line 133
    const-string v7, "fps"

    invoke-static {v7, v3, v6, v11}, Lcom/sillytavern/mobile/SmoothHomeUI;->optionRow(Ljava/lang/String;[I[Ljava/lang/String;I)Landroid/view/View;

    move-result-object v3

    .line 130
    const-string v6, "\u51fa\u5b57\u65f6\u6bcf\u79d2\u5237\u65b0\u51e0\u6b21"

    const-string v7, "\u751f\u6210\u56de\u590d\u65f6\u5c4f\u5e55\u5237\u65b0\u7684\u9891\u7387\u3002\u5361\u591a\u3001\u624b\u673a\u53d1\u70eb\u65f6\u8c03\u4f4e\uff0c\u5b57\u4f1a\u4e00\u5c0f\u6bb5\u4e00\u5c0f\u6bb5\u5730\u51fa\u3002"

    invoke-static {v6, v7, v3}, Lcom/sillytavern/mobile/SmoothHomeUI;->itemBlock(Ljava/lang/String;Ljava/lang/String;Landroid/view/View;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 135
    invoke-static {}, Lcom/sillytavern/mobile/SmoothHomeUI;->divider()Landroid/view/View;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 137
    const-string v3, "\u7701\u7535\u6a21\u5f0f"

    const-string v6, "\u6682\u505c\u7f8e\u5316\u91cc\u4e00\u76f4\u5728\u52a8\u7684\u88c5\u9970\u52a8\u753b\uff08\u53d1\u70eb\u7684\u5e38\u89c1\u539f\u56e0\uff09\u3002\u52a0\u8f7d\u3001\u751f\u6210\u4e2d\u7684\u8f6c\u5708\u4e0d\u53d7\u5f71\u54cd\u3002"

    const-string v7, "calm"

    invoke-static {v3, v6, v7, v1}, Lcom/sillytavern/mobile/SmoothHomeUI;->switchBlock(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 141
    invoke-static {}, Lcom/sillytavern/mobile/SmoothHomeUI;->divider()Landroid/view/View;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 143
    const-string v3, "\u8fdc\u5904\u7684\u697c\u5c42\u5148\u4e0d\u6392\u7248"

    const-string v6, "\u79bb\u5c4f\u5e55\u4e24\u5c4f\u4ee5\u5916\u7684\u697c\u5c42\uff0c\u6d4f\u89c8\u5668\u5148\u8df3\u8fc7\u4e0d\u6392\uff0c\u6ed1\u5230\u9644\u8fd1\u518d\u6062\u590d\u3002\u5185\u5bb9\u548c\u4f4d\u7f6e\u90fd\u4e0d\u53d8\u3002\u697c\u5c42\u591a\u65f6\u51fa\u5b57\u548c\u6ed1\u52a8\u4f1a\u987a\u5f88\u591a\u3002\u5982\u679c\u54ea\u5f20\u5361\u7684\u65e7\u697c\u5c42\u663e\u793a\u4e0d\u5bf9\uff0c\u5173\u6389\u8fd9\u4e00\u9879\u8bd5\u8bd5\u3002"

    const-string v7, "lazy"

    invoke-static {v3, v6, v7, v1}, Lcom/sillytavern/mobile/SmoothHomeUI;->switchBlock(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 147
    invoke-static {}, Lcom/sillytavern/mobile/SmoothHomeUI;->divider()Landroid/view/View;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 150
    new-instance v3, Landroid/widget/TextView;

    sget-object v6, Lcom/sillytavern/mobile/SmoothHomeUI;->act:Landroid/app/Activity;

    invoke-direct {v3, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 151
    const-string v6, "\u4e00\u952e\u63a8\u8350"

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 152
    const/high16 v6, 0x41700000    # 15.0f

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 153
    const/16 v6, 0x1c

    invoke-static {v6, v6, v11}, Landroid/graphics/Color;->rgb(III)I

    move-result v6

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 154
    const/16 v6, 0x11

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 155
    const/high16 v6, 0x41000000    # 8.0f

    invoke-static {v6}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v7

    invoke-static {v2}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v8

    invoke-static {v6}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v9

    invoke-static {v2}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v2

    invoke-virtual {v3, v7, v8, v9, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 156
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 157
    invoke-static {v6}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {v2, v6}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 158
    const-string v6, "ACCENT"

    const v7, -0x1f75a5

    invoke-static {v6, v7}, Lcom/sillytavern/mobile/SmoothHomeUI;->c(Ljava/lang/String;I)I

    move-result v6

    invoke-virtual {v2, v6}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 159
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 160
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 162
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 163
    new-instance v1, Lcom/sillytavern/mobile/SmoothHomeUI$2;

    invoke-direct {v1}, Lcom/sillytavern/mobile/SmoothHomeUI$2;-><init>()V

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 167
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 169
    sget-object v1, Lcom/sillytavern/mobile/SmoothHomeUI;->sBody:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 170
    return-void

    :array_154
    .array-data 4
        0x14
        0x1e
        0x32
        0x64
        0x3e7
    .end array-data

    :array_162
    .array-data 4
        0x1e
        0x14
        0xa
    .end array-data
.end method

.method private static c(Ljava/lang/String;I)I
    .registers 3

    .line 371
    :try_start_0
    const-string v0, "com.sillytavern.mobile.HomeActivity"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 372
    invoke-virtual {v0, p0}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    .line 373
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 374
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result p0
    :try_end_13
    .catchall {:try_start_0 .. :try_end_13} :catchall_14

    return p0

    .line 375
    :catchall_14
    move-exception p0

    return p1
.end method

.method private static divider()Landroid/view/View;
    .registers 4

    .line 309
    new-instance v0, Landroid/view/View;

    sget-object v1, Lcom/sillytavern/mobile/SmoothHomeUI;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 310
    const-string v1, "HAIRLINE"

    const v2, -0xc5c5be

    invoke-static {v1, v2}, Lcom/sillytavern/mobile/SmoothHomeUI;->c(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 311
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 313
    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {v2}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 314
    invoke-static {v2}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 315
    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 316
    return-object v0
.end method

.method private static dp(F)I
    .registers 2

    .line 380
    :try_start_0
    sget-object v0, Lcom/sillytavern/mobile/SmoothHomeUI;->act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 381
    mul-float v0, v0, p0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p0
    :try_end_12
    .catchall {:try_start_0 .. :try_end_12} :catchall_13

    return p0

    .line 382
    :catchall_13
    move-exception v0

    float-to-int p0, p0

    return p0
.end method

.method private static getBool(Ljava/lang/String;Z)Z
    .registers 3

    .line 362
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

    .line 356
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

.method private static itemBlock(Ljava/lang/String;Ljava/lang/String;Landroid/view/View;)Landroid/view/View;
    .registers 10

    .line 174
    new-instance v0, Landroid/widget/LinearLayout;

    sget-object v1, Lcom/sillytavern/mobile/SmoothHomeUI;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 175
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 176
    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {v2}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v3

    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {v4}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v5

    invoke-static {v2}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v2

    invoke-static {v4}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v6

    invoke-virtual {v0, v3, v5, v2, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 177
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v5, -0x2

    invoke-direct {v2, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 180
    new-instance v2, Landroid/widget/TextView;

    sget-object v6, Lcom/sillytavern/mobile/SmoothHomeUI;->act:Landroid/app/Activity;

    invoke-direct {v2, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 181
    invoke-virtual {v2, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 182
    const/high16 p0, 0x41600000    # 14.0f

    invoke-virtual {v2, p0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 183
    const-string p0, "INK"

    const v6, -0x171716

    invoke-static {p0, v6}, Lcom/sillytavern/mobile/SmoothHomeUI;->c(Ljava/lang/String;I)I

    move-result p0

    invoke-virtual {v2, p0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 184
    sget-object p0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v2, p0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 185
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 187
    new-instance p0, Landroid/widget/TextView;

    sget-object v1, Lcom/sillytavern/mobile/SmoothHomeUI;->act:Landroid/app/Activity;

    invoke-direct {p0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 188
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 189
    const/high16 p1, 0x41380000    # 11.5f

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 190
    const-string p1, "MUTED"

    const v1, -0x75756e

    invoke-static {p1, v1}, Lcom/sillytavern/mobile/SmoothHomeUI;->c(Ljava/lang/String;I)I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 191
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 193
    const/high16 v1, 0x40800000    # 4.0f

    invoke-static {v1}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v1

    iput v1, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 194
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 195
    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 197
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 199
    invoke-static {v4}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result p1

    iput p1, p0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 200
    invoke-virtual {p2, p0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 201
    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 202
    return-object v0
.end method

.method private static optionRow(Ljava/lang/String;[I[Ljava/lang/String;I)Landroid/view/View;
    .registers 12

    .line 254
    new-instance p3, Landroid/widget/LinearLayout;

    sget-object v0, Lcom/sillytavern/mobile/SmoothHomeUI;->act:Landroid/app/Activity;

    invoke-direct {p3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 255
    const/4 v0, 0x0

    invoke-virtual {p3, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 256
    invoke-virtual {p3, v0}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 257
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p3, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 260
    const/4 v1, 0x0

    :goto_19
    array-length v2, p1

    if-ge v1, v2, :cond_7c

    .line 261
    new-instance v2, Landroid/widget/TextView;

    sget-object v4, Lcom/sillytavern/mobile/SmoothHomeUI;->act:Landroid/app/Activity;

    invoke-direct {v2, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 262
    aget-object v4, p2, v1

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 263
    const/high16 v4, 0x41500000    # 13.0f

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 264
    const/16 v4, 0x11

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 265
    const/high16 v4, 0x40400000    # 3.0f

    invoke-static {v4}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v5

    const/high16 v6, 0x41100000    # 9.0f

    invoke-static {v6}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v7

    invoke-static {v4}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v4

    invoke-static {v6}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v6

    invoke-virtual {v2, v5, v7, v4, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 266
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v4, v0, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 268
    const/high16 v5, 0x40000000    # 2.0f

    invoke-static {v5}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v6

    invoke-static {v5}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v5

    invoke-virtual {v4, v6, v0, v5, v0}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 269
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 270
    aget v4, p1, v1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 271
    const/4 v4, 0x1

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setClickable(Z)V

    .line 272
    nop

    .line 273
    new-instance v4, Lcom/sillytavern/mobile/SmoothHomeUI$4;

    invoke-direct {v4, p0, p1, v1, p3}, Lcom/sillytavern/mobile/SmoothHomeUI$4;-><init>(Ljava/lang/String;[IILandroid/widget/LinearLayout;)V

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 281
    invoke-virtual {p3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 260
    add-int/lit8 v1, v1, 0x1

    goto :goto_19

    .line 283
    :cond_7c
    invoke-static {p3, p0}, Lcom/sillytavern/mobile/SmoothHomeUI;->updateOptions(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 284
    return-object p3
.end method

.method private static prefs()Landroid/content/SharedPreferences;
    .registers 3

    .line 353
    sget-object v0, Lcom/sillytavern/mobile/SmoothHomeUI;->act:Landroid/app/Activity;

    const-string v1, "smooth_home_flags"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method private static recommend()V
    .registers 3

    .line 320
    const-string v0, "trunc"

    const/16 v1, 0x1e

    invoke-static {v0, v1}, Lcom/sillytavern/mobile/SmoothHomeUI;->setInt(Ljava/lang/String;I)V

    .line 321
    const-string v0, "fps"

    invoke-static {v0, v1}, Lcom/sillytavern/mobile/SmoothHomeUI;->setInt(Ljava/lang/String;I)V

    .line 322
    const-string v0, "calm"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sillytavern/mobile/SmoothHomeUI;->setBool(Ljava/lang/String;Z)V

    .line 323
    const-string v0, "lazy"

    invoke-static {v0, v1}, Lcom/sillytavern/mobile/SmoothHomeUI;->setBool(Ljava/lang/String;Z)V

    .line 324
    invoke-static {}, Lcom/sillytavern/mobile/SmoothHomeUI;->writeFlags()V

    .line 325
    sget-object v0, Lcom/sillytavern/mobile/SmoothHomeUI;->act:Landroid/app/Activity;

    const-string v1, "\u5df2\u8bbe\u4e3a\u63a8\u8350\u503c\uff1a30 \u5c42 / \u6d41\u7545\u51fa\u5b57 / \u7701\u7535\u5f00 / \u8fdc\u5904\u4e0d\u6392\u7248\u5f00"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 326
    invoke-static {}, Lcom/sillytavern/mobile/SmoothHomeUI;->buildBody()V

    .line 327
    return-void
.end method

.method private static setBool(Ljava/lang/String;Z)V
    .registers 3

    .line 365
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

    .line 366
    :goto_11
    return-void
.end method

.method private static setInt(Ljava/lang/String;I)V
    .registers 3

    .line 359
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

    .line 360
    :goto_11
    return-void
.end method

.method private static switchBlock(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Landroid/view/View;
    .registers 12

    .line 207
    new-instance v0, Landroid/widget/LinearLayout;

    sget-object v1, Lcom/sillytavern/mobile/SmoothHomeUI;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 208
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 209
    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {v2}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v3

    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {v4}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v5

    invoke-static {v2}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v2

    invoke-static {v4}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v4

    invoke-virtual {v0, v3, v5, v2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 210
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 213
    new-instance v2, Landroid/widget/LinearLayout;

    sget-object v5, Lcom/sillytavern/mobile/SmoothHomeUI;->act:Landroid/app/Activity;

    invoke-direct {v2, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 214
    const/4 v5, 0x0

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 215
    const/16 v6, 0x10

    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 216
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 219
    new-instance v6, Landroid/widget/TextView;

    sget-object v7, Lcom/sillytavern/mobile/SmoothHomeUI;->act:Landroid/app/Activity;

    invoke-direct {v6, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 220
    invoke-virtual {v6, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 221
    const/high16 p0, 0x41600000    # 14.0f

    invoke-virtual {v6, p0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 222
    const-string p0, "INK"

    const v7, -0x171716

    invoke-static {p0, v7}, Lcom/sillytavern/mobile/SmoothHomeUI;->c(Ljava/lang/String;I)I

    move-result p0

    invoke-virtual {v6, p0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 223
    sget-object p0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v6, p0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 224
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {p0, v5, v4, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, p0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 226
    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 228
    new-instance p0, Landroid/widget/Switch;

    sget-object v1, Lcom/sillytavern/mobile/SmoothHomeUI;->act:Landroid/app/Activity;

    invoke-direct {p0, v1}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    .line 229
    invoke-static {p2, p3}, Lcom/sillytavern/mobile/SmoothHomeUI;->getBool(Ljava/lang/String;Z)Z

    move-result p3

    invoke-virtual {p0, p3}, Landroid/widget/Switch;->setChecked(Z)V

    .line 230
    new-instance p3, Lcom/sillytavern/mobile/SmoothHomeUI$3;

    invoke-direct {p3, p2}, Lcom/sillytavern/mobile/SmoothHomeUI$3;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p3}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 237
    invoke-virtual {v2, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 238
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 240
    new-instance p0, Landroid/widget/TextView;

    sget-object p2, Lcom/sillytavern/mobile/SmoothHomeUI;->act:Landroid/app/Activity;

    invoke-direct {p0, p2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 241
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 242
    const/high16 p1, 0x41380000    # 11.5f

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 243
    const-string p1, "MUTED"

    const p2, -0x75756e

    invoke-static {p1, p2}, Lcom/sillytavern/mobile/SmoothHomeUI;->c(Ljava/lang/String;I)I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 244
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 246
    const/high16 p2, 0x40c00000    # 6.0f

    invoke-static {p2}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result p2

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 247
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 248
    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 249
    return-object v0
.end method

.method private static updateOptions(Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .registers 8

    .line 288
    const-string v0, "trunc"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    const/16 v0, 0x1e

    invoke-static {p1, v0}, Lcom/sillytavern/mobile/SmoothHomeUI;->getInt(Ljava/lang/String;I)I

    move-result p1

    .line 289
    const/4 v1, 0x0

    :goto_c
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_7a

    .line 290
    invoke-virtual {p0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 291
    instance-of v3, v2, Landroid/widget/TextView;

    if-nez v3, :cond_1b

    goto :goto_77

    .line 292
    :cond_1b
    move-object v3, v2

    check-cast v3, Landroid/widget/TextView;

    .line 293
    invoke-virtual {v2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 294
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 295
    const/high16 v5, 0x41000000    # 8.0f

    invoke-static {v5}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 296
    if-ne v2, p1, :cond_4f

    .line 297
    const v2, -0x1f75a5

    const-string v5, "ACCENT"

    invoke-static {v5, v2}, Lcom/sillytavern/mobile/SmoothHomeUI;->c(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v4, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 298
    const/16 v2, 0x1c

    invoke-static {v2, v2, v0}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_74

    .line 300
    :cond_4f
    const v2, -0xd5d5d0

    const-string v5, "SHEET_BG"

    invoke-static {v5, v2}, Lcom/sillytavern/mobile/SmoothHomeUI;->c(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v4, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 301
    const v2, -0xc5c5be

    const-string v5, "HAIRLINE"

    invoke-static {v5, v2}, Lcom/sillytavern/mobile/SmoothHomeUI;->c(Ljava/lang/String;I)I

    move-result v2

    const/4 v5, 0x1

    invoke-virtual {v4, v5, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 302
    const v2, -0x171716

    const-string v5, "INK"

    invoke-static {v5, v2}, Lcom/sillytavern/mobile/SmoothHomeUI;->c(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 304
    :goto_74
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 289
    :goto_77
    add-int/lit8 v1, v1, 0x1

    goto :goto_c

    .line 306
    :cond_7a
    return-void
.end method

.method private static writeFlags()V
    .registers 8

    .line 332
    const-string v0, "\","

    :try_start_2
    new-instance v1, Ljava/io/File;

    sget-object v2, Lcom/sillytavern/mobile/SmoothHomeUI;->runtimePath:Ljava/lang/String;

    const-string v3, "public"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 333
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-nez v2, :cond_14

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 334
    :cond_14
    new-instance v2, Ljava/io/File;

    const-string v3, "smooth_flags.json"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 335
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 336
    const/16 v3, 0x7b

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 337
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

    .line 338
    const-string v3, "\"fps\":\""

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "fps"

    invoke-static {v4, v5}, Lcom/sillytavern/mobile/SmoothHomeUI;->getInt(Ljava/lang/String;I)I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 339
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

    .line 340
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

    .line 341
    const/16 v0, 0x7d

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 342
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_8d
    .catchall {:try_start_63 .. :try_end_8d} :catchall_a3

    .line 344
    :try_start_8d
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "UTF-8"

    invoke-virtual {v1, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_9a
    .catchall {:try_start_8d .. :try_end_9a} :catchall_9e

    .line 346
    :try_start_9a
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    .line 347
    goto :goto_a4

    .line 346
    :catchall_9e
    move-exception v1

    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    .line 347
    throw v1
    :try_end_a3
    .catchall {:try_start_9a .. :try_end_a3} :catchall_a3

    .line 348
    :catchall_a3
    move-exception v0

    :goto_a4
    nop

    .line 349
    return-void
.end method
