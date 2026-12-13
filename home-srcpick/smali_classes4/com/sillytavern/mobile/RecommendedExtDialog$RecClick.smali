.class public final Lcom/sillytavern/mobile/RecommendedExtDialog$RecClick;
.super Ljava/lang/Object;
.source "RecommendedExtDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private final synthetic activity:Lcom/sillytavern/mobile/HomeActivity;

.field private final synthetic dialog:Landroid/app/Dialog;


# direct methods
.method public constructor <init>(Lcom/sillytavern/mobile/HomeActivity;Landroid/app/Dialog;)V
    .locals 0
    .param p1, "activity"    # Lcom/sillytavern/mobile/HomeActivity;
    .param p2, "dialog"    # Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/sillytavern/mobile/RecommendedExtDialog$RecClick;->activity:Lcom/sillytavern/mobile/HomeActivity;

    iput-object p2, p0, Lcom/sillytavern/mobile/RecommendedExtDialog$RecClick;->dialog:Landroid/app/Dialog;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2
    .param p1, "v"    # Landroid/view/View;

    :try_start_0
    iget-object v0, p0, Lcom/sillytavern/mobile/RecommendedExtDialog$RecClick;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    move-exception v0

    iget-object v0, p0, Lcom/sillytavern/mobile/RecommendedExtDialog$RecClick;->activity:Lcom/sillytavern/mobile/HomeActivity;

    invoke-virtual {v0}, Lcom/sillytavern/mobile/HomeActivity;->showRecommendedExtensions()V

    return-void
.end method
