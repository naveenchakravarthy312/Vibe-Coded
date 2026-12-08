.class Lcom/bytedance/sdk/openadsdk/activity/single/noq$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/activity/single/noq;->b_()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/activity/single/noq;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/activity/single/noq;)V
    .locals 0

    .line 99
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/noq$1;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/noq;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    const-string v0, "Pangle|SafeDK: Execution> Lcom/bytedance/sdk/openadsdk/activity/single/noq$1;->onClick(Landroid/view/View;)V"

    invoke-static {v0}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;)I

    const-string v0, "com.bytedance.sdk"

    const-string v0, "com.bytedance.sdk"

    invoke-static {v0, p1}, Lcom/safedk/android/analytics/brandsafety/creatives/CreativeInfoManager;->onViewClicked(Ljava/lang/String;Landroid/view/View;)V

    invoke-virtual/range {p0 .. p1}, Lcom/bytedance/sdk/openadsdk/activity/single/noq$1;->safedk_noq$1_onClick_bf115ae794f99b78993021fc5170fe35(Landroid/view/View;)V

    return-void
.end method

.method public safedk_noq$1_onClick_bf115ae794f99b78993021fc5170fe35(Landroid/view/View;)V
    .locals 4
    .param p1, "p0"    # Landroid/view/View;

    .line 105
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/noq$1;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/noq;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/activity/single/noq;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->vg:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->sx()Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/noq$1;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/noq;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/activity/single/noq;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->gf:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 106
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/noq$1;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/noq;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/activity/single/noq;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->bmz:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/kus;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/kus;->twf()Z

    move-result p1

    .line 108
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/noq$1;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/noq;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/noq;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->vg:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;

    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->noq(Z)V

    .line 110
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/noq$1;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/noq;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/noq;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->muf:Lcom/bytedance/sdk/openadsdk/component/reward/view/nu;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/component/reward/view/nu;->yo(I)V

    .line 112
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/noq$1;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/noq;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/noq;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->wl:Lcom/bytedance/sdk/component/utils/ft;

    const/16 v1, 0x258

    const-wide/16 v2, 0x1388

    invoke-virtual {v0, v1, v2, v3}, Lcom/bytedance/sdk/component/utils/ft;->sendEmptyMessageDelayed(IJ)Z

    .line 114
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/noq$1;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/noq;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/noq;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->rz(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/noq$1;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/noq;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/noq;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->rz(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v0

    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    :cond_0
    return-void

    .line 118
    :cond_1
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/noq$1;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/noq;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/activity/single/noq;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->vg:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->gm()V

    .line 119
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/noq$1;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/noq;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/activity/single/noq;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->bmz:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/kus;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/kus;->nu()V

    .line 120
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/noq$1;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/noq;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/activity/single/noq;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->jpc:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/nu;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/nu;->noq()V

    .line 121
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/noq$1;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/noq;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/activity/single/noq;->dta()V

    return-void
.end method
