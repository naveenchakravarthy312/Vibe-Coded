.class public final Lcom/inmobi/media/f1;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final a:Lcom/inmobi/media/u3;

.field public final b:Lcom/inmobi/media/d1;

.field public final c:Lcom/inmobi/media/v3;

.field public final d:Lcom/inmobi/media/core/config/models/AdConfig;

.field public final e:Lcom/inmobi/media/ze0;

.field public final f:Z


# direct methods
.method public constructor <init>(Lcom/inmobi/media/u3;Lcom/inmobi/media/zs;)V
    .locals 9

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/inmobi/media/f1;->a:Lcom/inmobi/media/u3;

    .line 6
    new-instance v0, Lcom/inmobi/media/d1;

    .line 7
    iget-object v1, p1, Lcom/inmobi/media/u3;->d:Lcom/inmobi/media/i1;

    .line 8
    iget-object v2, p1, Lcom/inmobi/media/u3;->f:Lcom/inmobi/media/s1;

    .line 9
    invoke-direct {v0, v1, v2}, Lcom/inmobi/media/d1;-><init>(Lcom/inmobi/media/i1;Lcom/inmobi/media/s1;)V

    iput-object v0, p0, Lcom/inmobi/media/f1;->b:Lcom/inmobi/media/d1;

    .line 10
    iget-object p1, p1, Lcom/inmobi/media/u3;->a:Lcom/inmobi/media/v3;

    .line 11
    iput-object p1, p0, Lcom/inmobi/media/f1;->c:Lcom/inmobi/media/v3;

    .line 12
    iget-object p1, p1, Lcom/inmobi/media/v3;->b:Lcom/inmobi/media/core/config/models/AdConfig;

    .line 13
    iput-object p1, p0, Lcom/inmobi/media/f1;->d:Lcom/inmobi/media/core/config/models/AdConfig;

    .line 15
    new-instance v0, Lcom/inmobi/media/ze0;

    .line 16
    iget-object v1, p2, Lcom/inmobi/media/zs;->d:Ljava/lang/Integer;

    const/16 v2, 0x3a98

    if-eqz v1, :cond_0

    .line 17
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    int-to-long v3, v1

    .line 18
    iget-object v1, p2, Lcom/inmobi/media/zs;->d:Ljava/lang/Integer;

    if-eqz v1, :cond_1

    .line 19
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    goto :goto_1

    :cond_1
    move v1, v2

    :goto_1
    int-to-long v5, v1

    .line 20
    iget-object p2, p2, Lcom/inmobi/media/zs;->d:Ljava/lang/Integer;

    if-eqz p2, :cond_2

    .line 21
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    :cond_2
    int-to-long v1, v2

    move-wide v7, v5

    move-wide v5, v1

    move-wide v1, v3

    move-wide v3, v7

    .line 22
    invoke-direct/range {v0 .. v6}, Lcom/inmobi/media/ze0;-><init>(JJJ)V

    iput-object v0, p0, Lcom/inmobi/media/f1;->e:Lcom/inmobi/media/ze0;

    .line 28
    invoke-virtual {p1}, Lcom/inmobi/media/core/config/models/AdConfig;->getApplyGzipReq()Z

    move-result p1

    iput-boolean p1, p0, Lcom/inmobi/media/f1;->f:Z

    return-void
.end method

