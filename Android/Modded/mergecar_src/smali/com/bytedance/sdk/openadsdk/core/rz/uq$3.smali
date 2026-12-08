.class Lcom/bytedance/sdk/openadsdk/core/rz/uq$3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/openadsdk/api/PAGExpressAdWrapperListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/core/rz/uq;->setExpressInteractionListener(Lcom/bytedance/sdk/openadsdk/api/banner/PAGBannerAdWrapperListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/core/rz/uq;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/core/rz/uq;)V
    .locals 0

    .line 107
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/uq$3;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/uq;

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
    .locals 1

    .line 119
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/uq$3;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/uq;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/core/rz/uq;->ct:Lcom/bytedance/sdk/openadsdk/api/banner/PAGBannerAdWrapperListener;

    if-eqz p1, :cond_0

    .line 120
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/uq$3;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/uq;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/core/rz/uq;->ct:Lcom/bytedance/sdk/openadsdk/api/banner/PAGBannerAdWrapperListener;

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/uq$3;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/uq;

    invoke-interface {p1, v0, p2, p3}, Lcom/bytedance/sdk/openadsdk/api/banner/PAGBannerAdWrapperListener;->onRenderFail(Landroid/view/View;Ljava/lang/String;I)V

    :cond_0
    return-void
.end method

.method public onRenderSuccess(Landroid/view/View;FF)V
    .locals 2

    .line 126
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/uq$3;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/uq;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/core/rz/uq;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    if-eqz p1, :cond_1

    .line 127
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/uq$3;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/uq;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/core/rz/uq;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->setSoundMute(Z)V

    .line 128
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/uq$3;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/uq;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/core/rz/uq;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->getDynamicShowType()I

    move-result p1

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/at/noq;->kgy(I)Z

    move-result p1

    if-nez p1, :cond_0

    .line 129
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/uq$3;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/uq;

    invoke-virtual {p1, p2, p3}, Lcom/bytedance/sdk/openadsdk/core/rz/uq;->kgy(FF)V

    goto :goto_0

    .line 130
    :cond_0
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/uq$3;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/uq;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/core/rz/uq;->uq:Lcom/bytedance/sdk/openadsdk/AdSlot;

    if-eqz p1, :cond_1

    .line 131
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/uq$3;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/uq;

    iget-object v0, p1, Lcom/bytedance/sdk/openadsdk/core/rz/uq;->uq:Lcom/bytedance/sdk/openadsdk/AdSlot;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/AdSlot;->getExpressViewAcceptedWidth()F

    move-result v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/uq$3;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/uq;

    iget-object v1, v1, Lcom/bytedance/sdk/openadsdk/core/rz/uq;->uq:Lcom/bytedance/sdk/openadsdk/AdSlot;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/AdSlot;->getExpressViewAcceptedHeight()F

    move-result v1

    invoke-virtual {p1, v0, v1}, Lcom/bytedance/sdk/openadsdk/core/rz/uq;->kgy(FF)V

    .line 134
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/uq$3;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/uq;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/rz/uq;->kgy(Lcom/bytedance/sdk/openadsdk/core/rz/uq;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 135
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/uq$3;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/uq;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/core/rz/uq;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->sx()V

    .line 137
    :cond_2
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/uq$3;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/uq;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/core/rz/uq;->ct:Lcom/bytedance/sdk/openadsdk/api/banner/PAGBannerAdWrapperListener;

    if-eqz p1, :cond_3

    .line 138
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/uq$3;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/uq;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/core/rz/uq;->ct:Lcom/bytedance/sdk/openadsdk/api/banner/PAGBannerAdWrapperListener;

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/uq$3;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/uq;

    invoke-interface {p1, v0, p2, p3}, Lcom/bytedance/sdk/openadsdk/api/banner/PAGBannerAdWrapperListener;->onRenderSuccess(Landroid/view/View;FF)V

    :cond_3
    return-void
.end method
