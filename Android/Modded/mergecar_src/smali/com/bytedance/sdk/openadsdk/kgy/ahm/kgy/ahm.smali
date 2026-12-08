.class public Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/ahm;
.super Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz;
.source "SourceFile"


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/AdSlot;)V
    .locals 0

    .line 18
    invoke-direct {p0, p1, p2, p3}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/AdSlot;)V

    return-void
.end method


# virtual methods
.method public ahm()Lcom/bytedance/sdk/openadsdk/fpp/rz/kgy;
    .locals 1

    .line 29
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/ahm;->ra:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/ahm;->ra:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    check-cast v0, Lcom/bytedance/sdk/openadsdk/core/gf/xh;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/xh;->getVideoModel()Lcom/bytedance/sdk/openadsdk/fpp/rz/kgy;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method protected kgy()V
    .locals 6

    .line 23
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/gf/xh;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/ahm;->fi:Landroid/content/Context;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/ahm;->gf:Lcom/bytedance/sdk/openadsdk/AdSlot;

    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/ahm;->nu:Ljava/lang/String;

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v5}, Lcom/bytedance/sdk/openadsdk/core/gf/xh;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/AdSlot;Ljava/lang/String;Z)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/ahm;->ra:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    .line 24
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/ahm;->kgy:Lcom/bytedance/sdk/openadsdk/core/dg;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/ahm;->ra:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    check-cast v1, Lcom/bytedance/sdk/openadsdk/core/gf/xh;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/gf/xh;->getVideoController()Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/dg;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;)V

    .line 25
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/ahm;->rz()V

    return-void
.end method
