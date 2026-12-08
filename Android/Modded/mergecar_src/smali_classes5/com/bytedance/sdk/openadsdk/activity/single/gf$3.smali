.class Lcom/bytedance/sdk/openadsdk/activity/single/gf$3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/openadsdk/utils/vs;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/activity/single/gf;->ay()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/activity/single/gf;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/activity/single/gf;)V
    .locals 0

    .line 215
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf$3;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/gf;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public kgy()V
    .locals 3

    .line 218
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf$3;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/gf;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    const-string v1, "force_button_tracker"

    const-string v2, "show"

    invoke-static {v1, v2, v0}, Lcom/bytedance/sdk/openadsdk/component/uq/ahm;->kgy(Ljava/lang/String;Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    return-void
.end method
