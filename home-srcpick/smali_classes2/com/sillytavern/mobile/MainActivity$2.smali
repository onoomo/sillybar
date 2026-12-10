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

    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/sillytavern/mobile/MainActivity$2;->this$0:Lcom/sillytavern/mobile/MainActivity;

    invoke-virtual {v1}, Lcom/sillytavern/mobile/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "silent_boot.flag"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v1, p0, Lcom/sillytavern/mobile/MainActivity$2;->this$0:Lcom/sillytavern/mobile/MainActivity;

    invoke-static {v1}, Lcom/sillytavern/mobile/MainActivity;->access$1900(Lcom/sillytavern/mobile/MainActivity;)Z

    move-result v1

    if-nez v1, :cond_1

    if-eqz p2, :cond_1

    const-string v1, "http://127.0.0.1:"

    invoke-virtual {p2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/sillytavern/mobile/MainActivity$2;->this$0:Lcom/sillytavern/mobile/MainActivity;

    const/4 v0, 0x1

    invoke-static {v1, v0}, Lcom/sillytavern/mobile/MainActivity;->access$1902(Lcom/sillytavern/mobile/MainActivity;Z)Z

    iget-object v1, p0, Lcom/sillytavern/mobile/MainActivity$2;->this$0:Lcom/sillytavern/mobile/MainActivity;

    iget-object v0, p0, Lcom/sillytavern/mobile/MainActivity$2;->this$0:Lcom/sillytavern/mobile/MainActivity;

    invoke-static {v0}, Lcom/sillytavern/mobile/MainActivity;->access$2000(Lcom/sillytavern/mobile/MainActivity;)Landroid/webkit/WebView;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/sillytavern/mobile/MainActivity;->setContentView(Landroid/view/View;)V

    :cond_1
    if-eqz p2, :cond_2

    const-string v1, "http://127.0.0.1:"

    invoke-virtual {p2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, p0, Lcom/sillytavern/mobile/MainActivity$2;->this$0:Lcom/sillytavern/mobile/MainActivity;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    iget-object v2, p0, Lcom/sillytavern/mobile/MainActivity$2;->this$0:Lcom/sillytavern/mobile/MainActivity;

    invoke-static {v2}, Lcom/sillytavern/mobile/MainActivity;->access$100(Lcom/sillytavern/mobile/MainActivity;)I

    move-result v2

    invoke-static {v1, v2}, Lcom/sillytavern/mobile/BootStatus;->markUiReady(Ljava/io/File;I)V

    .line 1246
    :cond_2
    const-string v0, "http://127.0.0.1:"

    if-eqz p2, :cond_3

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 1247
    iget-object v1, p0, Lcom/sillytavern/mobile/MainActivity$2;->this$0:Lcom/sillytavern/mobile/MainActivity;

    invoke-static {v1, p1}, Lcom/sillytavern/mobile/MainActivity;->access$1700(Lcom/sillytavern/mobile/MainActivity;Landroid/webkit/WebView;)V

    .line 1249
    iget-object v1, p0, Lcom/sillytavern/mobile/MainActivity$2;->this$0:Lcom/sillytavern/mobile/MainActivity;

    invoke-static {v1, p1}, Lcom/sillytavern/mobile/MainActivity;->access$1800(Lcom/sillytavern/mobile/MainActivity;Landroid/webkit/WebView;)V

    .line 1252
    :cond_3
    iget-object p1, p0, Lcom/sillytavern/mobile/MainActivity$2;->this$0:Lcom/sillytavern/mobile/MainActivity;

    invoke-static {p1}, Lcom/sillytavern/mobile/MainActivity;->access$1900(Lcom/sillytavern/mobile/MainActivity;)Z

    move-result p1

    if-nez p1, :cond_4

    if-eqz p2, :cond_4

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 1253
    iget-object p1, p0, Lcom/sillytavern/mobile/MainActivity$2;->this$0:Lcom/sillytavern/mobile/MainActivity;

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lcom/sillytavern/mobile/MainActivity;->access$1902(Lcom/sillytavern/mobile/MainActivity;Z)Z

    .line 1254
    iget-object p1, p0, Lcom/sillytavern/mobile/MainActivity$2;->this$0:Lcom/sillytavern/mobile/MainActivity;

    iget-object p2, p0, Lcom/sillytavern/mobile/MainActivity$2;->this$0:Lcom/sillytavern/mobile/MainActivity;

    invoke-static {p2}, Lcom/sillytavern/mobile/MainActivity;->access$2000(Lcom/sillytavern/mobile/MainActivity;)Landroid/webkit/WebView;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/sillytavern/mobile/MainActivity;->setContentView(Landroid/view/View;)V

    .line 1256
    :cond_4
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
