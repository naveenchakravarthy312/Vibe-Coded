.class public abstract Lcom/inmobi/media/rq;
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
    iput-object p1, p0, Lcom/inmobi/media/rq;->b:Lcom/inmobi/media/e0;

    .line 3
    iput-object p2, p0, Lcom/inmobi/media/rq;->c:Lcom/inmobi/media/y3;

    .line 4
    iput-object p3, p0, Lcom/inmobi/media/rq;->d:Lcom/inmobi/ads/controllers/PublisherCallbacks;

    .line 5
    iput-object p4, p0, Lcom/inmobi/media/rq;->e:Lcom/inmobi/media/h;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/f0;->a:Lcom/inmobi/media/e0;

    .line 2
    iget-object v0, v0, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 3
    iget-object v0, v0, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_0

    .line 4
    const-string v1, "AUM-LoadingState"

    const-string v2, "Initialize Called"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 5
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/rq;->c:Lcom/inmobi/media/y3;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    move-object v0, p0

    check-cast v0, Lcom/inmobi/media/qv;

    .line 7
    iget-object v0, v0, Lcom/inmobi/media/qv;->j:Lcom/inmobi/media/tt;

    .line 8
    iget-object v0, v0, Lcom/inmobi/media/tt;->b:Lcom/inmobi/media/xt;

    .line 9
    iget-object v0, v0, Lcom/inmobi/media/xt;->c:Lcom/inmobi/media/o90;

    .line 10
    instance-of v1, v0, Lcom/inmobi/media/iu;

    if-eqz v1, :cond_1

    check-cast v0, Lcom/inmobi/media/iu;

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_3

    .line 11
    iget-object v1, v0, Lcom/inmobi/media/iu;->a:Lcom/inmobi/media/st;

    .line 12
    iget-object v1, v1, Lcom/inmobi/media/st;->a:Lcom/inmobi/media/e0;

    .line 13
    iget-object v1, v1, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 14
    iget-object v1, v1, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    if-eqz v1, :cond_2

    .line 15
    const-string v2, "NativeCreatedState"

    const-string v3, "Inflate Called"

    invoke-virtual {v1, v2, v3}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 16
    :cond_2
    new-instance v1, Lcom/inmobi/media/rv;

    iget-object v2, v0, Lcom/inmobi/media/iu;->a:Lcom/inmobi/media/st;

    iget-object v3, v0, Lcom/inmobi/media/iu;->b:Lcom/inmobi/media/xt;

    invoke-direct {v1, v2, v3}, Lcom/inmobi/media/rv;-><init>(Lcom/inmobi/media/st;Lcom/inmobi/media/xt;)V

    .line 17
    iget-object v2, v0, Lcom/inmobi/media/iu;->b:Lcom/inmobi/media/xt;

    invoke-virtual {v2, v1, v0}, Lcom/inmobi/media/r90;->a(Lcom/inmobi/media/o90;Lcom/inmobi/media/o90;)V

    :cond_3
    return-void
.end method

