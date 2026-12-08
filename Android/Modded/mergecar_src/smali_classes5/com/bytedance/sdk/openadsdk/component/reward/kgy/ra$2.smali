.class Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/openadsdk/core/jpc;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;->dg()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;)V
    .locals 0

    .line 148
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra$2;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public q_()V
    .locals 2

    .line 151
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra$2;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;->ahm(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;)Lcom/bytedance/sdk/openadsdk/core/widget/fpp;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 152
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra$2;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;->ahm(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;)Lcom/bytedance/sdk/openadsdk/core/widget/fpp;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra$2;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;

    iget-object v1, v1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;->at:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v1, v1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->mw:Landroid/app/Activity;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/widget/fpp;->kgy(Landroid/app/Activity;)Z

    :cond_0
    return-void
.end method

.method public r_()V
    .locals 1

    .line 158
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra$2;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;->ahm(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;)Lcom/bytedance/sdk/openadsdk/core/widget/fpp;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 159
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra$2;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;->ahm(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;)Lcom/bytedance/sdk/openadsdk/core/widget/fpp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/widget/fpp;->r_()V

    :cond_0
    return-void
.end method

.method public s_()I
    .locals 1

    .line 166
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra$2;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;->at:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-boolean v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->yx:Z

    if-eqz v0, :cond_0

    .line 167
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra$2;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;->at()I

    move-result v0

    return v0

    .line 169
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra$2;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;->fi()I

    move-result v0

    return v0
.end method

.method public t_()V
    .locals 1

    .line 175
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra$2;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;)V

    return-void
.end method

.method public u_()V
    .locals 2

    .line 180
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra$2;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;Z)V

    return-void
.end method

.method public v_()V
    .locals 0

    return-void
.end method
