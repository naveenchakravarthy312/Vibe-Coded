.class Lcom/bytedance/sdk/openadsdk/activity/single/ct$6;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/openadsdk/core/widget/ahm$ahm;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/activity/single/ct;->kgy(ZZLjava/lang/Runnable;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Lcom/bytedance/sdk/openadsdk/core/widget/ahm;

.field final synthetic kgy:Z

.field final synthetic rz:Ljava/lang/Runnable;

.field final synthetic uq:Lcom/bytedance/sdk/openadsdk/activity/single/ct;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/activity/single/ct;ZLcom/bytedance/sdk/openadsdk/core/widget/ahm;Ljava/lang/Runnable;)V
    .locals 0

    .line 693
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ct$6;->uq:Lcom/bytedance/sdk/openadsdk/activity/single/ct;

    iput-boolean p2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ct$6;->kgy:Z

    iput-object p3, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ct$6;->ahm:Lcom/bytedance/sdk/openadsdk/core/widget/ahm;

    iput-object p4, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ct$6;->rz:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public ahm()V
    .locals 2

    .line 705
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ct$6;->ahm:Lcom/bytedance/sdk/openadsdk/core/widget/ahm;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/widget/ahm;->dismiss()V

    .line 706
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ct$6;->uq:Lcom/bytedance/sdk/openadsdk/activity/single/ct;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/ct;->yo:Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->ahm(Z)V

    .line 707
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ct$6;->uq:Lcom/bytedance/sdk/openadsdk/activity/single/ct;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/ct;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->xh:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 709
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ct$6;->uq:Lcom/bytedance/sdk/openadsdk/activity/single/ct;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/ct;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ioy:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/gf;

    const v1, 0x7fffffff

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/gf;->ahm(I)V

    .line 710
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ct$6;->rz:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 711
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void

    .line 713
    :cond_0
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ct$6;->kgy:Z

    if-eqz v0, :cond_1

    .line 714
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ct$6;->uq:Lcom/bytedance/sdk/openadsdk/activity/single/ct;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/ct;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->jpc:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/nu;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/nu;->noq()V

    .line 715
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ct$6;->uq:Lcom/bytedance/sdk/openadsdk/activity/single/ct;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/ct;->dta()V

    return-void

    .line 718
    :cond_1
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ct$6;->uq:Lcom/bytedance/sdk/openadsdk/activity/single/ct;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/ct;->fi()Z

    return-void
.end method

.method public kgy()V
    .locals 2

    .line 696
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ct$6;->kgy:Z

    if-eqz v0, :cond_0

    .line 697
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ct$6;->uq:Lcom/bytedance/sdk/openadsdk/activity/single/ct;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/ct;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ioy:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/gf;

    const/16 v1, 0x3e8

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/gf;->kgy(I)V

    .line 699
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ct$6;->ahm:Lcom/bytedance/sdk/openadsdk/core/widget/ahm;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/widget/ahm;->dismiss()V

    .line 700
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ct$6;->uq:Lcom/bytedance/sdk/openadsdk/activity/single/ct;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/ct;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->xh:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method