.method public final a(Lcom/inmobi/ads/InMobiAdRequestStatus;S)V
    .locals 9

    .line 18
    iget-object v0, p0, Lcom/inmobi/media/f0;->a:Lcom/inmobi/media/e0;

    .line 19
    iget-object v0, v0, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 20
    iget-object v0, v0, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_0

    .line 21
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "transitionToLoadFailedState "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "AUM-LoadingState"

    invoke-virtual {v0, v2, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 22
    :cond_0
    invoke-static {p2}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object p2

    const-string v0, "errorCode"

    invoke-static {v0, p2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p2

    const/4 v0, 0x1

    new-array v0, v0, [Lkotlin/Pair;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    invoke-static {v0}, Lkotlin/collections/MapsKt;->mutableMapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v3

    .line 25
    move-object p2, p0

    check-cast p2, Lcom/inmobi/media/qv;

    .line 26
    iget-object p2, p2, Lcom/inmobi/media/qv;->j:Lcom/inmobi/media/tt;

    .line 27
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 28
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 64
    iget-object p2, p2, Lcom/inmobi/media/tt;->a:Lcom/inmobi/media/st;

    .line 65
    iget-object p2, p2, Lcom/inmobi/media/st;->a:Lcom/inmobi/media/e0;

    .line 66
    iget-object p2, p2, Lcom/inmobi/media/e0;->b:Lcom/inmobi/media/n0;

    .line 67
    invoke-static {p2}, Lcom/inmobi/media/se0;->a(Lcom/inmobi/media/n0;)Ljava/util/Map;

    move-result-object p2

    invoke-interface {v3, p2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 68
    new-instance v2, Lcom/inmobi/media/nq;

    .line 71
    iget-object v5, p0, Lcom/inmobi/media/rq;->c:Lcom/inmobi/media/y3;

    .line 72
    iget-object v6, p0, Lcom/inmobi/media/rq;->b:Lcom/inmobi/media/e0;

    .line 73
    iget-object v7, p0, Lcom/inmobi/media/rq;->d:Lcom/inmobi/ads/controllers/PublisherCallbacks;

    .line 74
    iget-object v8, p0, Lcom/inmobi/media/rq;->e:Lcom/inmobi/media/h;

    move-object v4, p1

    .line 75
    invoke-direct/range {v2 .. v8}, Lcom/inmobi/media/nq;-><init>(Ljava/util/Map;Lcom/inmobi/ads/InMobiAdRequestStatus;Lcom/inmobi/media/y3;Lcom/inmobi/media/zj;Lcom/inmobi/ads/controllers/PublisherCallbacks;Lcom/inmobi/media/h;)V

    .line 83
    iget-object p1, p0, Lcom/inmobi/media/rq;->e:Lcom/inmobi/media/h;

    invoke-virtual {p1, v2, p0}, Lcom/inmobi/media/r90;->a(Lcom/inmobi/media/o90;Lcom/inmobi/media/o90;)V

    return-void
.end method

.method public final c()V
    .locals 0

    return-void
.end method

.method public final g()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/f0;->a:Lcom/inmobi/media/e0;

    .line 2
    iget-object v0, v0, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 3
    iget-object v0, v0, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_0

    .line 4
    const-string v1, "AUM-LoadingState"

    const-string v2, "onInternalLoadTimeout"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 5
    :cond_0
    invoke-static {}, Lcom/inmobi/media/hy;->a()Lcom/inmobi/media/ze;

    move-result-object v0

    if-nez v0, :cond_1

    const/16 v0, 0x85b

    goto :goto_0

    :cond_1
    const/16 v0, 0x89b

    .line 6
    :goto_0
    new-instance v1, Lcom/inmobi/ads/InMobiAdRequestStatus;

    sget-object v2, Lcom/inmobi/ads/InMobiAdRequestStatus$StatusCode;->INTERNAL_ERROR:Lcom/inmobi/ads/InMobiAdRequestStatus$StatusCode;

    invoke-direct {v1, v2}, Lcom/inmobi/ads/InMobiAdRequestStatus;-><init>(Lcom/inmobi/ads/InMobiAdRequestStatus$StatusCode;)V

    .line 7
    invoke-virtual {p0, v1, v0}, Lcom/inmobi/media/rq;->a(Lcom/inmobi/ads/InMobiAdRequestStatus;S)V

    return-void
.end method

.method public final j()V
    .locals 5

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/f0;->a:Lcom/inmobi/media/e0;

    .line 2
    iget-object v0, v0, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 3
    iget-object v0, v0, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_0

    .line 4
    const-string v1, "AUM-LoadingState"

    const-string v2, "onDestroy"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 5
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/rq;->e:Lcom/inmobi/media/h;

    new-instance v1, Lcom/inmobi/media/nd;

    move-object v2, p0

    check-cast v2, Lcom/inmobi/media/qv;

    .line 6
    iget-object v2, v2, Lcom/inmobi/media/qv;->j:Lcom/inmobi/media/tt;

    .line 7
    iget-object v3, p0, Lcom/inmobi/media/rq;->c:Lcom/inmobi/media/y3;

    iget-object v4, p0, Lcom/inmobi/media/rq;->b:Lcom/inmobi/media/e0;

    invoke-direct {v1, v2, v3, v4}, Lcom/inmobi/media/nd;-><init>(Lcom/inmobi/media/tt;Lcom/inmobi/media/y3;Lcom/inmobi/media/zj;)V

    invoke-virtual {v0, v1, p0}, Lcom/inmobi/media/r90;->a(Lcom/inmobi/media/o90;Lcom/inmobi/media/o90;)V

    return-void
.end method
