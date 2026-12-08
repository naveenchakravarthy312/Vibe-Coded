.class public Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;
.super Lcom/bytedance/sdk/openadsdk/core/gf/kgy/kgy;
.source "SourceFile"


# direct methods
.method public constructor <init>(Landroid/view/ViewGroup;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Landroid/app/Activity;Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;)V
    .locals 0

    .line 22
    invoke-direct/range {p0 .. p6}, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/kgy;-><init>(Landroid/view/ViewGroup;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Landroid/app/Activity;Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;)V

    return-void
.end method


# virtual methods
.method public kgy()V
    .locals 1

    .line 78
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;->kgy:Lcom/bytedance/sdk/openadsdk/core/gf/gm;

    if-eqz v0, :cond_0

    .line 79
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;->kgy:Lcom/bytedance/sdk/openadsdk/core/gf/gm;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/gm;->kus()V

    :cond_0
    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/component/ra/ct;)V
    .locals 1

    .line 90
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;->kgy:Lcom/bytedance/sdk/openadsdk/core/gf/gm;

    if-eqz v0, :cond_0

    .line 91
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;->kgy:Lcom/bytedance/sdk/openadsdk/core/gf/gm;

    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/core/gf/gm;->setWebTouchProxy(Lcom/bytedance/sdk/component/ra/ct;)V

    :cond_0
    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/component/reward/rz/gf;)V
    .locals 1

    .line 60
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;->kgy:Lcom/bytedance/sdk/openadsdk/core/gf/gm;

    if-eqz v0, :cond_0

    .line 61
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;->kgy:Lcom/bytedance/sdk/openadsdk/core/gf/gm;

    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/core/gf/gm;->setVideoTrackListener(Lcom/bytedance/sdk/openadsdk/component/reward/rz/gf;)V

    :cond_0
    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/rz;)V
    .locals 1

    .line 72
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;->kgy:Lcom/bytedance/sdk/openadsdk/core/gf/gm;

    if-eqz v0, :cond_0

    .line 73
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;->kgy:Lcom/bytedance/sdk/openadsdk/core/gf/gm;

    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/core/gf/gm;->setLandingPageListener(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/rz;)V

    :cond_0
    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy;)V
    .locals 2

    .line 32
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;->kgy:Lcom/bytedance/sdk/openadsdk/core/gf/gm;

    if-eqz v0, :cond_0

    .line 33
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;->kgy:Lcom/bytedance/sdk/openadsdk/core/gf/gm;

    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/core/gf/gm;->setAdInteractionListener(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy;)V

    .line 34
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;->kgy:Lcom/bytedance/sdk/openadsdk/core/gf/gm;

    new-instance v1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs$1;

    invoke-direct {v1, p0, p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs$1;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/gf/gm;->setCallbackRequestListener(Lcom/bytedance/sdk/openadsdk/core/uxe$kgy;)V

    :cond_0
    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/component/reward/rz/noq;)V
    .locals 1

    .line 26
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;->kgy:Lcom/bytedance/sdk/openadsdk/core/gf/gm;

    if-eqz v0, :cond_0

    .line 27
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;->kgy:Lcom/bytedance/sdk/openadsdk/core/gf/gm;

    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/core/gf/gm;->setRewardControlListener(Lcom/bytedance/sdk/openadsdk/component/reward/rz/noq;)V

    :cond_0
    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/component/reward/rz/uq;)V
    .locals 1

    .line 66
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;->kgy:Lcom/bytedance/sdk/openadsdk/core/gf/gm;

    if-eqz v0, :cond_0

    .line 67
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;->kgy:Lcom/bytedance/sdk/openadsdk/core/gf/gm;

    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/core/gf/gm;->setHeartBeatListener(Lcom/bytedance/sdk/openadsdk/component/reward/rz/uq;)V

    :cond_0
    return-void
.end method

.method public kgy(Ljava/lang/String;II)V
    .locals 1

    .line 84
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;->kgy:Lcom/bytedance/sdk/openadsdk/core/gf/gm;

    if-eqz v0, :cond_0

    .line 85
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;->kgy:Lcom/bytedance/sdk/openadsdk/core/gf/gm;

    invoke-virtual {v0, p1, p2, p3}, Lcom/bytedance/sdk/openadsdk/core/gf/gm;->kgy(Ljava/lang/String;II)V

    :cond_0
    return-void
.end method
