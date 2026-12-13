.class public final synthetic Lcom/sillytavern/mobile/HomeActivity$FoldLongSimple;
.super Ljava/lang/Object;
.source "FoldDebug.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field private final synthetic f$0:Lcom/sillytavern/mobile/HomeActivity;


# direct methods
.method public constructor <init>(Lcom/sillytavern/mobile/HomeActivity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/sillytavern/mobile/HomeActivity$FoldLongSimple;->f$0:Lcom/sillytavern/mobile/HomeActivity;

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 3

    iget-object v0, p0, Lcom/sillytavern/mobile/HomeActivity$FoldLongSimple;->f$0:Lcom/sillytavern/mobile/HomeActivity;

    const-string v1, "ui_simple_open"

    iget-boolean v2, v0, Lcom/sillytavern/mobile/HomeActivity;->simpleVisible:Z

    invoke-static {v0, v1, v2}, Lcom/sillytavern/mobile/HomeActivity;->$r8$lambda$FoldDebug(Lcom/sillytavern/mobile/HomeActivity;Ljava/lang/String;Z)V

    const/4 v0, 0x1

    return v0
.end method
