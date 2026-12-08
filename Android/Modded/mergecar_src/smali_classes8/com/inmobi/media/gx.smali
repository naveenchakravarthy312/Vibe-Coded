.class public final Lcom/inmobi/media/gx;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public a:I

.field public final synthetic b:Lcom/inmobi/media/ix;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/ix;Lkotlin/coroutines/Continuation;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/gx;->b:Lcom/inmobi/media/ix;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    .line 1
    new-instance p1, Lcom/inmobi/media/gx;

    iget-object v0, p0, Lcom/inmobi/media/gx;->b:Lcom/inmobi/media/ix;

    invoke-direct {p1, v0, p2}, Lcom/inmobi/media/gx;-><init>(Lcom/inmobi/media/ix;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 1
    new-instance p1, Lcom/inmobi/media/gx;

    iget-object v0, p0, Lcom/inmobi/media/gx;->b:Lcom/inmobi/media/ix;

    invoke-direct {p1, v0, p2}, Lcom/inmobi/media/gx;-><init>(Lcom/inmobi/media/ix;Lkotlin/coroutines/Continuation;)V

    .line 2
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/inmobi/media/gx;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 1
    iget v1, p0, Lcom/inmobi/media/gx;->a:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 2
    iget-object p1, p0, Lcom/inmobi/media/gx;->b:Lcom/inmobi/media/ix;

    .line 3
    iget-object p1, p1, Lcom/inmobi/media/f0;->a:Lcom/inmobi/media/e0;

    .line 4
    iget-object p1, p1, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 5
    iget-object p1, p1, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    if-eqz p1, :cond_2

    .line 6
    const-string v1, "NativeRenderedState"

    const-string v3, "Track Views Attached to Telemetry Started - waiting for window state change"

    invoke-virtual {p1, v1, v3}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 7
    :cond_2
    iget-object p1, p0, Lcom/inmobi/media/gx;->b:Lcom/inmobi/media/ix;

    .line 8
    iget-object p1, p1, Lcom/inmobi/media/ix;->b:Lcom/inmobi/media/jx;

    .line 9
    iget-object p1, p1, Lcom/inmobi/media/jx;->l:Lkotlin/Lazy;

    .line 10
    invoke-interface {p1}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/inmobi/media/jn0;

    .line 11
    iget-object p1, p1, Lcom/inmobi/media/jn0;->b:Lkotlinx/coroutines/flow/MutableStateFlow;

    .line 12
    new-instance v1, Lcom/inmobi/media/fx;

    const/4 v3, 0x0

    invoke-direct {v1, v3}, Lcom/inmobi/media/fx;-><init>(Lkotlin/coroutines/Continuation;)V

    iput v2, p0, Lcom/inmobi/media/gx;->a:I

    invoke-static {p1, v1, p0}, Lkotlinx/coroutines/flow/FlowKt;->first(Lkotlinx/coroutines/flow/Flow;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    return-object v0

    .line 13
    :cond_3
    :goto_0
    iget-object p1, p0, Lcom/inmobi/media/gx;->b:Lcom/inmobi/media/ix;

    .line 14
    iget-object p1, p1, Lcom/inmobi/media/ix;->b:Lcom/inmobi/media/jx;

    .line 15
    iget-object v0, p1, Lcom/inmobi/media/jx;->b:Lcom/inmobi/media/r70;

    .line 16
    iput-boolean v2, v0, Lcom/inmobi/media/r70;->b:Z

    .line 17
    iget-object p1, p1, Lcom/inmobi/media/jx;->f:Lcom/inmobi/media/bu;

    .line 18
    iget-object p1, p1, Lcom/inmobi/media/bu;->b:Lcom/inmobi/media/zt;

    .line 19
    iget-object p1, p1, Lcom/inmobi/media/zt;->e:Lcom/inmobi/media/n90;

    .line 20
    sget-object v0, Lcom/inmobi/media/jy;->a:Lcom/inmobi/media/jy;

    invoke-virtual {p1, v0}, Lcom/inmobi/media/y6;->a(Lcom/inmobi/media/v7;)V

    .line 21
    iget-object p1, p0, Lcom/inmobi/media/gx;->b:Lcom/inmobi/media/ix;

    .line 22
    iget-object v0, p1, Lcom/inmobi/media/ix;->b:Lcom/inmobi/media/jx;

    .line 23
    iget-object v0, v0, Lcom/inmobi/media/jx;->c:Lcom/inmobi/media/i30;

    .line 24
    iget-object p1, p1, Lcom/inmobi/media/f0;->a:Lcom/inmobi/media/e0;

    .line 25
    iget-object p1, p1, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 26
    iget-object p1, p1, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    .line 27
    invoke-static {v0, p1}, Lcom/inmobi/media/ku;->a(Lcom/inmobi/media/i30;Lcom/inmobi/media/bm;)V

    .line 28
    iget-object p1, p0, Lcom/inmobi/media/gx;->b:Lcom/inmobi/media/ix;

    .line 29
    iget-object p1, p1, Lcom/inmobi/media/f0;->a:Lcom/inmobi/media/e0;

    .line 30
    iget-object p1, p1, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 31
    iget-object p1, p1, Lcom/inmobi/media/u3;->d:Lcom/inmobi/media/i1;

    .line 32
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 33
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p1, Lcom/inmobi/media/i1;->e:J

    .line 34
    iget-object p1, p0, Lcom/inmobi/media/gx;->b:Lcom/inmobi/media/ix;

    .line 35
    iget-object p1, p1, Lcom/inmobi/media/ix;->b:Lcom/inmobi/media/jx;

    .line 36
    iget-object p1, p1, Lcom/inmobi/media/jx;->g:Lcom/inmobi/media/st;

    .line 37
    iget-object p1, p1, Lcom/inmobi/media/st;->f:Lkotlin/Lazy;

    .line 38
    invoke-interface {p1}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/inmobi/media/rt;

    .line 39
    iget-object v0, p0, Lcom/inmobi/media/gx;->b:Lcom/inmobi/media/ix;

    .line 40
    iget-object v0, v0, Lcom/inmobi/media/ix;->b:Lcom/inmobi/media/jx;

    .line 41
    iget-object v0, v0, Lcom/inmobi/media/jx;->c:Lcom/inmobi/media/i30;

    .line 42
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 43
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 44
    iget-object p1, p1, Lcom/inmobi/media/rt;->a:Lcom/inmobi/media/n0;

    invoke-static {p1}, Lcom/inmobi/media/se0;->a(Lcom/inmobi/media/n0;)Ljava/util/Map;

    move-result-object p1

    .line 46
    iget-object v1, v0, Lcom/inmobi/media/i30;->a:Lcom/inmobi/media/ads/nativeAd/InMobiNativeViewData;

    .line 47
    invoke-virtual {v1}, Lcom/inmobi/media/ads/nativeAd/InMobiNativeViewData;->getParentView$media_release()Landroid/view/ViewGroup;

    move-result-object v1

    .line 48
    invoke-static {v0}, Lcom/inmobi/media/ku;->a(Lcom/inmobi/media/i30;)Ljava/util/List;

    move-result-object v0

    .line 58
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v3, 0x0

    :cond_4
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lkotlin/Pair;

    invoke-virtual {v4}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/view/View;

    invoke-virtual {v4}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->shortValue()S

    move-result v4

    if-nez v5, :cond_5

    goto :goto_1

    .line 59
    :cond_5
    invoke-virtual {v5}, Landroid/view/View;->getVisibility()I

    move-result v6

    if-nez v6, :cond_4

    .line 60
    invoke-static {v5, v1}, Lcom/inmobi/media/gl0;->a(Landroid/view/View;Landroid/view/View;)Z

    move-result v5

    if-eqz v5, :cond_4

    shl-int v4, v2, v4

    or-int/2addr v3, v4

    goto :goto_1

    .line 61
    :cond_6
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "viewState"

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 63
    const-string v0, "ViewStateOnParentAttached"

    invoke-static {v0, p1}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    .line 64
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
