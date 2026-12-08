.class public final Lcom/fyber/marketplace/fairbid/impl/n;
.super Lcom/fyber/marketplace/fairbid/bridge/MarketplaceBridge;
.source "SourceFile"


# instance fields
.field public final c:Lcom/fyber/marketplace/fairbid/impl/g;

.field public d:Z


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 1
    invoke-direct {p0}, Lcom/fyber/marketplace/fairbid/bridge/MarketplaceBridge;-><init>()V

    .line 3
    new-instance v0, Lcom/fyber/marketplace/fairbid/impl/g;

    new-instance v1, Lcom/fyber/inneractive/sdk/serverapi/c;

    .line 4
    invoke-static {}, Lcom/fyber/inneractive/sdk/config/global/r;->a()Lcom/fyber/inneractive/sdk/config/global/r;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/fyber/inneractive/sdk/serverapi/c;-><init>(Lcom/fyber/inneractive/sdk/config/global/r;)V

    invoke-direct {v0, v1}, Lcom/fyber/marketplace/fairbid/impl/g;-><init>(Lcom/fyber/inneractive/sdk/serverapi/c;)V

    iput-object v0, p0, Lcom/fyber/marketplace/fairbid/impl/n;->c:Lcom/fyber/marketplace/fairbid/impl/g;

    const/4 v0, 0x0

    .line 6
    iput-boolean v0, p0, Lcom/fyber/marketplace/fairbid/impl/n;->d:Z

    return-void
.end method


# virtual methods
.method public final getAuctionParameters()Lcom/fyber/marketplace/fairbid/bridge/MarketplaceAuctionParameters;
    .locals 2

    .line 3
    iget-object v0, p0, Lcom/fyber/marketplace/fairbid/impl/n;->c:Lcom/fyber/marketplace/fairbid/impl/g;

    const-string v1, ""

    .line 4
    iput-object v1, v0, Lcom/fyber/marketplace/fairbid/impl/g;->c:Ljava/lang/String;

    return-object v0
.end method

.method public final getAuctionParameters(Ljava/lang/String;)Lcom/fyber/marketplace/fairbid/bridge/MarketplaceAuctionParameters;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/fyber/marketplace/fairbid/impl/n;->c:Lcom/fyber/marketplace/fairbid/impl/g;

    .line 2
    iput-object p1, v0, Lcom/fyber/marketplace/fairbid/impl/g;->c:Ljava/lang/String;

    return-object v0
.end method

.method public final isMuted()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/fyber/marketplace/fairbid/impl/n;->d:Z

    return v0
.end method

.method public final loadBannerAd(Ljava/lang/String;Lorg/json/JSONObject;Ljava/util/Map;Lcom/fyber/marketplace/fairbid/bridge/MarketplaceBannerListener;)V
    .locals 9

    .line 1
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "Request Banner with spotId = %s"

    invoke-static {v1, v0}, Lcom/fyber/inneractive/sdk/util/IAlog;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2
    new-instance v2, Lcom/fyber/marketplace/fairbid/impl/j;

    iget-boolean v6, p0, Lcom/fyber/marketplace/fairbid/impl/n;->d:Z

    iget-object v8, p0, Lcom/fyber/marketplace/fairbid/impl/n;->c:Lcom/fyber/marketplace/fairbid/impl/g;

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v7, p4

    invoke-direct/range {v2 .. v8}, Lcom/fyber/marketplace/fairbid/impl/j;-><init>(Ljava/lang/String;Lorg/json/JSONObject;Ljava/util/Map;ZLcom/fyber/marketplace/fairbid/bridge/MarketplaceAdLoadListener;Lcom/fyber/marketplace/fairbid/bridge/MarketplaceAuctionParameters;)V

    .line 3
    new-instance p1, Lcom/fyber/marketplace/fairbid/impl/m;

    invoke-direct {p1, p0, v2, v7}, Lcom/fyber/marketplace/fairbid/impl/m;-><init>(Lcom/fyber/marketplace/fairbid/impl/n;Lcom/fyber/marketplace/fairbid/bridge/MarketplaceBridgeAd;Lcom/fyber/marketplace/fairbid/bridge/MarketplaceAdLoadListener;)V

    invoke-static {p1}, Lcom/fyber/inneractive/sdk/config/IAConfigManager;->addListener(Lcom/fyber/inneractive/sdk/config/IAConfigManager$OnConfigurationReadyAndValidListener;)V

    .line 16
    invoke-static {}, Lcom/fyber/inneractive/sdk/config/IAConfigManager;->a()V

    return-void
