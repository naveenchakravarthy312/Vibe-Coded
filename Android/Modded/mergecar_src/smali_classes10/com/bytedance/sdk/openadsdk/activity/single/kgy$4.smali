.class Lcom/bytedance/sdk/openadsdk/activity/single/kgy$4;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$kgy;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->kgy(JZ)Z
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

    .line 441
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$4;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public ahm()V
    .locals 2

    .line 507
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$4;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$4;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->wl:Lcom/bytedance/sdk/component/utils/ft;

    if-eqz v0, :cond_0

    .line 508
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$4;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->wl:Lcom/bytedance/sdk/component/utils/ft;

    const/16 v1, 0x12c

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/utils/ft;->removeMessages(I)V

    :cond_0
    return-void
.end method

.method public ahm(JI)V
    .locals 0

    .line 478
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$4;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->gm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->nu()V

    .line 480
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$4;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->muf:Lcom/bytedance/sdk/openadsdk/component/reward/view/nu;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/view/nu;->dg:Lcom/bytedance/sdk/openadsdk/core/model/sx;

    if-eqz p1, :cond_0

    .line 481
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$4;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->muf:Lcom/bytedance/sdk/openadsdk/component/reward/view/nu;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/view/nu;->dg:Lcom/bytedance/sdk/openadsdk/core/model/sx;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->nu()V

    .line 484
    :cond_0
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$4;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->gm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->noq()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 486
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$4;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->noq()V

    return-void

    .line 489
    :cond_1
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$4;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->gm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->sx()V

    .line 490
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$4;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->noq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->noq()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 491
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$4;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->lqi:Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->kgy(Z)V

    .line 493
    :cond_2
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$4;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->yo:Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$4;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    const/4 p3, 0x3

    invoke-virtual {p2, p3}, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->kgy(I)Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ct;

    move-result-object p3

    invoke-virtual {p1, p2, p3}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/activity/single/fi;Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ct;)V

    return-void
.end method

.method public kgy()V
    .locals 3

    .line 499
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$4;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->gm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->nu()V

    .line 500
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$4;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->um()V

    .line 501
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$4;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->yo:Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$4;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    const/4 v2, 0x6

    invoke-virtual {v1, v2}, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->kgy(I)Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ct;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/activity/single/fi;Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ct;)V

    return-void
.end method

.method public kgy(JI)V
    .locals 3

    .line 444
    iget-object p3, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$4;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    iget-boolean p3, p3, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->ct:Z

    .line 445
    iget-object p3, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$4;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    iget-boolean p3, p3, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->ct:Z

    if-eqz p3, :cond_0

    return-void

    .line 448
    :cond_0
    iget-object p3, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$4;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    const/4 v0, 0x1

    iput-boolean v0, p3, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->ct:Z

    .line 449
    iget-object p3, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$4;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    iget-object p3, p3, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->noq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {p3}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->noq()Z

    move-result p3

    .line 450
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$4;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    iget-object v1, v1, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->kgy:Lcom/bytedance/sdk/component/utils/ft;

    const/16 v2, 0x12c

    invoke-virtual {v1, v2}, Lcom/bytedance/sdk/component/utils/ft;->removeMessages(I)V

    .line 451
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$4;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->um()V

    .line 452
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$4;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    iget-object v1, v1, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v1, v1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->gm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;

    invoke-virtual {v1, p1, p2, p1, p2}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->kgy(JJ)V

    if-eqz p3, :cond_1

    .line 454
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$4;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->lqi:Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->ahm(Z)V

    goto :goto_0

    .line 456
    :cond_1
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$4;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->dg:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    :goto_0
    if-nez p3, :cond_2

    .line 460
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$4;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->kd()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 461
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$4;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->cc(I)V

    .line 462
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$4;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->muf:Lcom/bytedance/sdk/openadsdk/component/reward/view/nu;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/view/nu;->fpp()V

    .line 466
    :cond_2
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$4;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->naw()I

    move-result p1

    const/16 p2, 0x15

    if-ne p1, p2, :cond_3

    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$4;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->sx()Z

    move-result p1

    if-nez p1, :cond_3

    .line 467
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$4;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ct(Z)V

    .line 468
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$4;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->muf:Lcom/bytedance/sdk/openadsdk/component/reward/view/nu;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/view/nu;->fpp()V

    .line 470
    :cond_3
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$4;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    const/4 p2, 0x5

    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->kgy(I)Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ct;

    move-result-object p1

    .line 471
    iput-boolean v0, p1, Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ct;->ct:Z

    .line 472
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$4;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    iget-object p2, p2, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->yo:Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    iget-object p3, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$4;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    invoke-virtual {p2, p3, p1}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/activity/single/fi;Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ct;)V

    return-void
