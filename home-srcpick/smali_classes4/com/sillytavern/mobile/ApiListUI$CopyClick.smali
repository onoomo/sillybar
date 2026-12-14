.class final Lcom/sillytavern/mobile/ApiListUI$CopyClick;
.super Ljava/lang/Object;
.source "ApiListUI.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sillytavern/mobile/ApiListUI;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "CopyClick"
.end annotation


# instance fields
.field private final key:Ljava/lang/String;

.field private final model:Ljava/lang/String;

.field private final name:Ljava/lang/String;

.field final synthetic this$0:Lcom/sillytavern/mobile/ApiListUI;

.field private final url:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/sillytavern/mobile/ApiListUI;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 212
    iput-object p1, p0, Lcom/sillytavern/mobile/ApiListUI$CopyClick;->this$0:Lcom/sillytavern/mobile/ApiListUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 213
    iput-object p2, p0, Lcom/sillytavern/mobile/ApiListUI$CopyClick;->name:Ljava/lang/String;

    iput-object p3, p0, Lcom/sillytavern/mobile/ApiListUI$CopyClick;->url:Ljava/lang/String;

    iput-object p4, p0, Lcom/sillytavern/mobile/ApiListUI$CopyClick;->model:Ljava/lang/String;

    iput-object p5, p0, Lcom/sillytavern/mobile/ApiListUI$CopyClick;->key:Ljava/lang/String;

    .line 214
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 216
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u540d\u5b57: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lcom/sillytavern/mobile/ApiListUI$CopyClick;->name:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\n\u7aef\u70b9: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lcom/sillytavern/mobile/ApiListUI$CopyClick;->url:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\n\u6a21\u578b: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lcom/sillytavern/mobile/ApiListUI$CopyClick;->model:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\n\u5bc6\u94a5: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lcom/sillytavern/mobile/ApiListUI$CopyClick;->key:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 217
    iget-object v0, p0, Lcom/sillytavern/mobile/ApiListUI$CopyClick;->this$0:Lcom/sillytavern/mobile/ApiListUI;

    # invokes: Lcom/sillytavern/mobile/ApiListUI;->copyText(Ljava/lang/String;)V
    invoke-static {v0, p1}, Lcom/sillytavern/mobile/ApiListUI;->access$200(Lcom/sillytavern/mobile/ApiListUI;Ljava/lang/String;)V

    .line 218
    return-void
.end method
