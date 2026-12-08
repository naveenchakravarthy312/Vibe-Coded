.class Lcom/bytedance/sdk/openadsdk/component/reward/xh$4;
.super Lcom/bykv/vk/openvk/kgy/kgy/kgy/ct/ahm;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/component/reward/xh;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/kgy;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/component/reward/sx;Lcom/bytedance/sdk/openadsdk/AdSlot;ZLcom/bytedance/sdk/openadsdk/component/reward/xh$rz;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Z

.field final synthetic ct:Lcom/bytedance/sdk/openadsdk/component/reward/xh$rz;

.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/component/reward/sx;

.field final synthetic noq:Lcom/bytedance/sdk/openadsdk/component/reward/xh;

.field final synthetic rz:Lcom/bytedance/sdk/openadsdk/AdSlot;

.field final synthetic uq:Lcom/bytedance/sdk/openadsdk/core/model/kgy;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/component/reward/xh;Lcom/bytedance/sdk/openadsdk/component/reward/sx;ZLcom/bytedance/sdk/openadsdk/AdSlot;Lcom/bytedance/sdk/openadsdk/core/model/kgy;Lcom/bytedance/sdk/openadsdk/component/reward/xh$rz;)V
    .locals 0

    .line 313
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/xh$4;->noq:Lcom/bytedance/sdk/openadsdk/component/reward/xh;

    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/xh$4;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/sx;

    iput-boolean p3, p0, Lcom/bytedance/sdk/openadsdk/component/reward/xh$4;->ahm:Z

    iput-object p4, p0, Lcom/bytedance/sdk/openadsdk/component/reward/xh$4;->rz:Lcom/bytedance/sdk/openadsdk/AdSlot;

    iput-object p5, p0, Lcom/bytedance/sdk/openadsdk/component/reward/xh$4;->uq:Lcom/bytedance/sdk/openadsdk/core/model/kgy;

    iput-object p6, p0, Lcom/bytedance/sdk/openadsdk/component/reward/xh$4;->ct:Lcom/bytedance/sdk/openadsdk/component/reward/xh$rz;

    invoke-direct {p0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/ct/ahm;-><init>()V

    return-void
.end method


# virtual methods
.method public kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;I)V
    .locals 1

    .line 320
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/xh$4;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/sx;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/sx;->ahm()V

    .line 322
    iget-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/xh$4;->ahm:Z

    if-eqz p1, :cond_0

    .line 323
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/xh$4;->noq:Lcom/bytedance/sdk/openadsdk/component/reward/xh;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/xh;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/xh;)Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/dg;->kgy(Landroid/content/Context;)Lcom/bytedance/sdk/openadsdk/component/reward/dg;

    move-result-object p1

    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/xh$4;->rz:Lcom/bytedance/sdk/openadsdk/AdSlot;

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/xh$4;->uq:Lcom/bytedance/sdk/openadsdk/core/model/kgy;

    invoke-virtual {p1, p2, v0}, Lcom/bytedance/sdk/openadsdk/component/reward/dg;->kgy(Lcom/bytedance/sdk/openadsdk/AdSlot;Lcom/bytedance/sdk/openadsdk/core/model/kgy;)V

    return-void

    .line 326
    :cond_0
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/xh$4;->ct:Lcom/bytedance/sdk/openadsdk/component/reward/xh$rz;

    if-eqz p1, :cond_1

    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->uq()Lcom/bytedance/sdk/openadsdk/core/settings/nu;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ft()I

    move-result p1

    const/4 p2, 0x1

    if-ne p1, p2, :cond_1

    .line 327
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/xh$4;->ct:Lcom/bytedance/sdk/openadsdk/component/reward/xh$rz;

    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/xh$4;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/sx;

    invoke-virtual {p2}, Lcom/bytedance/sdk/openadsdk/component/reward/sx;->kgy()Lcom/bytedance/sdk/openadsdk/component/reward/ra;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/openadsdk/component/reward/xh$rz;->kgy(Lcom/bytedance/sdk/openadsdk/api/reward/PAGRewardedAd;)V

    :cond_1
    return-void
.end method

.method public kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;ILjava/lang/String;)V
    .locals 1

    .line 338
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/xh$4;->ct:Lcom/bytedance/sdk/openadsdk/component/reward/xh$rz;

    if-eqz p1, :cond_0

    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->uq()Lcom/bytedance/sdk/openadsdk/core/settings/nu;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ft()I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 339
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/xh$4;->ct:Lcom/bytedance/sdk/openadsdk/component/reward/xh$rz;

    invoke-virtual {p1, p2, p3}, Lcom/bytedance/sdk/openadsdk/component/reward/xh$rz;->onError(ILjava/lang/String;)V

    :cond_0
    return-void
.end method
