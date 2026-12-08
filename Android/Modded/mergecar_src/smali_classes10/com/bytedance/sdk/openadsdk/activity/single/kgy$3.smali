.class Lcom/bytedance/sdk/openadsdk/activity/single/kgy$3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->gc()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/activity/single/kgy;)V
    .locals 0

    .line 327
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$3;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 331
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$3;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->yo:Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->fpz()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    .line 332
    new-array v0, v0, [F

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$3;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    iget-object v1, v1, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v1, v1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->mw:Landroid/app/Activity;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$3;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    iget-object v2, v2, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v2, v2, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->vrj:Lcom/bytedance/sdk/openadsdk/component/reward/view/fi;

    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/component/reward/view/fi;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-static {v1, v2}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->rz(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    const/4 v2, 0x0

    aput v1, v0, v2

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$3;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    iget-object v1, v1, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v1, v1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->mw:Landroid/app/Activity;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$3;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    iget-object v2, v2, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v2, v2, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->vrj:Lcom/bytedance/sdk/openadsdk/component/reward/view/fi;

    .line 333
    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/component/reward/view/fi;->getHeight()I

    move-result v2

    int-to-float v2, v2

    invoke-static {v1, v2}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->rz(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    const/4 v2, 0x1

    aput v1, v0, v2

    goto :goto_0

    .line 335
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$3;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->fpz:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/at;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$3;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    invoke-static {v1}, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/activity/single/kgy;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/at;->kgy(I)[F

    move-result-object v0

    .line 337
    :goto_0
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$3;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    iget-object v1, v1, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v1, v1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ft:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/yo;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/yo;->kgy()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 342
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$3;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ft:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/yo;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$3;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    iget-object v1, v1, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->noq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/yo;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    return-void

    .line 344
    :cond_1
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$3;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    iget-object v1, v1, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v1, v1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ft:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/yo;

    invoke-virtual {v1, v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/yo;->kgy([F)V

    return-void
.end method
