.class public final Lcom/inmobi/media/pq;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public a:I

.field public final synthetic b:Lcom/inmobi/media/a;

.field public final synthetic c:Lcom/inmobi/media/qq;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/a;Lcom/inmobi/media/qq;Lkotlin/coroutines/Continuation;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/pq;->b:Lcom/inmobi/media/a;

    iput-object p2, p0, Lcom/inmobi/media/pq;->c:Lcom/inmobi/media/qq;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method

.method public static final a(Lcom/inmobi/media/qq;Lcom/inmobi/media/c1;)Lkotlin/Unit;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/inmobi/media/qq;->m:Lcom/inmobi/media/d1;

    .line 2
    invoke-virtual {p0, p1}, Lcom/inmobi/media/d1;->a(Lcom/inmobi/media/c1;)V

    .line 3
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    .line 1
    new-instance p1, Lcom/inmobi/media/pq;

    iget-object v0, p0, Lcom/inmobi/media/pq;->b:Lcom/inmobi/media/a;

    iget-object v1, p0, Lcom/inmobi/media/pq;->c:Lcom/inmobi/media/qq;

    invoke-direct {p1, v0, v1, p2}, Lcom/inmobi/media/pq;-><init>(Lcom/inmobi/media/a;Lcom/inmobi/media/qq;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 1
    new-instance p1, Lcom/inmobi/media/pq;

    iget-object v0, p0, Lcom/inmobi/media/pq;->b:Lcom/inmobi/media/a;

    iget-object v1, p0, Lcom/inmobi/media/pq;->c:Lcom/inmobi/media/qq;

    invoke-direct {p1, v0, v1, p2}, Lcom/inmobi/media/pq;-><init>(Lcom/inmobi/media/a;Lcom/inmobi/media/qq;Lkotlin/coroutines/Continuation;)V

    .line 2
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/inmobi/media/pq;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 1
    iget v1, p0, Lcom/inmobi/media/pq;->a:I

    const-string v2, "AUM-LoadResponseState"

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v3, :cond_0

    :try_start_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Lcom/inmobi/media/e1; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 3
    :try_start_1
    iget-object p1, p0, Lcom/inmobi/media/pq;->b:Lcom/inmobi/media/a;

    iget-object v1, p0, Lcom/inmobi/media/pq;->c:Lcom/inmobi/media/qq;

    new-instance v4, Lcom/inmobi/media/pq$$ExternalSyntheticLambda0;

    invoke-direct {v4, v1}, Lcom/inmobi/media/pq$$ExternalSyntheticLambda0;-><init>(Lcom/inmobi/media/qq;)V

    iput v3, p0, Lcom/inmobi/media/pq;->a:I

    invoke-virtual {p1, v4, p0}, Lcom/inmobi/media/x2;->a(Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    .line 4
    :cond_2
    :goto_0
    check-cast p1, Lcom/inmobi/media/ads/network/common/model/AdResponse;

    .line 11
    iget-object v0, p0, Lcom/inmobi/media/pq;->c:Lcom/inmobi/media/qq;

    .line 12
    iget-object v0, v0, Lcom/inmobi/media/k1;->a:Lcom/inmobi/media/v3;

    .line 13
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "native"

    .line 14
    iget-object v1, p0, Lcom/inmobi/media/pq;->c:Lcom/inmobi/media/qq;

    .line 15
    iget-object v4, v1, Lcom/inmobi/media/k1;->d:Lcom/inmobi/media/t20;

    .line 16
    iget-object v4, v4, Lcom/inmobi/media/t20;->h:Ljava/lang/String;

    .line 17
    iget-object v1, v1, Lcom/inmobi/media/k1;->e:Lcom/inmobi/media/bm;

    .line 18
    invoke-static {v0, v4, p1, v1}, Lcom/inmobi/media/j1;->a(Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/ads/network/common/model/AdResponse;Lcom/inmobi/media/bm;)V

    .line 25
    iget-object v0, p0, Lcom/inmobi/media/pq;->c:Lcom/inmobi/media/qq;

    .line 26
    iget-object v0, v0, Lcom/inmobi/media/k1;->e:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_3

    .line 27
    const-string v1, "AdResponse Parse Success"

    invoke-virtual {v0, v2, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 28
    :cond_3
    iget-object v0, p0, Lcom/inmobi/media/pq;->c:Lcom/inmobi/media/qq;

    invoke-virtual {v0, p1}, Lcom/inmobi/media/qq;->a(Lcom/inmobi/media/ads/network/common/model/AdResponse;)V
    :try_end_1
    .catch Lcom/inmobi/media/e1; {:try_start_1 .. :try_end_1} :catch_0

    goto/16 :goto_1

    :catch_0
    move-exception v0

    move-object p1, v0

    .line 30
    iget-object v0, p0, Lcom/inmobi/media/pq;->c:Lcom/inmobi/media/qq;

    .line 31
    iget-object v0, v0, Lcom/inmobi/media/k1;->e:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_4

    .line 32
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "AdResponse Parse Failure "

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 33
    :cond_4
    iget-object v0, p0, Lcom/inmobi/media/pq;->c:Lcom/inmobi/media/qq;

    .line 34
    iget-object v1, p1, Lcom/inmobi/media/e1;->b:Lcom/inmobi/media/b1;

    .line 35
    instance-of v2, v1, Lcom/inmobi/media/x80;

    const-string v4, "errorCode"

    const/4 v5, 0x0

    if-eqz v2, :cond_5

    .line 36
    iget-object v1, v0, Lcom/inmobi/media/k1;->g:Lcom/inmobi/media/s1;

    .line 37
    iget-object v6, v1, Lcom/inmobi/media/s1;->a:Lkotlinx/coroutines/CoroutineScope;

    .line 38
    new-instance v9, Lcom/inmobi/media/r1;

    const/4 v2, 0x0

    invoke-direct {v9, v1, v2}, Lcom/inmobi/media/r1;-><init>(Lcom/inmobi/media/s1;Lkotlin/coroutines/Continuation;)V

    const/4 v10, 0x3

    const/4 v11, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v6 .. v11}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 39
    iget-object p1, p1, Lcom/inmobi/media/e1;->a:Lcom/inmobi/ads/InMobiAdRequestStatus;

    .line 40
    invoke-static {v5}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    invoke-static {v4, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    new-array v2, v3, [Lkotlin/Pair;

    aput-object v1, v2, v5

    invoke-static {v2}, Lkotlin/collections/MapsKt;->mutableMapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/inmobi/media/qq;->a(Ljava/util/Map;Lcom/inmobi/ads/InMobiAdRequestStatus;)V

    goto :goto_1

    .line 41
    :cond_5
    instance-of v2, v1, Lcom/inmobi/media/jg;

    if-eqz v2, :cond_6

    .line 42
    check-cast v1, Lcom/inmobi/media/jg;

    .line 43
    iget-short v1, v1, Lcom/inmobi/media/jg;->a:S

    .line 44
    iget-object p1, p1, Lcom/inmobi/media/e1;->a:Lcom/inmobi/ads/InMobiAdRequestStatus;

    .line 45
    invoke-static {v1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    invoke-static {v4, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    new-array v2, v3, [Lkotlin/Pair;

    aput-object v1, v2, v5

    invoke-static {v2}, Lkotlin/collections/MapsKt;->mutableMapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/inmobi/media/qq;->a(Ljava/util/Map;Lcom/inmobi/ads/InMobiAdRequestStatus;)V

    goto :goto_1

    .line 46
    :cond_6
    instance-of v2, v1, Lcom/inmobi/media/kg;

    if-eqz v2, :cond_7

    .line 47
    check-cast v1, Lcom/inmobi/media/kg;

    .line 48
    iget v1, v1, Lcom/inmobi/media/kg;->a:I

    int-to-short v1, v1

    .line 49
    iget-object p1, p1, Lcom/inmobi/media/e1;->a:Lcom/inmobi/ads/InMobiAdRequestStatus;

    .line 50
    invoke-static {v1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    invoke-static {v4, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    new-array v2, v3, [Lkotlin/Pair;

    aput-object v1, v2, v5

    invoke-static {v2}, Lkotlin/collections/MapsKt;->mutableMapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/inmobi/media/qq;->a(Ljava/util/Map;Lcom/inmobi/ads/InMobiAdRequestStatus;)V

    goto :goto_1

    .line 51
    :cond_7
    instance-of v2, v1, Lcom/inmobi/media/v80;

    if-eqz v2, :cond_8

    .line 52
    check-cast v1, Lcom/inmobi/media/v80;

    .line 53
    iget-object v1, v1, Lcom/inmobi/media/v80;->a:Ljava/util/Map;

    .line 54
    iget-object p1, p1, Lcom/inmobi/media/e1;->a:Lcom/inmobi/ads/InMobiAdRequestStatus;

    .line 55
    invoke-virtual {v0, v1, p1}, Lcom/inmobi/media/qq;->a(Ljava/util/Map;Lcom/inmobi/ads/InMobiAdRequestStatus;)V

    .line 56
    :goto_1
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 57
    :cond_8
    new-instance p1, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p1}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p1
.end method
