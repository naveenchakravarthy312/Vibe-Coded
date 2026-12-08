.class public final Lcom/inmobi/media/p50;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final a:Lcom/inmobi/media/wa;

.field public final b:Lkotlin/Lazy;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/wa;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/inmobi/media/p50;->a:Lcom/inmobi/media/wa;

    .line 3
    new-instance p1, Lcom/inmobi/media/p50$$ExternalSyntheticLambda0;

    invoke-direct {p1}, Lcom/inmobi/media/p50$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p1}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object p1

    iput-object p1, p0, Lcom/inmobi/media/p50;->b:Lkotlin/Lazy;

    return-void
.end method

.method public static final a()Lcom/inmobi/media/v50;
    .locals 2

    .line 1
    new-instance v0, Lcom/inmobi/media/v50;

    .line 2
    sget-object v1, Lcom/inmobi/media/wx;->b:Lkotlin/Lazy;

    invoke-interface {v1}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/inmobi/media/hm;

    .line 3
    invoke-direct {v0, v1}, Lcom/inmobi/media/v50;-><init>(Lcom/inmobi/media/hm;)V

    return-object v0
.end method

.method public static final a(Lcom/inmobi/media/p50;)Ljava/util/ArrayList;
    .locals 7

    .line 7
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 8
    sget-object v0, Lcom/inmobi/media/ua;->a:Lcom/inmobi/media/eb;

    const-class v1, Lcom/inmobi/media/core/config/models/RootConfig;

    invoke-virtual {v0, v1}, Lcom/inmobi/media/eb;->a(Ljava/lang/Class;)Lcom/inmobi/media/core/config/models/Config;

    move-result-object v1

    .line 9
    check-cast v1, Lcom/inmobi/media/core/config/models/RootConfig;

    .line 11
    const-class v2, Lcom/inmobi/media/core/config/models/RootConfig;

    invoke-static {v1, v2}, Lcom/inmobi/media/p50;->a(Lcom/inmobi/media/core/config/models/RootConfig;Ljava/lang/Class;)Z

    move-result v2

    const-string v3, "root"

    if-eqz v2, :cond_1

    .line 12
    const-class v1, Lcom/inmobi/media/core/config/models/RootConfig;

    invoke-virtual {v0, v1}, Lcom/inmobi/media/eb;->a(Ljava/lang/Class;)Lcom/inmobi/media/core/config/models/Config;

    move-result-object v1

    .line 13
    check-cast v1, Lcom/inmobi/media/core/config/models/RootConfig;

    .line 15
    const-class v2, Lcom/inmobi/media/core/config/models/RootConfig;

    const-class v4, Lcom/inmobi/media/core/config/models/RootConfig;

    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 16
    new-instance v0, Lcom/inmobi/media/ib;

    .line 17
    invoke-virtual {v1, v3}, Lcom/inmobi/media/core/config/models/RootConfig;->getUrlForType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 18
    invoke-direct {v0, v2, v1}, Lcom/inmobi/media/ib;-><init>(Ljava/lang/String;Lcom/inmobi/media/core/config/models/Config;)V

    goto :goto_0

    .line 19
    :cond_0
    const-class v2, Lcom/inmobi/media/core/config/models/RootConfig;

    invoke-virtual {v0, v2}, Lcom/inmobi/media/eb;->a(Ljava/lang/Class;)Lcom/inmobi/media/core/config/models/Config;

    move-result-object v0

    .line 20
    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/Config;->getType()Ljava/lang/String;

    move-result-object v2

    .line 21
    new-instance v3, Lcom/inmobi/media/ib;

    invoke-virtual {v1, v2}, Lcom/inmobi/media/core/config/models/RootConfig;->getUrlForType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v3, v1, v0}, Lcom/inmobi/media/ib;-><init>(Ljava/lang/String;Lcom/inmobi/media/core/config/models/Config;)V

    move-object v0, v3

    .line 22
    :goto_0
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object p0

    .line 26
    :cond_1
    const-class v2, Lcom/inmobi/media/core/config/models/AdConfig;

    invoke-static {v1, v2}, Lcom/inmobi/media/p50;->a(Lcom/inmobi/media/core/config/models/RootConfig;Ljava/lang/Class;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 27
    const-class v2, Lcom/inmobi/media/core/config/models/RootConfig;

    invoke-virtual {v0, v2}, Lcom/inmobi/media/eb;->a(Ljava/lang/Class;)Lcom/inmobi/media/core/config/models/Config;

    move-result-object v2

    .line 28
    check-cast v2, Lcom/inmobi/media/core/config/models/RootConfig;

    .line 30
    const-class v4, Lcom/inmobi/media/core/config/models/AdConfig;

    const-class v5, Lcom/inmobi/media/core/config/models/RootConfig;

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 31
    new-instance v4, Lcom/inmobi/media/ib;

    .line 32
    invoke-virtual {v2, v3}, Lcom/inmobi/media/core/config/models/RootConfig;->getUrlForType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 33
    invoke-direct {v4, v5, v2}, Lcom/inmobi/media/ib;-><init>(Ljava/lang/String;Lcom/inmobi/media/core/config/models/Config;)V

    goto :goto_1

    .line 34
    :cond_2
    const-class v4, Lcom/inmobi/media/core/config/models/AdConfig;

    invoke-virtual {v0, v4}, Lcom/inmobi/media/eb;->a(Ljava/lang/Class;)Lcom/inmobi/media/core/config/models/Config;

    move-result-object v4

    .line 35
    invoke-virtual {v4}, Lcom/inmobi/media/core/config/models/Config;->getType()Ljava/lang/String;

    move-result-object v5

    .line 36
    new-instance v6, Lcom/inmobi/media/ib;

    invoke-virtual {v2, v5}, Lcom/inmobi/media/core/config/models/RootConfig;->getUrlForType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v6, v2, v4}, Lcom/inmobi/media/ib;-><init>(Ljava/lang/String;Lcom/inmobi/media/core/config/models/Config;)V

    move-object v4, v6

    .line 37
    :goto_1
    invoke-virtual {p0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 40
    :cond_3
    const-class v2, Lcom/inmobi/media/core/config/models/TelemetryConfig;

    invoke-static {v1, v2}, Lcom/inmobi/media/p50;->a(Lcom/inmobi/media/core/config/models/RootConfig;Ljava/lang/Class;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 41
    const-class v2, Lcom/inmobi/media/core/config/models/RootConfig;

    invoke-virtual {v0, v2}, Lcom/inmobi/media/eb;->a(Ljava/lang/Class;)Lcom/inmobi/media/core/config/models/Config;

    move-result-object v2

    .line 42
    check-cast v2, Lcom/inmobi/media/core/config/models/RootConfig;

    .line 44
    const-class v4, Lcom/inmobi/media/core/config/models/TelemetryConfig;

    const-class v5, Lcom/inmobi/media/core/config/models/RootConfig;

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 45
    new-instance v4, Lcom/inmobi/media/ib;

    .line 46
    invoke-virtual {v2, v3}, Lcom/inmobi/media/core/config/models/RootConfig;->getUrlForType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 47
    invoke-direct {v4, v5, v2}, Lcom/inmobi/media/ib;-><init>(Ljava/lang/String;Lcom/inmobi/media/core/config/models/Config;)V

    goto :goto_2

    .line 48
    :cond_4
    const-class v4, Lcom/inmobi/media/core/config/models/TelemetryConfig;

    invoke-virtual {v0, v4}, Lcom/inmobi/media/eb;->a(Ljava/lang/Class;)Lcom/inmobi/media/core/config/models/Config;

    move-result-object v4

    .line 49
    invoke-virtual {v4}, Lcom/inmobi/media/core/config/models/Config;->getType()Ljava/lang/String;

    move-result-object v5

    .line 50
    new-instance v6, Lcom/inmobi/media/ib;

    invoke-virtual {v2, v5}, Lcom/inmobi/media/core/config/models/RootConfig;->getUrlForType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v6, v2, v4}, Lcom/inmobi/media/ib;-><init>(Ljava/lang/String;Lcom/inmobi/media/core/config/models/Config;)V

    move-object v4, v6

    .line 51
    :goto_2
    invoke-virtual {p0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 54
    :cond_5
    const-class v2, Lcom/inmobi/media/core/config/models/SignalsConfig;

    invoke-static {v1, v2}, Lcom/inmobi/media/p50;->a(Lcom/inmobi/media/core/config/models/RootConfig;Ljava/lang/Class;)Z

    move-result v2

    if-eqz v2, :cond_7

    .line 55
    const-class v2, Lcom/inmobi/media/core/config/models/RootConfig;

    invoke-virtual {v0, v2}, Lcom/inmobi/media/eb;->a(Ljava/lang/Class;)Lcom/inmobi/media/core/config/models/Config;

    move-result-object v2

    .line 56
    check-cast v2, Lcom/inmobi/media/core/config/models/RootConfig;

    .line 58
    const-class v4, Lcom/inmobi/media/core/config/models/SignalsConfig;

    const-class v5, Lcom/inmobi/media/core/config/models/RootConfig;

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6

    .line 59
    new-instance v4, Lcom/inmobi/media/ib;

    .line 60
    invoke-virtual {v2, v3}, Lcom/inmobi/media/core/config/models/RootConfig;->getUrlForType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 61
    invoke-direct {v4, v5, v2}, Lcom/inmobi/media/ib;-><init>(Ljava/lang/String;Lcom/inmobi/media/core/config/models/Config;)V

    goto :goto_3

    .line 62
    :cond_6
    const-class v4, Lcom/inmobi/media/core/config/models/SignalsConfig;

    invoke-virtual {v0, v4}, Lcom/inmobi/media/eb;->a(Ljava/lang/Class;)Lcom/inmobi/media/core/config/models/Config;

    move-result-object v4

    .line 63
    invoke-virtual {v4}, Lcom/inmobi/media/core/config/models/Config;->getType()Ljava/lang/String;

    move-result-object v5

    .line 64
    new-instance v6, Lcom/inmobi/media/ib;

    invoke-virtual {v2, v5}, Lcom/inmobi/media/core/config/models/RootConfig;->getUrlForType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v6, v2, v4}, Lcom/inmobi/media/ib;-><init>(Ljava/lang/String;Lcom/inmobi/media/core/config/models/Config;)V

    move-object v4, v6

    .line 65
    :goto_3
    invoke-virtual {p0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 68
    :cond_7
    const-class v2, Lcom/inmobi/media/core/config/models/CrashConfig;

    invoke-static {v1, v2}, Lcom/inmobi/media/p50;->a(Lcom/inmobi/media/core/config/models/RootConfig;Ljava/lang/Class;)Z

    move-result v1

    if-eqz v1, :cond_9

    .line 69
    const-class v1, Lcom/inmobi/media/core/config/models/RootConfig;

    invoke-virtual {v0, v1}, Lcom/inmobi/media/eb;->a(Ljava/lang/Class;)Lcom/inmobi/media/core/config/models/Config;

    move-result-object v1

    .line 70
    check-cast v1, Lcom/inmobi/media/core/config/models/RootConfig;

    .line 72
    const-class v2, Lcom/inmobi/media/core/config/models/CrashConfig;

    const-class v4, Lcom/inmobi/media/core/config/models/RootConfig;

    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    .line 73
    new-instance v0, Lcom/inmobi/media/ib;

    .line 74
    invoke-virtual {v1, v3}, Lcom/inmobi/media/core/config/models/RootConfig;->getUrlForType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 75
    invoke-direct {v0, v2, v1}, Lcom/inmobi/media/ib;-><init>(Ljava/lang/String;Lcom/inmobi/media/core/config/models/Config;)V

    goto :goto_4

    .line 76
    :cond_8
    const-class v2, Lcom/inmobi/media/core/config/models/CrashConfig;

    invoke-virtual {v0, v2}, Lcom/inmobi/media/eb;->a(Ljava/lang/Class;)Lcom/inmobi/media/core/config/models/Config;

    move-result-object v0

    .line 77
    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/Config;->getType()Ljava/lang/String;

    move-result-object v2

    .line 78
    new-instance v3, Lcom/inmobi/media/ib;

    invoke-virtual {v1, v2}, Lcom/inmobi/media/core/config/models/RootConfig;->getUrlForType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v3, v1, v0}, Lcom/inmobi/media/ib;-><init>(Ljava/lang/String;Lcom/inmobi/media/core/config/models/Config;)V

    move-object v0, v3

    .line 79
    :goto_4
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_9
    return-object p0
.end method

.method public static a(Lcom/inmobi/media/core/config/models/RootConfig;Ljava/lang/Class;)Z
    .locals 5

    .line 4
    sget-object v0, Lcom/inmobi/media/ua;->a:Lcom/inmobi/media/eb;

    invoke-virtual {v0, p1}, Lcom/inmobi/media/eb;->a(Ljava/lang/Class;)Lcom/inmobi/media/core/config/models/Config;

    move-result-object v0

    .line 5
    invoke-static {p1}, Lcom/inmobi/media/pb;->a(Ljava/lang/Class;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/inmobi/media/core/config/models/RootConfig;->getExpiryInMillisForType(Ljava/lang/String;)J

    move-result-wide p0

    .line 6
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/Config;->getLastUpdateTimeStamp()J

    move-result-wide v3

    sub-long/2addr v1, v3

    cmp-long p0, v1, p0

    if-lez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method
