.class Lcom/sillytavern/mobile/MainActivity$LanBridge;
.super Ljava/lang/Object;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sillytavern/mobile/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "LanBridge"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sillytavern/mobile/MainActivity;


# direct methods
.method private constructor <init>(Lcom/sillytavern/mobile/MainActivity;)V
    .locals 0

    .line 666
    iput-object p1, p0, Lcom/sillytavern/mobile/MainActivity$LanBridge;->this$0:Lcom/sillytavern/mobile/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sillytavern/mobile/MainActivity;Lcom/sillytavern/mobile/MainActivity$1;)V
    .locals 0

    .line 666
    invoke-direct {p0, p1}, Lcom/sillytavern/mobile/MainActivity$LanBridge;-><init>(Lcom/sillytavern/mobile/MainActivity;)V

    return-void
.end method


# virtual methods
.method public getLanInfo()Ljava/lang/String;
    .locals 8
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 669
    iget-object v0, p0, Lcom/sillytavern/mobile/MainActivity$LanBridge;->this$0:Lcom/sillytavern/mobile/MainActivity;

    invoke-static {v0}, Lcom/sillytavern/mobile/MainActivity;->access$000(Lcom/sillytavern/mobile/MainActivity;)Ljava/lang/String;

    move-result-object v0

    .line 670
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const-string v2, ""

    if-eqz v1, :cond_0

    move-object v1, v2

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "http://"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ":"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lcom/sillytavern/mobile/MainActivity$LanBridge;->this$0:Lcom/sillytavern/mobile/MainActivity;

    invoke-static {v3}, Lcom/sillytavern/mobile/MainActivity;->access$100(Lcom/sillytavern/mobile/MainActivity;)I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "/"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 671
    :goto_0
    new-instance v3, Ljava/io/File;

    iget-object v4, p0, Lcom/sillytavern/mobile/MainActivity$LanBridge;->this$0:Lcom/sillytavern/mobile/MainActivity;

    invoke-static {v4}, Lcom/sillytavern/mobile/MainActivity;->access$200(Lcom/sillytavern/mobile/MainActivity;)Ljava/io/File;

    move-result-object v4

    if-eqz v4, :cond_1

    iget-object v4, p0, Lcom/sillytavern/mobile/MainActivity$LanBridge;->this$0:Lcom/sillytavern/mobile/MainActivity;

    invoke-static {v4}, Lcom/sillytavern/mobile/MainActivity;->access$200(Lcom/sillytavern/mobile/MainActivity;)Ljava/io/File;

    move-result-object v4

    goto :goto_1

    :cond_1
    iget-object v4, p0, Lcom/sillytavern/mobile/MainActivity$LanBridge;->this$0:Lcom/sillytavern/mobile/MainActivity;

    invoke-static {v4}, Lcom/sillytavern/mobile/MainActivity;->access$300(Lcom/sillytavern/mobile/MainActivity;)Ljava/io/File;

    move-result-object v4

    :goto_1
    const-string v5, "lan-access.json"

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 672
    nop

    .line 673
    const-string v4, "admin"

    .line 674
    nop

    .line 676
    const/4 v5, 0x0

    :try_start_0
    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v6

    if-eqz v6, :cond_4

    .line 677
    invoke-static {v3}, Lcom/sillytavern/mobile/MainActivity;->access$400(Ljava/io/File;)Ljava/lang/String;

    move-result-object v3

    .line 678
    const-string v6, "\"enabled\":true"

    invoke-virtual {v3, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_3

    const-string v6, "\"enabled\": true"

    invoke-virtual {v3, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    if-eqz v6, :cond_2

    goto :goto_2

    :cond_2
    move v6, v5

    goto :goto_3

    :cond_3
    :goto_2
    const/4 v6, 0x1

    .line 679
    :goto_3
    :try_start_1
    const-string v7, "username"

    invoke-static {v3, v7, v4}, Lcom/sillytavern/mobile/MainActivity;->access$500(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 680
    const-string v7, "password"

    invoke-static {v3, v7, v2}, Lcom/sillytavern/mobile/MainActivity;->access$500(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_4

    .line 682
    :catch_0
    move-exception v3

    goto :goto_4

    .line 676
    :cond_4
    move v6, v5

    goto :goto_4

    .line 682
    :catch_1
    move-exception v3

    move v6, v5

    :goto_4
    nop

    .line 683
    iget-object v3, p0, Lcom/sillytavern/mobile/MainActivity$LanBridge;->this$0:Lcom/sillytavern/mobile/MainActivity;

    invoke-virtual {v3, v5}, Lcom/sillytavern/mobile/MainActivity;->getPreferences(I)Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v5, "customPort"

    const/16 v7, 0x1f40

    invoke-interface {v3, v5, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    .line 685
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "{\"ip\":\""

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {v0}, Lcom/sillytavern/mobile/MainActivity;->access$600(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, "\",\"port\":"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v5, p0, Lcom/sillytavern/mobile/MainActivity$LanBridge;->this$0:Lcom/sillytavern/mobile/MainActivity;

    invoke-static {v5}, Lcom/sillytavern/mobile/MainActivity;->access$100(Lcom/sillytavern/mobile/MainActivity;)I

    move-result v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, ",\"customPort\":"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ",\"url\":\""

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 687
    invoke-static {v1}, Lcom/sillytavern/mobile/MainActivity;->access$600(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\",\"enabled\":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",\"username\":\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 688
    invoke-static {v4}, Lcom/sillytavern/mobile/MainActivity;->access$600(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\",\"password\":\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v2}, Lcom/sillytavern/mobile/MainActivity;->access$600(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\"}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 689
    :try_start_2
    const-string v1, "UTF-8"

    invoke-static {v0, v1}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    return-object v0

    :catch_2
    move-exception v1

    return-object v0
.end method

.method public hasStoragePermission()Z
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 726
    iget-object v0, p0, Lcom/sillytavern/mobile/MainActivity$LanBridge;->this$0:Lcom/sillytavern/mobile/MainActivity;

    invoke-static {v0}, Lcom/sillytavern/mobile/MainActivity;->access$900(Lcom/sillytavern/mobile/MainActivity;)Z

    move-result v0

    return v0
.end method

.method synthetic lambda$requestStoragePermission$0$com-sillytavern-mobile-MainActivity$LanBridge()V
    .locals 1

    .line 733
    iget-object v0, p0, Lcom/sillytavern/mobile/MainActivity$LanBridge;->this$0:Lcom/sillytavern/mobile/MainActivity;

    invoke-static {v0}, Lcom/sillytavern/mobile/MainActivity;->access$1400(Lcom/sillytavern/mobile/MainActivity;)V

    return-void
.end method

.method public requestStoragePermission()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 733
    :try_start_0
    iget-object v0, p0, Lcom/sillytavern/mobile/MainActivity$LanBridge;->this$0:Lcom/sillytavern/mobile/MainActivity;

    invoke-static {v0}, Lcom/sillytavern/mobile/MainActivity;->access$1000(Lcom/sillytavern/mobile/MainActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/sillytavern/mobile/MainActivity$LanBridge$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/sillytavern/mobile/MainActivity$LanBridge$$ExternalSyntheticLambda0;-><init>(Lcom/sillytavern/mobile/MainActivity$LanBridge;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 734
    :catchall_0
    move-exception v0

    :goto_0
    nop

    .line 735
    return-void
.end method

.method public setCustomPort(I)Z
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 695
    const/4 v0, 0x0

    if-ltz p1, :cond_1

    const v1, 0xffff

    if-le p1, v1, :cond_0

    goto :goto_0

    .line 697
    :cond_0
    :try_start_0
    iget-object v1, p0, Lcom/sillytavern/mobile/MainActivity$LanBridge;->this$0:Lcom/sillytavern/mobile/MainActivity;

    invoke-virtual {v1, v0}, Lcom/sillytavern/mobile/MainActivity;->getPreferences(I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "customPort"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 698
    const/4 p1, 0x1

    return p1

    .line 699
    :catch_0
    move-exception p1

    .line 700
    return v0

    .line 695
    :cond_1
    :goto_0
    return v0
.end method

.method public setLanConfig(ZLjava/lang/String;Ljava/lang/String;)Z
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 707
    :try_start_0
    iget-object v0, p0, Lcom/sillytavern/mobile/MainActivity$LanBridge;->this$0:Lcom/sillytavern/mobile/MainActivity;

    invoke-static {v0}, Lcom/sillytavern/mobile/MainActivity;->access$200(Lcom/sillytavern/mobile/MainActivity;)Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sillytavern/mobile/MainActivity$LanBridge;->this$0:Lcom/sillytavern/mobile/MainActivity;

    invoke-static {v0}, Lcom/sillytavern/mobile/MainActivity;->access$200(Lcom/sillytavern/mobile/MainActivity;)Ljava/io/File;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/sillytavern/mobile/MainActivity$LanBridge;->this$0:Lcom/sillytavern/mobile/MainActivity;

    invoke-static {v0}, Lcom/sillytavern/mobile/MainActivity;->access$300(Lcom/sillytavern/mobile/MainActivity;)Ljava/io/File;

    move-result-object v0

    .line 708
    :goto_0
    new-instance v1, Ljava/io/File;

    const-string v2, "lan-access.json"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 709
    const-string v0, ""

    if-nez p2, :cond_1

    move-object p2, v0

    goto :goto_1

    :cond_1
    :try_start_1
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    .line 710
    :goto_1
    if-nez p3, :cond_2

    move-object p3, v0

    .line 711
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "{\"enabled\":"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ",\"username\":\""

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 712
    invoke-static {p2}, Lcom/sillytavern/mobile/MainActivity;->access$600(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\",\"password\":\""

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 713
    invoke-static {p3}, Lcom/sillytavern/mobile/MainActivity;->access$600(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\"}\n"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 714
    invoke-static {v1, p1}, Lcom/sillytavern/mobile/MainActivity;->access$700(Ljava/io/File;Ljava/lang/String;)V

    .line 716
    iget-object p1, p0, Lcom/sillytavern/mobile/MainActivity$LanBridge;->this$0:Lcom/sillytavern/mobile/MainActivity;

    invoke-static {p1}, Lcom/sillytavern/mobile/MainActivity;->access$800(Lcom/sillytavern/mobile/MainActivity;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 717
    const/4 p1, 0x1

    return p1

    .line 718
    :catch_0
    move-exception p1

    .line 719
    const/4 p1, 0x0

    return p1
.end method

.method public slim()Ljava/lang/String;
    .locals 10
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 808
    const/4 v0, 0x1

    new-array v1, v0, [J

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    aput-wide v2, v1, v4

    .line 809
    new-array v2, v0, [I

    aput v4, v2, v4

    .line 811
    :try_start_0
    iget-object v3, p0, Lcom/sillytavern/mobile/MainActivity$LanBridge;->this$0:Lcom/sillytavern/mobile/MainActivity;

    invoke-static {v3}, Lcom/sillytavern/mobile/MainActivity;->access$200(Lcom/sillytavern/mobile/MainActivity;)Ljava/io/File;

    move-result-object v3

    if-eqz v3, :cond_0

    iget-object v3, p0, Lcom/sillytavern/mobile/MainActivity$LanBridge;->this$0:Lcom/sillytavern/mobile/MainActivity;

    invoke-static {v3}, Lcom/sillytavern/mobile/MainActivity;->access$200(Lcom/sillytavern/mobile/MainActivity;)Ljava/io/File;

    move-result-object v3

    goto :goto_0

    :cond_0
    iget-object v3, p0, Lcom/sillytavern/mobile/MainActivity$LanBridge;->this$0:Lcom/sillytavern/mobile/MainActivity;

    invoke-static {v3}, Lcom/sillytavern/mobile/MainActivity;->access$300(Lcom/sillytavern/mobile/MainActivity;)Ljava/io/File;

    move-result-object v3

    .line 812
    :goto_0
    new-instance v5, Ljava/io/File;

    const-string v6, "node_modules"

    invoke-direct {v5, v3, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 813
    iget-object v6, p0, Lcom/sillytavern/mobile/MainActivity$LanBridge;->this$0:Lcom/sillytavern/mobile/MainActivity;

    invoke-static {v6, v5, v1, v2, v4}, Lcom/sillytavern/mobile/MainActivity;->access$1100(Lcom/sillytavern/mobile/MainActivity;Ljava/io/File;[J[II)V

    .line 815
    iget-object v5, p0, Lcom/sillytavern/mobile/MainActivity$LanBridge;->this$0:Lcom/sillytavern/mobile/MainActivity;

    new-instance v6, Ljava/io/File;

    const-string v7, "node_modules/.bin"

    invoke-direct {v6, v3, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v5, v6, v1, v2}, Lcom/sillytavern/mobile/MainActivity;->access$1200(Lcom/sillytavern/mobile/MainActivity;Ljava/io/File;[J[I)V

    .line 816
    iget-object v5, p0, Lcom/sillytavern/mobile/MainActivity$LanBridge;->this$0:Lcom/sillytavern/mobile/MainActivity;

    new-instance v6, Ljava/io/File;

    const-string v7, "node_modules/.cache"

    invoke-direct {v6, v3, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v5, v6, v1, v2}, Lcom/sillytavern/mobile/MainActivity;->access$1200(Lcom/sillytavern/mobile/MainActivity;Ljava/io/File;[J[I)V

    .line 818
    iget-object v5, p0, Lcom/sillytavern/mobile/MainActivity$LanBridge;->this$0:Lcom/sillytavern/mobile/MainActivity;

    new-instance v6, Ljava/io/File;

    const-string v7, ".npm"

    invoke-direct {v6, v3, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v5, v6, v1, v2}, Lcom/sillytavern/mobile/MainActivity;->access$1200(Lcom/sillytavern/mobile/MainActivity;Ljava/io/File;[J[I)V

    .line 819
    iget-object v5, p0, Lcom/sillytavern/mobile/MainActivity$LanBridge;->this$0:Lcom/sillytavern/mobile/MainActivity;

    new-instance v6, Ljava/io/File;

    const-string v7, "_cacache"

    invoke-direct {v6, v3, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v5, v6, v1, v2}, Lcom/sillytavern/mobile/MainActivity;->access$1200(Lcom/sillytavern/mobile/MainActivity;Ljava/io/File;[J[I)V

    .line 821
    new-instance v5, Ljava/io/File;

    const-string v6, "public/scripts"

    invoke-direct {v5, v3, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 822
    invoke-virtual {v5}, Ljava/io/File;->isDirectory()Z

    move-result v6

    if-eqz v6, :cond_1

    iget-object v6, p0, Lcom/sillytavern/mobile/MainActivity$LanBridge;->this$0:Lcom/sillytavern/mobile/MainActivity;

    invoke-static {v6, v5, v1, v2}, Lcom/sillytavern/mobile/MainActivity;->access$1300(Lcom/sillytavern/mobile/MainActivity;Ljava/io/File;[J[I)V

    .line 823
    :cond_1
    new-instance v5, Ljava/io/File;

    const-string v6, "npm-debug.log"

    invoke-direct {v5, v3, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 824
    invoke-virtual {v5}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-virtual {v5}, Ljava/io/File;->length()J

    move-result-wide v6

    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    move-result v3

    if-eqz v3, :cond_2

    aget-wide v8, v1, v4

    add-long/2addr v8, v6

    aput-wide v8, v1, v4

    aget v3, v2, v4

    add-int/2addr v3, v0

    aput v3, v2, v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 827
    :cond_2
    goto :goto_1

    .line 825
    :catchall_0
    move-exception v0

    .line 828
    :goto_1
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    aget-wide v5, v1, v4

    long-to-double v5, v5

    const-wide/high16 v7, 0x4130000000000000L    # 1048576.0

    div-double/2addr v5, v7

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v5, "%.1f MB"

    invoke-static {v0, v5, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 829
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "{\"ok\":true,\"files\":"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    aget v2, v2, v4

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ",\"bytes\":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    aget-wide v3, v1, v4

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ",\"freed\":\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\"}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 831
    :try_start_1
    const-string v1, "UTF-8"

    invoke-static {v0, v1}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-object v0

    :catch_0
    move-exception v1

    return-object v0
.end method

.method public storageRoot()Ljava/lang/String;
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 741
    :try_start_0
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 742
    :catchall_0
    move-exception v0

    .line 743
    const-string v0, "/storage/emulated/0"

    return-object v0
.end method

.method public verifyStorage()Ljava/lang/String;
    .locals 9
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 754
    nop

    .line 755
    nop

    .line 756
    const-string v0, ""

    .line 757
    new-instance v1, Ljava/io/File;

    const-string v2, ".st_storage_probe.txt"

    const-string v3, "/storage/emulated/0"

    invoke-direct {v1, v3, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 761
    const/4 v2, 0x0

    :try_start_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "sillytavern-storage-ok\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/sillytavern/mobile/MainActivity;->access$700(Ljava/io/File;Ljava/lang/String;)V

    .line 762
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 766
    move-object v4, v0

    goto :goto_0

    .line 763
    :catchall_0
    move-exception v3

    .line 764
    nop

    .line 765
    :try_start_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u5199\u5165\u5931\u8d25\uff1a"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v3}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_5

    move-object v4, v3

    move v3, v2

    .line 768
    :goto_0
    const/4 v5, 0x1

    if-eqz v3, :cond_2

    .line 770
    :try_start_2
    invoke-static {v1}, Lcom/sillytavern/mobile/MainActivity;->access$400(Ljava/io/File;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 771
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v6
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-lez v6, :cond_0

    move v6, v5

    goto :goto_1

    :cond_0
    move v6, v2

    .line 775
    :goto_1
    goto :goto_2

    .line 772
    :catchall_1
    move-exception v6

    .line 773
    nop

    .line 774
    :try_start_3
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u8bfb\u53d6\u5931\u8d25\uff1a"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v6}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :cond_1
    move v6, v2

    goto :goto_2

    .line 781
    :catchall_2
    move-exception v4

    move v6, v2

    move v2, v3

    move v3, v6

    goto :goto_5

    .line 768
    :cond_2
    move v6, v2

    .line 777
    :goto_2
    if-eqz v3, :cond_3

    if-eqz v6, :cond_3

    move v2, v5

    .line 778
    :cond_3
    if-eqz v2, :cond_4

    :try_start_4
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_4

    const-string v4, "\u8bfb\u5199\u6b63\u5e38"
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    goto :goto_3

    .line 781
    :catchall_3
    move-exception v4

    move v8, v3

    move v3, v2

    move v2, v8

    goto :goto_5

    .line 780
    :cond_4
    :goto_3
    :try_start_5
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-virtual {v1}, Ljava/io/File;->delete()Z
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    goto :goto_4

    :catchall_4
    move-exception v5

    .line 783
    :cond_5
    :goto_4
    goto :goto_6

    .line 781
    :catchall_5
    move-exception v4

    move v3, v2

    move v6, v3

    .line 782
    :goto_5
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u5f02\u5e38\uff1a"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v4}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    move v8, v3

    move v3, v2

    move v2, v8

    .line 784
    :goto_6
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "{\"ok\":"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, ",\"canWrite\":"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ",\"canRead\":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ",\"path\":\""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 787
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sillytavern/mobile/MainActivity;->access$600(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\",\"sample\":\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 788
    invoke-static {v0}, Lcom/sillytavern/mobile/MainActivity;->access$600(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\",\"msg\":\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 789
    invoke-static {v4}, Lcom/sillytavern/mobile/MainActivity;->access$600(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\"}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 790
    :try_start_6
    const-string v1, "UTF-8"

    invoke-static {v0, v1}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    return-object v0

    :catch_0
    move-exception v1

    return-object v0
.end method

.method public markDataReady()V
    .locals 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    # 前端 firstLoadInit 完成(角色数据就绪)后调用：写 runtimeBase/data_ready.flag
    # HomeActivity 的 ReadyDelay 轮询此文件，检测到即立即放行进入酒馆。
    :try_start_0
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/sillytavern/mobile/MainActivity$LanBridge;->this$0:Lcom/sillytavern/mobile/MainActivity;

    invoke-static {v1}, Lcom/sillytavern/mobile/MainActivity;->access$300(Lcom/sillytavern/mobile/MainActivity;)Ljava/io/File;

    move-result-object v1

    const-string v2, "data_ready.flag"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sillytavern/mobile/MainActivity;->access$700(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    return-void
.end method

.method public consumeHelperScriptQueue()Ljava/lang/String;
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    # 供注入 JS 读取并清空"待装酒馆助手脚本队列"，返回 {"ops":[...]}
    :try_start_0
    iget-object v0, p0, Lcom/sillytavern/mobile/MainActivity$LanBridge;->this$0:Lcom/sillytavern/mobile/MainActivity;

    invoke-static {v0}, Lcom/sillytavern/mobile/MainActivity;->access$300(Lcom/sillytavern/mobile/MainActivity;)Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lcom/sillytavern/mobile/HelperScriptInstaller;->consumeQueue(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    const-string v0, "{\"ops\":[]}"

    return-object v0
.end method
