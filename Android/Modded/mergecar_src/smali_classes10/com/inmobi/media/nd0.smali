.class public final Lcom/inmobi/media/nd0;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public a:Lkotlinx/coroutines/sync/Mutex;

.field public b:Lcom/inmobi/media/o20;

.field public c:Lcom/inmobi/media/pd0;

.field public d:I

.field public final synthetic e:Lcom/inmobi/media/pd0;

.field public final synthetic f:Lcom/inmobi/media/o20;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/pd0;Lcom/inmobi/media/o20;Lkotlin/coroutines/Continuation;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/nd0;->e:Lcom/inmobi/media/pd0;

    iput-object p2, p0, Lcom/inmobi/media/nd0;->f:Lcom/inmobi/media/o20;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    .line 1
    new-instance p1, Lcom/inmobi/media/nd0;

    iget-object v0, p0, Lcom/inmobi/media/nd0;->e:Lcom/inmobi/media/pd0;

    iget-object v1, p0, Lcom/inmobi/media/nd0;->f:Lcom/inmobi/media/o20;

    invoke-direct {p1, v0, v1, p2}, Lcom/inmobi/media/nd0;-><init>(Lcom/inmobi/media/pd0;Lcom/inmobi/media/o20;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 1
    new-instance p1, Lcom/inmobi/media/nd0;

    iget-object v0, p0, Lcom/inmobi/media/nd0;->e:Lcom/inmobi/media/pd0;

    iget-object v1, p0, Lcom/inmobi/media/nd0;->f:Lcom/inmobi/media/o20;

    invoke-direct {p1, v0, v1, p2}, Lcom/inmobi/media/nd0;-><init>(Lcom/inmobi/media/pd0;Lcom/inmobi/media/o20;Lkotlin/coroutines/Continuation;)V

    .line 2
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/inmobi/media/nd0;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 1
    iget v1, p0, Lcom/inmobi/media/nd0;->d:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v1, :cond_2

    if-eq v1, v3, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_2

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    iget-object v1, p0, Lcom/inmobi/media/nd0;->c:Lcom/inmobi/media/pd0;

    iget-object v5, p0, Lcom/inmobi/media/nd0;->b:Lcom/inmobi/media/o20;

    iget-object v6, p0, Lcom/inmobi/media/nd0;->a:Lkotlinx/coroutines/sync/Mutex;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 2
    iget-object v1, p0, Lcom/inmobi/media/nd0;->e:Lcom/inmobi/media/pd0;

    .line 3
    iget-object v6, v1, Lcom/inmobi/media/pd0;->b:Lkotlinx/coroutines/sync/Mutex;

    .line 4
    iget-object v5, p0, Lcom/inmobi/media/nd0;->f:Lcom/inmobi/media/o20;

    .line 69
    iput-object v6, p0, Lcom/inmobi/media/nd0;->a:Lkotlinx/coroutines/sync/Mutex;

    iput-object v5, p0, Lcom/inmobi/media/nd0;->b:Lcom/inmobi/media/o20;

    iput-object v1, p0, Lcom/inmobi/media/nd0;->c:Lcom/inmobi/media/pd0;

    iput v3, p0, Lcom/inmobi/media/nd0;->d:I

    invoke-interface {v6, v4, p0}, Lkotlinx/coroutines/sync/Mutex;->lock(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    goto :goto_1

    .line 70
    :cond_3
    :goto_0
    :try_start_0
    instance-of p1, v5, Lcom/inmobi/media/n20;

    if-eqz p1, :cond_4

    .line 71
    sget-object p1, Lcom/inmobi/media/jd0;->c:Lcom/inmobi/media/jd0;

    .line 72
    iput-object p1, v1, Lcom/inmobi/media/pd0;->c:Lcom/inmobi/media/jd0;

    .line 73
    iget-object p1, v1, Lcom/inmobi/media/pd0;->g:Ljava/util/LinkedHashSet;

    .line 74
    invoke-interface {p1}, Ljava/util/Set;->clear()V

    .line 75
    iget-object p1, v1, Lcom/inmobi/media/pd0;->h:Ljava/util/LinkedHashSet;

    .line 76
    invoke-interface {p1}, Ljava/util/Set;->clear()V

    .line 78
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 140
    invoke-interface {v6, v4}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    return-object p1

    .line 141
    :cond_4
    :try_start_1
    instance-of p1, v5, Lcom/inmobi/media/m20;

    if-eqz p1, :cond_9

    .line 142
    sget-object p1, Lcom/inmobi/media/jd0;->b:Lcom/inmobi/media/jd0;

    .line 143
    iput-object p1, v1, Lcom/inmobi/media/pd0;->c:Lcom/inmobi/media/jd0;

    .line 144
    check-cast v5, Lcom/inmobi/media/m20;

    .line 145
    iget-object p1, v5, Lcom/inmobi/media/m20;->a:Lcom/inmobi/media/fd0;

    .line 146
    iput-object p1, v1, Lcom/inmobi/media/pd0;->d:Lcom/inmobi/media/fd0;

    .line 147
    iget-boolean p1, v1, Lcom/inmobi/media/pd0;->f:Z

    if-eqz p1, :cond_8

    .line 148
    iget-object p1, v1, Lcom/inmobi/media/pd0;->g:Ljava/util/LinkedHashSet;

    .line 149
    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_5

    .line 150
    iget-object p1, v1, Lcom/inmobi/media/pd0;->h:Ljava/util/LinkedHashSet;

    .line 151
    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_5

    goto :goto_3

    .line 152
    :cond_5
    iget-boolean p1, v1, Lcom/inmobi/media/pd0;->e:Z

    if-eqz p1, :cond_6

    .line 153
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 207
    invoke-interface {v6, v4}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    return-object p1

    .line 208
    :cond_6
    :try_start_2
    iput-boolean v3, v1, Lcom/inmobi/media/pd0;->e:Z

    .line 209
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 259
    invoke-interface {v6, v4}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    .line 260
    iget-object p1, p0, Lcom/inmobi/media/nd0;->e:Lcom/inmobi/media/pd0;

    iput-object v4, p0, Lcom/inmobi/media/nd0;->a:Lkotlinx/coroutines/sync/Mutex;

    iput-object v4, p0, Lcom/inmobi/media/nd0;->b:Lcom/inmobi/media/o20;

    iput-object v4, p0, Lcom/inmobi/media/nd0;->c:Lcom/inmobi/media/pd0;

    iput v2, p0, Lcom/inmobi/media/nd0;->d:I

    .line 261
    invoke-virtual {p1, p0}, Lcom/inmobi/media/pd0;->a(Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_7

    :goto_1
    return-object v0

    .line 262
    :cond_7
    :goto_2
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 263
    :cond_8
    :goto_3
    :try_start_3
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 319
    invoke-interface {v6, v4}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    return-object p1

    .line 320
    :cond_9
    :try_start_4
    new-instance p1, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p1}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :catchall_0
    move-exception p1

    .line 388
    invoke-interface {v6, v4}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    throw p1
.end method
