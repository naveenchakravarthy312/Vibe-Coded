.class public abstract Lcom/inmobi/media/rg;
.super Lcom/inmobi/media/k1;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lcom/inmobi/media/o90;
.implements Lcom/inmobi/media/go;
.implements Lcom/inmobi/media/g;


# instance fields
.field public final h:Lcom/inmobi/media/u3;

.field public final i:Lcom/inmobi/media/h;

.field public final j:Lcom/inmobi/media/y3;

.field public final k:Lcom/inmobi/ads/controllers/PublisherCallbacks;

.field public final l:Lkotlinx/coroutines/CoroutineScope;

.field public final m:Lcom/inmobi/media/zs;

.field public final n:Lcom/inmobi/media/f1;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/u3;Lcom/inmobi/media/y3;Lcom/inmobi/media/ot;Lcom/inmobi/media/vt;)V
    .locals 1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0, p1}, Lcom/inmobi/media/k1;-><init>(Lcom/inmobi/media/u3;)V

    .line 2
    iput-object p1, p0, Lcom/inmobi/media/rg;->h:Lcom/inmobi/media/u3;

    .line 3
    iput-object p3, p0, Lcom/inmobi/media/rg;->i:Lcom/inmobi/media/h;

    .line 4
    iput-object p2, p0, Lcom/inmobi/media/rg;->j:Lcom/inmobi/media/y3;

    .line 5
    iput-object p4, p0, Lcom/inmobi/media/rg;->k:Lcom/inmobi/ads/controllers/PublisherCallbacks;

    .line 6
    iget-object p2, p0, Lcom/inmobi/media/k1;->b:Lkotlinx/coroutines/CoroutineScope;

    .line 7
    invoke-static {p2}, Lcom/inmobi/media/kc;->a(Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object p2

    iput-object p2, p0, Lcom/inmobi/media/rg;->l:Lkotlinx/coroutines/CoroutineScope;

    .line 8
    iget-object p2, p0, Lcom/inmobi/media/k1;->c:Lcom/inmobi/media/core/config/models/AdConfig;

    .line 9
    invoke-virtual {p2}, Lcom/inmobi/media/core/config/models/AdConfig;->getTimeouts()Lcom/inmobi/unification/sdk/model/initialization/TimeoutConfigurations;

    move-result-object p2

    invoke-virtual {p2}, Lcom/inmobi/unification/sdk/model/initialization/TimeoutConfigurations;->a0()Lcom/inmobi/unification/sdk/model/initialization/TimeoutConfigurations$MediationConfig;

    move-result-object p2

    .line 10
    iget-object p3, p0, Lcom/inmobi/media/k1;->d:Lcom/inmobi/media/t20;

    .line 11
    iget-object p3, p3, Lcom/inmobi/media/t20;->h:Ljava/lang/String;

    .line 12
    iget-object p4, p0, Lcom/inmobi/media/k1;->a:Lcom/inmobi/media/v3;

    .line 13
    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 14
    sget-object p4, Lcom/inmobi/media/l80;->b:Ljava/lang/String;

    .line 15
    const-string v0, "native"

    invoke-static {p2, p3, v0, p4}, Lcom/inmobi/media/ys;->a(Lcom/inmobi/unification/sdk/model/initialization/TimeoutConfigurations$MediationConfig;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/inmobi/media/zs;

    move-result-object p2

    iput-object p2, p0, Lcom/inmobi/media/rg;->m:Lcom/inmobi/media/zs;

    .line 23
    new-instance p3, Lcom/inmobi/media/f1;

    invoke-direct {p3, p1, p2}, Lcom/inmobi/media/f1;-><init>(Lcom/inmobi/media/u3;Lcom/inmobi/media/zs;)V

    iput-object p3, p0, Lcom/inmobi/media/rg;->n:Lcom/inmobi/media/f1;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 7

    .line 36
    iget-object v0, p0, Lcom/inmobi/media/k1;->e:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_0

    .line 37
    const-string v1, "AUM-FetchingState"

    const-string v2, "Initialize Called"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 38
    :cond_0
    invoke-static {}, Lcom/inmobi/media/jf0;->b()V

    .line 39
    iget-object v0, p0, Lcom/inmobi/media/rg;->j:Lcom/inmobi/media/y3;

    invoke-virtual {v0}, Lcom/inmobi/media/y3;->b()V

    .line 41
    iget-object v1, p0, Lcom/inmobi/media/rg;->l:Lkotlinx/coroutines/CoroutineScope;

    new-instance v4, Lcom/inmobi/media/qg;

    const/4 v0, 0x0

    invoke-direct {v4, p0, v0}, Lcom/inmobi/media/qg;-><init>(Lcom/inmobi/media/rg;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final a(Lcom/inmobi/ads/InMobiAdRequestStatus;S)V
    .locals 2

    .line 60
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

    move-result-object p2

    invoke-virtual {p0, p2, p1}, Lcom/inmobi/media/rg;->a(Ljava/util/Map;Lcom/inmobi/ads/InMobiAdRequestStatus;)V

    return-void
.end method

.method public abstract a(Lcom/inmobi/media/ads/network/common/model/AdResponse;)V
.end method

.method public final a(Lcom/inmobi/media/e1;)V
    .locals 7

    .line 1
    iget-object v0, p1, Lcom/inmobi/media/e1;->b:Lcom/inmobi/media/b1;

    .line 2
    iget-object v1, p1, Lcom/inmobi/media/e1;->a:Lcom/inmobi/ads/InMobiAdRequestStatus;

    .line 3
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "[AdFlow] Fetch Failure: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " with status: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 4
    iget-object v0, p1, Lcom/inmobi/media/e1;->b:Lcom/inmobi/media/b1;

    .line 5
    instance-of v1, v0, Lcom/inmobi/media/x80;

    if-eqz v1, :cond_0

    .line 6
    iget-object v0, p0, Lcom/inmobi/media/k1;->g:Lcom/inmobi/media/s1;

    .line 7
    iget-object v1, v0, Lcom/inmobi/media/s1;->a:Lkotlinx/coroutines/CoroutineScope;

    .line 8
    new-instance v4, Lcom/inmobi/media/r1;

    const/4 v2, 0x0

    invoke-direct {v4, v0, v2}, Lcom/inmobi/media/r1;-><init>(Lcom/inmobi/media/s1;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 9
    iget-object v0, p1, Lcom/inmobi/media/e1;->b:Lcom/inmobi/media/b1;

    .line 10
    check-cast v0, Lcom/inmobi/media/x80;

    .line 11
    iget-short v0, v0, Lcom/inmobi/media/x80;->a:S

    .line 12
    iget-object p1, p1, Lcom/inmobi/media/e1;->a:Lcom/inmobi/ads/InMobiAdRequestStatus;

    .line 13
    invoke-virtual {p0, p1, v0}, Lcom/inmobi/media/rg;->a(Lcom/inmobi/ads/InMobiAdRequestStatus;S)V

    return-void

    .line 16
    :cond_0
    instance-of v1, v0, Lcom/inmobi/media/jg;

    if-eqz v1, :cond_1

    .line 17
    check-cast v0, Lcom/inmobi/media/jg;

    .line 18
    iget-short v0, v0, Lcom/inmobi/media/jg;->a:S

    .line 19
    iget-object p1, p1, Lcom/inmobi/media/e1;->a:Lcom/inmobi/ads/InMobiAdRequestStatus;

    .line 20
    invoke-virtual {p0, p1, v0}, Lcom/inmobi/media/rg;->a(Lcom/inmobi/ads/InMobiAdRequestStatus;S)V

    return-void

    .line 23
    :cond_1
    instance-of v1, v0, Lcom/inmobi/media/kg;

    if-eqz v1, :cond_2

    .line 24
    check-cast v0, Lcom/inmobi/media/kg;

    .line 25
    iget v0, v0, Lcom/inmobi/media/kg;->a:I

    int-to-short v0, v0

    .line 26
    iget-object p1, p1, Lcom/inmobi/media/e1;->a:Lcom/inmobi/ads/InMobiAdRequestStatus;

    .line 27
    invoke-virtual {p0, p1, v0}, Lcom/inmobi/media/rg;->a(Lcom/inmobi/ads/InMobiAdRequestStatus;S)V

    return-void

    .line 30
    :cond_2
    instance-of v1, v0, Lcom/inmobi/media/v80;

    if-eqz v1, :cond_3

    .line 31
    check-cast v0, Lcom/inmobi/media/v80;

    .line 32
    iget-object v0, v0, Lcom/inmobi/media/v80;->a:Ljava/util/Map;

    .line 33
    iget-object p1, p1, Lcom/inmobi/media/e1;->a:Lcom/inmobi/ads/InMobiAdRequestStatus;

    .line 34
    invoke-virtual {p0, v0, p1}, Lcom/inmobi/media/rg;->a(Ljava/util/Map;Lcom/inmobi/ads/InMobiAdRequestStatus;)V

    return-void

    .line 35
    :cond_3
    new-instance p1, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p1}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p1
.end method

.method public final a(Ljava/util/Map;Lcom/inmobi/ads/InMobiAdRequestStatus;)V
    .locals 10

    .line 42
    iget-object v0, p0, Lcom/inmobi/media/k1;->e:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_0

    .line 43
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "transitionToFetchFailedState "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "AUM-FetchingState"

    invoke-virtual {v0, v2, v1}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 44
    :cond_0
    new-instance v3, Lcom/inmobi/media/mg;

    .line 47
    iget-object v6, p0, Lcom/inmobi/media/rg;->j:Lcom/inmobi/media/y3;

    .line 48
    iget-object v7, p0, Lcom/inmobi/media/rg;->h:Lcom/inmobi/media/u3;

    .line 49
    iget-object v8, p0, Lcom/inmobi/media/rg;->k:Lcom/inmobi/ads/controllers/PublisherCallbacks;

    .line 50
    iget-object v9, p0, Lcom/inmobi/media/rg;->i:Lcom/inmobi/media/h;

    move-object v4, p1

    move-object v5, p2

    .line 51
    invoke-direct/range {v3 .. v9}, Lcom/inmobi/media/mg;-><init>(Ljava/util/Map;Lcom/inmobi/ads/InMobiAdRequestStatus;Lcom/inmobi/media/y3;Lcom/inmobi/media/u3;Lcom/inmobi/ads/controllers/PublisherCallbacks;Lcom/inmobi/media/h;)V

    .line 59
    iget-object p1, p0, Lcom/inmobi/media/rg;->i:Lcom/inmobi/media/h;

    invoke-virtual {p1, v3, p0}, Lcom/inmobi/media/r90;->a(Lcom/inmobi/media/o90;Lcom/inmobi/media/o90;)V

    return-void
.end method

.method public final c()V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/rg;->l:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {v0}, Lcom/inmobi/media/ba;->a(Lkotlinx/coroutines/CoroutineScope;)V

    return-void
.end method

.method public final g()V
    .locals 2

    .line 1
    new-instance v0, Lcom/inmobi/ads/InMobiAdRequestStatus;

    sget-object v1, Lcom/inmobi/ads/InMobiAdRequestStatus$StatusCode;->REQUEST_TIMED_OUT:Lcom/inmobi/ads/InMobiAdRequestStatus$StatusCode;

    invoke-direct {v0, v1}, Lcom/inmobi/ads/InMobiAdRequestStatus;-><init>(Lcom/inmobi/ads/InMobiAdRequestStatus$StatusCode;)V

    const/16 v1, 0x85a

    .line 2
    invoke-virtual {p0, v0, v1}, Lcom/inmobi/media/rg;->a(Lcom/inmobi/ads/InMobiAdRequestStatus;S)V

    return-void
.end method

.method public final j()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/rg;->i:Lcom/inmobi/media/h;

    new-instance v1, Lcom/inmobi/media/nd;

    iget-object v2, p0, Lcom/inmobi/media/rg;->h:Lcom/inmobi/media/u3;

    invoke-direct {v1, v2}, Lcom/inmobi/media/nd;-><init>(Lcom/inmobi/media/zj;)V

    invoke-virtual {v0, v1, p0}, Lcom/inmobi/media/r90;->a(Lcom/inmobi/media/o90;Lcom/inmobi/media/o90;)V

    return-void
.end method
