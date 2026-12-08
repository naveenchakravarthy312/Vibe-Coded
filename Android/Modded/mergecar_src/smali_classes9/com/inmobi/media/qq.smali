.class public abstract Lcom/inmobi/media/qq;
.super Lcom/inmobi/media/k1;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lcom/inmobi/media/o90;
.implements Lcom/inmobi/media/go;
.implements Lcom/inmobi/media/g;


# instance fields
.field public final h:[B

.field public final i:Lcom/inmobi/media/u3;

.field public final j:Lcom/inmobi/media/y3;

.field public final k:Lcom/inmobi/ads/controllers/PublisherCallbacks;

.field public final l:Lcom/inmobi/media/h;

.field public final m:Lcom/inmobi/media/d1;

.field public final n:Lkotlinx/coroutines/CoroutineScope;


# direct methods
.method public constructor <init>([BLcom/inmobi/media/u3;Lcom/inmobi/media/y3;Lcom/inmobi/media/vt;Lcom/inmobi/media/ot;)V
    .locals 0

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0, p2}, Lcom/inmobi/media/k1;-><init>(Lcom/inmobi/media/u3;)V

    .line 2
    iput-object p1, p0, Lcom/inmobi/media/qq;->h:[B

    .line 3
    iput-object p2, p0, Lcom/inmobi/media/qq;->i:Lcom/inmobi/media/u3;

    .line 4
    iput-object p3, p0, Lcom/inmobi/media/qq;->j:Lcom/inmobi/media/y3;

    .line 5
    iput-object p4, p0, Lcom/inmobi/media/qq;->k:Lcom/inmobi/ads/controllers/PublisherCallbacks;

    .line 6
    iput-object p5, p0, Lcom/inmobi/media/qq;->l:Lcom/inmobi/media/h;

    .line 10
    new-instance p1, Lcom/inmobi/media/d1;

    .line 11
    iget-object p2, p0, Lcom/inmobi/media/k1;->f:Lcom/inmobi/media/i1;

    .line 12
    iget-object p3, p0, Lcom/inmobi/media/k1;->g:Lcom/inmobi/media/s1;

    .line 13
    invoke-direct {p1, p2, p3}, Lcom/inmobi/media/d1;-><init>(Lcom/inmobi/media/i1;Lcom/inmobi/media/s1;)V

    iput-object p1, p0, Lcom/inmobi/media/qq;->m:Lcom/inmobi/media/d1;

    .line 14
    iget-object p1, p0, Lcom/inmobi/media/k1;->b:Lkotlinx/coroutines/CoroutineScope;

    .line 15
    invoke-static {p1}, Lcom/inmobi/media/kc;->a(Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object p1

    iput-object p1, p0, Lcom/inmobi/media/qq;->n:Lkotlinx/coroutines/CoroutineScope;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 8

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/k1;->e:Lcom/inmobi/media/bm;

    const-string v1, "AUM-LoadResponseState"

    if-eqz v0, :cond_0

    .line 2
    const-string v2, "Initialize Called"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 3
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/qq;->h:[B

    if-eqz v0, :cond_2

    array-length v2, v0

    if-nez v2, :cond_1

    goto :goto_0

    .line 8
    :cond_1
    new-instance v1, Lcom/inmobi/media/a;

    .line 9
    iget-object v2, p0, Lcom/inmobi/media/k1;->d:Lcom/inmobi/media/t20;

    .line 10
    iget-wide v2, v2, Lcom/inmobi/media/t20;->a:J

    .line 11
    iget-object v4, p0, Lcom/inmobi/media/k1;->e:Lcom/inmobi/media/bm;

    .line 12
    invoke-direct {v1, v0, v2, v3, v4}, Lcom/inmobi/media/a;-><init>([BJLcom/inmobi/media/bm;)V

    .line 13
    iget-object v0, p0, Lcom/inmobi/media/qq;->j:Lcom/inmobi/media/y3;

    invoke-virtual {v0}, Lcom/inmobi/media/y3;->d()V

    .line 15
    iget-object v2, p0, Lcom/inmobi/media/qq;->n:Lkotlinx/coroutines/CoroutineScope;

    new-instance v5, Lcom/inmobi/media/pq;

    const/4 v0, 0x0

    invoke-direct {v5, v1, p0, v0}, Lcom/inmobi/media/pq;-><init>(Lcom/inmobi/media/a;Lcom/inmobi/media/qq;Lkotlin/coroutines/Continuation;)V

    const/4 v6, 0x3

    const/4 v7, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void

    .line 16
    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/inmobi/media/k1;->e:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_3

    .line 17
    const-string v2, "Empty response on Load"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 18
    :cond_3
    new-instance v0, Lcom/inmobi/ads/InMobiAdRequestStatus;

    sget-object v1, Lcom/inmobi/ads/InMobiAdRequestStatus$StatusCode;->INTERNAL_ERROR:Lcom/inmobi/ads/InMobiAdRequestStatus$StatusCode;

    invoke-direct {v0, v1}, Lcom/inmobi/ads/InMobiAdRequestStatus;-><init>(Lcom/inmobi/ads/InMobiAdRequestStatus$StatusCode;)V

    .line 19
    invoke-virtual {p0, v0}, Lcom/inmobi/media/qq;->a(Lcom/inmobi/ads/InMobiAdRequestStatus;)V

    return-void
.end method

.method public final a(Lcom/inmobi/ads/InMobiAdRequestStatus;)V
    .locals 9

    .line 38
    iget-object v0, p0, Lcom/inmobi/media/k1;->e:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_0

    .line 39
    const-string v1, "transitionToLoadDroppedState 2143"

    const-string v2, "AUM-LoadResponseState"

    invoke-virtual {v0, v2, v1}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 40
    :cond_0
    new-instance v3, Lcom/inmobi/media/lq;

    .line 44
    iget-object v6, p0, Lcom/inmobi/media/qq;->i:Lcom/inmobi/media/u3;

    .line 45
    iget-object v7, p0, Lcom/inmobi/media/qq;->k:Lcom/inmobi/ads/controllers/PublisherCallbacks;

    .line 46
    iget-object v8, p0, Lcom/inmobi/media/qq;->l:Lcom/inmobi/media/h;

    const/16 v4, 0x85f

    move-object v5, p1

    .line 47
    invoke-direct/range {v3 .. v8}, Lcom/inmobi/media/lq;-><init>(SLcom/inmobi/ads/InMobiAdRequestStatus;Lcom/inmobi/media/u3;Lcom/inmobi/ads/controllers/PublisherCallbacks;Lcom/inmobi/media/h;)V

    .line 55
    iget-object p1, p0, Lcom/inmobi/media/qq;->l:Lcom/inmobi/media/h;

    invoke-virtual {p1, v3, p0}, Lcom/inmobi/media/r90;->a(Lcom/inmobi/media/o90;Lcom/inmobi/media/o90;)V

    return-void
.end method

.method public abstract a(Lcom/inmobi/media/ads/network/common/model/AdResponse;)V
.end method

.method public final a(Ljava/util/Map;Lcom/inmobi/ads/InMobiAdRequestStatus;)V
    .locals 10

    .line 20
    iget-object v0, p0, Lcom/inmobi/media/k1;->e:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_0

    .line 21
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "transitionToLoadDroppedState "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "AUM-LoadResponseState"

    invoke-virtual {v0, v2, v1}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 22
    :cond_0
    new-instance v3, Lcom/inmobi/media/mg;

    .line 25
    iget-object v6, p0, Lcom/inmobi/media/qq;->j:Lcom/inmobi/media/y3;

    .line 26
    iget-object v7, p0, Lcom/inmobi/media/qq;->i:Lcom/inmobi/media/u3;

    .line 27
    iget-object v8, p0, Lcom/inmobi/media/qq;->k:Lcom/inmobi/ads/controllers/PublisherCallbacks;

    .line 28
    iget-object v9, p0, Lcom/inmobi/media/qq;->l:Lcom/inmobi/media/h;

    move-object v4, p1

    move-object v5, p2

    .line 29
    invoke-direct/range {v3 .. v9}, Lcom/inmobi/media/mg;-><init>(Ljava/util/Map;Lcom/inmobi/ads/InMobiAdRequestStatus;Lcom/inmobi/media/y3;Lcom/inmobi/media/u3;Lcom/inmobi/ads/controllers/PublisherCallbacks;Lcom/inmobi/media/h;)V

    .line 37
    iget-object p1, p0, Lcom/inmobi/media/qq;->l:Lcom/inmobi/media/h;

    invoke-virtual {p1, v3, p0}, Lcom/inmobi/media/r90;->a(Lcom/inmobi/media/o90;Lcom/inmobi/media/o90;)V

    return-void
.end method

.method public final c()V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/qq;->n:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {v0}, Lcom/inmobi/media/ba;->a(Lkotlinx/coroutines/CoroutineScope;)V

    return-void
.end method

.method public final g()V
    .locals 4

    .line 1
    new-instance v0, Lcom/inmobi/ads/InMobiAdRequestStatus;

    sget-object v1, Lcom/inmobi/ads/InMobiAdRequestStatus$StatusCode;->REQUEST_TIMED_OUT:Lcom/inmobi/ads/InMobiAdRequestStatus$StatusCode;

    invoke-direct {v0, v1}, Lcom/inmobi/ads/InMobiAdRequestStatus;-><init>(Lcom/inmobi/ads/InMobiAdRequestStatus$StatusCode;)V

    const/16 v1, 0x85a

    .line 2
    invoke-static {v1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    const-string v2, "errorCode"

    invoke-static {v2, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Lkotlin/Pair;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    invoke-static {v2}, Lkotlin/collections/MapsKt;->mutableMapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v1

    invoke-virtual {p0, v1, v0}, Lcom/inmobi/media/qq;->a(Ljava/util/Map;Lcom/inmobi/ads/InMobiAdRequestStatus;)V

    return-void
.end method

.method public final j()V
    .locals 5

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/k1;->e:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_0

    .line 2
    const-string v1, "AUM-LoadResponseState"

    const-string v2, "onDestroy"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 3
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/qq;->l:Lcom/inmobi/media/h;

    new-instance v1, Lcom/inmobi/media/nd;

    iget-object v2, p0, Lcom/inmobi/media/qq;->j:Lcom/inmobi/media/y3;

    iget-object v3, p0, Lcom/inmobi/media/qq;->i:Lcom/inmobi/media/u3;

    const/4 v4, 0x0

    invoke-direct {v1, v4, v2, v3}, Lcom/inmobi/media/nd;-><init>(Lcom/inmobi/media/tt;Lcom/inmobi/media/y3;Lcom/inmobi/media/zj;)V

    invoke-virtual {v0, v1, p0}, Lcom/inmobi/media/r90;->a(Lcom/inmobi/media/o90;Lcom/inmobi/media/o90;)V

    return-void
.end method
