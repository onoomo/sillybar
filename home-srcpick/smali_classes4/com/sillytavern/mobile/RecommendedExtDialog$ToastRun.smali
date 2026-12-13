.class public final Lcom/sillytavern/mobile/RecommendedExtDialog$ToastRun;
.super Ljava/lang/Object;
.source "RecommendedExtDialog.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic activity:Lcom/sillytavern/mobile/HomeActivity;

.field private final synthetic msg:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;)V
    .locals 0
    .param p1, "activity"    # Lcom/sillytavern/mobile/HomeActivity;
    .param p2, "msg"    # Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/sillytavern/mobile/RecommendedExtDialog$ToastRun;->activity:Lcom/sillytavern/mobile/HomeActivity;

    iput-object p2, p0, Lcom/sillytavern/mobile/RecommendedExtDialog$ToastRun;->msg:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/sillytavern/mobile/RecommendedExtDialog$ToastRun;->activity:Lcom/sillytavern/mobile/HomeActivity;

    iget-object v1, p0, Lcom/sillytavern/mobile/RecommendedExtDialog$ToastRun;->msg:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/sillytavern/mobile/HomeActivity;->access$toast(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;)V

    return-void
.end method
