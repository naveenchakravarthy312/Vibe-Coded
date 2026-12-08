.class Lcom/bytedance/sdk/openadsdk/activity/single/yo$3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/openadsdk/core/widget/ahm$ahm;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/activity/single/yo;->kgy(ZZLjava/lang/Runnable;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Lcom/bytedance/sdk/openadsdk/core/widget/ahm;

.field final synthetic kgy:Z

.field final synthetic rz:Ljava/lang/Runnable;

.field final synthetic uq:Lcom/bytedance/sdk/openadsdk/activity/single/yo;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/activity/single/yo;ZLcom/bytedance/sdk/openadsdk/core/widget/ahm;Ljava/lang/Runnable;)V
    .locals 0

    .line 304
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/yo$3;->uq:Lcom/bytedance/sdk/openadsdk/activity/single/yo;

    iput-boolean p2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/yo$3;->kgy:Z

    iput-object p3, p0, Lcom/bytedance/sdk/openadsdk/activity/single/yo$3;->ahm:Lcom/bytedance/sdk/openadsdk/core/widget/ahm;

    iput-object p4, p0, Lcom/bytedance/sdk/openadsdk/activity/single/yo$3;->rz:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public ahm()V
    .locals 2

    .line 319
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/yo$3;->ahm:Lcom/bytedance/sdk/openadsdk/core/widget/ahm;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/widget/ahm;->dismiss()V

    .line 320
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/yo$3;->uq:Lcom/bytedance/sdk/openadsdk/activity/single/yo;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/yo;->yo:Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->ahm(Z)V

    .line 321
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/yo$3;->uq:Lcom/bytedance/sdk/openadsdk/activity/single/yo;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/yo;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->xh:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 323
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/yo$3;->uq:Lcom/bytedance/sdk/openadsdk/activity/single/yo;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/yo;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ioy:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/gf;

    const v1, 0x7fffffff

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/gf;->ahm(I)V

    .line 324
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/yo$3;->rz:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 325
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void

    .line 327
    :cond_0
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/yo$3;->kgy:Z

    if-eqz v0, :cond_1

    .line 328
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/yo$3;->uq:Lcom/bytedance/sdk/openadsdk/activity/single/yo;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/yo;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->jpc:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/nu;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/nu;->noq()V

    .line 329
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/yo$3;->uq:Lcom/bytedance/sdk/openadsdk/activity/single/yo;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/yo;->dta()V

    return-void

    .line 332
    :cond_1
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/yo$3;->uq:Lcom/bytedance/sdk/openadsdk/activity/single/yo;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/yo;->kgy(Lcom/bytedance/sdk/openadsdk/activity/single/yo;)V

    return-void
.end method

.method public kgy()V
    .locals 2

    .line 308
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/yo$3;->uq:Lcom/bytedance/sdk/openadsdk/activity/single/yo;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/yo;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->gm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->gm()V

    .line 309
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/yo$3;->kgy:Z

    if-eqz v0, :cond_0

    .line 310
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/yo$3;->uq:Lcom/bytedance/sdk/openadsdk/activity/single/yo;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/yo;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ioy:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/gf;

    const/16 v1, 0x3e8

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/gf;->kgy(I)V

    .line 312
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/yo$3;->ahm:Lcom/bytedance/sdk/openadsdk/core/widget/ahm;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/widget/ahm;->dismiss()V

    .line 313
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/yo$3;->uq:Lcom/bytedance/sdk/openadsdk/activity/single/yo;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/yo;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->xh:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method