.end method

.method public final loadInterstitialAd(Ljava/lang/String;Lorg/json/JSONObject;Ljava/util/Map;Lcom/fyber/marketplace/fairbid/bridge/MarketplaceInterstitialListener;)V
    .locals 9

    .line 1
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "Request Interstitial with spotId = %s"

    invoke-static {v1, v0}, Lcom/fyber/inneractive/sdk/util/IAlog;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2
    new-instance v2, Lcom/fyber/marketplace/fairbid/impl/p;

    iget-boolean v6, p0, Lcom/fyber/marketplace/fairbid/impl/n;->d:Z

    iget-object v8, p0, Lcom/fyber/marketplace/fairbid/impl/n;->c:Lcom/fyber/marketplace/fairbid/impl/g;

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v7, p4

    invoke-direct/range {v2 .. v8}, Lcom/fyber/marketplace/fairbid/impl/p;-><init>(Ljava/lang/String;Lorg/json/JSONObject;Ljava/util/Map;ZLcom/fyber/marketplace/fairbid/bridge/MarketplaceAdLoadListener;Lcom/fyber/marketplace/fairbid/bridge/MarketplaceAuctionParameters;)V

    .line 3
    new-instance p1, Lcom/fyber/marketplace/fairbid/impl/m;

    invoke-direct {p1, p0, v2, v7}, Lcom/fyber/marketplace/fairbid/impl/m;-><init>(Lcom/fyber/marketplace/fairbid/impl/n;Lcom/fyber/marketplace/fairbid/bridge/MarketplaceBridgeAd;Lcom/fyber/marketplace/fairbid/bridge/MarketplaceAdLoadListener;)V

    invoke-static {p1}, Lcom/fyber/inneractive/sdk/config/IAConfigManager;->addListener(Lcom/fyber/inneractive/sdk/config/IAConfigManager$OnConfigurationReadyAndValidListener;)V

    .line 16
    invoke-static {}, Lcom/fyber/inneractive/sdk/config/IAConfigManager;->a()V

    return-void
.end method

.method public final loadNativeAd(Ljava/lang/String;Lorg/json/JSONObject;Ljava/util/Map;Lcom/fyber/marketplace/fairbid/bridge/MarketplaceNativeListener;)V
    .locals 9

    .line 1
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "Request Native with spotId = %s"

    invoke-static {v1, v0}, Lcom/fyber/inneractive/sdk/util/IAlog;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2
    new-instance v2, Lcom/fyber/marketplace/fairbid/impl/r;

    iget-boolean v6, p0, Lcom/fyber/marketplace/fairbid/impl/n;->d:Z

    iget-object v8, p0, Lcom/fyber/marketplace/fairbid/impl/n;->c:Lcom/fyber/marketplace/fairbid/impl/g;

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v7, p4

    invoke-direct/range {v2 .. v8}, Lcom/fyber/marketplace/fairbid/impl/r;-><init>(Ljava/lang/String;Lorg/json/JSONObject;Ljava/util/Map;ZLcom/fyber/marketplace/fairbid/bridge/MarketplaceAdLoadListener;Lcom/fyber/marketplace/fairbid/bridge/MarketplaceAuctionParameters;)V

    .line 3
    new-instance p1, Lcom/fyber/marketplace/fairbid/impl/m;

    invoke-direct {p1, p0, v2, v7}, Lcom/fyber/marketplace/fairbid/impl/m;-><init>(Lcom/fyber/marketplace/fairbid/impl/n;Lcom/fyber/marketplace/fairbid/bridge/MarketplaceBridgeAd;Lcom/fyber/marketplace/fairbid/bridge/MarketplaceAdLoadListener;)V

    invoke-static {p1}, Lcom/fyber/inneractive/sdk/config/IAConfigManager;->addListener(Lcom/fyber/inneractive/sdk/config/IAConfigManager$OnConfigurationReadyAndValidListener;)V

    .line 16
    invoke-static {}, Lcom/fyber/inneractive/sdk/config/IAConfigManager;->a()V

    return-void
