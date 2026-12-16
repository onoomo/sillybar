.class final Lcom/sillytavern/mobile/CharListUI$ImportClick;
.super Ljava/lang/Object;
.source "CharListUI.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sillytavern/mobile/CharListUI;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "ImportClick"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sillytavern/mobile/CharListUI;


# direct methods
.method private constructor <init>(Lcom/sillytavern/mobile/CharListUI;)V
    .registers 2

    .line 206
    iput-object p1, p0, Lcom/sillytavern/mobile/CharListUI$ImportClick;->this$0:Lcom/sillytavern/mobile/CharListUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sillytavern/mobile/CharListUI;Lcom/sillytavern/mobile/CharListUI$1;)V
    .registers 3

    .line 206
    invoke-direct {p0, p1}, Lcom/sillytavern/mobile/CharListUI$ImportClick;-><init>(Lcom/sillytavern/mobile/CharListUI;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 209
    # 关闭角色管理弹窗
    iget-object v0, p0, Lcom/sillytavern/mobile/CharListUI$ImportClick;->this$0:Lcom/sillytavern/mobile/CharListUI;

    # getter for: Lcom/sillytavern/mobile/CharListUI;->dialog:Landroid/app/AlertDialog;
    invoke-static {v0}, Lcom/sillytavern/mobile/CharListUI;->access$300(Lcom/sillytavern/mobile/CharListUI;)Landroid/app/AlertDialog;

    move-result-object v0

    if-eqz v0, :cond_10

    iget-object v0, p0, Lcom/sillytavern/mobile/CharListUI$ImportClick;->this$0:Lcom/sillytavern/mobile/CharListUI;

    # getter for: Lcom/sillytavern/mobile/CharListUI;->dialog:Landroid/app/AlertDialog;
    invoke-static {v0}, Lcom/sillytavern/mobile/CharListUI;->access$300(Lcom/sillytavern/mobile/CharListUI;)Landroid/app/AlertDialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    :cond_10
    # 取 act
    iget-object v0, p0, Lcom/sillytavern/mobile/CharListUI$ImportClick;->this$0:Lcom/sillytavern/mobile/CharListUI;

    # getter for: Lcom/sillytavern/mobile/CharListUI;->act:Lcom/sillytavern/mobile/HomeActivity;
    invoke-static {v0}, Lcom/sillytavern/mobile/CharListUI;->access$200(Lcom/sillytavern/mobile/CharListUI;)Lcom/sillytavern/mobile/HomeActivity;

    move-result-object v0

    # 取 runtimeBase 绝对路径
    invoke-static {v0}, Lcom/sillytavern/mobile/HomeActivity;->access$getRuntimeBase$p(Lcom/sillytavern/mobile/HomeActivity;)Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_2c

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    goto :goto_2d

    :cond_2c
    const-string v1, ""

    :goto_2d
    # CharAlbumImport.showImportMenu(act, runtimePath)
    invoke-static {v0, v1}, Lcom/sillytavern/mobile/CharAlbumImport;->showImportMenu(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method
