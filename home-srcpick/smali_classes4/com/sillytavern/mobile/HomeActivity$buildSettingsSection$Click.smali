.class final Lcom/sillytavern/mobile/HomeActivity$buildSettingsSection$Click;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sillytavern/mobile/HomeActivity;->buildSettingsSection(Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Click"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sillytavern/mobile/HomeActivity;


# direct methods
.method constructor <init>(Lcom/sillytavern/mobile/HomeActivity;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sillytavern/mobile/HomeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/sillytavern/mobile/HomeActivity$buildSettingsSection$Click;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3
    .param p1, "v"    # Landroid/view/View;

    # 翻转总开关状态
    iget-object v0, p0, Lcom/sillytavern/mobile/HomeActivity$buildSettingsSection$Click;->this$0:Lcom/sillytavern/mobile/HomeActivity;
    iget-boolean v1, v0, Lcom/sillytavern/mobile/HomeActivity;->settingsVisible:Z
    xor-int/lit8 v1, v1, 0x1
    iput-boolean v1, v0, Lcom/sillytavern/mobile/HomeActivity;->settingsVisible:Z

    # settingsBody 可见性
    iget-object v0, p0, Lcom/sillytavern/mobile/HomeActivity$buildSettingsSection$Click;->this$0:Lcom/sillytavern/mobile/HomeActivity;
    iget-object v0, v0, Lcom/sillytavern/mobile/HomeActivity;->settingsBody:Landroid/widget/LinearLayout;
    if-eqz v0, :cond_body_done

    iget-object v1, p0, Lcom/sillytavern/mobile/HomeActivity$buildSettingsSection$Click;->this$0:Lcom/sillytavern/mobile/HomeActivity;
    iget-boolean v1, v1, Lcom/sillytavern/mobile/HomeActivity;->settingsVisible:Z
    if-eqz v1, :cond_hide

    const/4 v1, 0x0
    goto :goto_body

    :cond_hide
    const/16 v1, 0x8

    :goto_body
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_body_done
    # chevron: 展开 -> ⌃(2303), 收起 -> ⌄(2304)
    iget-object v0, p0, Lcom/sillytavern/mobile/HomeActivity$buildSettingsSection$Click;->this$0:Lcom/sillytavern/mobile/HomeActivity;
    iget-object v0, v0, Lcom/sillytavern/mobile/HomeActivity;->settingsChevron:Landroid/widget/TextView;
    if-eqz v0, :cond_done

    iget-object v1, p0, Lcom/sillytavern/mobile/HomeActivity$buildSettingsSection$Click;->this$0:Lcom/sillytavern/mobile/HomeActivity;
    iget-boolean v1, v1, Lcom/sillytavern/mobile/HomeActivity;->settingsVisible:Z
    if-eqz v1, :cond_dn

    const-string v1, "\u2303"
    goto :goto_ch

    :cond_dn
    const-string v1, "\u2304"

    :goto_ch
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_done
    # [折叠记忆] 保存总开关展开状态 (foldSave 为 public, 跨类用 invoke-virtual)
    const-string v0, "ui_settings_open"

    iget-object v1, p0, Lcom/sillytavern/mobile/HomeActivity$buildSettingsSection$Click;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    iget-boolean v2, v1, Lcom/sillytavern/mobile/HomeActivity;->settingsVisible:Z

    invoke-virtual {v1, v0, v2}, Lcom/sillytavern/mobile/HomeActivity;->foldSave(Ljava/lang/String;Z)V

    return-void
.end method
