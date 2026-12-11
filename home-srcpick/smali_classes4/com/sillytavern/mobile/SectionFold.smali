.class public final Lcom/sillytavern/mobile/SectionFold;
.super Ljava/lang/Object;
.source "SectionFold.java"


# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Ljava/lang/Runnable;


# instance fields
.field private final header:Landroid/widget/TextView;

.field private final title:Ljava/lang/String;

.field private folded:Z


# direct methods
.method public constructor <init>(Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/sillytavern/mobile/SectionFold;->header:Landroid/widget/TextView;

    iput-object p2, p0, Lcom/sillytavern/mobile/SectionFold;->title:Ljava/lang/String;

    # read persisted fold state
    invoke-virtual {p1}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "fold_state"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iget-object v1, p0, Lcom/sillytavern/mobile/SectionFold;->title:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/sillytavern/mobile/SectionFold;->folded:Z

    # post restore after layout (this implements Runnable)
    invoke-virtual {p1, p0}, Landroid/widget/TextView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private final applyState()V
    .locals 9

    # visibility target: folded -> GONE(8), expanded -> VISIBLE(0)
    iget-boolean v0, p0, Lcom/sillytavern/mobile/SectionFold;->folded:Z

    const/16 v1, 0x8

    if-nez v0, :cond_show

    const/4 v1, 0x0

    :cond_show
    # find parent of header
    iget-object v2, p0, Lcom/sillytavern/mobile/SectionFold;->header:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout;

    if-eqz v3, :cond_done

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->indexOfChild(Landroid/view/View;)I

    move-result v4

    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v5

    :cond_loop
    if-ge v4, v5, :cond_done

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v7

    const-string v8, "SECTION_HEADER"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_done

    invoke-virtual {v6, v1}, Landroid/view/View;->setVisibility(I)V

    add-int/lit8 v4, v4, 0x1

    goto :cond_loop

    :cond_done
    # update chevron
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/sillytavern/mobile/SectionFold;->title:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " \u25b8"

    iget-boolean v5, p0, Lcom/sillytavern/mobile/SectionFold;->folded:Z

    if-nez v5, :cond_chev

    const-string v4, " \u25be"

    :cond_chev
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v0, p0, Lcom/sillytavern/mobile/SectionFold;->header:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private final saveState()V
    .locals 3

    iget-object v0, p0, Lcom/sillytavern/mobile/SectionFold;->header:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "fold_state"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object v1, p0, Lcom/sillytavern/mobile/SectionFold;->title:Ljava/lang/String;

    iget-boolean v2, p0, Lcom/sillytavern/mobile/SectionFold;->folded:Z

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-boolean v0, p0, Lcom/sillytavern/mobile/SectionFold;->folded:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/sillytavern/mobile/SectionFold;->folded:Z

    invoke-direct {p0}, Lcom/sillytavern/mobile/SectionFold;->saveState()V

    invoke-direct {p0}, Lcom/sillytavern/mobile/SectionFold;->applyState()V

    return-void
.end method

.method public run()V
    .locals 0

    invoke-direct {p0}, Lcom/sillytavern/mobile/SectionFold;->applyState()V

    return-void
.end method
