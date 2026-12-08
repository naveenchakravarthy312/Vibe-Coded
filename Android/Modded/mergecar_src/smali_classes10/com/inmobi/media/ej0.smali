.class public final Lcom/inmobi/media/ej0;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public a:Lcom/inmobi/media/zg0;

.field public b:I

.field public final synthetic c:Lcom/inmobi/media/zg0;

.field public final synthetic d:D

.field public final synthetic e:I

.field public final synthetic f:Lcom/inmobi/media/core/config/models/AdConfig$VastVideoConfig;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/zg0;DILcom/inmobi/media/core/config/models/AdConfig$VastVideoConfig;Lkotlin/coroutines/Continuation;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/ej0;->c:Lcom/inmobi/media/zg0;

    iput-wide p2, p0, Lcom/inmobi/media/ej0;->d:D

    iput p4, p0, Lcom/inmobi/media/ej0;->e:I

    iput-object p5, p0, Lcom/inmobi/media/ej0;->f:Lcom/inmobi/media/core/config/models/AdConfig$VastVideoConfig;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p6}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 7

    .line 1
    new-instance v0, Lcom/inmobi/media/ej0;

    iget-object v1, p0, Lcom/inmobi/media/ej0;->c:Lcom/inmobi/media/zg0;

    iget-wide v2, p0, Lcom/inmobi/media/ej0;->d:D

    iget v4, p0, Lcom/inmobi/media/ej0;->e:I

    iget-object v5, p0, Lcom/inmobi/media/ej0;->f:Lcom/inmobi/media/core/config/models/AdConfig$VastVideoConfig;

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/inmobi/media/ej0;-><init>(Lcom/inmobi/media/zg0;DILcom/inmobi/media/core/config/models/AdConfig$VastVideoConfig;Lkotlin/coroutines/Continuation;)V

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 1
    invoke-virtual {p0, p1, p2}, Lcom/inmobi/media/ej0;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/inmobi/media/ej0;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/inmobi/media/ej0;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 1
    iget v1, p0, Lcom/inmobi/media/ej0;->b:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    iget-object v0, p0, Lcom/inmobi/media/ej0;->a:Lcom/inmobi/media/zg0;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    iget-object v1, p0, Lcom/inmobi/media/ej0;->c:Lcom/inmobi/media/zg0;

    move p1, v2

    iget-wide v2, p0, Lcom/inmobi/media/ej0;->d:D

    iget v4, p0, Lcom/inmobi/media/ej0;->e:I

    iget-object v5, p0, Lcom/inmobi/media/ej0;->f:Lcom/inmobi/media/core/config/models/AdConfig$VastVideoConfig;

    iput-object v1, p0, Lcom/inmobi/media/ej0;->a:Lcom/inmobi/media/zg0;

    iput p1, p0, Lcom/inmobi/media/ej0;->b:I

    move-object v6, p0

    invoke-static/range {v1 .. v6}, Lcom/inmobi/media/gj0;->a(Lcom/inmobi/media/zg0;DILcom/inmobi/media/core/config/models/AdConfig$VastVideoConfig;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    move-object v0, v1

    :goto_0
    invoke-static {v0, p1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p1

    return-object p1
.end method
