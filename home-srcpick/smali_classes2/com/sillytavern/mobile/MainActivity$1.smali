.class Lcom/sillytavern/mobile/MainActivity$1;
.super Landroid/webkit/WebChromeClient;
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

    .line 1210
    iput-object p1, p0, Lcom/sillytavern/mobile/MainActivity$1;->this$0:Lcom/sillytavern/mobile/MainActivity;

    invoke-direct {p0}, Landroid/webkit/WebChromeClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onShowFileChooser(Landroid/webkit/WebView;Landroid/webkit/ValueCallback;Landroid/webkit/WebChromeClient$FileChooserParams;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/webkit/WebView;",
            "Landroid/webkit/ValueCallback<",
            "[",
            "Landroid/net/Uri;",
            ">;",
            "Landroid/webkit/WebChromeClient$FileChooserParams;",
            ")Z"
        }
    .end annotation

    .line 1214
    iget-object p1, p0, Lcom/sillytavern/mobile/MainActivity$1;->this$0:Lcom/sillytavern/mobile/MainActivity;

    invoke-static {p1, p2}, Lcom/sillytavern/mobile/MainActivity;->access$1502(Lcom/sillytavern/mobile/MainActivity;Landroid/webkit/ValueCallback;)Landroid/webkit/ValueCallback;

    .line 1216
    :try_start_0
    iget-object p1, p0, Lcom/sillytavern/mobile/MainActivity$1;->this$0:Lcom/sillytavern/mobile/MainActivity;

    invoke-virtual {p3}, Landroid/webkit/WebChromeClient$FileChooserParams;->createIntent()Landroid/content/Intent;

    move-result-object p2

    const/4 p3, 0x1

    invoke-virtual {p1, p2, p3}, Lcom/sillytavern/mobile/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1221
    nop

    .line 1222
    return p3

    .line 1217
    :catch_0
    move-exception p1

    .line 1218
    iget-object p1, p0, Lcom/sillytavern/mobile/MainActivity$1;->this$0:Lcom/sillytavern/mobile/MainActivity;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/sillytavern/mobile/MainActivity;->access$1502(Lcom/sillytavern/mobile/MainActivity;Landroid/webkit/ValueCallback;)Landroid/webkit/ValueCallback;

    .line 1219
    iget-object p1, p0, Lcom/sillytavern/mobile/MainActivity$1;->this$0:Lcom/sillytavern/mobile/MainActivity;

    const-string p2, "\u65e0\u6cd5\u6253\u5f00\u6587\u4ef6\u9009\u62e9\u5668"

    const/4 p3, 0x0

    invoke-static {p1, p2, p3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1220
    return p3
.end method
