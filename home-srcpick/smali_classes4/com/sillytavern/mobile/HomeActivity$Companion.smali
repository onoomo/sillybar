.class public final Lcom/sillytavern/mobile/HomeActivity$Companion;
.super Ljava/lang/Object;
.source "HomeActivity.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sillytavern/mobile/HomeActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\n\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000b\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0010\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u0011H\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000"
    }
    d2 = {
        "Lcom/sillytavern/mobile/HomeActivity$Companion;",
        "",
        "()V",
        "ACCENT",
        "",
        "BG",
        "CARD",
        "DANGER",
        "HAIRLINE",
        "INK",
        "MUTED",
        "OK",
        "SHEET_BG",
        "WARN",
        "applyPalette",
        "",
        "dark",
        ""
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lcom/sillytavern/mobile/HomeActivity$Companion;-><init>()V

    return-void
.end method

.method public static final synthetic access$applyPalette(Lcom/sillytavern/mobile/HomeActivity$Companion;Z)V
    .locals 0
    .param p0, "$this"    # Lcom/sillytavern/mobile/HomeActivity$Companion;
    .param p1, "dark"    # Z

    .line 42
    invoke-direct {p0, p1}, Lcom/sillytavern/mobile/HomeActivity$Companion;->applyPalette(Z)V

    return-void
.end method

.method private final applyPalette(Z)V
    .locals 1
    .param p1, "dark"    # Z

    .line 57
    if-eqz p1, :cond_0

    .line 58
    const v0, -0xd9d9da

    invoke-static {v0}, Lcom/sillytavern/mobile/HomeActivity;->access$setSHEET_BG$cp(I)V

    .line 59
    const v0, -0x1000000

    invoke-static {v0}, Lcom/sillytavern/mobile/HomeActivity;->access$setBG$cp(I)V

    .line 60
    const v0, -0xe1e1e2

    invoke-static {v0}, Lcom/sillytavern/mobile/HomeActivity;->access$setCARD$cp(I)V

    .line 61
    const v0, -0xcccccd

    invoke-static {v0}, Lcom/sillytavern/mobile/HomeActivity;->access$setHAIRLINE$cp(I)V

    .line 62
    const v0, -0x131314

    invoke-static {v0}, Lcom/sillytavern/mobile/HomeActivity;->access$setINK$cp(I)V

    .line 63
    const v0, -0x656566

    invoke-static {v0}, Lcom/sillytavern/mobile/HomeActivity;->access$setMUTED$cp(I)V

    .line 64
    const v0, -0x1f759d

    invoke-static {v0}, Lcom/sillytavern/mobile/HomeActivity;->access$setACCENT$cp(I)V

    .line 65
    const v0, -0x1a8c8d

    invoke-static {v0}, Lcom/sillytavern/mobile/HomeActivity;->access$setDANGER$cp(I)V

    .line 66
    const v0, -0x994476

    invoke-static {v0}, Lcom/sillytavern/mobile/HomeActivity;->access$setOK$cp(I)V

    .line 67
    const v0, -0x265bbf

    invoke-static {v0}, Lcom/sillytavern/mobile/HomeActivity;->access$setWARN$cp(I)V

    goto :goto_0

    .line 69
    :cond_0
    const v0, -0x20409

    invoke-static {v0}, Lcom/sillytavern/mobile/HomeActivity;->access$setSHEET_BG$cp(I)V

    .line 70
    const v0, -0x5060b

    invoke-static {v0}, Lcom/sillytavern/mobile/HomeActivity;->access$setBG$cp(I)V

    .line 71
    const/4 v0, -0x1

    invoke-static {v0}, Lcom/sillytavern/mobile/HomeActivity;->access$setCARD$cp(I)V

    .line 72
    const v0, -0x161e28

    invoke-static {v0}, Lcom/sillytavern/mobile/HomeActivity;->access$setHAIRLINE$cp(I)V

    .line 73
    const v0, -0xd6dfe6

    invoke-static {v0}, Lcom/sillytavern/mobile/HomeActivity;->access$setINK$cp(I)V

    .line 74
    const v0, -0x757e88

    invoke-static {v0}, Lcom/sillytavern/mobile/HomeActivity;->access$setMUTED$cp(I)V

    .line 75
    const v0, -0x3d82a3

    invoke-static {v0}, Lcom/sillytavern/mobile/HomeActivity;->access$setACCENT$cp(I)V

    .line 76
    const v0, -0x39babb

    invoke-static {v0}, Lcom/sillytavern/mobile/HomeActivity;->access$setDANGER$cp(I)V

    .line 77
    const v0, -0xc06595

    invoke-static {v0}, Lcom/sillytavern/mobile/HomeActivity;->access$setOK$cp(I)V

    .line 78
    const v0, -0x2c64c6

    invoke-static {v0}, Lcom/sillytavern/mobile/HomeActivity;->access$setWARN$cp(I)V

    .line 80
    :goto_0
    return-void
.end method
