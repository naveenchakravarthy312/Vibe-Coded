.class public final Lcom/inmobi/media/n3;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public a:I

.field public final synthetic b:Lcom/inmobi/media/r3;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/r3;Lkotlin/coroutines/Continuation;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/n3;->b:Lcom/inmobi/media/r3;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method

.method public static final a(Lcom/inmobi/media/r3;Lcom/inmobi/media/c1;)Lkotlin/Unit;
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lcom/inmobi/media/r3;->a(Lcom/inmobi/media/r3;Lcom/inmobi/media/c1;)V

    .line 2
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    .line 1
    new-instance p1, Lcom/inmobi/media/n3;

    iget-object v0, p0, Lcom/inmobi/media/n3;->b:Lcom/inmobi/media/r3;

    invoke-direct {p1, v0, p2}, Lcom/inmobi/media/n3;-><init>(Lcom/inmobi/media/r3;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 1
    new-instance p1, Lcom/inmobi/media/n3;

    iget-object v0, p0, Lcom/inmobi/media/n3;->b:Lcom/inmobi/media/r3;

    invoke-direct {p1, v0, p2}, Lcom/inmobi/media/n3;-><init>(Lcom/inmobi/media/r3;Lkotlin/coroutines/Continuation;)V

    .line 2
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/inmobi/media/n3;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    const-string v0, "doAdLoadWork: "

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 1
    iget v2, p0, Lcom/inmobi/media/n3;->a:I

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_1

    if-ne v2, v3, :cond_0

    :try_start_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Lcom/inmobi/media/e1; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 2
    new-instance p1, Lcom/inmobi/media/km0;

    iget-object v2, p0, Lcom/inmobi/media/n3;->b:Lcom/inmobi/media/r3;

    .line 3
    invoke-virtual {v2}, Lcom/inmobi/media/r3;->G()Lcom/inmobi/media/ay;

    move-result-object v2

    .line 4
    iget-object v5, p0, Lcom/inmobi/media/n3;->b:Lcom/inmobi/media/r3;

    .line 5
    iget-object v6, v5, Lcom/inmobi/media/r3;->j:Lcom/inmobi/media/bm;

    .line 6
    invoke-direct {p1, v2, v6}, Lcom/inmobi/media/km0;-><init>(Lcom/inmobi/media/ay;Lcom/inmobi/media/bm;)V

    .line 8
    :try_start_1
    new-instance v2, Lcom/inmobi/media/n3$$ExternalSyntheticLambda0;

    invoke-direct {v2, v5}, Lcom/inmobi/media/n3$$ExternalSyntheticLambda0;-><init>(Lcom/inmobi/media/r3;)V

    iput v3, p0, Lcom/inmobi/media/n3;->a:I

    invoke-virtual {p1, v2, p0}, Lcom/inmobi/media/x2;->a(Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_2

    return-object v1

    .line 9
    :cond_2
    :goto_0
    check-cast p1, Lcom/inmobi/media/ads/network/common/model/AdResponse;

    .line 15
    iget-object v1, p0, Lcom/inmobi/media/n3;->b:Lcom/inmobi/media/r3;

    .line 16
    iget-object v2, v1, Lcom/inmobi/media/r3;->j:Lcom/inmobi/media/bm;

    if-eqz v2, :cond_3

    .line 17
    iget-object v1, v1, Lcom/inmobi/media/r3;->m:Lcom/inmobi/media/b2;

    .line 18
    iget-object v5, v1, Lcom/inmobi/media/b2;->e:Ljava/lang/String;

    .line 19
    iget-object v1, v1, Lcom/inmobi/media/b2;->f:Ljava/lang/String;

    .line 20
    invoke-static {v5, v1, p1, v2}, Lcom/inmobi/media/j1;->a(Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/ads/network/common/model/AdResponse;Lcom/inmobi/media/bm;)V

    .line 27
    :cond_3
    iget-object v1, p0, Lcom/inmobi/media/n3;->b:Lcom/inmobi/media/r3;

    invoke-virtual {v1, p1}, Lcom/inmobi/media/r3;->a(Lcom/inmobi/media/ads/network/common/model/AdResponse;)V
    :try_end_1
    .catch Lcom/inmobi/media/e1; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    .line 36
    :try_start_2
    iget-object v1, p0, Lcom/inmobi/media/n3;->b:Lcom/inmobi/media/r3;

    .line 37
    iget-object v1, v1, Lcom/inmobi/media/r3;->j:Lcom/inmobi/media/bm;

    if-eqz v1, :cond_4

    .line 38
    const-string v2, "r3"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 39
    :cond_4
    sget-object v0, Lcom/inmobi/media/cn;->a:Lkotlin/Lazy;

    new-instance v0, Lcom/inmobi/media/e8;

    invoke-direct {v0, p1}, Lcom/inmobi/media/e8;-><init>(Ljava/lang/Throwable;)V

    invoke-static {v0}, Lcom/inmobi/media/cn;->a(Lcom/inmobi/media/e8;)V

    .line 40
    iget-object p1, p0, Lcom/inmobi/media/n3;->b:Lcom/inmobi/media/r3;

    .line 41
    const-string v0, "errorCode"

    const/16 v1, 0x93b

    invoke-static {v1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    new-array v1, v3, [Lkotlin/Pair;

    aput-object v0, v1, v4

    invoke-static {v1}, Lkotlin/collections/MapsKt;->mutableMapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v0

    .line 42
    invoke-virtual {p1, v0}, Lcom/inmobi/media/r3;->b(Ljava/util/Map;)V

    .line 45
    new-instance v0, Lcom/inmobi/ads/InMobiAdRequestStatus;

    sget-object v1, Lcom/inmobi/ads/InMobiAdRequestStatus$StatusCode;->INTERNAL_ERROR:Lcom/inmobi/ads/InMobiAdRequestStatus$StatusCode;

    invoke-direct {v0, v1}, Lcom/inmobi/ads/InMobiAdRequestStatus;-><init>(Lcom/inmobi/ads/InMobiAdRequestStatus$StatusCode;)V

    invoke-virtual {p1, v0, v4}, Lcom/inmobi/media/r3;->b(Lcom/inmobi/ads/InMobiAdRequestStatus;S)V

    goto :goto_1

    :catch_0
    move-exception p1

    .line 46
    iget-object v0, p0, Lcom/inmobi/media/n3;->b:Lcom/inmobi/media/r3;

    .line 47
    invoke-static {v0, p1}, Lcom/inmobi/media/r3;->a(Lcom/inmobi/media/r3;Lcom/inmobi/media/e1;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 35
    :goto_1
    iget-object p1, p0, Lcom/inmobi/media/n3;->b:Lcom/inmobi/media/r3;

    invoke-virtual {p1, v4}, Lcom/inmobi/media/r3;->b(B)V

    .line 48
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    :catchall_1
    move-exception p1

    .line 49
    iget-object v0, p0, Lcom/inmobi/media/n3;->b:Lcom/inmobi/media/r3;

    invoke-virtual {v0, v4}, Lcom/inmobi/media/r3;->b(B)V

    throw p1
.end method
