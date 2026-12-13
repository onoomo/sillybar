.class final Lcom/sillytavern/mobile/HomeActivity$buildAdvancedSection$ExportCrash;
.super Lkotlin/jvm/internal/Lambda;
.source "HomeActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sillytavern/mobile/HomeActivity;->buildAdvancedSection(Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function0<",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sillytavern/mobile/HomeActivity;


# direct methods
.method constructor <init>(Lcom/sillytavern/mobile/HomeActivity;)V
    .locals 1

    iput-object p1, p0, Lcom/sillytavern/mobile/HomeActivity$buildAdvancedSection$ExportCrash;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0}, Lcom/sillytavern/mobile/HomeActivity$buildAdvancedSection$ExportCrash;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 1

    # [崩溃日志导出] 点击导出崩溃日志到剪贴板
    iget-object v0, p0, Lcom/sillytavern/mobile/HomeActivity$buildAdvancedSection$ExportCrash;->this$0:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v0}, Lcom/sillytavern/mobile/HomeActivity;->access$exportCrashLog(Lcom/sillytavern/mobile/HomeActivity;)V

    return-void
.end method
