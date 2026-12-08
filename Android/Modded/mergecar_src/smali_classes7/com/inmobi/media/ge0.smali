.class public final Lcom/inmobi/media/ge0;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lcom/inmobi/media/c00;
.implements Lcom/inmobi/media/e60;


# static fields
.field public static final a:Lcom/inmobi/media/ge0;

.field public static final b:Lkotlinx/coroutines/sync/Mutex;

.field public static final c:Ljava/lang/String;

.field public static final d:Ljava/util/List;

.field public static final e:Lkotlin/Lazy;

.field public static final f:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public static g:Lcom/inmobi/media/lf;

.field public static volatile h:Lcom/inmobi/media/te0;

.field public static final i:Lkotlin/jvm/functions/Function1;

.field public static j:Lcom/inmobi/media/pe0;


# direct methods
.method static constructor <clinit>()V
    .locals 12

    new-instance v0, Lcom/inmobi/media/ge0;

    invoke-direct {v0}, Lcom/inmobi/media/ge0;-><init>()V

    sput-object v0, Lcom/inmobi/media/ge0;->a:Lcom/inmobi/media/ge0;

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 1
    invoke-static {v1, v2, v0}, Lkotlinx/coroutines/sync/MutexKt;->Mutex$default(ZILjava/lang/Object;)Lkotlinx/coroutines/sync/Mutex;

    move-result-object v0

    sput-object v0, Lcom/inmobi/media/ge0;->b:Lkotlinx/coroutines/sync/Mutex;

    .line 2
    const-string v0, "ge0"

    sput-object v0, Lcom/inmobi/media/ge0;->c:Ljava/lang/String;

    const/16 v0, 0x5b

    .line 102
    new-array v0, v0, [Ljava/lang/String;

    const-string v3, "AdLoadCalled"

    aput-object v3, v0, v1

    const-string v3, "AdLoadDroppedAtSDK"

    aput-object v3, v0, v2

    const/4 v2, 0x2

    const-string v3, "AdLoadSuccessful"

    aput-object v3, v0, v2

    const/4 v2, 0x3

    const-string v3, "AdLoadFailed"

    aput-object v3, v0, v2

    const/4 v2, 0x4

    const-string v3, "ServerFill"

    aput-object v3, v0, v2

    const/4 v2, 0x5

    const-string v3, "ServerNoFill"

    aput-object v3, v0, v2

    const/4 v2, 0x6

    const-string v3, "ServerError"

    aput-object v3, v0, v2

    const/4 v2, 0x7

    const-string v3, "AssetDownloaded"

    aput-object v3, v0, v2

    const/16 v2, 0x8

    const-string v3, "AdShowCalled"

    aput-object v3, v0, v2

    const/16 v2, 0x9

    const-string v3, "AdShowSuccessful"

    aput-object v3, v0, v2

    const/16 v2, 0xa

    const-string v3, "AdShowFailed"

    aput-object v3, v0, v2

    const/16 v2, 0xb

    const-string v3, "AdGetSignalsCalled"

    aput-object v3, v0, v2

    const/16 v2, 0xc

    const-string v3, "AdRequestPayloadCalled"

    aput-object v3, v0, v2

    const/16 v2, 0xd

    const-string v3, "AdGetSignalsSucceeded"

    aput-object v3, v0, v2

    const/16 v2, 0xe

    const-string v3, "AdGetSignalsFailed"

    aput-object v3, v0, v2

    const/16 v2, 0xf

    const-string v3, "UnifiedIdNetworkCallRequested"

    aput-object v3, v0, v2

    const/16 v2, 0x10

    const-string v3, "UnifiedIdNetworkResponseFailure"

    aput-object v3, v0, v2

    const/16 v2, 0x11

    const-string v3, "FetchApiInvoked"

    aput-object v3, v0, v2

    const/16 v2, 0x12

    const-string v3, "FetchCallbackFailure"

    aput-object v3, v0, v2

    const/16 v2, 0x13

    const-string v3, "AdImpressionSuccessful"

    aput-object v3, v0, v2

    const/16 v2, 0x14

    const-string v3, "RenderSuccess"

    aput-object v3, v0, v2

    const/16 v2, 0x15

    const-string v3, "ParseSuccess"

    aput-object v3, v0, v2

    const/16 v2, 0x16

    const-string v3, "PageStarted"

    aput-object v3, v0, v2

    const/16 v2, 0x17

    const-string v3, "WebViewLoadFinished"

    aput-object v3, v0, v2

    const/16 v2, 0x18

    const-string v3, "FireAdReady"

    aput-object v3, v0, v2

    const/16 v2, 0x19

    const-string v3, "WebViewLoadCalled"

    aput-object v3, v0, v2

    const/16 v2, 0x1a

    const-string v3, "FireAdFailed"

    aput-object v3, v0, v2

    const/16 v2, 0x1b

    const-string v3, "ResourceCacheMiss"

    aput-object v3, v0, v2

    const/16 v2, 0x1c

    const-string v3, "ResourceCacheHit"

    aput-object v3, v0, v2

    const/16 v2, 0x1d

    const-string v3, "ResourceDiskCacheFileMissing"

    aput-object v3, v0, v2

    const/16 v2, 0x1e

    const-string v3, "ResourceDiskCacheFileEvicted"

    aput-object v3, v0, v2

    const/16 v2, 0x1f

    const-string v3, "LowAvailableSpaceForCache"

    aput-object v3, v0, v2

    const/16 v2, 0x20

    const-string v3, "WebViewRenderProcessGoneEvent"

    aput-object v3, v0, v2

    const/16 v2, 0x21

    const-string v3, "clickStartCalled"

    aput-object v3, v0, v2

    const/16 v2, 0x22

    const-string v3, "landingsStartSuccess"

    aput-object v3, v0, v2

    const/16 v2, 0x23

    const-string v3, "landingsStartFailed"

    aput-object v3, v0, v2

    const/16 v2, 0x24

    const-string v3, "browserOpenFailed"

    aput-object v3, v0, v2

    const/16 v2, 0x25

    const-string v3, "landingsPageStarted"

    aput-object v3, v0, v2

    const/16 v2, 0x26

    const-string v3, "landingsCompleteSuccess"

    aput-object v3, v0, v2

    const/16 v2, 0x27

    const-string v3, "landingsCompleteFailed"

    aput-object v3, v0, v2

    const/16 v2, 0x28

    const-string v3, "ImmersiveNotSupported"

    aput-object v3, v0, v2

    const/16 v2, 0x29

    const-string v3, "AdNotReady"

    aput-object v3, v0, v2

    const/16 v2, 0x2a

    const-string v3, "IAPFetchFailed"

    aput-object v3, v0, v2

    const/16 v2, 0x2b

    const-string v3, "BillingClientConnectionError"

    aput-object v3, v0, v2

    const/16 v2, 0x2c

    const-string v3, "PingFailed"

    aput-object v3, v0, v2

    const/16 v2, 0x2d

    const-string v3, "PingStarted"

    aput-object v3, v0, v2

    const/16 v2, 0x2e

    const-string v3, "PingSuccess"

    aput-object v3, v0, v2

    const/16 v2, 0x2f

    const-string v3, "CompanionWebViewLoadCalled"

    aput-object v3, v0, v2

    const/16 v2, 0x30

    const-string v3, "CompanionWebViewLoadFailed"

    aput-object v3, v0, v2

    const/16 v2, 0x31

    const-string v3, "CompanionFireAdReady"

    aput-object v3, v0, v2

    const/16 v2, 0x32

    const-string v3, "CompanionFireAdFailed"

    aput-object v3, v0, v2

    const/16 v2, 0x33

    const-string v3, "CompanionWebViewPageStarted"

    aput-object v3, v0, v2

    const/16 v2, 0x34

    const-string v3, "CompanionWebViewLoadFinished"

    aput-object v3, v0, v2

    const/16 v2, 0x35

    const-string v3, "AttachedToWindow"

    aput-object v3, v0, v2

    const/16 v2, 0x36

    const-string v3, "BannerDetachReleased"

    aput-object v3, v0, v2

    const/16 v2, 0x37

    const-string v3, "BannerDetachObserved"

    aput-object v3, v0, v2

    const/16 v2, 0x38

    const-string v3, "VideoLoadStarted"

    aput-object v3, v0, v2

    const/16 v2, 0x39

    const-string v3, "VideoLoadSuccess"

    aput-object v3, v0, v2

    const/16 v2, 0x3a

    const-string v3, "VideoLoadFailure"

    aput-object v3, v0, v2

    const/16 v2, 0x3b

    const-string v3, "VideoStart"

    aput-object v3, v0, v2

    const/16 v2, 0x3c

    const-string v3, "VideoFirstQuartile"

    aput-object v3, v0, v2

    const/16 v2, 0x3d

    const-string v3, "VideoSecondQuartile"

    aput-object v3, v0, v2

    const/16 v2, 0x3e

    const-string v3, "VideoThirdQuartile"

    aput-object v3, v0, v2

    const/16 v2, 0x3f

    const-string v3, "VideoComplete"

    aput-object v3, v0, v2

    const/16 v2, 0x40

    const-string v3, "VideoDestroyed"

    aput-object v3, v0, v2

    const/16 v2, 0x41

    const-string v3, "HtmlUrlPrefetchStarted"

    aput-object v3, v0, v2

    const/16 v2, 0x42

    const-string v3, "HtmlUrlPrefetchCompleted"

    aput-object v3, v0, v2

    const/16 v2, 0x43

    const-string v3, "InAppBrowserLoaderShown"

    aput-object v3, v0, v2

    const/16 v2, 0x44

    const-string v3, "InAppBrowserLoaderHidden"

    aput-object v3, v0, v2

    const/16 v2, 0x45

    const-string v3, "SynapseInit"

    aput-object v3, v0, v2

    const/16 v2, 0x46

    const-string v3, "SynapsePushSuccess"

    aput-object v3, v0, v2

    const/16 v2, 0x47

    const-string v3, "SynapsePushFailure"

    aput-object v3, v0, v2

    const/16 v2, 0x48

    const-string v3, "SynapsePushAborted"

    aput-object v3, v0, v2

    const/16 v2, 0x49

    const-string v3, "SynapseCollectorTriggered"

    aput-object v3, v0, v2

    const/16 v2, 0x4a

    const-string v3, "SynapseCollectorCompleted"

    aput-object v3, v0, v2

    const/16 v2, 0x4b

    const-string v3, "SynapseManifestFetch"

    aput-object v3, v0, v2

    const/16 v2, 0x4c

    const-string v3, "SynapseManifestFetchStart"

    aput-object v3, v0, v2

    const/16 v2, 0x4d

    const-string v3, "SynapseManifestFetchSuccess"

    aput-object v3, v0, v2

    const/16 v2, 0x4e

    const-string v3, "SynapseManifestFetchFailure"

    aput-object v3, v0, v2

    const/16 v2, 0x4f

    const-string v3, "SynapseManifestSignalConfigDropped"

    aput-object v3, v0, v2

    const/16 v2, 0x50

    const-string v3, "AppActivityAnalyticsFailure"

    aput-object v3, v0, v2

    const/16 v2, 0x51

    const-string v3, "AppPrefsLimitExceeded"

    aput-object v3, v0, v2

    const/16 v2, 0x52

    const-string v3, "RewardReceived"

    aput-object v3, v0, v2

    const/16 v2, 0x53

    const-string v3, "RewardDelivered"

    aput-object v3, v0, v2

    const/16 v2, 0x54

    const-string v3, "RewardFailed"

    aput-object v3, v0, v2

    const/16 v2, 0x55

    const-string v3, "IPv6ResolveStarted"

    aput-object v3, v0, v2

    const/16 v2, 0x56

    const-string v3, "IPv6ResolveSuccess"

    aput-object v3, v0, v2

    const/16 v2, 0x57

    const-string v3, "IPv6EncodeSuccess"

    aput-object v3, v0, v2

    const/16 v2, 0x58

    const-string v3, "IPv6ResolutionFailure"

    aput-object v3, v0, v2

    const/16 v2, 0x59

    const-string v3, "IPv6AddressChanged"

    aput-object v3, v0, v2

    const/16 v2, 0x5a

    const-string v3, "EventBusSubscribersDiff"

    aput-object v3, v0, v2

    .line 103
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->mutableListOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/inmobi/media/ge0;->d:Ljava/util/List;

    .line 203
    new-instance v2, Lcom/inmobi/media/ge0$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Lcom/inmobi/media/ge0$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v2}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v2

    sput-object v2, Lcom/inmobi/media/ge0;->e:Lkotlin/Lazy;

    .line 206
    new-instance v2, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v2, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v2, Lcom/inmobi/media/ge0;->f:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 224
    new-instance v1, Lcom/inmobi/media/fe0;

    invoke-direct {v1}, Lcom/inmobi/media/fe0;-><init>()V

    .line 236
    new-instance v2, Lcom/inmobi/media/ge0$$ExternalSyntheticLambda1;

    invoke-direct {v2}, Lcom/inmobi/media/ge0$$ExternalSyntheticLambda1;-><init>()V

    sput-object v2, Lcom/inmobi/media/ge0;->i:Lkotlin/jvm/functions/Function1;

    .line 237
    invoke-static {}, Lcom/inmobi/media/ge0;->b()Lcom/inmobi/media/core/config/models/TelemetryConfig;

    move-result-object v2

    .line 238
    new-instance v3, Lcom/inmobi/media/ie0;

    .line 239
    invoke-virtual {v2}, Lcom/inmobi/media/core/config/models/TelemetryConfig;->getEnabled()Z

    move-result v4

    .line 240
    invoke-virtual {v2}, Lcom/inmobi/media/core/config/models/TelemetryConfig;->getAssetConfig()Lcom/inmobi/media/core/config/models/TelemetryConfig$AssetReportingConfig;

    move-result-object v5

    invoke-virtual {v5}, Lcom/inmobi/media/core/config/models/TelemetryConfig$AssetReportingConfig;->isImageEnabled()Z

    move-result v5

    .line 241
    invoke-virtual {v2}, Lcom/inmobi/media/core/config/models/TelemetryConfig;->getAssetConfig()Lcom/inmobi/media/core/config/models/TelemetryConfig$AssetReportingConfig;

    move-result-object v6

    invoke-virtual {v6}, Lcom/inmobi/media/core/config/models/TelemetryConfig$AssetReportingConfig;->isGifEnabled()Z

    move-result v6

    .line 242
    invoke-virtual {v2}, Lcom/inmobi/media/core/config/models/TelemetryConfig;->getAssetConfig()Lcom/inmobi/media/core/config/models/TelemetryConfig$AssetReportingConfig;

    move-result-object v7

    invoke-virtual {v7}, Lcom/inmobi/media/core/config/models/TelemetryConfig$AssetReportingConfig;->isVideoEnabled()Z

    move-result v7

    .line 243
    invoke-virtual {v2}, Lcom/inmobi/media/core/config/models/TelemetryConfig;->isGeneralEventsDisabled()Z

    move-result v8

    .line 244
    invoke-virtual {v2}, Lcom/inmobi/media/core/config/models/TelemetryConfig;->getPriorityEventsList()Ljava/util/List;

    move-result-object v9

    .line 245
    invoke-virtual {v2}, Lcom/inmobi/media/core/config/models/TelemetryConfig;->getSamplingFactor()D

    move-result-wide v10

    .line 246
    invoke-direct/range {v3 .. v11}, Lcom/inmobi/media/ie0;-><init>(ZZZZZLjava/util/List;D)V

    .line 247
    new-instance v2, Lcom/inmobi/media/te0;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    invoke-direct {v2, v3, v0}, Lcom/inmobi/media/te0;-><init>(Lcom/inmobi/media/ie0;Ljava/util/List;)V

    sput-object v2, Lcom/inmobi/media/ge0;->h:Lcom/inmobi/media/te0;

    .line 248
    const-string v0, "telemetry"

    invoke-static {v0, v1}, Lcom/inmobi/media/ua;->a(Ljava/lang/String;Lcom/inmobi/media/ob;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(J)Ljava/lang/String;
    .locals 4

    .line 341
    invoke-static {p0, p1}, Ljava/lang/Math;->abs(J)J

    move-result-wide v0

    long-to-double v0, v0

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    add-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->log(D)D

    move-result-wide v0

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    invoke-static {v2, v3}, Ljava/lang/Math;->log(D)D

    move-result-wide v2

    div-double/2addr v0, v2

    double-to-int v0, v0

    const/16 v1, 0xa

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    const-wide/16 v1, 0x0

    cmp-long p0, p0, v1

    if-gez p0, :cond_0

    .line 342
    const-string p0, "-"

    goto :goto_0

    :cond_0
    const-string p0, "+"

    .line 343
    :goto_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final a(Ljava/util/Map$Entry;)Lkotlin/Pair;
    .locals 5

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {p0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-interface {p0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lkotlin/Pair;

    .line 339
    invoke-virtual {p0}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    invoke-virtual {p0}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    move-result-wide v3

    sub-long/2addr v1, v3

    const-wide/16 v3, 0x0

    cmp-long p0, v1, v3

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 340
    :cond_0
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-static {v0, p0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p0

    return-object p0
.end method

.method public static final a(Lcom/inmobi/media/b8;)Lkotlin/Unit;
    .locals 4

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget v0, p0, Lcom/inmobi/media/b8;->a:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_8

    const/4 v1, 0x2

    if-eq v0, v1, :cond_8

    const/16 v1, 0x65

    if-eq v0, v1, :cond_6

    const-string v1, "data"

    const/4 v2, 0x0

    packed-switch v0, :pswitch_data_0

    .line 2
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "unwanted event received - "

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    goto/16 :goto_3

    .line 3
    :pswitch_0
    sget-object v0, Lcom/inmobi/media/ge0;->j:Lcom/inmobi/media/pe0;

    if-eqz v0, :cond_9

    .line 4
    iget-object p0, p0, Lcom/inmobi/media/b8;->c:Ljava/util/Map;

    if-eqz p0, :cond_0

    .line 5
    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    goto :goto_0

    :cond_0
    move-object p0, v2

    :goto_0
    instance-of v1, p0, Lcom/inmobi/media/k5;

    if-eqz v1, :cond_1

    move-object v2, p0

    check-cast v2, Lcom/inmobi/media/k5;

    :cond_1
    invoke-virtual {v0, v2}, Lcom/inmobi/media/pe0;->a(Lcom/inmobi/media/k5;)V

    goto/16 :goto_3

    .line 9
    :pswitch_1
    sget-object v0, Lcom/inmobi/media/ge0;->j:Lcom/inmobi/media/pe0;

    if-eqz v0, :cond_9

    .line 10
    iget-object p0, p0, Lcom/inmobi/media/b8;->c:Ljava/util/Map;

    if-eqz p0, :cond_2

    .line 11
    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    goto :goto_1

    :cond_2
    move-object p0, v2

    :goto_1
    instance-of v1, p0, Lcom/inmobi/media/im0;

    if-eqz v1, :cond_3

    move-object v2, p0

    check-cast v2, Lcom/inmobi/media/im0;

    :cond_3
    if-eqz v2, :cond_9

    .line 12
    invoke-static {v2}, Lcom/inmobi/media/sg0;->a(Lcom/inmobi/media/dn;)Z

    move-result p0

    if-eqz p0, :cond_9

    sget-object p0, Lcom/inmobi/media/ud;->a:Lcom/inmobi/media/ud;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lcom/inmobi/media/ud;->t()Z

    move-result p0

    if-nez p0, :cond_9

    .line 13
    const-string p0, "MainThreadBlockedEvent"

    invoke-virtual {v0, p0, v2}, Lcom/inmobi/media/pe0;->a(Ljava/lang/String;Lcom/inmobi/media/dn;)V

    goto :goto_3

    .line 14
    :pswitch_2
    sget-object v0, Lcom/inmobi/media/ge0;->j:Lcom/inmobi/media/pe0;

    if-eqz v0, :cond_9

    .line 15
    iget-object p0, p0, Lcom/inmobi/media/b8;->c:Ljava/util/Map;

    if-eqz p0, :cond_4

    .line 16
    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    goto :goto_2

    :cond_4
    move-object p0, v2

    :goto_2
    instance-of v1, p0, Lcom/inmobi/media/pc;

    if-eqz v1, :cond_5

    move-object v2, p0

    check-cast v2, Lcom/inmobi/media/pc;

    .line 17
    :cond_5
    const-string p0, "CrashEventOccurred"

    invoke-virtual {v0, p0, v2}, Lcom/inmobi/media/pe0;->a(Ljava/lang/String;Lcom/inmobi/media/dn;)V

    goto :goto_3

    .line 18
    :cond_6
    invoke-static {}, Lcom/inmobi/media/ge0;->b()Lcom/inmobi/media/core/config/models/TelemetryConfig;

    move-result-object p0

    .line 19
    invoke-virtual {p0}, Lcom/inmobi/media/core/config/models/TelemetryConfig;->getEventBusDiffEnabled()Z

    move-result v0

    if-nez v0, :cond_7

    goto :goto_3

    .line 22
    :cond_7
    invoke-virtual {p0}, Lcom/inmobi/media/core/config/models/TelemetryConfig;->getEventBusDiffMinEmitIntervalSec()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    mul-long/2addr v0, v2

    .line 23
    sget-object p0, Lcom/inmobi/media/k80;->g:Lkotlin/Lazy;

    invoke-interface {p0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/inmobi/media/lt;

    .line 24
    invoke-virtual {p0, v0, v1}, Lcom/inmobi/media/lt;->a(J)Ljava/util/LinkedHashMap;

    move-result-object p0

    if-eqz p0, :cond_9

    invoke-static {p0}, Lcom/inmobi/media/ge0;->a(Ljava/util/LinkedHashMap;)V

    goto :goto_3

    .line 25
    :cond_8
    invoke-static {}, Lcom/inmobi/media/ge0;->c()V

    .line 47
    :cond_9
    :goto_3
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    :pswitch_data_0
    .packed-switch 0x96
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static a(Ljava/lang/String;Ljava/util/Map;)V
    .locals 7

    .line 385
    sget-object v0, Lcom/inmobi/media/ke0;->a:Lcom/inmobi/media/ke0;

    .line 386
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 387
    sget-object v1, Lcom/inmobi/media/nm;->d:Lkotlinx/coroutines/CoroutineScope;

    .line 388
    new-instance v4, Lcom/inmobi/media/ee0;

    const/4 v2, 0x0

    invoke-direct {v4, p0, p1, v0, v2}, Lcom/inmobi/media/ee0;-><init>(Ljava/lang/String;Ljava/util/Map;Lcom/inmobi/media/ke0;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public static final a(Ljava/util/LinkedHashMap;)V
    .locals 14

    .line 48
    invoke-interface {p0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Lcom/inmobi/media/ge0;->b()Lcom/inmobi/media/core/config/models/TelemetryConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/TelemetryConfig;->getEventBusDiffEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_1

    .line 51
    :cond_0
    invoke-static {p0}, Lkotlin/collections/MapsKt;->asSequence(Ljava/util/Map;)Lkotlin/sequences/Sequence;

    move-result-object p0

    new-instance v0, Lcom/inmobi/media/ge0$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/inmobi/media/ge0$$ExternalSyntheticLambda2;-><init>()V

    .line 52
    invoke-static {p0, v0}, Lkotlin/sequences/SequencesKt;->mapNotNull(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object p0

    .line 56
    new-instance v0, Lcom/inmobi/media/zd0;

    invoke-direct {v0}, Lcom/inmobi/media/zd0;-><init>()V

    new-instance v1, Lcom/inmobi/media/ae0;

    invoke-direct {v1, v0}, Lcom/inmobi/media/ae0;-><init>(Lcom/inmobi/media/zd0;)V

    invoke-static {p0, v1}, Lkotlin/sequences/SequencesKt;->sortedWith(Lkotlin/sequences/Sequence;Ljava/util/Comparator;)Lkotlin/sequences/Sequence;

    move-result-object p0

    .line 57
    invoke-static {}, Lcom/inmobi/media/ge0;->b()Lcom/inmobi/media/core/config/models/TelemetryConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/TelemetryConfig;->getEventBusDiffMaxTagsToReport()I

    move-result v0

    invoke-static {p0, v0}, Lkotlin/sequences/SequencesKt;->take(Lkotlin/sequences/Sequence;I)Lkotlin/sequences/Sequence;

    move-result-object p0

    .line 332
    invoke-interface {p0}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkotlin/Pair;

    invoke-virtual {v0}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    const/4 v6, 0x4

    const/4 v7, 0x0

    const/16 v3, 0x3a

    const/16 v4, 0x5f

    const/4 v5, 0x0

    .line 333
    invoke-static/range {v2 .. v7}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;CCZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    const/4 v12, 0x4

    const/4 v13, 0x0

    const/16 v9, 0x7c

    const/16 v10, 0x5f

    const/4 v11, 0x0

    invoke-static/range {v8 .. v13}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;CCZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 334
    invoke-static {v0, v1}, Lcom/inmobi/media/ge0;->a(J)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 337
    const-string v1, "trigger"

    invoke-static {v1, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Lkotlin/Pair;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    invoke-static {v1}, Lkotlin/collections/MapsKt;->mutableMapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v0

    .line 338
    const-string v1, "EventBusSubscribersDiff"

    invoke-static {v1, v0}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method

.method public static a(Ljava/lang/String;Ljava/util/Map;Lcom/inmobi/media/ke0;)Z
    .locals 3

    .line 344
    sget-object v0, Lcom/inmobi/media/ge0;->h:Lcom/inmobi/media/te0;

    if-nez v0, :cond_0

    const-string v0, "mTelemetryValidator"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 345
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 381
    iget-object v1, v0, Lcom/inmobi/media/te0;->a:Lcom/inmobi/media/ie0;

    .line 382
    iget-boolean v1, v1, Lcom/inmobi/media/ie0;->a:Z

    const/4 v2, 0x1

    if-nez v1, :cond_1

    const/4 p0, 0x0

    goto :goto_0

    .line 383
    :cond_1
    invoke-virtual {p2}, Ljava/lang/Enum;->ordinal()I

    move-result p2

    if-eqz p2, :cond_3

    if-ne p2, v2, :cond_2

    move p0, v2

    goto :goto_0

    :cond_2
    new-instance p0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p0

    .line 384
    :cond_3
    iget-object p2, v0, Lcom/inmobi/media/te0;->b:Lcom/inmobi/media/e80;

    invoke-virtual {p2, p0, p1}, Lcom/inmobi/media/e80;->a(Ljava/lang/String;Ljava/util/Map;)Z

    move-result p0

    :goto_0
    xor-int/2addr p0, v2

    return p0
.end method

.method public static b()Lcom/inmobi/media/core/config/models/TelemetryConfig;
    .locals 2

    .line 1
    sget-object v0, Lcom/inmobi/media/ua;->a:Lcom/inmobi/media/eb;

    const-class v1, Lcom/inmobi/media/core/config/models/TelemetryConfig;

    invoke-virtual {v0, v1}, Lcom/inmobi/media/eb;->a(Ljava/lang/Class;)Lcom/inmobi/media/core/config/models/Config;

    move-result-object v0

    .line 2
    check-cast v0, Lcom/inmobi/media/core/config/models/TelemetryConfig;

    return-object v0
.end method

.method public static final b(Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;
    .locals 4

    instance-of v0, p0, Lcom/inmobi/media/de0;

    if-eqz v0, :cond_0

    move-object v0, p0

    check-cast v0, Lcom/inmobi/media/de0;

    iget v1, v0, Lcom/inmobi/media/de0;->b:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/inmobi/media/de0;->b:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/inmobi/media/de0;

    invoke-direct {v0, p0}, Lcom/inmobi/media/de0;-><init>(Lkotlin/coroutines/jvm/internal/ContinuationImpl;)V

    :goto_0
    iget-object p0, v0, Lcom/inmobi/media/de0;->a:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 3
    iget v2, v0, Lcom/inmobi/media/de0;->b:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    invoke-static {p0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 6
    sget-object p0, Lcom/inmobi/media/ge0;->f:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p0, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->getAndSet(Z)Z

    move-result p0

    if-nez p0, :cond_4

    .line 8
    sget-object p0, Lcom/inmobi/media/ge0;->a:Lcom/inmobi/media/ge0;

    iput v3, v0, Lcom/inmobi/media/de0;->b:I

    invoke-virtual {p0, v0}, Lcom/inmobi/media/ge0;->a(Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_3

    return-object v1

    .line 9
    :cond_3
    :goto_1
    sget-object p0, Lcom/inmobi/media/k80;->g:Lkotlin/Lazy;

    invoke-interface {p0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/inmobi/media/lt;

    const/4 v0, 0x6

    .line 10
    new-array v0, v0, [I

    fill-array-data v0, :array_0

    .line 11
    sget-object v1, Lcom/inmobi/media/ge0;->c:Ljava/lang/String;

    .line 12
    sget-object v2, Lcom/inmobi/media/ge0;->i:Lkotlin/jvm/functions/Function1;

    .line 13
    invoke-virtual {p0, v0, v1, v2}, Lcom/inmobi/media/lt;->a([ILjava/lang/String;Lkotlin/jvm/functions/Function1;)V

    .line 14
    new-instance p0, Lcom/inmobi/media/pe0;

    invoke-static {}, Lcom/inmobi/media/ge0;->b()Lcom/inmobi/media/core/config/models/TelemetryConfig;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/inmobi/media/pe0;-><init>(Lcom/inmobi/media/core/config/models/TelemetryConfig;)V

    sput-object p0, Lcom/inmobi/media/ge0;->j:Lcom/inmobi/media/pe0;

    .line 16
    :cond_4
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    :array_0
    .array-data 4
        0x2
        0x1
        0x96
        0x98
        0x97
        0x65
    .end array-data
.end method

.method public static final c()V
    .locals 4

    .line 1
    sget-object v0, Lcom/inmobi/media/ge0;->f:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 2
    sget-object v0, Lcom/inmobi/media/ge0;->g:Lcom/inmobi/media/lf;

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    .line 3
    iget-object v3, v0, Lcom/inmobi/media/lf;->e:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v3, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 4
    iget-object v1, v0, Lcom/inmobi/media/lf;->f:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 5
    iget-object v1, v0, Lcom/inmobi/media/lf;->i:Lkotlinx/coroutines/Job;

    if-eqz v1, :cond_0

    invoke-static {v1, v2, v3, v2}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 6
    :cond_0
    iput-object v2, v0, Lcom/inmobi/media/lf;->i:Lkotlinx/coroutines/Job;

    .line 7
    iput-object v2, v0, Lcom/inmobi/media/lf;->h:Lcom/inmobi/media/bf;

    .line 8
    :cond_1
    sput-object v2, Lcom/inmobi/media/ge0;->g:Lcom/inmobi/media/lf;

    .line 9
    sget-object v0, Lcom/inmobi/media/ge0;->j:Lcom/inmobi/media/pe0;

    if-eqz v0, :cond_2

    .line 10
    sget-object v1, Lcom/inmobi/media/k80;->g:Lkotlin/Lazy;

    invoke-interface {v1}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/inmobi/media/lt;

    .line 11
    iget-object v0, v0, Lcom/inmobi/media/pe0;->b:Lkotlin/jvm/functions/Function1;

    const-string v3, "TelemetryIncidentReporter"

    invoke-virtual {v1, v3, v0}, Lcom/inmobi/media/lt;->a(Ljava/lang/String;Lkotlin/jvm/functions/Function1;)V

    .line 12
    :cond_2
    sput-object v2, Lcom/inmobi/media/ge0;->j:Lcom/inmobi/media/pe0;

    .line 13
    sget-object v0, Lcom/inmobi/media/k80;->g:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/inmobi/media/lt;

    .line 14
    sget-object v1, Lcom/inmobi/media/ge0;->i:Lkotlin/jvm/functions/Function1;

    sget-object v2, Lcom/inmobi/media/ge0;->c:Ljava/lang/String;

    invoke-virtual {v0, v2, v1}, Lcom/inmobi/media/lt;->a(Ljava/lang/String;Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method public static final d()Lcom/inmobi/media/ne0;
    .locals 2

    .line 1
    new-instance v0, Lcom/inmobi/media/ne0;

    invoke-static {}, Lcom/inmobi/media/vl;->b()Lcom/inmobi/media/ul;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/inmobi/media/ne0;-><init>(Lcom/inmobi/media/ul;)V

    return-object v0
.end method


# virtual methods
.method public final a(Lcom/inmobi/media/oe0;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;
    .locals 9

    instance-of v0, p2, Lcom/inmobi/media/ce0;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lcom/inmobi/media/ce0;

    iget v1, v0, Lcom/inmobi/media/ce0;->e:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/inmobi/media/ce0;->e:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/inmobi/media/ce0;

    invoke-direct {v0, p0, p2}, Lcom/inmobi/media/ce0;-><init>(Lcom/inmobi/media/ge0;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)V

    :goto_0
    iget-object p2, v0, Lcom/inmobi/media/ce0;->c:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 389
    iget v2, v0, Lcom/inmobi/media/ce0;->e:I

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-eqz v2, :cond_4

    if-eq v2, v5, :cond_3

    if-eq v2, v4, :cond_2

    if-ne v2, v3, :cond_1

    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_6

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    iget p1, v0, Lcom/inmobi/media/ce0;->b:I

    iget-object v2, v0, Lcom/inmobi/media/ce0;->a:Lcom/inmobi/media/oe0;

    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_2

    :cond_3
    iget p1, v0, Lcom/inmobi/media/ce0;->b:I

    iget-object v2, v0, Lcom/inmobi/media/ce0;->a:Lcom/inmobi/media/oe0;

    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    :cond_4
    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 390
    invoke-static {}, Lcom/inmobi/media/ge0;->b()Lcom/inmobi/media/core/config/models/TelemetryConfig;

    move-result-object p2

    invoke-virtual {p2}, Lcom/inmobi/media/core/config/models/TelemetryConfig;->getMaxEventsToPersist()I

    move-result p2

    .line 391
    sget-object v2, Lcom/inmobi/media/ge0;->e:Lkotlin/Lazy;

    invoke-interface {v2}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/inmobi/media/ne0;

    .line 392
    iput-object p1, v0, Lcom/inmobi/media/ce0;->a:Lcom/inmobi/media/oe0;

    iput p2, v0, Lcom/inmobi/media/ce0;->b:I

    iput v5, v0, Lcom/inmobi/media/ce0;->e:I

    invoke-virtual {v2, v0}, Lcom/inmobi/media/cf;->a(Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_5

    goto/16 :goto_5

    :cond_5
    move-object v8, v2

    move-object v2, p1

    move p1, p2

    move-object p2, v8

    :goto_1
    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    add-int/lit8 v5, p2, 0x1

    sub-int/2addr v5, p1

    .line 396
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Current event count: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v6, ", Max events allowed: "

    invoke-virtual {p2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ", Overflow count: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    if-lez v5, :cond_7

    .line 397
    sget-object p1, Lcom/inmobi/media/ge0;->e:Lkotlin/Lazy;

    invoke-interface {p1}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/inmobi/media/ne0;

    .line 398
    iput-object v2, v0, Lcom/inmobi/media/ce0;->a:Lcom/inmobi/media/oe0;

    iput v5, v0, Lcom/inmobi/media/ce0;->b:I

    iput v4, v0, Lcom/inmobi/media/ce0;->e:I

    invoke-virtual {p1, v5, v0}, Lcom/inmobi/media/cf;->a(ILkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_6

    goto/16 :goto_5

    :cond_6
    move p1, v5

    .line 399
    :goto_2
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v4, "deletedEvents: "

    invoke-direct {p2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 400
    invoke-static {}, Lcom/inmobi/media/le0;->a()I

    move-result p2

    add-int/2addr p2, p1

    const/4 p1, -0x1

    if-eq p2, p1, :cond_7

    .line 401
    sput p2, Lcom/inmobi/media/le0;->b:I

    .line 402
    sget-object p1, Lcom/inmobi/media/le0;->a:Lcom/inmobi/media/lp;

    if-eqz p1, :cond_7

    sget-object v4, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    .line 403
    const-string v4, "count"

    const/4 v5, 0x0

    invoke-virtual {p1, v4, p2, v5}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;IZ)V

    .line 404
    :cond_7
    sget-object p1, Lcom/inmobi/media/ge0;->e:Lkotlin/Lazy;

    invoke-interface {p1}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/inmobi/media/ne0;

    const/4 p2, 0x0

    .line 405
    iput-object p2, v0, Lcom/inmobi/media/ce0;->a:Lcom/inmobi/media/oe0;

    iput v3, v0, Lcom/inmobi/media/ce0;->e:I

    .line 406
    iget-object v3, p1, Lcom/inmobi/media/cf;->b:Lcom/inmobi/media/ul;

    iget-object p1, p1, Lcom/inmobi/media/cf;->a:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 407
    new-instance v4, Landroid/content/ContentValues;

    invoke-direct {v4}, Landroid/content/ContentValues;-><init>()V

    .line 408
    iget-object v5, v2, Lcom/inmobi/media/b7;->a:Ljava/lang/String;

    .line 409
    const-string v6, "eventType"

    invoke-virtual {v4, v6, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 410
    invoke-virtual {v2}, Lcom/inmobi/media/b7;->a()Ljava/lang/String;

    move-result-object v5

    const-string v6, "payload"

    invoke-virtual {v4, v6, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 411
    iget-object v5, v2, Lcom/inmobi/media/oe0;->e:Ljava/lang/String;

    const-string v6, "eventSource"

    invoke-virtual {v4, v6, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 412
    iget-wide v5, v2, Lcom/inmobi/media/b7;->c:J

    .line 413
    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    const-string v5, "ts"

    invoke-virtual {v4, v5, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 414
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 415
    new-instance v2, Lcom/inmobi/media/rl;

    const/4 v5, 0x4

    invoke-direct {v2, p1, v4, v5, p2}, Lcom/inmobi/media/rl;-><init>(Ljava/lang/String;Landroid/content/ContentValues;ILkotlin/coroutines/Continuation;)V

    .line 416
    new-instance p1, Lcom/inmobi/media/tl;

    invoke-direct {p1, v3, v2, p2}, Lcom/inmobi/media/tl;-><init>(Lcom/inmobi/media/ul;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)V

    invoke-virtual {v3, p1, v0}, Lcom/inmobi/media/ul;->a(Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    .line 417
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p2

    if-ne p1, p2, :cond_8

    goto :goto_3

    :cond_8
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 418
    :goto_3
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p2

    if-ne p1, p2, :cond_9

    goto :goto_4

    :cond_9
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    :goto_4
    if-ne p1, v1, :cond_a

    :goto_5
    return-object v1

    .line 419
    :cond_a
    :goto_6
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final a(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 14

    instance-of v0, p1, Lcom/inmobi/media/be0;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lcom/inmobi/media/be0;

    iget v1, v0, Lcom/inmobi/media/be0;->c:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/inmobi/media/be0;->c:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/inmobi/media/be0;

    check-cast p1, Lkotlin/coroutines/jvm/internal/ContinuationImpl;

    invoke-direct {v0, p0, p1}, Lcom/inmobi/media/be0;-><init>(Lcom/inmobi/media/ge0;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)V

    :goto_0
    iget-object p1, v0, Lcom/inmobi/media/be0;->a:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 440
    iget v2, v0, Lcom/inmobi/media/be0;->c:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_2

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 444
    sget-object p1, Lcom/inmobi/media/ud;->a:Lcom/inmobi/media/ud;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lcom/inmobi/media/ud;->n()I

    move-result p1

    if-ne p1, v3, :cond_3

    .line 445
    invoke-static {}, Lcom/inmobi/media/ge0;->b()Lcom/inmobi/media/core/config/models/TelemetryConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/inmobi/media/core/config/models/TelemetryConfig;->getWifiConfig()Lcom/inmobi/media/gy$a;

    move-result-object p1

    invoke-virtual {p1}, Lcom/inmobi/media/gy$a;->a()I

    move-result p1

    goto :goto_1

    .line 446
    :cond_3
    invoke-static {}, Lcom/inmobi/media/ge0;->b()Lcom/inmobi/media/core/config/models/TelemetryConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/inmobi/media/core/config/models/TelemetryConfig;->getMobileConfig()Lcom/inmobi/media/gy$a;

    move-result-object p1

    invoke-virtual {p1}, Lcom/inmobi/media/gy$a;->a()I

    move-result p1

    .line 447
    :goto_1
    sget-object v2, Lcom/inmobi/media/ge0;->e:Lkotlin/Lazy;

    invoke-interface {v2}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/inmobi/media/ne0;

    .line 448
    iput v3, v0, Lcom/inmobi/media/be0;->c:I

    invoke-virtual {v2, p1, v0}, Lcom/inmobi/media/ne0;->b(ILkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_4

    return-object v1

    :cond_4
    :goto_2
    check-cast p1, Ljava/util/Collection;

    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->toMutableList(Ljava/util/Collection;)Ljava/util/List;

    move-result-object p1

    .line 451
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v0

    .line 452
    sget-object v1, Lcom/inmobi/media/ke0;->a:Lcom/inmobi/media/ke0;

    .line 453
    const-string v2, "DatabaseMaxLimitReachedV2"

    invoke-static {v2, v0, v1}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;Lcom/inmobi/media/ke0;)Z

    move-result v0

    const/4 v1, 0x4

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x0

    const/4 v7, 0x5

    if-nez v0, :cond_5

    .line 461
    invoke-static {}, Lcom/inmobi/media/le0;->a()I

    move-result v0

    if-lez v0, :cond_5

    .line 464
    invoke-static {}, Lcom/inmobi/media/le0;->a()I

    move-result v0

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "Adding DB max limit reached event with missed events count: "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 466
    invoke-static {}, Lcom/inmobi/media/le0;->a()I

    move-result v0

    .line 467
    new-instance v8, Lcom/inmobi/media/oe0;

    const-string v9, "sdk"

    invoke-direct {v8, v2, v9}, Lcom/inmobi/media/oe0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 468
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v9

    invoke-virtual {v9}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 469
    const-string v10, "eventId"

    invoke-static {v10, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v9

    .line 470
    const-string v10, "eventType"

    invoke-static {v10, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v10, 0x64

    .line 471
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    const-string v11, "samplingRate"

    invoke-static {v11, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v10

    .line 472
    sget-object v11, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    const-string v12, "isTemplateEvent"

    invoke-static {v12, v11}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v11

    .line 473
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v12, "eventLostCount"

    invoke-static {v12, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    new-array v12, v7, [Lkotlin/Pair;

    aput-object v9, v12, v6

    aput-object v2, v12, v3

    aput-object v10, v12, v5

    aput-object v11, v12, v4

    aput-object v0, v12, v1

    .line 474
    invoke-static {v12}, Lkotlin/collections/MapsKt;->hashMapOf([Lkotlin/Pair;)Ljava/util/HashMap;

    move-result-object v0

    .line 481
    new-instance v2, Lorg/json/JSONObject;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {v2, v0}, Lorg/json/JSONObject;-><init>(Ljava/util/Map;)V

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 482
    iput-object v0, v8, Lcom/inmobi/media/b7;->b:Ljava/lang/String;

    .line 483
    iget v0, v8, Lcom/inmobi/media/b7;->d:I

    .line 484
    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v0

    .line 485
    sput-object v0, Lcom/inmobi/media/le0;->c:Ljava/lang/Integer;

    .line 486
    invoke-interface {p1, v8}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 492
    :cond_5
    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    const/4 v2, 0x0

    if-nez v0, :cond_b

    .line 493
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 591
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_3
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_6

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/inmobi/media/oe0;

    .line 592
    iget v9, v9, Lcom/inmobi/media/b7;->d:I

    .line 593
    invoke-static {v9}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v0, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 594
    :cond_6
    :try_start_0
    const-string v8, "im-accid"

    .line 595
    sget-object v9, Lcom/inmobi/media/k80;->d:Ljava/lang/String;

    if-nez v9, :cond_7

    .line 596
    const-string v9, ""

    :cond_7
    invoke-static {v8, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v8

    .line 597
    const-string v9, "version"

    const-string v10, "4.0.0"

    invoke-static {v9, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v9

    .line 598
    const-string v10, "mk-version"

    invoke-static {}, Lcom/inmobi/media/l80;->a()Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v10

    .line 599
    const-string v11, "u-appbid"

    .line 600
    sget-object v12, Lcom/inmobi/media/l5;->a:Ljava/lang/String;

    .line 601
    invoke-static {v11, v12}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v11

    .line 602
    const-string v12, "tp"

    .line 603
    sget-object v13, Lcom/inmobi/media/l80;->b:Ljava/lang/String;

    .line 604
    invoke-static {v12, v13}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v12

    new-array v7, v7, [Lkotlin/Pair;

    aput-object v8, v7, v6

    aput-object v9, v7, v3

    aput-object v10, v7, v5

    aput-object v11, v7, v4

    aput-object v12, v7, v1

    .line 605
    invoke-static {v7}, Lkotlin/collections/MapsKt;->mutableMapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v1

    .line 606
    sget-object v3, Lcom/inmobi/media/l80;->a:Ljava/lang/String;

    if-eqz v3, :cond_8

    .line 607
    const-string v4, "tp-v"

    invoke-interface {v1, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 610
    :cond_8
    new-instance v3, Lorg/json/JSONObject;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {v3, v1}, Lorg/json/JSONObject;-><init>(Ljava/util/Map;)V

    .line 611
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 684
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_9
    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_a

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/inmobi/media/oe0;

    .line 685
    invoke-virtual {v4}, Lcom/inmobi/media/b7;->a()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_9

    .line 686
    new-instance v5, Lorg/json/JSONObject;

    invoke-virtual {v4}, Lcom/inmobi/media/b7;->a()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 687
    const-string v6, "dts"

    .line 688
    iget-wide v7, v4, Lcom/inmobi/media/b7;->c:J

    .line 689
    invoke-virtual {v5, v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 690
    invoke-virtual {v1, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_4

    .line 693
    :cond_a
    const-string p1, "payload"

    invoke-virtual {v3, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 694
    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_5

    :catch_0
    move-object p1, v2

    :goto_5
    if-eqz p1, :cond_b

    .line 695
    new-instance v2, Lcom/inmobi/media/df;

    invoke-direct {v2, p1, v0}, Lcom/inmobi/media/df;-><init>(Ljava/lang/String;Ljava/util/ArrayList;)V

    :cond_b
    return-object v2
.end method

.method public final a(Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;
    .locals 4

    instance-of v0, p1, Lcom/inmobi/media/yd0;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lcom/inmobi/media/yd0;

    iget v1, v0, Lcom/inmobi/media/yd0;->c:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/inmobi/media/yd0;->c:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/inmobi/media/yd0;

    invoke-direct {v0, p0, p1}, Lcom/inmobi/media/yd0;-><init>(Lcom/inmobi/media/ge0;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)V

    :goto_0
    iget-object p1, v0, Lcom/inmobi/media/yd0;->a:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 434
    iget v2, v0, Lcom/inmobi/media/yd0;->c:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 435
    sget-object p1, Lcom/inmobi/media/ge0;->e:Lkotlin/Lazy;

    invoke-interface {p1}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/inmobi/media/ne0;

    .line 436
    iput v3, v0, Lcom/inmobi/media/yd0;->c:I

    invoke-virtual {p1, v0}, Lcom/inmobi/media/cf;->a(Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_3

    return-object v1

    :cond_3
    :goto_1
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    if-lez p1, :cond_4

    .line 437
    invoke-virtual {p0}, Lcom/inmobi/media/ge0;->a()V

    .line 439
    :cond_4
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final a()V
    .locals 7

    .line 420
    sget-object v0, Lcom/inmobi/media/ge0;->f:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 423
    :cond_0
    invoke-static {}, Lcom/inmobi/media/ge0;->b()Lcom/inmobi/media/core/config/models/TelemetryConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/TelemetryConfig;->getEventConfig()Lcom/inmobi/media/bf;

    move-result-object v5

    .line 424
    invoke-static {}, Lcom/inmobi/media/ge0;->b()Lcom/inmobi/media/core/config/models/TelemetryConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/TelemetryConfig;->getTelemetryUrl()Ljava/lang/String;

    move-result-object v0

    .line 425
    iput-object v0, v5, Lcom/inmobi/media/bf;->k:Ljava/lang/String;

    .line 426
    sget-object v0, Lcom/inmobi/media/ge0;->g:Lcom/inmobi/media/lf;

    if-nez v0, :cond_1

    .line 428
    new-instance v1, Lcom/inmobi/media/lf;

    .line 429
    sget-object v0, Lcom/inmobi/media/ge0;->e:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lcom/inmobi/media/ne0;

    .line 430
    const-string v2, "telemetry"

    move-object v6, p0

    move-object v4, p0

    invoke-direct/range {v1 .. v6}, Lcom/inmobi/media/lf;-><init>(Ljava/lang/String;Lcom/inmobi/media/cf;Lcom/inmobi/media/c00;Lcom/inmobi/media/bf;Lcom/inmobi/media/ge0;)V

    .line 431
    sput-object v1, Lcom/inmobi/media/ge0;->g:Lcom/inmobi/media/lf;

    goto :goto_0

    .line 432
    :cond_1
    iput-object v5, v0, Lcom/inmobi/media/lf;->h:Lcom/inmobi/media/bf;

    .line 433
    :goto_0
    sget-object v0, Lcom/inmobi/media/ge0;->g:Lcom/inmobi/media/lf;

    if-eqz v0, :cond_2

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/inmobi/media/lf;->a(Z)V

    :cond_2
    :goto_1
    return-void
.end method
