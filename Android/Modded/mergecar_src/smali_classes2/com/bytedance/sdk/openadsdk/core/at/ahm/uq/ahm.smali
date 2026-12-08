.class public Lcom/bytedance/sdk/openadsdk/core/at/ahm/uq/ahm;
.super Lcom/bytedance/adsdk/ugeno/ahm/kgy;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/bytedance/adsdk/ugeno/ahm/kgy<",
        "Lcom/bytedance/adsdk/ugeno/ra/ahm/kgy;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 15
    invoke-direct {p0, p1}, Lcom/bytedance/adsdk/ugeno/ahm/kgy;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public synthetic kgy()Landroid/view/View;
    .locals 1

    .line 13
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/at/ahm/uq/ahm;->rz()Lcom/bytedance/adsdk/ugeno/ra/ahm/kgy;

    move-result-object v0

    return-object v0
.end method

.method public rz()Lcom/bytedance/adsdk/ugeno/ra/ahm/kgy;
    .locals 2

    .line 25
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/at/ahm/uq/kgy;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/at/ahm/uq/ahm;->ahm:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/at/ahm/uq/kgy;-><init>(Landroid/content/Context;)V

    .line 26
    invoke-virtual {v0, p0}, Lcom/bytedance/sdk/openadsdk/core/at/ahm/uq/kgy;->kgy(Lcom/bytedance/adsdk/ugeno/ct;)V

    return-object v0
.end method

.method public uq()Lcom/bytedance/adsdk/ugeno/ra/ahm/kgy;
    .locals 1

    .line 31
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/ahm/uq/ahm;->ct:Landroid/view/View;

    check-cast v0, Lcom/bytedance/sdk/openadsdk/core/at/ahm/uq/kgy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/at/ahm/uq/kgy;->getPlayableView()Lcom/bytedance/adsdk/ugeno/ra/ahm/kgy;

    move-result-object v0

    return-object v0
.end method
