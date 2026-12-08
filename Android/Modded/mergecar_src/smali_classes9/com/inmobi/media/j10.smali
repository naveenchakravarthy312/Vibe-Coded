.class public abstract Lcom/inmobi/media/j10;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# static fields
.field public static final a:Lcom/inmobi/media/g80;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 1
    new-instance v0, Lcom/inmobi/media/g80;

    .line 2
    sget-object v1, Lcom/inmobi/media/ua;->a:Lcom/inmobi/media/eb;

    const-class v2, Lcom/inmobi/media/core/config/models/TelemetryConfig;

    invoke-virtual {v1, v2}, Lcom/inmobi/media/eb;->a(Ljava/lang/Class;)Lcom/inmobi/media/core/config/models/Config;

    move-result-object v1

    .line 3
    check-cast v1, Lcom/inmobi/media/core/config/models/TelemetryConfig;

    .line 4
    invoke-virtual {v1}, Lcom/inmobi/media/core/config/models/TelemetryConfig;->getPingSamplingFactor()D

    move-result-wide v1

    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v3, v1

    invoke-direct {v0, v3, v4}, Lcom/inmobi/media/g80;-><init>(D)V

    sput-object v0, Lcom/inmobi/media/j10;->a:Lcom/inmobi/media/g80;

    return-void
.end method

.method public static a(Ljava/lang/String;Ljava/util/Map;)V
    .locals 7

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    const-string v0, "PingDBMaxLimitReached"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2
    invoke-static {p0, p1}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    return-void

    .line 3
    :cond_0
    sget-object v0, Lcom/inmobi/media/j10;->a:Lcom/inmobi/media/g80;

    invoke-virtual {v0}, Lcom/inmobi/media/g80;->a()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 4
    sget-object v0, Lcom/inmobi/media/ua;->a:Lcom/inmobi/media/eb;

    const-class v1, Lcom/inmobi/media/core/config/models/TelemetryConfig;

    invoke-virtual {v0, v1}, Lcom/inmobi/media/eb;->a(Ljava/lang/Class;)Lcom/inmobi/media/core/config/models/Config;

    move-result-object v1

    .line 5
    check-cast v1, Lcom/inmobi/media/core/config/models/TelemetryConfig;

    .line 6
    invoke-virtual {v1}, Lcom/inmobi/media/core/config/models/TelemetryConfig;->getPingSamplingFactor()D

    move-result-wide v1

    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    sub-double v1, v3, v1

    .line 7
    const-class v5, Lcom/inmobi/media/core/config/models/TelemetryConfig;

    invoke-virtual {v0, v5}, Lcom/inmobi/media/eb;->a(Ljava/lang/Class;)Lcom/inmobi/media/core/config/models/Config;

    move-result-object v0

    .line 8
    check-cast v0, Lcom/inmobi/media/core/config/models/TelemetryConfig;

    .line 9
    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/TelemetryConfig;->getSamplingFactor()D

    move-result-wide v5

    sub-double/2addr v3, v5

    mul-double/2addr v3, v1

    const-wide/high16 v0, 0x4059000000000000L    # 100.0

    mul-double/2addr v3, v0

    double-to-int v0, v3

    .line 12
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "samplingRate"

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 13
    invoke-static {p0, p1}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    :cond_1
    return-void
.end method
