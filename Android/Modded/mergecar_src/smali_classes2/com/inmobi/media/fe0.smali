.class public final Lcom/inmobi/media/fe0;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lcom/inmobi/media/ob;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Lcom/inmobi/media/core/config/models/Config;)V
    .locals 9

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    instance-of p1, p1, Lcom/inmobi/media/core/config/models/TelemetryConfig;

    if-nez p1, :cond_0

    goto :goto_0

    .line 5
    :cond_0
    sget-object p1, Lcom/inmobi/media/ge0;->a:Lcom/inmobi/media/ge0;

    .line 6
    invoke-static {}, Lcom/inmobi/media/ge0;->b()Lcom/inmobi/media/core/config/models/TelemetryConfig;

    move-result-object p1

    .line 7
    new-instance v0, Lcom/inmobi/media/ie0;

    .line 8
    invoke-virtual {p1}, Lcom/inmobi/media/core/config/models/TelemetryConfig;->getEnabled()Z

    move-result v1

    .line 9
    invoke-virtual {p1}, Lcom/inmobi/media/core/config/models/TelemetryConfig;->getAssetConfig()Lcom/inmobi/media/core/config/models/TelemetryConfig$AssetReportingConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/inmobi/media/core/config/models/TelemetryConfig$AssetReportingConfig;->isImageEnabled()Z

    move-result v2

    .line 10
    invoke-virtual {p1}, Lcom/inmobi/media/core/config/models/TelemetryConfig;->getAssetConfig()Lcom/inmobi/media/core/config/models/TelemetryConfig$AssetReportingConfig;

    move-result-object v3

    invoke-virtual {v3}, Lcom/inmobi/media/core/config/models/TelemetryConfig$AssetReportingConfig;->isGifEnabled()Z

    move-result v3

    .line 11
    invoke-virtual {p1}, Lcom/inmobi/media/core/config/models/TelemetryConfig;->getAssetConfig()Lcom/inmobi/media/core/config/models/TelemetryConfig$AssetReportingConfig;

    move-result-object v4

    invoke-virtual {v4}, Lcom/inmobi/media/core/config/models/TelemetryConfig$AssetReportingConfig;->isVideoEnabled()Z

    move-result v4

    .line 12
    invoke-virtual {p1}, Lcom/inmobi/media/core/config/models/TelemetryConfig;->isGeneralEventsDisabled()Z

    move-result v5

    .line 13
    invoke-virtual {p1}, Lcom/inmobi/media/core/config/models/TelemetryConfig;->getPriorityEventsList()Ljava/util/List;

    move-result-object v6

    .line 14
    invoke-virtual {p1}, Lcom/inmobi/media/core/config/models/TelemetryConfig;->getSamplingFactor()D

    move-result-wide v7

    .line 15
    invoke-direct/range {v0 .. v8}, Lcom/inmobi/media/ie0;-><init>(ZZZZZLjava/util/List;D)V

    .line 16
    new-instance p1, Lcom/inmobi/media/te0;

    sget-object v1, Lcom/inmobi/media/ge0;->d:Ljava/util/List;

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Lcom/inmobi/media/te0;-><init>(Lcom/inmobi/media/ie0;Ljava/util/List;)V

    sput-object p1, Lcom/inmobi/media/ge0;->h:Lcom/inmobi/media/te0;

    .line 17
    sget-object p1, Lcom/inmobi/media/ge0;->j:Lcom/inmobi/media/pe0;

    if-eqz p1, :cond_1

    .line 18
    invoke-static {}, Lcom/inmobi/media/ge0;->b()Lcom/inmobi/media/core/config/models/TelemetryConfig;

    move-result-object v0

    .line 19
    iput-object v0, p1, Lcom/inmobi/media/pe0;->a:Lcom/inmobi/media/core/config/models/TelemetryConfig;

    :cond_1
    :goto_0
    return-void
.end method
