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

    .line 96
    sget-object v0, Lcom/sillytavern/mobile/SmoothHomeUI;->sBody:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_d

    if-eqz p0, :cond_8

    const/4 v1, 0x0

    goto :goto_a

    :cond_8
    const/16 v1, 0x8

    :goto_a
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 97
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

    .line 98
    :cond_1b
    return-void
.end method

.method public static build(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .registers 11

    .line 37
    sput-object p0, Lcom/sillytavern/mobile/SmoothHomeUI;->act:Landroid/app/Activity;

    .line 38
    sput-object p2, Lcom/sillytavern/mobile/SmoothHomeUI;->runtimePath:Ljava/lang/String;

    .line 41
    const/4 p2, 0x0

    :try_start_5
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 42
    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 43
    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 44
    const/high16 v1, 0x40800000    # 4.0f

    invoke-static {v1}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v2

    const/high16 v3, 0x41400000    # 12.0f

    invoke-static {v3}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v4

    invoke-static {v1}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v5

    invoke-static {v3}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v3

    invoke-virtual {v0, v2, v4, v5, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 45
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 48
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 49
    const-string v5, "\u6d41\u7545\u8bbe\u7f6e"

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 50
    const/high16 v5, 0x41700000    # 15.0f

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 51
    const-string v5, "INK"

    const v6, -0x171716

    invoke-static {v5, v6}, Lcom/sillytavern/mobile/SmoothHomeUI;->c(Ljava/lang/String;I)I

    move-result v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 52
    sget-object v5, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/4 v6, 0x1

    invoke-virtual {v2, v5, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 53
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v5, p2, v4, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 55
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 57
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    sput-object v2, Lcom/sillytavern/mobile/SmoothHomeUI;->sChevron:Landroid/widget/TextView;

    .line 58
    const/high16 v5, 0x41900000    # 18.0f

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 59
    sget-object v2, Lcom/sillytavern/mobile/SmoothHomeUI;->sChevron:Landroid/widget/TextView;

    const-string v5, "MUTED"

    const v7, -0x75756e

    invoke-static {v5, v7}, Lcom/sillytavern/mobile/SmoothHomeUI;->c(Ljava/lang/String;I)I

    move-result v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 60
    sget-object v2, Lcom/sillytavern/mobile/SmoothHomeUI;->sChevron:Landroid/widget/TextView;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 62
    sget-object v2, Lcom/sillytavern/mobile/SmoothHomeUI;->sChevron:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 65
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    sput-object v2, Lcom/sillytavern/mobile/SmoothHomeUI;->sBody:Landroid/widget/LinearLayout;

    .line 66
    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 67
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 69
    invoke-static {v1}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v1

    iput v1, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 70
    const/high16 v1, 0x40c00000    # 6.0f

    invoke-static {v1}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v1

    iput v1, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 71
    sget-object v1, Lcom/sillytavern/mobile/SmoothHomeUI;->sBody:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 73
    const-string v1, "smooth_open"

    invoke-static {v1, v6}, Lcom/sillytavern/mobile/SmoothHomeUI;->getBool(Ljava/lang/String;Z)Z

    move-result v1

    .line 74
    invoke-static {v1}, Lcom/sillytavern/mobile/SmoothHomeUI;->applyFold(Z)V

    .line 76
    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 77
    new-instance v1, Lcom/sillytavern/mobile/SmoothHomeUI$1;

    invoke-direct {v1}, Lcom/sillytavern/mobile/SmoothHomeUI$1;-><init>()V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 86
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 87
    sget-object v0, Lcom/sillytavern/mobile/SmoothHomeUI;->sBody:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 89
    invoke-static {}, Lcom/sillytavern/mobile/SmoothHomeUI;->buildBody()V
    :try_end_cb
    .catchall {:try_start_5 .. :try_end_cb} :catchall_cc

    .line 92
    goto :goto_ed

    .line 90
    :catchall_cc
    move-exception p1

    .line 91
    :try_start_cd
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
    :try_end_eb
    .catchall {:try_start_cd .. :try_end_eb} :catchall_ec

    goto :goto_ed

    :catchall_ec
    move-exception p0

    .line 93
    :goto_ed
    return-void
.end method

.method private static buildBody()V
    .registers 12

    .line 101
    sget-object v0, Lcom/sillytavern/mobile/SmoothHomeUI;->sBody:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 103
    new-instance v0, Landroid/widget/LinearLayout;

    sget-object v1, Lcom/sillytavern/mobile/SmoothHomeUI;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 104
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 105
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 106
    const/high16 v3, 0x41200000    # 10.0f

    invoke-static {v3}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 107
    const-string v3, "SHEET_BG"

    const v4, -0xdbdbd7

    invoke-static {v3, v4}, Lcom/sillytavern/mobile/SmoothHomeUI;->c(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 108
    const-string v3, "HAIRLINE"

    const v4, -0xc5c5be

    invoke-static {v3, v4}, Lcom/sillytavern/mobile/SmoothHomeUI;->c(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v2, v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 109
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 110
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

    .line 111
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 114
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

    .line 117
    const-string v7, "trunc"

    const/16 v11, 0x1e

    invoke-static {v7, v6, v3, v11}, Lcom/sillytavern/mobile/SmoothHomeUI;->optionRow(Ljava/lang/String;[I[Ljava/lang/String;I)Landroid/view/View;

    move-result-object v3

    .line 114
    const-string v6, "\u804a\u5929\u91cc\u4e00\u6b21\u663e\u793a\u591a\u5c11\u5c42"

    const-string v7, "\u5c42\u6570\u8d8a\u591a\u8d8a\u5361\uff08\u6bcf\u5c42\u7684\u72b6\u6001\u680f\u3001\u524d\u7aef\u90fd\u8981\u753b\uff09\u3002\u624b\u673a\u5efa\u8bae 30 \u5c42\uff1b\u5f80\u4e0a\u7ffb\u5230\u5934\u70b9\u201c\u663e\u793a\u66f4\u591a\u6d88\u606f\u201d\u8fd8\u80fd\u770b\u66f4\u65e9\u7684\u3002"

    invoke-static {v6, v7, v3}, Lcom/sillytavern/mobile/SmoothHomeUI;->itemBlock(Ljava/lang/String;Ljava/lang/String;Landroid/view/View;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 119
    invoke-static {}, Lcom/sillytavern/mobile/SmoothHomeUI;->divider()Landroid/view/View;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 121
    new-array v3, v10, [I

    fill-array-data v3, :array_162

    new-array v6, v10, [Ljava/lang/String;

    const-string v7, "\u6d41\u7545"

    aput-object v7, v6, v8

    const-string v7, "\u5747\u8861"

    aput-object v7, v6, v1

    const-string v7, "\u7701\u7535"

    aput-object v7, v6, v9

    .line 124
    const-string v7, "fps"

    invoke-static {v7, v3, v6, v11}, Lcom/sillytavern/mobile/SmoothHomeUI;->optionRow(Ljava/lang/String;[I[Ljava/lang/String;I)Landroid/view/View;

    move-result-object v3

    .line 121
    const-string v6, "\u51fa\u5b57\u65f6\u6bcf\u79d2\u5237\u65b0\u51e0\u6b21"

    const-string v7, "\u751f\u6210\u56de\u590d\u65f6\u5c4f\u5e55\u5237\u65b0\u7684\u9891\u7387\u3002\u5361\u591a\u3001\u624b\u673a\u53d1\u70eb\u65f6\u8c03\u4f4e\uff0c\u5b57\u4f1a\u4e00\u5c0f\u6bb5\u4e00\u5c0f\u6bb5\u5730\u51fa\u3002"

    invoke-static {v6, v7, v3}, Lcom/sillytavern/mobile/SmoothHomeUI;->itemBlock(Ljava/lang/String;Ljava/lang/String;Landroid/view/View;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 126
    invoke-static {}, Lcom/sillytavern/mobile/SmoothHomeUI;->divider()Landroid/view/View;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 128
    const-string v3, "\u7701\u7535\u6a21\u5f0f"

    const-string v6, "\u6682\u505c\u7f8e\u5316\u91cc\u4e00\u76f4\u5728\u52a8\u7684\u88c5\u9970\u52a8\u753b\uff08\u53d1\u70eb\u7684\u5e38\u89c1\u539f\u56e0\uff09\u3002\u52a0\u8f7d\u3001\u751f\u6210\u4e2d\u7684\u8f6c\u5708\u4e0d\u53d7\u5f71\u54cd\u3002"

    const-string v7, "calm"

    invoke-static {v3, v6, v7, v1}, Lcom/sillytavern/mobile/SmoothHomeUI;->switchBlock(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 132
    invoke-static {}, Lcom/sillytavern/mobile/SmoothHomeUI;->divider()Landroid/view/View;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 134
    const-string v3, "\u8fdc\u5904\u7684\u697c\u5c42\u5148\u4e0d\u6392\u7248"

    const-string v6, "\u79bb\u5c4f\u5e55\u4e24\u5c4f\u4ee5\u5916\u7684\u697c\u5c42\uff0c\u6d4f\u89c8\u5668\u5148\u8df3\u8fc7\u4e0d\u6392\uff0c\u6ed1\u5230\u9644\u8fd1\u518d\u6062\u590d\u3002\u5185\u5bb9\u548c\u4f4d\u7f6e\u90fd\u4e0d\u53d8\u3002\u697c\u5c42\u591a\u65f6\u51fa\u5b57\u548c\u6ed1\u52a8\u4f1a\u987a\u5f88\u591a\u3002\u5982\u679c\u54ea\u5f20\u5361\u7684\u65e7\u697c\u5c42\u663e\u793a\u4e0d\u5bf9\uff0c\u5173\u6389\u8fd9\u4e00\u9879\u8bd5\u8bd5\u3002"

    const-string v7, "lazy"

    invoke-static {v3, v6, v7, v1}, Lcom/sillytavern/mobile/SmoothHomeUI;->switchBlock(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 138
    invoke-static {}, Lcom/sillytavern/mobile/SmoothHomeUI;->divider()Landroid/view/View;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 141
    new-instance v3, Landroid/widget/TextView;

    sget-object v6, Lcom/sillytavern/mobile/SmoothHomeUI;->act:Landroid/app/Activity;

    invoke-direct {v3, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 142
    const-string v6, "\u4e00\u952e\u63a8\u8350"

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 143
    const/high16 v6, 0x41700000    # 15.0f

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 144
    const/16 v6, 0x1c

    invoke-static {v6, v6, v11}, Landroid/graphics/Color;->rgb(III)I

    move-result v6

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 145
    const/16 v6, 0x11

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 146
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

    .line 147
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 148
    invoke-static {v6}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {v2, v6}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 149
    const-string v6, "ACCENT"

    const v7, -0x1f75a5

    invoke-static {v6, v7}, Lcom/sillytavern/mobile/SmoothHomeUI;->c(Ljava/lang/String;I)I

    move-result v6

    invoke-virtual {v2, v6}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 150
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 151
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 153
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 154
    new-instance v1, Lcom/sillytavern/mobile/SmoothHomeUI$2;

    invoke-direct {v1}, Lcom/sillytavern/mobile/SmoothHomeUI$2;-><init>()V

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 158
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 160
    sget-object v1, Lcom/sillytavern/mobile/SmoothHomeUI;->sBody:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 161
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

    .line 362
    :try_start_0
    const-string v0, "com.sillytavern.mobile.HomeActivity"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 363
    invoke-virtual {v0, p0}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    .line 364
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 365
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result p0
    :try_end_13
    .catchall {:try_start_0 .. :try_end_13} :catchall_14

    return p0

    .line 366
    :catchall_14
    move-exception p0

    return p1
.end method

.method private static divider()Landroid/view/View;
    .registers 4

    .line 300
    new-instance v0, Landroid/view/View;

    sget-object v1, Lcom/sillytavern/mobile/SmoothHomeUI;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 301
    const-string v1, "HAIRLINE"

    const v2, -0xc5c5be

    invoke-static {v1, v2}, Lcom/sillytavern/mobile/SmoothHomeUI;->c(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 302
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 304
    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {v2}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 305
    invoke-static {v2}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 306
    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 307
    return-object v0
.end method

.method private static dp(F)I
    .registers 2

    .line 371
    :try_start_0
    sget-object v0, Lcom/sillytavern/mobile/SmoothHomeUI;->act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 372
    mul-float v0, v0, p0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p0
    :try_end_12
    .catchall {:try_start_0 .. :try_end_12} :catchall_13

    return p0

    .line 373
    :catchall_13
    move-exception v0

    float-to-int p0, p0

    return p0
.end method

.method private static getBool(Ljava/lang/String;Z)Z
    .registers 3

    .line 353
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

    .line 347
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

    .line 165
    new-instance v0, Landroid/widget/LinearLayout;

    sget-object v1, Lcom/sillytavern/mobile/SmoothHomeUI;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 166
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 167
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

    .line 168
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v5, -0x2

    invoke-direct {v2, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 171
    new-instance v2, Landroid/widget/TextView;

    sget-object v6, Lcom/sillytavern/mobile/SmoothHomeUI;->act:Landroid/app/Activity;

    invoke-direct {v2, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 172
    invoke-virtual {v2, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 173
    const/high16 p0, 0x41600000    # 14.0f

    invoke-virtual {v2, p0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 174
    const-string p0, "INK"

    const v6, -0x171716

    invoke-static {p0, v6}, Lcom/sillytavern/mobile/SmoothHomeUI;->c(Ljava/lang/String;I)I

    move-result p0

    invoke-virtual {v2, p0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 175
    sget-object p0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v2, p0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 176
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 178
    new-instance p0, Landroid/widget/TextView;

    sget-object v1, Lcom/sillytavern/mobile/SmoothHomeUI;->act:Landroid/app/Activity;

    invoke-direct {p0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 179
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 180
    const/high16 p1, 0x41380000    # 11.5f

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 181
    const-string p1, "MUTED"

    const v1, -0x75756e

    invoke-static {p1, v1}, Lcom/sillytavern/mobile/SmoothHomeUI;->c(Ljava/lang/String;I)I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 182
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 184
    const/high16 v1, 0x40800000    # 4.0f

    invoke-static {v1}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v1

    iput v1, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 185
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 186
    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 188
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 190
    invoke-static {v4}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result p1

    iput p1, p0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 191
    invoke-virtual {p2, p0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 192
    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 193
    return-object v0
.end method

.method private static optionRow(Ljava/lang/String;[I[Ljava/lang/String;I)Landroid/view/View;
    .registers 12

    .line 245
    new-instance p3, Landroid/widget/LinearLayout;

    sget-object v0, Lcom/sillytavern/mobile/SmoothHomeUI;->act:Landroid/app/Activity;

    invoke-direct {p3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 246
    const/4 v0, 0x0

    invoke-virtual {p3, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 247
    invoke-virtual {p3, v0}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 248
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p3, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 251
    const/4 v1, 0x0

    :goto_19
    array-length v2, p1

    if-ge v1, v2, :cond_7c

    .line 252
    new-instance v2, Landroid/widget/TextView;

    sget-object v4, Lcom/sillytavern/mobile/SmoothHomeUI;->act:Landroid/app/Activity;

    invoke-direct {v2, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 253
    aget-object v4, p2, v1

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 254
    const/high16 v4, 0x41500000    # 13.0f

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 255
    const/16 v4, 0x11

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 256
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

    .line 257
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v4, v0, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 259
    const/high16 v5, 0x40000000    # 2.0f

    invoke-static {v5}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v6

    invoke-static {v5}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v5

    invoke-virtual {v4, v6, v0, v5, v0}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 260
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 261
    aget v4, p1, v1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 262
    const/4 v4, 0x1

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setClickable(Z)V

    .line 263
    nop

    .line 264
    new-instance v4, Lcom/sillytavern/mobile/SmoothHomeUI$4;

    invoke-direct {v4, p0, p1, v1, p3}, Lcom/sillytavern/mobile/SmoothHomeUI$4;-><init>(Ljava/lang/String;[IILandroid/widget/LinearLayout;)V

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 272
    invoke-virtual {p3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 251
    add-int/lit8 v1, v1, 0x1

    goto :goto_19

    .line 274
    :cond_7c
    invoke-static {p3, p0}, Lcom/sillytavern/mobile/SmoothHomeUI;->updateOptions(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 275
    return-object p3
.end method

.method private static prefs()Landroid/content/SharedPreferences;
    .registers 3

    .line 344
    sget-object v0, Lcom/sillytavern/mobile/SmoothHomeUI;->act:Landroid/app/Activity;

    const-string v1, "smooth_home_flags"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method private static recommend()V
    .registers 3

    .line 311
    const-string v0, "trunc"

    const/16 v1, 0x1e

    invoke-static {v0, v1}, Lcom/sillytavern/mobile/SmoothHomeUI;->setInt(Ljava/lang/String;I)V

    .line 312
    const-string v0, "fps"

    invoke-static {v0, v1}, Lcom/sillytavern/mobile/SmoothHomeUI;->setInt(Ljava/lang/String;I)V

    .line 313
    const-string v0, "calm"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sillytavern/mobile/SmoothHomeUI;->setBool(Ljava/lang/String;Z)V

    .line 314
    const-string v0, "lazy"

    invoke-static {v0, v1}, Lcom/sillytavern/mobile/SmoothHomeUI;->setBool(Ljava/lang/String;Z)V

    .line 315
    invoke-static {}, Lcom/sillytavern/mobile/SmoothHomeUI;->writeFlags()V

    .line 316
    sget-object v0, Lcom/sillytavern/mobile/SmoothHomeUI;->act:Landroid/app/Activity;

    const-string v1, "\u5df2\u8bbe\u4e3a\u63a8\u8350\u503c\uff1a30 \u5c42 / \u6d41\u7545\u51fa\u5b57 / \u7701\u7535\u5f00 / \u8fdc\u5904\u4e0d\u6392\u7248\u5f00"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 317
    invoke-static {}, Lcom/sillytavern/mobile/SmoothHomeUI;->buildBody()V

    .line 318
    return-void
.end method

.method private static setBool(Ljava/lang/String;Z)V
    .registers 3

    .line 356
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

    .line 357
    :goto_11
    return-void
.end method

.method private static setInt(Ljava/lang/String;I)V
    .registers 3

    .line 350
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

    .line 351
    :goto_11
    return-void
.end method

.method private static switchBlock(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Landroid/view/View;
    .registers 12

    .line 198
    new-instance v0, Landroid/widget/LinearLayout;

    sget-object v1, Lcom/sillytavern/mobile/SmoothHomeUI;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 199
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 200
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

    .line 201
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 204
    new-instance v2, Landroid/widget/LinearLayout;

    sget-object v5, Lcom/sillytavern/mobile/SmoothHomeUI;->act:Landroid/app/Activity;

    invoke-direct {v2, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 205
    const/4 v5, 0x0

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 206
    const/16 v6, 0x10

    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 207
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 210
    new-instance v6, Landroid/widget/TextView;

    sget-object v7, Lcom/sillytavern/mobile/SmoothHomeUI;->act:Landroid/app/Activity;

    invoke-direct {v6, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 211
    invoke-virtual {v6, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 212
    const/high16 p0, 0x41600000    # 14.0f

    invoke-virtual {v6, p0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 213
    const-string p0, "INK"

    const v7, -0x171716

    invoke-static {p0, v7}, Lcom/sillytavern/mobile/SmoothHomeUI;->c(Ljava/lang/String;I)I

    move-result p0

    invoke-virtual {v6, p0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 214
    sget-object p0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v6, p0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 215
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {p0, v5, v4, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, p0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 217
    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 219
    new-instance p0, Landroid/widget/Switch;

    sget-object v1, Lcom/sillytavern/mobile/SmoothHomeUI;->act:Landroid/app/Activity;

    invoke-direct {p0, v1}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    .line 220
    invoke-static {p2, p3}, Lcom/sillytavern/mobile/SmoothHomeUI;->getBool(Ljava/lang/String;Z)Z

    move-result p3

    invoke-virtual {p0, p3}, Landroid/widget/Switch;->setChecked(Z)V

    .line 221
    new-instance p3, Lcom/sillytavern/mobile/SmoothHomeUI$3;

    invoke-direct {p3, p2}, Lcom/sillytavern/mobile/SmoothHomeUI$3;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p3}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 228
    invoke-virtual {v2, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 229
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 231
    new-instance p0, Landroid/widget/TextView;

    sget-object p2, Lcom/sillytavern/mobile/SmoothHomeUI;->act:Landroid/app/Activity;

    invoke-direct {p0, p2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 232
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 233
    const/high16 p1, 0x41380000    # 11.5f

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 234
    const-string p1, "MUTED"

    const p2, -0x75756e

    invoke-static {p1, p2}, Lcom/sillytavern/mobile/SmoothHomeUI;->c(Ljava/lang/String;I)I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 235
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 237
    const/high16 p2, 0x40c00000    # 6.0f

    invoke-static {p2}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result p2

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 238
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 239
    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 240
    return-object v0
.end method

.method private static updateOptions(Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .registers 8

    .line 279
    const-string v0, "trunc"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    const/16 v0, 0x1e

    invoke-static {p1, v0}, Lcom/sillytavern/mobile/SmoothHomeUI;->getInt(Ljava/lang/String;I)I

    move-result p1

    .line 280
    const/4 v1, 0x0

    :goto_c
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_7a

    .line 281
    invoke-virtual {p0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 282
    instance-of v3, v2, Landroid/widget/TextView;

    if-nez v3, :cond_1b

    goto :goto_77

    .line 283
    :cond_1b
    move-object v3, v2

    check-cast v3, Landroid/widget/TextView;

    .line 284
    invoke-virtual {v2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 285
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 286
    const/high16 v5, 0x41000000    # 8.0f

    invoke-static {v5}, Lcom/sillytavern/mobile/SmoothHomeUI;->dp(F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 287
    if-ne v2, p1, :cond_4f

    .line 288
    const v2, -0x1f75a5

    const-string v5, "ACCENT"

    invoke-static {v5, v2}, Lcom/sillytavern/mobile/SmoothHomeUI;->c(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v4, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 289
    const/16 v2, 0x1c

    invoke-static {v2, v2, v0}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_74

    .line 291
    :cond_4f
    const v2, -0xd5d5d0

    const-string v5, "SHEET_BG"

    invoke-static {v5, v2}, Lcom/sillytavern/mobile/SmoothHomeUI;->c(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v4, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 292
    const v2, -0xc5c5be

    const-string v5, "HAIRLINE"

    invoke-static {v5, v2}, Lcom/sillytavern/mobile/SmoothHomeUI;->c(Ljava/lang/String;I)I

    move-result v2

    const/4 v5, 0x1

    invoke-virtual {v4, v5, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 293
    const v2, -0x171716

    const-string v5, "INK"

    invoke-static {v5, v2}, Lcom/sillytavern/mobile/SmoothHomeUI;->c(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 295
    :goto_74
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 280
    :goto_77
    add-int/lit8 v1, v1, 0x1

    goto :goto_c

    .line 297
    :cond_7a
    return-void
.end method

.method private static writeFlags()V
    .registers 8

    .line 323
    const-string v0, "\","

    :try_start_2
    new-instance v1, Ljava/io/File;

    sget-object v2, Lcom/sillytavern/mobile/SmoothHomeUI;->runtimePath:Ljava/lang/String;

    const-string v3, "public"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 324
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-nez v2, :cond_14

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 325
    :cond_14
    new-instance v2, Ljava/io/File;

    const-string v3, "smooth_flags.json"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 326
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 327
    const/16 v3, 0x7b

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 328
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

    .line 329
    const-string v3, "\"fps\":\""

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "fps"

    invoke-static {v4, v5}, Lcom/sillytavern/mobile/SmoothHomeUI;->getInt(Ljava/lang/String;I)I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 330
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

    .line 331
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

    .line 332
    const/16 v0, 0x7d

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 333
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_8d
    .catchall {:try_start_63 .. :try_end_8d} :catchall_a3

    .line 335
    :try_start_8d
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "UTF-8"

    invoke-virtual {v1, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_9a
    .catchall {:try_start_8d .. :try_end_9a} :catchall_9e

    .line 337
    :try_start_9a
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    .line 338
    goto :goto_a4

    .line 337
    :catchall_9e
    move-exception v1

    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    .line 338
    throw v1
    :try_end_a3
    .catchall {:try_start_9a .. :try_end_a3} :catchall_a3

    .line 339
    :catchall_a3
    move-exception v0

    :goto_a4
    nop

    .line 340
    return-void
.end method