.method public static final a(Lcom/inmobi/media/f1;Lcom/inmobi/media/c1;)Lkotlin/Unit;
    .locals 3

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 64
    iget-object v0, p0, Lcom/inmobi/media/f1;->a:Lcom/inmobi/media/u3;

    .line 65
    iget-object v0, v0, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_0

    .line 66
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "adFetchEvent "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "AdFetchManager"

    invoke-virtual {v0, v2, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 67
    :cond_0
    iget-object p0, p0, Lcom/inmobi/media/f1;->b:Lcom/inmobi/media/d1;

    invoke-virtual {p0, p1}, Lcom/inmobi/media/d1;->a(Lcom/inmobi/media/c1;)V

    .line 68
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method


# virtual methods
.method public final a(Lcom/inmobi/media/pg;)Ljava/lang/Object;
    .locals 11

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/f1;->a:Lcom/inmobi/media/u3;

    .line 2
    iget-object v0, v0, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_0

    .line 3
    const-string v1, "AdFetchManager"

    const-string v2, "fetchAd Called"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 4
    :cond_0
    new-instance v0, Lcom/inmobi/media/km0;

    .line 5
    new-instance v1, Lcom/inmobi/media/t1;

    .line 6
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 7
    iget-object v3, p0, Lcom/inmobi/media/f1;->c:Lcom/inmobi/media/v3;

    .line 8
    iget-object v3, v3, Lcom/inmobi/media/v3;->a:Lcom/inmobi/media/t20;

    move-object v4, v3

    .line 9
    iget-object v3, v4, Lcom/inmobi/media/t20;->d:Ljava/util/Map;

    .line 10
    iget-wide v4, v4, Lcom/inmobi/media/t20;->a:J

    .line 11
    iget-object v6, p0, Lcom/inmobi/media/f1;->a:Lcom/inmobi/media/u3;

    .line 12
    iget-object v6, v6, Lcom/inmobi/media/u3;->b:Landroid/content/Context;

    .line 13
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 28
    instance-of v6, v6, Landroid/app/Activity;

    if-eqz v6, :cond_1

    .line 29
    const-string v6, "activity"

    goto :goto_0

    .line 31
    :cond_1
    const-string v6, "others"

    .line 32
    :goto_0
    iget-object v7, p0, Lcom/inmobi/media/f1;->c:Lcom/inmobi/media/v3;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 34
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v8

    .line 35
    iget-object v7, p0, Lcom/inmobi/media/f1;->c:Lcom/inmobi/media/v3;

    .line 36
    iget-object v7, v7, Lcom/inmobi/media/v3;->a:Lcom/inmobi/media/t20;

    .line 37
    iget-object v9, v7, Lcom/inmobi/media/t20;->c:Ljava/lang/String;

    .line 38
    iget-object v7, p0, Lcom/inmobi/media/f1;->d:Lcom/inmobi/media/core/config/models/AdConfig;

    invoke-virtual {v7}, Lcom/inmobi/media/core/config/models/AdConfig;->getRendering()Lcom/inmobi/media/core/config/models/AdConfig$RenderingConfig;

    move-result-object v7

    invoke-virtual {v7}, Lcom/inmobi/media/core/config/models/AdConfig$RenderingConfig;->getEnablePubMuteControl()Z

    move-result v7

    if-eqz v7, :cond_2

    .line 39
    sget-boolean v7, Lcom/inmobi/media/k80;->h:Z

    if-eqz v7, :cond_2

    const/4 v7, 0x1

    goto :goto_1

    :cond_2
    const/4 v7, 0x0

    :goto_1
    move v10, v7

    .line 40
    const-string v7, "native"

    invoke-direct/range {v1 .. v10}, Lcom/inmobi/media/t1;-><init>(Ljava/lang/String;Ljava/util/Map;JLjava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Z)V

    .line 41
    new-instance v2, Lcom/inmobi/media/v1;

    .line 42
    iget-object v3, p0, Lcom/inmobi/media/f1;->d:Lcom/inmobi/media/core/config/models/AdConfig;

    invoke-virtual {v3}, Lcom/inmobi/media/core/config/models/AdConfig;->getUrl()Ljava/lang/String;

    move-result-object v3

    move-object v4, v1

    move-object v1, v2

    move-object v2, v3

    .line 43
    new-instance v3, Lcom/inmobi/media/kf0;

    iget-object v5, p0, Lcom/inmobi/media/f1;->d:Lcom/inmobi/media/core/config/models/AdConfig;

    invoke-virtual {v5}, Lcom/inmobi/media/core/config/models/Config;->getIncludeIdParams()Lcom/inmobi/media/gn;

    move-result-object v5

    invoke-direct {v3, v5}, Lcom/inmobi/media/kf0;-><init>(Lcom/inmobi/media/gn;)V

    .line 45
    iget-object v5, p0, Lcom/inmobi/media/f1;->e:Lcom/inmobi/media/ze0;

    .line 46
    iget-object v6, p0, Lcom/inmobi/media/f1;->a:Lcom/inmobi/media/u3;

    .line 47
    iget-object v6, v6, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    .line 48
    iget-boolean v7, p0, Lcom/inmobi/media/f1;->f:Z

    .line 49
    invoke-direct/range {v1 .. v7}, Lcom/inmobi/media/v1;-><init>(Ljava/lang/String;Lcom/inmobi/media/kf0;Lcom/inmobi/media/t1;Lcom/inmobi/media/ze0;Lcom/inmobi/media/bm;Z)V

    .line 56
    invoke-virtual {v1}, Lcom/inmobi/media/jm;->a()Lcom/inmobi/media/ay;

    move-result-object v1

    .line 57
    iget-object v2, p0, Lcom/inmobi/media/f1;->a:Lcom/inmobi/media/u3;

    .line 58
    iget-object v2, v2, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    .line 59
    invoke-direct {v0, v1, v2}, Lcom/inmobi/media/km0;-><init>(Lcom/inmobi/media/ay;Lcom/inmobi/media/bm;)V

    .line 63
    new-instance v1, Lcom/inmobi/media/f1$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/inmobi/media/f1$$ExternalSyntheticLambda0;-><init>(Lcom/inmobi/media/f1;)V

    invoke-virtual {v0, v1, p1}, Lcom/inmobi/media/x2;->a(Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
