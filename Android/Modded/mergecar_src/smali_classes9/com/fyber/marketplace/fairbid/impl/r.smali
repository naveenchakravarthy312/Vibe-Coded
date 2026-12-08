.class public final Lcom/fyber/marketplace/fairbid/impl/r;
.super Lcom/fyber/marketplace/fairbid/impl/e;
.source "SourceFile"

# interfaces
.implements Lcom/fyber/marketplace/fairbid/bridge/MarketplaceNativeAd;
.implements Lcom/fyber/inneractive/sdk/external/InneractiveAdViewEventsListener;


# instance fields
.field private final mController:Lcom/fyber/inneractive/sdk/external/NativeAdUnitController;

.field private mEventsListener:Lcom/fyber/marketplace/fairbid/bridge/MarketplaceNativeDisplayEventsListener;

.field private final mLoadListener:Lcom/fyber/marketplace/fairbid/bridge/MarketplaceAdLoadListener;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/fyber/marketplace/fairbid/bridge/MarketplaceAdLoadListener<",
            "Lcom/fyber/marketplace/fairbid/bridge/MarketplaceNativeAd;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/String;Lorg/json/JSONObject;Ljava/util/Map;ZLcom/fyber/marketplace/fairbid/bridge/MarketplaceAdLoadListener;Lcom/fyber/marketplace/fairbid/bridge/MarketplaceAuctionParameters;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lorg/json/JSONObject;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;Z",
            "Lcom/fyber/marketplace/fairbid/bridge/MarketplaceAdLoadListener<",
            "Lcom/fyber/marketplace/fairbid/bridge/MarketplaceNativeAd;",
            ">;",
            "Lcom/fyber/marketplace/fairbid/bridge/MarketplaceAuctionParameters;",
            ")V"
        }
    .end annotation

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move-object v5, p6

    .line 1
    invoke-direct/range {v0 .. v5}, Lcom/fyber/marketplace/fairbid/impl/e;-><init>(Ljava/lang/String;Lorg/json/JSONObject;Ljava/util/Map;ZLcom/fyber/marketplace/fairbid/bridge/MarketplaceAuctionParameters;)V

    .line 2
    iput-object p5, v0, Lcom/fyber/marketplace/fairbid/impl/r;->mLoadListener:Lcom/fyber/marketplace/fairbid/bridge/MarketplaceAdLoadListener;

    .line 3
    new-instance p1, Lcom/fyber/inneractive/sdk/external/NativeAdUnitController;

    invoke-direct {p1}, Lcom/fyber/inneractive/sdk/external/NativeAdUnitController;-><init>()V

    iput-object p1, v0, Lcom/fyber/marketplace/fairbid/impl/r;->mController:Lcom/fyber/inneractive/sdk/external/NativeAdUnitController;

    .line 4
    new-instance p2, Lcom/fyber/inneractive/sdk/external/NativeAdVideoContentController;

    invoke-direct {p2}, Lcom/fyber/inneractive/sdk/external/NativeAdVideoContentController;-><init>()V

    invoke-virtual {p1, p2}, Lcom/fyber/inneractive/sdk/flow/s0;->addContentController(Lcom/fyber/inneractive/sdk/external/InneractiveContentController;)V

    .line 5
    new-instance p2, Lcom/fyber/inneractive/sdk/external/NativeAdImageContentController;

    invoke-direct {p2}, Lcom/fyber/inneractive/sdk/external/NativeAdImageContentController;-><init>()V

    invoke-virtual {p1, p2}, Lcom/fyber/inneractive/sdk/flow/s0;->addContentController(Lcom/fyber/inneractive/sdk/external/InneractiveContentController;)V

    .line 6
    invoke-virtual {p1, p0}, Lcom/fyber/inneractive/sdk/flow/s0;->setEventsListener(Lcom/fyber/inneractive/sdk/external/InneractiveUnitController$EventsListener;)V

    return-void
.end method

