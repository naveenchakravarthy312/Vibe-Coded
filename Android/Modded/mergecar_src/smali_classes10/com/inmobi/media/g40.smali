.class public final Lcom/inmobi/media/g40;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic a:Lcom/android/billingclient/api/BillingResult;

.field public final synthetic b:Lkotlin/jvm/internal/Ref$BooleanRef;

.field public final synthetic c:Ljava/util/List;

.field public final synthetic d:Ljava/util/concurrent/atomic/AtomicInteger;

.field public final synthetic e:Lcom/inmobi/media/i40;

.field public final synthetic f:Lkotlin/jvm/functions/Function1;

.field public final synthetic g:Ljava/util/Map;


# direct methods
.method public constructor <init>(Lcom/android/billingclient/api/BillingResult;Lkotlin/jvm/internal/Ref$BooleanRef;Ljava/util/List;Ljava/util/concurrent/atomic/AtomicInteger;Lcom/inmobi/media/i40;Lkotlin/jvm/functions/Function1;Ljava/util/Map;Lkotlin/coroutines/Continuation;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/g40;->a:Lcom/android/billingclient/api/BillingResult;

    iput-object p2, p0, Lcom/inmobi/media/g40;->b:Lkotlin/jvm/internal/Ref$BooleanRef;

    iput-object p3, p0, Lcom/inmobi/media/g40;->c:Ljava/util/List;

    iput-object p4, p0, Lcom/inmobi/media/g40;->d:Ljava/util/concurrent/atomic/AtomicInteger;

    iput-object p5, p0, Lcom/inmobi/media/g40;->e:Lcom/inmobi/media/i40;

    iput-object p6, p0, Lcom/inmobi/media/g40;->f:Lkotlin/jvm/functions/Function1;

    iput-object p7, p0, Lcom/inmobi/media/g40;->g:Ljava/util/Map;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p8}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 9

    .line 1
    new-instance v0, Lcom/inmobi/media/g40;

    iget-object v1, p0, Lcom/inmobi/media/g40;->a:Lcom/android/billingclient/api/BillingResult;

    iget-object v2, p0, Lcom/inmobi/media/g40;->b:Lkotlin/jvm/internal/Ref$BooleanRef;

    iget-object v3, p0, Lcom/inmobi/media/g40;->c:Ljava/util/List;

    iget-object v4, p0, Lcom/inmobi/media/g40;->d:Ljava/util/concurrent/atomic/AtomicInteger;

    iget-object v5, p0, Lcom/inmobi/media/g40;->e:Lcom/inmobi/media/i40;

    iget-object v6, p0, Lcom/inmobi/media/g40;->f:Lkotlin/jvm/functions/Function1;

    iget-object v7, p0, Lcom/inmobi/media/g40;->g:Ljava/util/Map;

    move-object v8, p2

    invoke-direct/range {v0 .. v8}, Lcom/inmobi/media/g40;-><init>(Lcom/android/billingclient/api/BillingResult;Lkotlin/jvm/internal/Ref$BooleanRef;Ljava/util/List;Ljava/util/concurrent/atomic/AtomicInteger;Lcom/inmobi/media/i40;Lkotlin/jvm/functions/Function1;Ljava/util/Map;Lkotlin/coroutines/Continuation;)V

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 1
    invoke-virtual {p0, p1, p2}, Lcom/inmobi/media/g40;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/inmobi/media/g40;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/inmobi/media/g40;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 2
    iget-object p1, p0, Lcom/inmobi/media/g40;->a:Lcom/android/billingclient/api/BillingResult;

    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result p1

    if-eqz p1, :cond_0

    .line 3
    iget-object p1, p0, Lcom/inmobi/media/g40;->b:Lkotlin/jvm/internal/Ref$BooleanRef;

    const/4 v0, 0x1

    iput-boolean v0, p1, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    .line 5
    :cond_0
    iget-object p1, p0, Lcom/inmobi/media/g40;->c:Ljava/util/List;

    iget-object v0, p0, Lcom/inmobi/media/g40;->g:Ljava/util/Map;

    .line 105
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/billingclient/api/ProductDetails;

    .line 106
    invoke-virtual {v1}, Lcom/android/billingclient/api/ProductDetails;->getProductId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Lcom/android/billingclient/api/ProductDetails;->getProductType()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 108
    :cond_1
    iget-object p1, p0, Lcom/inmobi/media/g40;->d:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    move-result p1

    if-nez p1, :cond_4

    .line 109
    iget-object p1, p0, Lcom/inmobi/media/g40;->b:Lkotlin/jvm/internal/Ref$BooleanRef;

    iget-boolean p1, p1, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    if-eqz p1, :cond_2

    .line 110
    new-instance p1, Lcom/inmobi/media/t40;

    .line 112
    iget-object v0, p0, Lcom/inmobi/media/g40;->e:Lcom/inmobi/media/i40;

    .line 113
    iget-object v0, v0, Lcom/inmobi/media/i40;->b:Ljava/lang/String;

    const/16 v1, 0x981

    .line 114
    invoke-direct {p1, v1, v0}, Lcom/inmobi/media/t40;-><init>(SLjava/lang/String;)V

    .line 117
    invoke-static {p1}, Lcom/inmobi/media/y40;->a(Lcom/inmobi/media/x40;)V

    .line 119
    :cond_2
    iget-object p1, p0, Lcom/inmobi/media/g40;->f:Lkotlin/jvm/functions/Function1;

    iget-object v0, p0, Lcom/inmobi/media/g40;->b:Lkotlin/jvm/internal/Ref$BooleanRef;

    iget-boolean v0, v0, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    if-eqz v0, :cond_3

    const/4 v0, 0x0

    goto :goto_1

    :cond_3
    iget-object v0, p0, Lcom/inmobi/media/g40;->g:Ljava/util/Map;

    :goto_1
    invoke-interface {p1, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 121
    :cond_4
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
