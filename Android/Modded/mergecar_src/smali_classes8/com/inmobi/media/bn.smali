.class public final Lcom/inmobi/media/bn;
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
    .locals 5

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    instance-of v0, p1, Lcom/inmobi/media/core/config/models/CrashConfig;

    if-nez v0, :cond_0

    goto :goto_0

    .line 2
    :cond_0
    sget-object v0, Lcom/inmobi/media/cn;->d:Lcom/inmobi/media/sp;

    .line 3
    check-cast p1, Lcom/inmobi/media/core/config/models/CrashConfig;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    iput-object p1, v0, Lcom/inmobi/media/sp;->a:Lcom/inmobi/media/core/config/models/CrashConfig;

    .line 5
    iget-object v1, v0, Lcom/inmobi/media/sp;->c:Lcom/inmobi/media/en;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    iget-object v2, v1, Lcom/inmobi/media/en;->a:Lcom/inmobi/media/g80;

    invoke-virtual {p1}, Lcom/inmobi/media/core/config/models/CrashConfig;->getCrashConfig()Lcom/inmobi/media/core/config/models/CrashConfig$CrashIncidentConfig;

    move-result-object v3

    invoke-virtual {v3}, Lcom/inmobi/media/core/config/models/CrashConfig$CrashIncidentConfig;->getSamplingPercent()D

    move-result-wide v3

    .line 7
    iput-wide v3, v2, Lcom/inmobi/media/g80;->a:D

    .line 8
    iget-object v2, v1, Lcom/inmobi/media/en;->b:Lcom/inmobi/media/g80;

    invoke-virtual {p1}, Lcom/inmobi/media/core/config/models/CrashConfig;->getCatchConfig()Lcom/inmobi/media/core/config/models/CrashConfig$CatchConfig;

    move-result-object v3

    invoke-virtual {v3}, Lcom/inmobi/media/core/config/models/CrashConfig$CatchConfig;->getSamplingPercent()D

    move-result-wide v3

    .line 9
    iput-wide v3, v2, Lcom/inmobi/media/g80;->a:D

    .line 10
    iget-object v2, v1, Lcom/inmobi/media/en;->c:Lcom/inmobi/media/g80;

    invoke-virtual {p1}, Lcom/inmobi/media/core/config/models/CrashConfig;->getANRConfig()Lcom/inmobi/media/core/config/models/CrashConfig$ANRConfig;

    move-result-object v3

    invoke-virtual {v3}, Lcom/inmobi/media/core/config/models/CrashConfig$ANRConfig;->getWatchdog()Lcom/inmobi/media/core/config/models/CrashConfig$WatchDogConfig;

    move-result-object v3

    invoke-virtual {v3}, Lcom/inmobi/media/core/config/models/CrashConfig$WatchDogConfig;->getSamplingPercent()D

    move-result-wide v3

    .line 11
    iput-wide v3, v2, Lcom/inmobi/media/g80;->a:D

    .line 12
    iget-object v1, v1, Lcom/inmobi/media/en;->d:Lcom/inmobi/media/g80;

    invoke-virtual {p1}, Lcom/inmobi/media/core/config/models/CrashConfig;->getANRConfig()Lcom/inmobi/media/core/config/models/CrashConfig$ANRConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/inmobi/media/core/config/models/CrashConfig$ANRConfig;->getAppExitReason()Lcom/inmobi/media/core/config/models/CrashConfig$AppExitReasonConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/inmobi/media/core/config/models/CrashConfig$AppExitReasonConfig;->getSamplingPercent()D

    move-result-wide v2

    .line 13
    iput-wide v2, v1, Lcom/inmobi/media/g80;->a:D

    .line 14
    iget-object v0, v0, Lcom/inmobi/media/sp;->b:Lcom/inmobi/media/lf;

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Lcom/inmobi/media/core/config/models/CrashConfig;->getEventConfig()Lcom/inmobi/media/bf;

    move-result-object v1

    .line 15
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 81
    iput-object v1, v0, Lcom/inmobi/media/lf;->h:Lcom/inmobi/media/bf;

    .line 82
    :cond_1
    sget-object v0, Lcom/inmobi/media/cn;->c:Lcom/inmobi/media/qd;

    if-eqz v0, :cond_2

    .line 83
    iput-object p1, v0, Lcom/inmobi/media/qd;->a:Lcom/inmobi/media/core/config/models/CrashConfig;

    :cond_2
    :goto_0
    return-void
.end method