.method private getNativeContent()Lcom/fyber/inneractive/sdk/external/NativeAdContent;
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/fyber/marketplace/fairbid/impl/e;->adSpot:Lcom/fyber/marketplace/fairbid/impl/k;

    if-eqz v0, :cond_0

    .line 2
    iget-object v0, v0, Lcom/fyber/marketplace/fairbid/impl/k;->b:Lcom/fyber/inneractive/sdk/flow/x;

    .line 3
    instance-of v1, v0, Lcom/fyber/inneractive/sdk/external/NativeAdContent;

    if-eqz v1, :cond_0

    .line 4
    check-cast v0, Lcom/fyber/inneractive/sdk/external/NativeAdContent;

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method private getNativeContentImpl()Lcom/fyber/inneractive/sdk/flow/w0;
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/fyber/marketplace/fairbid/impl/e;->adSpot:Lcom/fyber/marketplace/fairbid/impl/k;

    if-eqz v0, :cond_0

    .line 2
    iget-object v0, v0, Lcom/fyber/marketplace/fairbid/impl/k;->b:Lcom/fyber/inneractive/sdk/flow/x;

    .line 3
    instance-of v1, v0, Lcom/fyber/inneractive/sdk/flow/w0;

    if-eqz v1, :cond_0

    .line 4
    check-cast v0, Lcom/fyber/inneractive/sdk/flow/w0;

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method


