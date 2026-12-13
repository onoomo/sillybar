.class public final Lcom/sillytavern/mobile/RecommendedExtDialog$Listener;
.super Ljava/lang/Object;
.source "RecommendedExtDialog.java"

# interfaces
.implements Landroid/content/DialogInterface$OnMultiChoiceClickListener;


# instance fields
.field private final synthetic activity:Lcom/sillytavern/mobile/HomeActivity;


# direct methods
.method public constructor <init>(Lcom/sillytavern/mobile/HomeActivity;)V
    .locals 0
    .param p1, "activity"    # Lcom/sillytavern/mobile/HomeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/sillytavern/mobile/RecommendedExtDialog$Listener;->activity:Lcom/sillytavern/mobile/HomeActivity;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;IZ)V
    .locals 3
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "which"    # I
    .param p3, "isChecked"    # Z

    new-instance v0, Lcom/sillytavern/mobile/RecommendedExtDialog$Worker;

    iget-object v1, p0, Lcom/sillytavern/mobile/RecommendedExtDialog$Listener;->activity:Lcom/sillytavern/mobile/HomeActivity;

    invoke-direct {v0, v1, p2, p3}, Lcom/sillytavern/mobile/RecommendedExtDialog$Worker;-><init>(Lcom/sillytavern/mobile/HomeActivity;IZ)V

    new-instance v1, Ljava/lang/Thread;

    invoke-direct {v1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method
