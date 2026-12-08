.class Lcom/bytedance/sdk/openadsdk/component/reward/view/uq$3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/component/reward/view/uq;->ahm()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

.field final synthetic kgy:Landroid/view/View$OnClickListener;

.field final synthetic rz:Lcom/bytedance/sdk/openadsdk/component/reward/view/uq;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/component/reward/view/uq;Landroid/view/View$OnClickListener;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V
    .locals 0

    .line 414
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/uq$3;->rz:Lcom/bytedance/sdk/openadsdk/component/reward/view/uq;

    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/uq$3;->kgy:Landroid/view/View$OnClickListener;

    iput-object p3, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/uq$3;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    const-string v0, "Pangle|SafeDK: Execution> Lcom/bytedance/sdk/openadsdk/component/reward/view/uq$3;->onClick(Landroid/view/View;)V"

    invoke-static {v0}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;)I

    const-string v0, "com.bytedance.sdk"

    const-string v0, "com.bytedance.sdk"

    invoke-static {v0, p1}, Lcom/safedk/android/analytics/brandsafety/creatives/CreativeInfoManager;->onViewClicked(Ljava/lang/String;Landroid/view/View;)V

    invoke-virtual/range {p0 .. p1}, Lcom/bytedance/sdk/openadsdk/component/reward/view/uq$3;->safedk_uq$3_onClick_cc2eed186e0ec3ff2b547d5e19f11718(Landroid/view/View;)V

    return-void
.end method

.method public safedk_uq$3_onClick_cc2eed186e0ec3ff2b547d5e19f11718(Landroid/view/View;)V
    .locals 2
    .param p1, "p0"    # Landroid/view/View;

    .line 417
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/uq$3;->kgy:Landroid/view/View$OnClickListener;

    if-eqz v0, :cond_0

    .line 418
    invoke-interface {v0, p1}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    :cond_0
    if-eqz p1, :cond_1

    const v0, 0x22000001

    .line 420
    invoke-virtual {p1, v0}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object p1

    const-string v0, "VAST_ICON"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 421
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/uq$3;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->gjn()Lcom/bytedance/sdk/openadsdk/core/twf/kgy;

    move-result-object p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/uq$3;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->gjn()Lcom/bytedance/sdk/openadsdk/core/twf/kgy;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/twf/kgy;->ahm()Lcom/bytedance/sdk/openadsdk/core/twf/ahm;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 422
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/uq$3;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->gjn()Lcom/bytedance/sdk/openadsdk/core/twf/kgy;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/twf/kgy;->ahm()Lcom/bytedance/sdk/openadsdk/core/twf/ahm;

    move-result-object p1

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/uq$3;->rz:Lcom/bytedance/sdk/openadsdk/component/reward/view/uq;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/view/uq;->ahm(Lcom/bytedance/sdk/openadsdk/component/reward/view/uq;)Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object v0

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->gm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->twf()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/bytedance/sdk/openadsdk/core/twf/ahm;->kgy(J)V

    return-void

    .line 425
    :cond_1
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/uq$3;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->gjn()Lcom/bytedance/sdk/openadsdk/core/twf/kgy;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 426
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/uq$3;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->gjn()Lcom/bytedance/sdk/openadsdk/core/twf/kgy;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/twf/kgy;->kgy()Lcom/bytedance/sdk/openadsdk/core/twf/uq;

    move-result-object p1

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/uq$3;->rz:Lcom/bytedance/sdk/openadsdk/component/reward/view/uq;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/view/uq;->ahm(Lcom/bytedance/sdk/openadsdk/component/reward/view/uq;)Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object v0

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->gm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->twf()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/bytedance/sdk/openadsdk/core/twf/uq;->yo(J)V

    :cond_2
    return-void
.end method
