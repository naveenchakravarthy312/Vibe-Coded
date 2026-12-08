.class public final Lcom/inmobi/media/fv;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public a:I

.field public final synthetic b:Lcom/inmobi/media/rv;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/rv;Lkotlin/coroutines/Continuation;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/fv;->b:Lcom/inmobi/media/rv;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    .line 1
    new-instance p1, Lcom/inmobi/media/fv;

    iget-object v0, p0, Lcom/inmobi/media/fv;->b:Lcom/inmobi/media/rv;

    invoke-direct {p1, v0, p2}, Lcom/inmobi/media/fv;-><init>(Lcom/inmobi/media/rv;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 1
    new-instance p1, Lcom/inmobi/media/fv;

    iget-object v0, p0, Lcom/inmobi/media/fv;->b:Lcom/inmobi/media/rv;

    invoke-direct {p1, v0, p2}, Lcom/inmobi/media/fv;-><init>(Lcom/inmobi/media/rv;Lkotlin/coroutines/Continuation;)V

    .line 2
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/inmobi/media/fv;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 13

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 1
    iget v1, p0, Lcom/inmobi/media/fv;->a:I

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x1

    const-string v5, "NativeLoadingState"

    const/4 v6, 0x0

    if-eqz v1, :cond_3

    if-eq v1, v4, :cond_2

    if-eq v1, v3, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_6

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    :cond_2
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_0

    :cond_3
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 2
    iget-object p1, p0, Lcom/inmobi/media/fv;->b:Lcom/inmobi/media/rv;

    .line 3
    iget-object v1, p1, Lcom/inmobi/media/f0;->a:Lcom/inmobi/media/e0;

    .line 4
    iget-object v1, v1, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 5
    iget-object v1, v1, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    if-eqz v1, :cond_4

    .line 6
    const-string v7, "fireAdLoadCalledBeacons - firing ad load called beacons"

    invoke-virtual {v1, v5, v7}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 7
    :cond_4
    iget-object p1, p1, Lcom/inmobi/media/rv;->g:Lkotlin/Lazy;

    invoke-interface {p1}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/inmobi/media/n90;

    .line 8
    sget-object v1, Lcom/inmobi/media/jy;->a:Lcom/inmobi/media/jy;

    invoke-virtual {p1, v1}, Lcom/inmobi/media/y6;->a(Lcom/inmobi/media/v7;)V

    .line 9
    iget-object p1, p0, Lcom/inmobi/media/fv;->b:Lcom/inmobi/media/rv;

    iput v4, p0, Lcom/inmobi/media/fv;->a:I

    .line 10
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v1

    new-instance v4, Lcom/inmobi/media/gv;

    invoke-direct {v4, p1, v6}, Lcom/inmobi/media/gv;-><init>(Lcom/inmobi/media/rv;Lkotlin/coroutines/Continuation;)V

    invoke-static {v1, v4, p0}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_5

    goto/16 :goto_5

    .line 11
    :cond_5
    :goto_0
    sget-object p1, Lcom/inmobi/media/gz;->a:Lcom/inmobi/media/gz;

    iput v3, p0, Lcom/inmobi/media/fv;->a:I

    invoke-virtual {p1, p0}, Lcom/inmobi/media/gz;->a(Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_6

    goto :goto_5

    .line 13
    :cond_6
    :goto_1
    iget-object p1, p0, Lcom/inmobi/media/fv;->b:Lcom/inmobi/media/rv;

    .line 14
    iget-object v1, p1, Lcom/inmobi/media/rv;->b:Lcom/inmobi/media/st;

    .line 15
    iget-object v1, v1, Lcom/inmobi/media/st;->b:Lcom/inmobi/media/ads/network/inmobiJson/model/InMobiJsonResponse;

    .line 16
    invoke-virtual {v1}, Lcom/inmobi/media/ads/network/inmobiJson/model/InMobiJsonResponse;->getAssetsObject()Lcom/inmobi/media/ads/network/inmobiJson/model/JsonAssetObject;

    move-result-object v1

    if-eqz v1, :cond_7

    invoke-virtual {v1}, Lcom/inmobi/media/ads/network/inmobiJson/model/JsonAssetObject;->getMedia()Lcom/inmobi/media/ads/network/inmobiJson/model/NativeMedia;

    move-result-object v1

    goto :goto_2

    :cond_7
    move-object v1, v6

    .line 17
    :goto_2
    iget-object v3, p1, Lcom/inmobi/media/f0;->a:Lcom/inmobi/media/e0;

    if-nez v1, :cond_8

    .line 18
    iget-object p1, v3, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 19
    iget-object p1, p1, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    if-eqz p1, :cond_a

    .line 20
    const-string v1, "listenToVideoLoadAndErrorEvents - no media assets, skipping"

    invoke-virtual {p1, v5, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    .line 21
    :cond_8
    iget-object v1, v3, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 22
    iget-object v1, v1, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    if-eqz v1, :cond_9

    .line 23
    const-string v3, "listenToVideoLoadAndErrorEvents - media assets found, setting up listener"

    invoke-virtual {v1, v5, v3}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 24
    :cond_9
    iget-object v1, p1, Lcom/inmobi/media/rv;->b:Lcom/inmobi/media/st;

    .line 25
    iget-object v1, v1, Lcom/inmobi/media/st;->g:Lkotlin/Lazy;

    .line 26
    invoke-interface {v1}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/inmobi/media/xs;

    .line 27
    iget-object v1, v1, Lcom/inmobi/media/xs;->e:Lkotlinx/coroutines/flow/MutableSharedFlow;

    .line 28
    new-instance v3, Lcom/inmobi/media/lv;

    invoke-direct {v3, v1}, Lcom/inmobi/media/lv;-><init>(Lkotlinx/coroutines/flow/Flow;)V

    .line 29
    iget-object v7, p1, Lcom/inmobi/media/rv;->e:Lkotlinx/coroutines/CoroutineScope;

    .line 170
    new-instance v10, Lcom/inmobi/media/iv;

    invoke-direct {v10, v3, v6, p1}, Lcom/inmobi/media/iv;-><init>(Lcom/inmobi/media/lv;Lkotlin/coroutines/Continuation;Lcom/inmobi/media/rv;)V

    const/4 v11, 0x3

    const/4 v12, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-static/range {v7 .. v12}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 171
    :cond_a
    :goto_3
    iget-object p1, p0, Lcom/inmobi/media/fv;->b:Lcom/inmobi/media/rv;

    iput v2, p0, Lcom/inmobi/media/fv;->a:I

    .line 172
    new-instance v1, Lcom/inmobi/media/ov;

    invoke-direct {v1, p1, v6}, Lcom/inmobi/media/ov;-><init>(Lcom/inmobi/media/rv;Lkotlin/coroutines/Continuation;)V

    invoke-static {v1, p0}, Lkotlinx/coroutines/SupervisorKt;->supervisorScope(Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    if-ne p1, v1, :cond_b

    goto :goto_4

    :cond_b
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    :goto_4
    if-ne p1, v0, :cond_c

    :goto_5
    return-object v0

    .line 173
    :cond_c
    :goto_6
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
