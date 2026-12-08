.class public final Lcom/inmobi/media/w00;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public a:Lcom/inmobi/media/q00;

.field public b:I

.field public final synthetic c:Lcom/inmobi/media/y00;

.field public final synthetic d:Lcom/inmobi/media/l00;

.field public final synthetic e:Lkotlinx/coroutines/sync/Semaphore;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/y00;Lcom/inmobi/media/l00;Lkotlinx/coroutines/sync/Semaphore;Lkotlin/coroutines/Continuation;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/w00;->c:Lcom/inmobi/media/y00;

    iput-object p2, p0, Lcom/inmobi/media/w00;->d:Lcom/inmobi/media/l00;

    iput-object p3, p0, Lcom/inmobi/media/w00;->e:Lkotlinx/coroutines/sync/Semaphore;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 3

    .line 1
    new-instance p1, Lcom/inmobi/media/w00;

    iget-object v0, p0, Lcom/inmobi/media/w00;->c:Lcom/inmobi/media/y00;

    iget-object v1, p0, Lcom/inmobi/media/w00;->d:Lcom/inmobi/media/l00;

    iget-object v2, p0, Lcom/inmobi/media/w00;->e:Lkotlinx/coroutines/sync/Semaphore;

    invoke-direct {p1, v0, v1, v2, p2}, Lcom/inmobi/media/w00;-><init>(Lcom/inmobi/media/y00;Lcom/inmobi/media/l00;Lkotlinx/coroutines/sync/Semaphore;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 1
    invoke-virtual {p0, p1, p2}, Lcom/inmobi/media/w00;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/inmobi/media/w00;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/inmobi/media/w00;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 1
    iget v1, p0, Lcom/inmobi/media/w00;->b:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eqz v1, :cond_2

    if-eq v1, v3, :cond_1

    if-ne v1, v2, :cond_0

    :try_start_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    iget-object v1, p0, Lcom/inmobi/media/w00;->a:Lcom/inmobi/media/q00;

    :try_start_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :cond_2
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 3
    :try_start_2
    iget-object p1, p0, Lcom/inmobi/media/w00;->c:Lcom/inmobi/media/y00;

    .line 4
    iget-object v1, p1, Lcom/inmobi/media/y00;->b:Lcom/inmobi/media/q00;

    .line 5
    iget-object v4, p0, Lcom/inmobi/media/w00;->d:Lcom/inmobi/media/l00;

    iput-object v1, p0, Lcom/inmobi/media/w00;->a:Lcom/inmobi/media/q00;

    iput v3, p0, Lcom/inmobi/media/w00;->b:I

    invoke-virtual {p1, v4, p0}, Lcom/inmobi/media/y00;->a(Lcom/inmobi/media/l00;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    goto :goto_1

    :cond_3
    :goto_0
    check-cast p1, Lcom/inmobi/media/s00;

    const/4 v3, 0x0

    iput-object v3, p0, Lcom/inmobi/media/w00;->a:Lcom/inmobi/media/q00;

    iput v2, p0, Lcom/inmobi/media/w00;->b:I

    invoke-interface {v1, p1, p0}, Lcom/inmobi/media/q00;->a(Lcom/inmobi/media/s00;Lcom/inmobi/media/w00;)Ljava/lang/Object;

    move-result-object p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-ne p1, v0, :cond_4

    :goto_1
    return-object v0

    .line 7
    :cond_4
    :goto_2
    iget-object p1, p0, Lcom/inmobi/media/w00;->e:Lkotlinx/coroutines/sync/Semaphore;

    invoke-interface {p1}, Lkotlinx/coroutines/sync/Semaphore;->release()V

    .line 9
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    :catchall_0
    move-exception p1

    .line 10
    iget-object v0, p0, Lcom/inmobi/media/w00;->e:Lkotlinx/coroutines/sync/Semaphore;

    invoke-interface {v0}, Lkotlinx/coroutines/sync/Semaphore;->release()V

    throw p1
.end method
