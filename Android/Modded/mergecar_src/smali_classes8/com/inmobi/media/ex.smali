.class public final Lcom/inmobi/media/ex;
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
    iput-object p1, p0, Lcom/inmobi/media/ex;->b:Lcom/inmobi/media/ix;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    .line 1
    new-instance p1, Lcom/inmobi/media/ex;

    iget-object v0, p0, Lcom/inmobi/media/ex;->b:Lcom/inmobi/media/ix;

    invoke-direct {p1, v0, p2}, Lcom/inmobi/media/ex;-><init>(Lcom/inmobi/media/ix;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 1
    new-instance p1, Lcom/inmobi/media/ex;

    iget-object v0, p0, Lcom/inmobi/media/ex;->b:Lcom/inmobi/media/ix;

    invoke-direct {p1, v0, p2}, Lcom/inmobi/media/ex;-><init>(Lcom/inmobi/media/ix;Lkotlin/coroutines/Continuation;)V

    .line 2
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/inmobi/media/ex;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 1
    iget v1, p0, Lcom/inmobi/media/ex;->a:I

    const-string v2, "NativeRenderedState"

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v3, :cond_0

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
    iget-object p1, p0, Lcom/inmobi/media/ex;->b:Lcom/inmobi/media/ix;

    .line 3
    iget-object p1, p1, Lcom/inmobi/media/f0;->a:Lcom/inmobi/media/e0;

    .line 4
    iget-object p1, p1, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 5
    iget-object p1, p1, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    if-eqz p1, :cond_2

    .line 6
    const-string v1, "MRC50 Tracking Started"

    invoke-virtual {p1, v2, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 7
    :cond_2
    iget-object p1, p0, Lcom/inmobi/media/ex;->b:Lcom/inmobi/media/ix;

    .line 8
    iget-object p1, p1, Lcom/inmobi/media/ix;->b:Lcom/inmobi/media/jx;

    .line 9
    iget-object p1, p1, Lcom/inmobi/media/jx;->k:Lkotlin/Lazy;

    .line 10
    invoke-interface {p1}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/inmobi/media/tv;

    .line 11
    iget-object p1, p1, Lcom/inmobi/media/tv;->a:Lcom/inmobi/media/ek;

    .line 12
    invoke-interface {p1}, Lcom/inmobi/media/ek;->a()Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    .line 13
    new-instance v1, Lcom/inmobi/media/dx;

    const/4 v4, 0x0

    invoke-direct {v1, v4}, Lcom/inmobi/media/dx;-><init>(Lkotlin/coroutines/Continuation;)V

    iput v3, p0, Lcom/inmobi/media/ex;->a:I

    invoke-static {p1, v1, p0}, Lkotlinx/coroutines/flow/FlowKt;->first(Lkotlinx/coroutines/flow/Flow;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    return-object v0

    .line 14
    :cond_3
    :goto_0
    iget-object p1, p0, Lcom/inmobi/media/ex;->b:Lcom/inmobi/media/ix;

    .line 15
    iget-object p1, p1, Lcom/inmobi/media/f0;->a:Lcom/inmobi/media/e0;

    .line 16
    iget-object p1, p1, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 17
    iget-object p1, p1, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    if-eqz p1, :cond_4

    .line 18
    const-string v0, "MRC50 Event Occurred"

    invoke-virtual {p1, v2, v0}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 19
    :cond_4
    iget-object p1, p0, Lcom/inmobi/media/ex;->b:Lcom/inmobi/media/ix;

    .line 20
    iget-object p1, p1, Lcom/inmobi/media/ix;->b:Lcom/inmobi/media/jx;

    .line 21
    iget-object v0, p1, Lcom/inmobi/media/jx;->b:Lcom/inmobi/media/r70;

    .line 22
    iput-boolean v3, v0, Lcom/inmobi/media/r70;->d:Z

    .line 23
    iget-object p1, p1, Lcom/inmobi/media/jx;->g:Lcom/inmobi/media/st;

    .line 24
    iget-object p1, p1, Lcom/inmobi/media/st;->f:Lkotlin/Lazy;

    .line 25
    invoke-interface {p1}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/inmobi/media/rt;

    .line 26
    iget-object p1, p1, Lcom/inmobi/media/rt;->a:Lcom/inmobi/media/n0;

    .line 27
    invoke-static {p1}, Lcom/inmobi/media/se0;->a(Lcom/inmobi/media/n0;)Ljava/util/Map;

    move-result-object p1

    .line 28
    const-string v0, "MRCViewable50Rendered"

    invoke-static {v0, p1}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    .line 29
    iget-object p1, p0, Lcom/inmobi/media/ex;->b:Lcom/inmobi/media/ix;

    .line 30
    iget-object p1, p1, Lcom/inmobi/media/ix;->b:Lcom/inmobi/media/jx;

    .line 31
    iget-object p1, p1, Lcom/inmobi/media/jx;->f:Lcom/inmobi/media/bu;

    .line 32
    iget-object p1, p1, Lcom/inmobi/media/bu;->b:Lcom/inmobi/media/zt;

    .line 33
    iget-object p1, p1, Lcom/inmobi/media/zt;->g:Lcom/inmobi/media/n90;

    .line 34
    sget-object v0, Lcom/inmobi/media/jy;->a:Lcom/inmobi/media/jy;

    invoke-virtual {p1, v0}, Lcom/inmobi/media/y6;->a(Lcom/inmobi/media/v7;)V

    .line 35
    iget-object p1, p0, Lcom/inmobi/media/ex;->b:Lcom/inmobi/media/ix;

    .line 36
    iget-object p1, p1, Lcom/inmobi/media/ix;->b:Lcom/inmobi/media/jx;

    .line 37
    iget-object p1, p1, Lcom/inmobi/media/jx;->k:Lkotlin/Lazy;

    .line 38
    invoke-interface {p1}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/inmobi/media/tv;

    .line 39
    iget-object p1, p1, Lcom/inmobi/media/tv;->a:Lcom/inmobi/media/ek;

    .line 40
    invoke-interface {p1}, Lcom/inmobi/media/ek;->destroy()V

    .line 41
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
