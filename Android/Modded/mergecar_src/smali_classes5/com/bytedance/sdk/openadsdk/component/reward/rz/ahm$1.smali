.class Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->uq()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;)V
    .locals 0

    .line 178
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 182
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->uq:Landroid/app/Activity;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/ahm/kgy;->ahm(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 184
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;

    iget-object v1, v1, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->uq:Landroid/app/Activity;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;

    iget-object v2, v2, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->ct:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->tpu()I

    move-result v2

    const/4 v3, 0x1

    invoke-static {v1, v2, v3}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/at;->kgy(Landroid/app/Activity;IZ)[F

    move-result-object v1

    goto :goto_0

    .line 186
    :cond_0
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;

    iget-object v1, v1, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->ct:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->tpu()I

    move-result v1

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;

    iget-object v2, v2, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->uq:Landroid/app/Activity;

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;

    iget-object v3, v3, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->ct:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v1, v2, v3}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/at;->kgy(ILandroid/app/Activity;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)[F

    move-result-object v1

    .line 188
    :goto_0
    const-string v2, "BaseManagerBundle"

    const-string v3, "show loading page"

    invoke-static {v2, v3}, Lcom/bytedance/sdk/component/utils/sx;->kgy(Ljava/lang/String;Ljava/lang/String;)V

    .line 189
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;

    iget-object v2, v2, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;

    if-eqz v2, :cond_1

    .line 190
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;

    iget-object v2, v2, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;

    invoke-virtual {v2, v1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;->kgy([F)V

    .line 191
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;

    iget-object v2, v2, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;

    iget-object v3, v3, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->nu:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/rz;

    invoke-virtual {v2, v3}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/rz;)V

    .line 192
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;

    iget-object v2, v2, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;

    invoke-virtual {v2, v1, v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;->kgy([FZ)V

    .line 193
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;

    const-string v1, "unify_render_start"

    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;Ljava/lang/String;)V

    .line 194
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->ct()V

    .line 195
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;->ct()V

    .line 196
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;

    new-instance v1, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm$1$1;

    invoke-direct {v1, p0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm$1$1;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm$1;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;->kgy(Lcom/bytedance/sdk/openadsdk/core/gf/rz;)V

    :cond_1
    return-void
.end method
