.class public abstract Lcom/inmobi/media/og;
.super Lcom/inmobi/media/f0;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lcom/inmobi/media/o90;
.implements Lcom/inmobi/media/go;
.implements Lcom/inmobi/media/g;


# instance fields
.field public final b:Lcom/inmobi/media/e0;

.field public final c:Lcom/inmobi/media/y3;

.field public final d:Lcom/inmobi/ads/controllers/PublisherCallbacks;

.field public final e:Lcom/inmobi/media/h;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/e0;Lcom/inmobi/media/y3;Lcom/inmobi/media/vt;Lcom/inmobi/media/ot;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0, p1}, Lcom/inmobi/media/f0;-><init>(Lcom/inmobi/media/e0;)V

    .line 2
    iput-object p1, p0, Lcom/inmobi/media/og;->b:Lcom/inmobi/media/e0;

    .line 3
    iput-object p2, p0, Lcom/inmobi/media/og;->c:Lcom/inmobi/media/y3;

    .line 4
    iput-object p3, p0, Lcom/inmobi/media/og;->d:Lcom/inmobi/ads/controllers/PublisherCallbacks;

    .line 5
    iput-object p4, p0, Lcom/inmobi/media/og;->e:Lcom/inmobi/media/h;

    return-void
.end method


# virtual methods
.method public final c()V
    .locals 0

    return-void
.end method

.method public final g()V
    .locals 7

    .line 1
    new-instance v2, Lcom/inmobi/ads/InMobiAdRequestStatus;

    sget-object v0, Lcom/inmobi/ads/InMobiAdRequestStatus$StatusCode;->REQUEST_TIMED_OUT:Lcom/inmobi/ads/InMobiAdRequestStatus$StatusCode;

    invoke-direct {v2, v0}, Lcom/inmobi/ads/InMobiAdRequestStatus;-><init>(Lcom/inmobi/ads/InMobiAdRequestStatus$StatusCode;)V

    .line 2
    iget-object v0, p0, Lcom/inmobi/media/f0;->a:Lcom/inmobi/media/e0;

    .line 3
    iget-object v0, v0, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 4
    iget-object v0, v0, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_0

    .line 5
    const-string v1, "AUM-FetchedState"

    const-string v3, "transitionToLoadFailedState Called"

    invoke-virtual {v0, v1, v3}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const/16 v0, 0x85a

    .line 6
    invoke-static {v0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v0

    const-string v1, "errorCode"

    invoke-static {v1, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Lkotlin/Pair;

    const/4 v3, 0x0

    aput-object v0, v1, v3

    invoke-static {v1}, Lkotlin/collections/MapsKt;->mutableMapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v1

    .line 7
    new-instance v0, Lcom/inmobi/media/nq;

    .line 10
    iget-object v3, p0, Lcom/inmobi/media/og;->c:Lcom/inmobi/media/y3;

    .line 11
    iget-object v4, p0, Lcom/inmobi/media/og;->b:Lcom/inmobi/media/e0;

    .line 12
    iget-object v5, p0, Lcom/inmobi/media/og;->d:Lcom/inmobi/ads/controllers/PublisherCallbacks;

    .line 13
    iget-object v6, p0, Lcom/inmobi/media/og;->e:Lcom/inmobi/media/h;

    .line 14
    invoke-direct/range {v0 .. v6}, Lcom/inmobi/media/nq;-><init>(Ljava/util/Map;Lcom/inmobi/ads/InMobiAdRequestStatus;Lcom/inmobi/media/y3;Lcom/inmobi/media/zj;Lcom/inmobi/ads/controllers/PublisherCallbacks;Lcom/inmobi/media/h;)V

    .line 22
    iget-object v1, p0, Lcom/inmobi/media/og;->e:Lcom/inmobi/media/h;

    invoke-virtual {v1, v0, p0}, Lcom/inmobi/media/r90;->a(Lcom/inmobi/media/o90;Lcom/inmobi/media/o90;)V

    return-void
.end method

.method public final j()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/f0;->a:Lcom/inmobi/media/e0;

    .line 2
    iget-object v0, v0, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 3
    iget-object v0, v0, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_0

    .line 4
    const-string v1, "AUM-FetchedState"

    const-string v2, "onDestroy Called"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 5
    :cond_0
    new-instance v0, Lcom/inmobi/media/nd;

    iget-object v1, p0, Lcom/inmobi/media/og;->c:Lcom/inmobi/media/y3;

    iget-object v2, p0, Lcom/inmobi/media/og;->b:Lcom/inmobi/media/e0;

    const/4 v3, 0x0

    invoke-direct {v0, v3, v1, v2}, Lcom/inmobi/media/nd;-><init>(Lcom/inmobi/media/tt;Lcom/inmobi/media/y3;Lcom/inmobi/media/zj;)V

    .line 6
    iget-object v1, p0, Lcom/inmobi/media/og;->e:Lcom/inmobi/media/h;

    invoke-virtual {v1, v0, p0}, Lcom/inmobi/media/r90;->a(Lcom/inmobi/media/o90;Lcom/inmobi/media/o90;)V

    return-void
.end method
