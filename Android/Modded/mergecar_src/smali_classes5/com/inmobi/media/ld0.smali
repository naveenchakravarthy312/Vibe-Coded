.class public final Lcom/inmobi/media/ld0;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public a:Lkotlinx/coroutines/sync/Mutex;

.field public b:Lcom/inmobi/media/pd0;

.field public c:Lcom/inmobi/media/oc0;

.field public d:I

.field public final synthetic e:Lcom/inmobi/media/pd0;

.field public final synthetic f:Lcom/inmobi/media/oc0;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/pd0;Lcom/inmobi/media/oc0;Lkotlin/coroutines/Continuation;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/ld0;->e:Lcom/inmobi/media/pd0;

    iput-object p2, p0, Lcom/inmobi/media/ld0;->f:Lcom/inmobi/media/oc0;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    .line 1
    new-instance p1, Lcom/inmobi/media/ld0;

    iget-object v0, p0, Lcom/inmobi/media/ld0;->e:Lcom/inmobi/media/pd0;

    iget-object v1, p0, Lcom/inmobi/media/ld0;->f:Lcom/inmobi/media/oc0;

    invoke-direct {p1, v0, v1, p2}, Lcom/inmobi/media/ld0;-><init>(Lcom/inmobi/media/pd0;Lcom/inmobi/media/oc0;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 1
    new-instance p1, Lcom/inmobi/media/ld0;

    iget-object v0, p0, Lcom/inmobi/media/ld0;->e:Lcom/inmobi/media/pd0;

    iget-object v1, p0, Lcom/inmobi/media/ld0;->f:Lcom/inmobi/media/oc0;

    invoke-direct {p1, v0, v1, p2}, Lcom/inmobi/media/ld0;-><init>(Lcom/inmobi/media/pd0;Lcom/inmobi/media/oc0;Lkotlin/coroutines/Continuation;)V

    .line 2
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/inmobi/media/ld0;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 1
    iget v1, p0, Lcom/inmobi/media/ld0;->d:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v1, :cond_2

    if-eq v1, v3, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_3

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    iget-object v1, p0, Lcom/inmobi/media/ld0;->c:Lcom/inmobi/media/oc0;

    iget-object v5, p0, Lcom/inmobi/media/ld0;->b:Lcom/inmobi/media/pd0;

    iget-object v6, p0, Lcom/inmobi/media/ld0;->a:Lkotlinx/coroutines/sync/Mutex;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 2
    iget-object v5, p0, Lcom/inmobi/media/ld0;->e:Lcom/inmobi/media/pd0;

    .line 3
    iget-object v6, v5, Lcom/inmobi/media/pd0;->b:Lkotlinx/coroutines/sync/Mutex;

    .line 4
    iget-object v1, p0, Lcom/inmobi/media/ld0;->f:Lcom/inmobi/media/oc0;

    .line 104
    iput-object v6, p0, Lcom/inmobi/media/ld0;->a:Lkotlinx/coroutines/sync/Mutex;

    iput-object v5, p0, Lcom/inmobi/media/ld0;->b:Lcom/inmobi/media/pd0;

    iput-object v1, p0, Lcom/inmobi/media/ld0;->c:Lcom/inmobi/media/oc0;

    iput v3, p0, Lcom/inmobi/media/ld0;->d:I

    invoke-interface {v6, v4, p0}, Lkotlinx/coroutines/sync/Mutex;->lock(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    goto :goto_2

    .line 105
    :cond_3
    :goto_0
    :try_start_0
    iget-object p1, v5, Lcom/inmobi/media/pd0;->c:Lcom/inmobi/media/jd0;

    .line 106
    sget-object v7, Lcom/inmobi/media/jd0;->c:Lcom/inmobi/media/jd0;

    if-ne p1, v7, :cond_4

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 209
    invoke-interface {v6, v4}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    return-object p1

    .line 210
    :cond_4
    :try_start_1
    iget-object p1, v5, Lcom/inmobi/media/pd0;->g:Ljava/util/LinkedHashSet;

    .line 211
    invoke-interface {p1, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 212
    iget-object p1, v5, Lcom/inmobi/media/pd0;->c:Lcom/inmobi/media/jd0;

    .line 213
    sget-object v1, Lcom/inmobi/media/jd0;->a:Lcom/inmobi/media/jd0;

    if-eq p1, v1, :cond_8

    .line 214
    iget-boolean p1, v5, Lcom/inmobi/media/pd0;->f:Z

    if-nez p1, :cond_5

    goto :goto_4

    .line 215
    :cond_5
    iget-boolean p1, v5, Lcom/inmobi/media/pd0;->e:Z

    if-eqz p1, :cond_6

    const/4 v3, 0x0

    goto :goto_1

    .line 216
    :cond_6
    iput-boolean v3, v5, Lcom/inmobi/media/pd0;->e:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 217
    :goto_1
    invoke-interface {v6, v4}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    if-eqz v3, :cond_7

    .line 218
    iget-object p1, p0, Lcom/inmobi/media/ld0;->e:Lcom/inmobi/media/pd0;

    iput-object v4, p0, Lcom/inmobi/media/ld0;->a:Lkotlinx/coroutines/sync/Mutex;

    iput-object v4, p0, Lcom/inmobi/media/ld0;->b:Lcom/inmobi/media/pd0;

    iput-object v4, p0, Lcom/inmobi/media/ld0;->c:Lcom/inmobi/media/oc0;

    iput v2, p0, Lcom/inmobi/media/ld0;->d:I

    .line 219
    invoke-virtual {p1, p0}, Lcom/inmobi/media/pd0;->a(Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_7

    :goto_2
    return-object v0

    .line 220
    :cond_7
    :goto_3
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 221
    :cond_8
    :goto_4
    :try_start_2
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 322
    invoke-interface {v6, v4}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    return-object p1

    :catchall_0
    move-exception p1

    invoke-interface {v6, v4}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    throw p1
.end method
