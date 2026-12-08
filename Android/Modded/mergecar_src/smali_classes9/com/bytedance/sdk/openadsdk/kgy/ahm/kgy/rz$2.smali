.class Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/openadsdk/api/PAGExpressAdWrapperListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz;->rz()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz;)V
    .locals 0

    .line 75
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz$2;->kgy:Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAdClicked()V
    .locals 0

    return-void
.end method

.method public onAdDismissed()V
    .locals 0

    return-void
.end method

.method public onAdShow(Landroid/view/View;I)V
    .locals 0

    return-void
.end method

.method public onRenderFail(Landroid/view/View;Ljava/lang/String;I)V
    .locals 0

    return-void
.end method

.method public onRenderSuccess(Landroid/view/View;FF)V
    .locals 7

    .line 93
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz$2;->kgy:Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz;->ra:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->lqi()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 94
    new-instance v0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/ahm;

    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz$2;->kgy:Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz;

    iget-object v1, p1, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz;->fi:Landroid/content/Context;

    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz$2;->kgy:Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz;->ahm(Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz;)Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    move-result-object v2

    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz$2;->kgy:Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz;

    iget-object v4, p1, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz;->gf:Lcom/bytedance/sdk/openadsdk/AdSlot;

    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz$2;->kgy:Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz;->rz(Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz;)Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy;

    move-result-object v5

    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz$2;->kgy:Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz;->uq(Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz;)Lcom/bytedance/sdk/openadsdk/core/dg;

    move-result-object v6

    const/4 v3, 0x5

    invoke-direct/range {v0 .. v6}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/ahm;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;ILcom/bytedance/sdk/openadsdk/AdSlot;Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy;Lcom/bytedance/sdk/openadsdk/core/dg;)V

    .line 95
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz$2;->kgy:Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz;

    instance-of p2, p1, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/ahm;

    if-eqz p2, :cond_0

    .line 96
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz;->uq()Lcom/bytedance/sdk/openadsdk/core/gf/um;

    move-result-object p1

    check-cast p1, Lcom/bytedance/sdk/openadsdk/core/gf/xh;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/gf/xh;->getVideoAdListener()Lcom/bytedance/sdk/openadsdk/kgy/ahm/rz;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/kgy/ahm/rz;)V

    .line 98
    :cond_0
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz$2;->kgy:Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz;->ct(Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz;)Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy;

    move-result-object p1

    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz$2;->kgy:Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz;

    iget-object p2, p2, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz;->ra:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    invoke-virtual {p2}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->getClickCreativeListener()Lcom/bytedance/sdk/openadsdk/core/gf/noq;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;)V

    .line 99
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz$2;->kgy:Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz;->noq(Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz;)Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy;->gf()Lcom/bytedance/sdk/openadsdk/api/nativeAd/PAGMediaView;

    move-result-object p1

    if-nez p1, :cond_1

    .line 101
    new-instance p1, Lcom/bytedance/sdk/openadsdk/api/nativeAd/PAGMediaView;

    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz$2;->kgy:Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz;

    iget-object p2, p2, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz;->fi:Landroid/content/Context;

    invoke-direct {p1, p2}, Lcom/bytedance/sdk/openadsdk/api/nativeAd/PAGMediaView;-><init>(Landroid/content/Context;)V

    .line 103
    :cond_1
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz$2;->kgy:Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz;

    iget-object p2, p2, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz;->ra:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    invoke-virtual {p2, p1}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->addView(Landroid/view/View;)V

    return-void

    .line 106
    :cond_2
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz$2;->kgy:Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz;

    invoke-static {p1, p2, p3}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz;->kgy(Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz;FF)V

    .line 107
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz$2;->kgy:Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz;->yo(Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 108
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz$2;->kgy:Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz;->ra:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->sx()V

    :cond_3
    return-void
.end method