# virtual methods
.method public bindMediaView(Lcom/fyber/inneractive/sdk/external/MediaView;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Lcom/fyber/marketplace/fairbid/impl/r;->getNativeContent()Lcom/fyber/inneractive/sdk/external/NativeAdContent;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 3
    invoke-interface {v0, p1}, Lcom/fyber/inneractive/sdk/external/NativeAdContent;->bindMediaView(Lcom/fyber/inneractive/sdk/external/MediaView;)V

    :cond_0
    return-void
.end method

.method public destroy()V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/fyber/marketplace/fairbid/impl/r;->mController:Lcom/fyber/inneractive/sdk/external/NativeAdUnitController;

    invoke-virtual {v0}, Lcom/fyber/inneractive/sdk/flow/s0;->getAdSpot()Lcom/fyber/inneractive/sdk/external/InneractiveAdSpot;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 3
    invoke-interface {v0}, Lcom/fyber/inneractive/sdk/external/InneractiveAdSpot;->destroy()V

    :cond_0
    return-void
.end method

.method public getAdCallToAction()Ljava/lang/String;
    .locals 1

    .line 1
    invoke-direct {p0}, Lcom/fyber/marketplace/fairbid/impl/r;->getNativeContent()Lcom/fyber/inneractive/sdk/external/NativeAdContent;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2
    invoke-interface {v0}, Lcom/fyber/inneractive/sdk/external/NativeAdContent;->getAdCallToAction()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getAdDescription()Ljava/lang/String;
    .locals 1

    .line 1
    invoke-direct {p0}, Lcom/fyber/marketplace/fairbid/impl/r;->getNativeContent()Lcom/fyber/inneractive/sdk/external/NativeAdContent;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2
    invoke-interface {v0}, Lcom/fyber/inneractive/sdk/external/NativeAdContent;->getAdDescription()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getAdTitle()Ljava/lang/String;
    .locals 1

    .line 1
    invoke-direct {p0}, Lcom/fyber/marketplace/fairbid/impl/r;->getNativeContent()Lcom/fyber/inneractive/sdk/external/NativeAdContent;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2
    invoke-interface {v0}, Lcom/fyber/inneractive/sdk/external/NativeAdContent;->getAdTitle()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getAdvertiserName()Ljava/lang/String;
    .locals 1

    .line 1
    invoke-direct {p0}, Lcom/fyber/marketplace/fairbid/impl/r;->getNativeContent()Lcom/fyber/inneractive/sdk/external/NativeAdContent;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2
    invoke-interface {v0}, Lcom/fyber/inneractive/sdk/external/NativeAdContent;->getAdvertiserName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getAppIcon()Landroid/net/Uri;
    .locals 1

    .line 1
    invoke-direct {p0}, Lcom/fyber/marketplace/fairbid/impl/r;->getNativeContent()Lcom/fyber/inneractive/sdk/external/NativeAdContent;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2
    invoke-interface {v0}, Lcom/fyber/inneractive/sdk/external/NativeAdContent;->getAppIcon()Landroid/net/Uri;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getMediaAspectRatio()Ljava/lang/Float;
    .locals 1

    .line 1
    invoke-direct {p0}, Lcom/fyber/marketplace/fairbid/impl/r;->getNativeContent()Lcom/fyber/inneractive/sdk/external/NativeAdContent;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2
    invoke-interface {v0}, Lcom/fyber/inneractive/sdk/external/NativeAdContent;->getMediaAspectRatio()Ljava/lang/Float;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getMediaView()Lcom/fyber/inneractive/sdk/external/MediaView;
    .locals 1

    .line 1
    invoke-direct {p0}, Lcom/fyber/marketplace/fairbid/impl/r;->getNativeContent()Lcom/fyber/inneractive/sdk/external/NativeAdContent;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2
    invoke-interface {v0}, Lcom/fyber/inneractive/sdk/external/NativeAdContent;->getMediaView()Lcom/fyber/inneractive/sdk/external/MediaView;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getPrice()Ljava/lang/String;
    .locals 1

    .line 1
    invoke-direct {p0}, Lcom/fyber/marketplace/fairbid/impl/r;->getNativeContent()Lcom/fyber/inneractive/sdk/external/NativeAdContent;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2
    invoke-interface {v0}, Lcom/fyber/inneractive/sdk/external/NativeAdContent;->getPrice()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getRating()Ljava/lang/Float;
    .locals 1

    .line 1
    invoke-direct {p0}, Lcom/fyber/marketplace/fairbid/impl/r;->getNativeContent()Lcom/fyber/inneractive/sdk/external/NativeAdContent;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2
    invoke-interface {v0}, Lcom/fyber/inneractive/sdk/external/NativeAdContent;->getRating()Ljava/lang/Float;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public internalOnAdLoaded(Lcom/fyber/marketplace/fairbid/impl/e;Lcom/fyber/marketplace/fairbid/impl/k;)V
    .locals 0

    if-eqz p2, :cond_0

    .line 1
    invoke-static {}, Lcom/fyber/inneractive/sdk/external/InneractiveAdSpotManager;->get()Lcom/fyber/inneractive/sdk/external/InneractiveAdSpotManager;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/fyber/inneractive/sdk/external/InneractiveAdSpotManager;->bindSpot(Lcom/fyber/inneractive/sdk/external/InneractiveAdSpot;)V

    .line 2
    iget-object p1, p0, Lcom/fyber/marketplace/fairbid/impl/r;->mController:Lcom/fyber/inneractive/sdk/external/NativeAdUnitController;

    invoke-virtual {p1, p2}, Lcom/fyber/inneractive/sdk/flow/s0;->setAdSpot(Lcom/fyber/inneractive/sdk/flow/i0;)V

    .line 4
    invoke-direct {p0}, Lcom/fyber/marketplace/fairbid/impl/r;->getNativeContentImpl()Lcom/fyber/inneractive/sdk/flow/w0;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 6
    iget-object p2, p0, Lcom/fyber/marketplace/fairbid/impl/r;->mController:Lcom/fyber/inneractive/sdk/external/NativeAdUnitController;

    .line 7
    iput-object p2, p1, Lcom/fyber/inneractive/sdk/flow/w0;->v:Lcom/fyber/inneractive/sdk/flow/nativead/a;

    .line 8
    :cond_0
    iget-object p1, p0, Lcom/fyber/marketplace/fairbid/impl/r;->mLoadListener:Lcom/fyber/marketplace/fairbid/bridge/MarketplaceAdLoadListener;

    invoke-interface {p1, p0}, Lcom/fyber/marketplace/fairbid/bridge/MarketplaceAdLoadListener;->onAdLoaded(Lcom/fyber/marketplace/fairbid/bridge/MarketplaceBridgeAd;)V

    return-void
.end method

.method public isFullscreen()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public load()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/fyber/marketplace/fairbid/impl/r;->mController:Lcom/fyber/inneractive/sdk/external/NativeAdUnitController;

    iget-object v1, p0, Lcom/fyber/marketplace/fairbid/impl/r;->mLoadListener:Lcom/fyber/marketplace/fairbid/bridge/MarketplaceAdLoadListener;

    invoke-virtual {p0, v0, v1}, Lcom/fyber/marketplace/fairbid/impl/e;->loadAd(Lcom/fyber/inneractive/sdk/external/InneractiveUnitController;Lcom/fyber/marketplace/fairbid/bridge/MarketplaceAdLoadListener;)V

    return-void
.end method

.method public onAdClicked(Lcom/fyber/inneractive/sdk/external/InneractiveAdSpot;)V
    .locals 0

    .line 1
    iget-object p1, p0, Lcom/fyber/marketplace/fairbid/impl/r;->mEventsListener:Lcom/fyber/marketplace/fairbid/bridge/MarketplaceNativeDisplayEventsListener;

    if-eqz p1, :cond_0

    .line 2
    invoke-interface {p1}, Lcom/fyber/marketplace/fairbid/bridge/MarketplaceNativeDisplayEventsListener;->onClick()V

    :cond_0
    return-void
.end method

.method public onAdCollapsed(Lcom/fyber/inneractive/sdk/external/InneractiveAdSpot;)V
    .locals 0

    return-void
.end method

.method public onAdEnteredErrorState(Lcom/fyber/inneractive/sdk/external/InneractiveAdSpot;Lcom/fyber/inneractive/sdk/external/InneractiveUnitController$AdDisplayError;)V
    .locals 0

    .line 1
    iget-object p1, p0, Lcom/fyber/marketplace/fairbid/impl/r;->mEventsListener:Lcom/fyber/marketplace/fairbid/bridge/MarketplaceNativeDisplayEventsListener;

    if-eqz p1, :cond_0

    .line 2
    sget-object p2, Lcom/fyber/marketplace/fairbid/bridge/MarketplaceAdShowError;->GENERIC_SHOW_ERROR:Lcom/fyber/marketplace/fairbid/bridge/MarketplaceAdShowError;

    invoke-interface {p1, p2}, Lcom/fyber/marketplace/fairbid/bridge/MarketplaceNativeDisplayEventsListener;->onError(Lcom/fyber/marketplace/fairbid/bridge/MarketplaceAdShowError;)V

    :cond_0
    return-void
.end method

.method public onAdExpanded(Lcom/fyber/inneractive/sdk/external/InneractiveAdSpot;)V
    .locals 0

    return-void
.end method

.method public onAdImpression(Lcom/fyber/inneractive/sdk/external/InneractiveAdSpot;)V
    .locals 0

    .line 1
    iget-object p1, p0, Lcom/fyber/marketplace/fairbid/impl/r;->mEventsListener:Lcom/fyber/marketplace/fairbid/bridge/MarketplaceNativeDisplayEventsListener;

    if-eqz p1, :cond_0

    .line 2
    invoke-interface {p1}, Lcom/fyber/marketplace/fairbid/bridge/MarketplaceNativeDisplayEventsListener;->onShow()V

    :cond_0
    return-void
.end method

.method public onAdResized(Lcom/fyber/inneractive/sdk/external/InneractiveAdSpot;)V
    .locals 0

    return-void
.end method

.method public onAdWillCloseInternalBrowser(Lcom/fyber/inneractive/sdk/external/InneractiveAdSpot;)V
    .locals 0

    return-void
.end method

.method public onAdWillOpenExternalApp(Lcom/fyber/inneractive/sdk/external/InneractiveAdSpot;)V
    .locals 0

    return-void
.end method

.method public registerViewsForInteraction(Landroid/view/ViewGroup;Lcom/fyber/inneractive/sdk/external/MediaView;Landroid/widget/ImageView;Ljava/util/Collection;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/ViewGroup;",
            "Lcom/fyber/inneractive/sdk/external/MediaView;",
            "Landroid/widget/ImageView;",
            "Ljava/util/Collection<",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation

    .line 1
    invoke-direct {p0}, Lcom/fyber/marketplace/fairbid/impl/r;->getNativeContent()Lcom/fyber/inneractive/sdk/external/NativeAdContent;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 3
    invoke-interface {v0, p1, p2, p3, p4}, Lcom/fyber/inneractive/sdk/external/NativeAdContent;->registerViewsForInteraction(Landroid/view/ViewGroup;Lcom/fyber/inneractive/sdk/external/MediaView;Landroid/widget/ImageView;Ljava/util/Collection;)V

    :cond_0
    return-void
.end method

.method public setDisplayEventsListener(Lcom/fyber/marketplace/fairbid/bridge/MarketplaceNativeDisplayEventsListener;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/fyber/marketplace/fairbid/impl/r;->mEventsListener:Lcom/fyber/marketplace/fairbid/bridge/MarketplaceNativeDisplayEventsListener;

    return-void
.end method