.end method

.method public final loadRewardedAd(Ljava/lang/String;Lorg/json/JSONObject;Ljava/util/Map;Lcom/fyber/marketplace/fairbid/bridge/MarketplaceRewardedListener;)V
    .locals 9

    .line 1
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "Request Interstitial with spotId = %s"

    invoke-static {v1, v0}, Lcom/fyber/inneractive/sdk/util/IAlog;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2
    new-instance v2, Lcom/fyber/marketplace/fairbid/impl/q;

    iget-boolean v6, p0, Lcom/fyber/marketplace/fairbid/impl/n;->d:Z

    iget-object v8, p0, Lcom/fyber/marketplace/fairbid/impl/n;->c:Lcom/fyber/marketplace/fairbid/impl/g;

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v7, p4

    invoke-direct/range {v2 .. v8}, Lcom/fyber/marketplace/fairbid/impl/q;-><init>(Ljava/lang/String;Lorg/json/JSONObject;Ljava/util/Map;ZLcom/fyber/marketplace/fairbid/bridge/MarketplaceAdLoadListener;Lcom/fyber/marketplace/fairbid/bridge/MarketplaceAuctionParameters;)V

    .line 3
    new-instance p1, Lcom/fyber/marketplace/fairbid/impl/m;

    invoke-direct {p1, p0, v2, v7}, Lcom/fyber/marketplace/fairbid/impl/m;-><init>(Lcom/fyber/marketplace/fairbid/impl/n;Lcom/fyber/marketplace/fairbid/bridge/MarketplaceBridgeAd;Lcom/fyber/marketplace/fairbid/bridge/MarketplaceAdLoadListener;)V

    invoke-static {p1}, Lcom/fyber/inneractive/sdk/config/IAConfigManager;->addListener(Lcom/fyber/inneractive/sdk/config/IAConfigManager$OnConfigurationReadyAndValidListener;)V

    .line 16
    invoke-static {}, Lcom/fyber/inneractive/sdk/config/IAConfigManager;->a()V

    return-void
.end method

.method public final requestUserAgent(Lcom/fyber/marketplace/fairbid/bridge/MarketplaceOnUserAgentAvailableListener;)Ljava/lang/String;
    .locals 1

    .line 1
    new-instance v0, Lcom/fyber/marketplace/fairbid/impl/l;

    invoke-direct {v0, p1}, Lcom/fyber/marketplace/fairbid/impl/l;-><init>(Lcom/fyber/marketplace/fairbid/bridge/MarketplaceOnUserAgentAvailableListener;)V

    .line 2
    sget-object p1, Lcom/fyber/inneractive/sdk/util/r;->a:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {p1, v0}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V

    .line 3
    sget-object p1, Lcom/fyber/inneractive/sdk/config/IAConfigManager;->Q:Lcom/fyber/inneractive/sdk/config/IAConfigManager;

    iget-object p1, p1, Lcom/fyber/inneractive/sdk/config/IAConfigManager;->y:Lcom/fyber/inneractive/sdk/util/t1;

    .line 4
    invoke-virtual {p1}, Lcom/fyber/inneractive/sdk/util/t1;->a()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final setMuted(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lcom/fyber/marketplace/fairbid/impl/n;->d:Z

    return-void
.end method
