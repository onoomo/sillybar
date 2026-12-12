.class Lcom/sillytavern/mobile/MainActivity$2;
.super Landroid/webkit/WebViewClient;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sillytavern/mobile/MainActivity;->showBrowser()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sillytavern/mobile/MainActivity;


# direct methods
.method constructor <init>(Lcom/sillytavern/mobile/MainActivity;)V
    .locals 0

    .line 1230
    iput-object p1, p0, Lcom/sillytavern/mobile/MainActivity$2;->this$0:Lcom/sillytavern/mobile/MainActivity;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 3

    # [就绪驱动] 标记页面已真正加载完成（是否上屏由 applyDisplayPolicy 统一裁决）
    iget-object v0, p0, Lcom/sillytavern/mobile/MainActivity$2;->this$0:Lcom/sillytavern/mobile/MainActivity;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/sillytavern/mobile/MainActivity;->pageFinished:Z

    # [副作用保留] 仅本地酒馆页面：标记 UI 就绪 + 注入 CSS / LAN 按钮
    if-eqz p2, :cond_side_done

    const-string v1, "http://127.0.0.1:"

    invoke-virtual {p2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_side_done

    iget-object v1, p0, Lcom/sillytavern/mobile/MainActivity$2;->this$0:Lcom/sillytavern/mobile/MainActivity;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    iget-object v2, p0, Lcom/sillytavern/mobile/MainActivity$2;->this$0:Lcom/sillytavern/mobile/MainActivity;

    invoke-static {v2}, Lcom/sillytavern/mobile/MainActivity;->access$100(Lcom/sillytavern/mobile/MainActivity;)I

    move-result v2

    invoke-static {v1, v2}, Lcom/sillytavern/mobile/BootStatus;->markUiReady(Ljava/io/File;I)V

    iget-object v1, p0, Lcom/sillytavern/mobile/MainActivity$2;->this$0:Lcom/sillytavern/mobile/MainActivity;

    invoke-static {v1, p1}, Lcom/sillytavern/mobile/MainActivity;->access$1700(Lcom/sillytavern/mobile/MainActivity;Landroid/webkit/WebView;)V

    iget-object v1, p0, Lcom/sillytavern/mobile/MainActivity$2;->this$0:Lcom/sillytavern/mobile/MainActivity;

    invoke-static {v1, p1}, Lcom/sillytavern/mobile/MainActivity;->access$1800(Lcom/sillytavern/mobile/MainActivity;Landroid/webkit/WebView;)V

    :cond_side_done
    # [显示策略统一入口] 只看 tavern_show.flag，与 onResume / onNewIntent / 400ms 兜底同一入口
    iget-object v0, p0, Lcom/sillytavern/mobile/MainActivity$2;->this$0:Lcom/sillytavern/mobile/MainActivity;

    invoke-virtual {v0}, Lcom/sillytavern/mobile/MainActivity;->applyDisplayPolicy()V

    return-void
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Z
    .locals 2

    .line 1233
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object p1

    .line 1235
    invoke-virtual {p1}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object p2

    .line 1236
    const-string v0, "127.0.0.1"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "localhost"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    goto :goto_1

    .line 1238
    :cond_0
    :try_start_0
    iget-object p2, p0, Lcom/sillytavern/mobile/MainActivity$2;->this$0:Lcom/sillytavern/mobile/MainActivity;

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p2, v0}, Lcom/sillytavern/mobile/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 1239
    :catch_0
    move-exception p1

    :goto_0
    nop

    .line 1240
    const/4 p1, 0x1

    return p1

    .line 1236
    :cond_1
    :goto_1
    const/4 p1, 0x0

    return p1
.end method