.end method

.method public kgy(JJ)V
    .locals 5

    .line 520
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$4;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-boolean v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->lb:Z

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 521
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$4;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->gm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->noq()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 522
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$4;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->gm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ahm(Z)V

    .line 525
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$4;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->gf:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 528
    :cond_1
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$4;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->gm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->kus()J

    move-result-wide v2

    cmp-long v0, p1, v2

    if-eqz v0, :cond_2

    .line 529
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$4;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->um()V

    .line 531
    :cond_2
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$4;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->gm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->noq()Z

    move-result v0

    if-nez v0, :cond_3

    .line 532
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$4;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->kgy:Lcom/bytedance/sdk/component/utils/ft;

    const/16 p2, 0x12c

    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/component/utils/ft;->removeMessages(I)V

    return-void

    .line 535
    :cond_3
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$4;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->gm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->kgy(JJ)V

    const-wide/16 v2, 0x3e8

    .line 537
    div-long v2, p1, v2

    long-to-int v0, v2

    .line 539
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$4;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    iget-object v2, v2, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v2, v2, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->xh:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v2

    if-nez v2, :cond_4

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$4;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    iget-object v2, v2, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v2, v2, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ra:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v2

    if-eqz v2, :cond_5

    .line 540
    :cond_4
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$4;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    iget-object v2, v2, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v2, v2, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->gm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;

    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->noq()Z

    move-result v2

    if-eqz v2, :cond_5

    .line 541
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$4;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    iget-object v2, v2, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v2, v2, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->gm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;

    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ay()V

    .line 544
    :cond_5
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$4;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    iget-object v2, v2, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-boolean v2, v2, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->uq:Z

    if-eqz v2, :cond_6

    .line 546
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$4;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    iget-object v2, v2, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v2, v2, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->muf:Lcom/bytedance/sdk/openadsdk/component/reward/view/nu;

    invoke-virtual {v2, v0}, Lcom/bytedance/sdk/openadsdk/component/reward/view/nu;->noq(I)V

    .line 549
    :cond_6
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$4;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    iget-object v2, v2, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->noq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->noq()Z

    move-result v2

    if-eqz v2, :cond_7

    .line 551
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$4;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    iget-object v2, v2, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v2, v2, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->lqi:Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;

    if-eqz v2, :cond_7

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$4;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    iget-object v2, v2, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v2, v2, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->lqi:Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;

    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->kgy()Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;

    move-result-object v2

    if-eqz v2, :cond_7

    .line 552
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$4;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    iget-object v2, v2, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v2, v2, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->lqi:Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;

    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->kgy()Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;

    move-result-object v2

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$4;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    iget v3, v3, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->rz:I

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v0, v4, v4}, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->setTime(Ljava/lang/CharSequence;IIZ)V

    .line 553
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$4;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->lqi:Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->kgy()Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->kgy(JJ)V

    .line 556
    :cond_7
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$4;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    long-to-float p1, p1

    const/high16 p2, 0x3f800000    # 1.0f

    mul-float/2addr p1, p2

    long-to-float p2, p3

    div-float/2addr p1, p2

    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->kgy(F)V

    .line 557
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$4;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    invoke-virtual {p1, v1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->kgy(Z)V

    return-void
.end method
