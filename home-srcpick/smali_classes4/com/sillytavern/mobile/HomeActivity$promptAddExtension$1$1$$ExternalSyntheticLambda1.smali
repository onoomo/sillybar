.class public final synthetic Lcom/sillytavern/mobile/HomeActivity$promptAddExtension$1$1$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lorg/json/JSONObject;

.field public final synthetic f$1:Lcom/sillytavern/mobile/HomeActivity;


# direct methods
.method public synthetic constructor <init>(Lorg/json/JSONObject;Lcom/sillytavern/mobile/HomeActivity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/sillytavern/mobile/HomeActivity$promptAddExtension$1$1$$ExternalSyntheticLambda1;->f$0:Lorg/json/JSONObject;

    iput-object p2, p0, Lcom/sillytavern/mobile/HomeActivity$promptAddExtension$1$1$$ExternalSyntheticLambda1;->f$1:Lcom/sillytavern/mobile/HomeActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/sillytavern/mobile/HomeActivity$promptAddExtension$1$1$$ExternalSyntheticLambda1;->f$0:Lorg/json/JSONObject;

    iget-object v1, p0, Lcom/sillytavern/mobile/HomeActivity$promptAddExtension$1$1$$ExternalSyntheticLambda1;->f$1:Lcom/sillytavern/mobile/HomeActivity;

    invoke-static {v0, v1}, Lcom/sillytavern/mobile/HomeActivity$promptAddExtension$1$1;->$r8$lambda$g5gs87luLOf421pzPXr8aWR236M(Lorg/json/JSONObject;Lcom/sillytavern/mobile/HomeActivity;)V

    return-void
.end method
