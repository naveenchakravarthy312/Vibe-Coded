.class Lcom/bytedance/sdk/openadsdk/activity/single/yo$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/activity/single/yo;->b_()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/activity/single/yo;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/activity/single/yo;)V
    .locals 0

    .line 107
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/yo$1;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/yo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    const-string v0, "Pangle|SafeDK: Execution> Lcom/bytedance/sdk/openadsdk/activity/single/yo$1;->onClick(Landroid/view/View;)V"

    invoke-static {v0}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;)I

    const-string v0, "com.bytedance.sdk"

    const-string v0, "com.bytedance.sdk"

    invoke-static {v0, p1}, Lcom/safedk/android/analytics/brandsafety/creatives/CreativeInfoManager;->onViewClicked(Ljava/lang/String;Landroid/view/View;)V

    invoke-virtual/range {p0 .. p1}, Lcom/bytedance/sdk/openadsdk/activity/single/yo$1;->safedk_yo$1_onClick_65706835f83260434ed59a56d981cc76(Landroid/view/View;)V

    return-void
.end method

.method public safedk_yo$1_onClick_65706835f83260434ed59a56d981cc76(Landroid/view/View;)V
    .locals 4
    .param p1, "p0"    # Landroid/view/View;

    .line 113
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/yo$1;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/yo;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/activity/single/yo;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->vg:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->sx()Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/yo$1;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/yo;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/activity/single/yo;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->gf:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 114
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/yo$1;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/yo;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/activity/single/yo;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->bmz:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/kus;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/kus;->twf()Z

    move-result p1

    .line 116
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/yo$1;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/yo;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/yo;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->vg:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;

    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->noq(Z)V

    .line 118
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/yo$1;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/yo;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/yo;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->muf:Lcom/bytedance/sdk/openadsdk/component/reward/view/nu;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/component/reward/view/nu;->yo(I)V

    .line 120
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/yo$1;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/yo;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/yo;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->wl:Lcom/bytedance/sdk/component/utils/ft;

    const/16 v1, 0x258

    const-wide/16 v2, 0x1388

    invoke-virtual {v0, v1, v2, v3}, Lcom/bytedance/sdk/component/utils/ft;->sendEmptyMessageDelayed(IJ)Z

    .line 122
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/yo$1;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/yo;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/yo;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->rz(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/yo$1;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/yo;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/yo;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->rz(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v0

    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    :cond_0
    return-void

    .line 126
    :cond_1
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/yo$1;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/yo;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/activity/single/yo;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->vg:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->gm()V

    .line 127
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/yo$1;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/yo;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/activity/single/yo;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->bmz:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/kus;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/kus;->nu()V

    .line 128
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/yo$1;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/yo;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/activity/single/yo;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->jpc:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/nu;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/nu;->noq()V

    .line 129
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/yo$1;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/yo;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/activity/single/yo;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->uq(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 130
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/yo$1;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/yo;

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-static {p1, v1, v1, v0}, Lcom/bytedance/sdk/openadsdk/activity/single/yo;->kgy(Lcom/bytedance/sdk/openadsdk/activity/single/yo;ZZLjava/lang/Runnable;)Z

    return-void

    .line 132
    :cond_2
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/yo$1;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/yo;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/activity/single/yo;->dta()V

    return-void
.end method
