.class public Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo/ahm;
.super Lcom/bytedance/adsdk/ugeno/ra/yo/kgy;
.source "SourceFile"


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 15
    invoke-direct {p0, p1}, Lcom/bytedance/adsdk/ugeno/ra/yo/kgy;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public ahm()V
    .locals 0

    .line 36
    invoke-super {p0}, Lcom/bytedance/adsdk/ugeno/ra/yo/kgy;->ahm()V

    return-void
.end method

.method public synthetic kgy()Landroid/view/View;
    .locals 1

    .line 13
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo/ahm;->rz()Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo/kgy;

    move-result-object v0

    return-object v0
.end method

.method public kgy(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 31
    invoke-super {p0, p1, p2}, Lcom/bytedance/adsdk/ugeno/ra/yo/kgy;->kgy(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public rz()Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo/kgy;
    .locals 2

    .line 20
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo/kgy;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo/ahm;->ahm:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo/kgy;-><init>(Landroid/content/Context;)V

    .line 21
    invoke-virtual {v0, p0}, Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo/kgy;->kgy(Lcom/bytedance/adsdk/ugeno/ct;)V

    return-object v0
.end method

.method public uq()Lcom/bytedance/adsdk/ugeno/ra/ahm/kgy;
    .locals 1

    .line 26
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo/ahm;->ct:Landroid/view/View;

    check-cast v0, Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo/kgy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo/kgy;->getVideoView()Lcom/bytedance/adsdk/ugeno/ra/ahm/kgy;

    move-result-object v0

    return-object v0
.end method
