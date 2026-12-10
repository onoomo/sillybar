.class Lcom/sillytavern/mobile/HomeBridge$1;
.super Ljava/lang/Object;
.source "HomeBridge.java"

# interfaces
.implements Ljava/io/FilenameFilter;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sillytavern/mobile/HomeBridge;->repair()Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sillytavern/mobile/HomeBridge;


# direct methods
.method constructor <init>(Lcom/sillytavern/mobile/HomeBridge;)V
    .locals 0

    .line 106
    iput-object p1, p0, Lcom/sillytavern/mobile/HomeBridge$1;->this$0:Lcom/sillytavern/mobile/HomeBridge;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public accept(Ljava/io/File;Ljava/lang/String;)Z
    .locals 0

    .line 107
    const-string p1, ".download"

    invoke-virtual {p2, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method
