.class public Lcom/bytedance/sdk/openadsdk/component/reward/ahm/noq;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;)Lcom/bytedance/sdk/openadsdk/component/reward/ahm/ahm;
    .locals 2

    .line 18
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 20
    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/ahm/yo;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/ahm/rz;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 21
    new-instance v0, Lcom/bytedance/sdk/openadsdk/component/reward/ahm/yo;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/openadsdk/component/reward/ahm/yo;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;)V

    return-object v0

    .line 24
    :cond_0
    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/ahm/uq;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 25
    new-instance v0, Lcom/bytedance/sdk/openadsdk/component/reward/ahm/uq;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/openadsdk/component/reward/ahm/uq;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;)V

    return-object v0

    .line 29
    :cond_1
    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/ahm/rz;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 30
    new-instance v0, Lcom/bytedance/sdk/openadsdk/component/reward/ahm/rz;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/openadsdk/component/reward/ahm/rz;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;)V

    return-object v0

    .line 33
    :cond_2
    new-instance v0, Lcom/bytedance/sdk/openadsdk/component/reward/ahm/ct;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/openadsdk/component/reward/ahm/ct;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;)V

    return-object v0
.end method
