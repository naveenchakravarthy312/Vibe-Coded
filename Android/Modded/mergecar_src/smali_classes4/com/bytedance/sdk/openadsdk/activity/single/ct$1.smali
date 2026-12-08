.class Lcom/bytedance/sdk/openadsdk/activity/single/ct$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/activity/single/ct;->b_()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Lcom/bytedance/sdk/openadsdk/activity/single/ct;

.field final synthetic kgy:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/activity/single/ct;Landroid/view/View;)V
    .locals 0

    .line 229
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ct$1;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/ct;

    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ct$1;->kgy:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    const-string v0, "Pangle|SafeDK: Execution> Lcom/bytedance/sdk/openadsdk/activity/single/ct$1;->onClick(Landroid/view/View;)V"

    invoke-static {v0}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;)I

    const-string v0, "com.bytedance.sdk"

    const-string v0, "com.bytedance.sdk"

    invoke-static {v0, p1}, Lcom/safedk/android/analytics/brandsafety/creatives/CreativeInfoManager;->onViewClicked(Ljava/lang/String;Landroid/view/View;)V

    invoke-virtual/range {p0 .. p1}, Lcom/bytedance/sdk/openadsdk/activity/single/ct$1;->safedk_ct$1_onClick_d26565ffbadc5b4e51b939e7f961784f(Landroid/view/View;)V

    return-void
.end method

.method public safedk_ct$1_onClick_d26565ffbadc5b4e51b939e7f961784f(Landroid/view/View;)V
    .locals 4
    .param p1, "p0"    # Landroid/view/View;

    .line 235
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ct$1;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/ct;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/activity/single/ct;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->vg:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->sx()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 236
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ct$1;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/ct;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/activity/single/ct;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->bmz:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/kus;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/kus;->twf()Z

    move-result p1

    .line 238
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ct$1;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/ct;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/ct;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->vg:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;

    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->noq(Z)V

    .line 240
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ct$1;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/ct;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/ct;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->muf:Lcom/bytedance/sdk/openadsdk/component/reward/view/nu;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/component/reward/view/nu;->yo(I)V

    .line 241
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ct$1;->kgy:Landroid/view/View;

    instance-of v1, v0, Lcom/bytedance/sdk/openadsdk/core/ct/uq;

    if-eqz v1, :cond_0

    .line 242
    check-cast v0, Lcom/bytedance/sdk/openadsdk/core/ct/uq;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ct$1;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/ct;

    iget-object v1, v1, Lcom/bytedance/sdk/openadsdk/activity/single/ct;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v1, v1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ftg:Landroid/content/Context;

    const-string v2, "tt_close_btn"

    invoke-static {v1, v2}, Lcom/bytedance/sdk/component/utils/ay;->uq(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/ct/uq;->setImageResource(I)V

    .line 245
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ct$1;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/ct;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/ct;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->wl:Lcom/bytedance/sdk/component/utils/ft;

    const/16 v1, 0x258

    const-wide/16 v2, 0x1388

    invoke-virtual {v0, v1, v2, v3}, Lcom/bytedance/sdk/component/utils/ft;->sendEmptyMessageDelayed(IJ)Z

    .line 247
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ct$1;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/ct;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/ct;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->rz(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ct$1;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/ct;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/ct;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->rz(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v0

    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    goto :goto_0

    .line 251
    :cond_1
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ct$1;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/ct;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/activity/single/ct;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->vg:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->gm()V

    .line 252
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ct$1;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/ct;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/activity/single/ct;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->bmz:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/kus;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/kus;->nu()V

    .line 253
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ct$1;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/ct;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/activity/single/ct;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->jpc:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/nu;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/nu;->noq()V

    .line 254
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ct$1;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/ct;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/activity/single/ct;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->uq(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 255
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ct$1;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/ct;

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-static {p1, v1, v1, v0}, Lcom/bytedance/sdk/openadsdk/activity/single/ct;->kgy(Lcom/bytedance/sdk/openadsdk/activity/single/ct;ZZLjava/lang/Runnable;)Z

    move-result p1

    if-eqz p1, :cond_3

    :cond_2
    :goto_0
    return-void

    .line 259
    :cond_3
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ct$1;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/ct;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/activity/single/ct;->dta()V

    return-void
.end method
