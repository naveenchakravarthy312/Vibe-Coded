.class public abstract Lcom/inmobi/media/l7;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lcom/inmobi/media/ek;


# instance fields
.field public final a:Lkotlinx/coroutines/CoroutineScope;

.field public final b:Lcom/inmobi/media/il0;

.field public final c:Lkotlinx/coroutines/flow/Flow;

.field public final d:Lkotlinx/coroutines/sync/Mutex;

.field public final e:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public f:Lkotlinx/coroutines/Job;

.field public final g:Lcom/inmobi/media/tx;


# direct methods
.method public constructor <init>(Lkotlinx/coroutines/CoroutineScope;Lcom/inmobi/media/fl0;Lcom/inmobi/media/il0;Lkotlinx/coroutines/flow/Flow;)V
    .locals 1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/inmobi/media/l7;->a:Lkotlinx/coroutines/CoroutineScope;

    .line 4
    iput-object p3, p0, Lcom/inmobi/media/l7;->b:Lcom/inmobi/media/il0;

    .line 5
    iput-object p4, p0, Lcom/inmobi/media/l7;->c:Lkotlinx/coroutines/flow/Flow;

    const/4 p3, 0x1

    const/4 p4, 0x0

    const/4 v0, 0x0

    .line 10
    invoke-static {v0, p3, p4}, Lkotlinx/coroutines/sync/MutexKt;->Mutex$default(ZILjava/lang/Object;)Lkotlinx/coroutines/sync/Mutex;

    move-result-object p3

    iput-object p3, p0, Lcom/inmobi/media/l7;->d:Lkotlinx/coroutines/sync/Mutex;

    .line 11
    new-instance p3, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {p3, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p3, p0, Lcom/inmobi/media/l7;->e:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 14
    new-instance p3, Lcom/inmobi/media/tx;

    invoke-direct {p3, p1, p2}, Lcom/inmobi/media/tx;-><init>(Lkotlinx/coroutines/CoroutineScope;Lcom/inmobi/media/fl0;)V

    iput-object p3, p0, Lcom/inmobi/media/l7;->g:Lcom/inmobi/media/tx;

    return-void
.end method

.method public static final a(Lcom/inmobi/media/l7;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;
    .locals 5

    .line 1
    instance-of v0, p1, Lcom/inmobi/media/h7;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lcom/inmobi/media/h7;

    iget v1, v0, Lcom/inmobi/media/h7;->d:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/inmobi/media/h7;->d:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/inmobi/media/h7;

    invoke-direct {v0, p0, p1}, Lcom/inmobi/media/h7;-><init>(Lcom/inmobi/media/l7;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)V

    :goto_0
    iget-object p1, v0, Lcom/inmobi/media/h7;->b:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 145
    iget v2, v0, Lcom/inmobi/media/h7;->d:I

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object v0, v0, Lcom/inmobi/media/h7;->a:Lkotlinx/coroutines/sync/Mutex;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 146
    iget-object p1, p0, Lcom/inmobi/media/l7;->d:Lkotlinx/coroutines/sync/Mutex;

    .line 194
    iput-object p1, v0, Lcom/inmobi/media/h7;->a:Lkotlinx/coroutines/sync/Mutex;

    iput v3, v0, Lcom/inmobi/media/h7;->d:I

    invoke-interface {p1, v4, v0}, Lkotlinx/coroutines/sync/Mutex;->lock(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v1, :cond_3

    return-object v1

    :cond_3
    move-object v0, p1

    .line 195
    :goto_1
    :try_start_0
    invoke-virtual {p0}, Lcom/inmobi/media/l7;->b()Lcom/inmobi/media/ml0;

    move-result-object p1

    .line 196
    iget-object v1, p1, Lcom/inmobi/media/ml0;->a:Lcom/inmobi/media/d20;

    invoke-virtual {v1}, Lcom/inmobi/media/d20;->b()V

    .line 197
    iget-object v1, p1, Lcom/inmobi/media/ml0;->d:Lcom/inmobi/media/nl0;

    .line 198
    iget-object v1, v1, Lcom/inmobi/media/nl0;->a:Lkotlinx/coroutines/Job;

    .line 199
    invoke-static {v1}, Lcom/inmobi/media/hg;->a(Lkotlinx/coroutines/Job;)V

    .line 200
    iget-object v1, p1, Lcom/inmobi/media/ml0;->d:Lcom/inmobi/media/nl0;

    .line 201
    iput-object v4, v1, Lcom/inmobi/media/nl0;->a:Lkotlinx/coroutines/Job;

    .line 202
    iget-object v1, p1, Lcom/inmobi/media/ml0;->e:Lkotlinx/coroutines/Job;

    invoke-static {v1}, Lcom/inmobi/media/hg;->a(Lkotlinx/coroutines/Job;)V

    .line 203
    iput-object v4, p1, Lcom/inmobi/media/ml0;->e:Lkotlinx/coroutines/Job;

    .line 204
    iget-object p0, p0, Lcom/inmobi/media/l7;->g:Lcom/inmobi/media/tx;

    invoke-virtual {p0}, Lcom/inmobi/media/tx;->b()V

    .line 205
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 254
    invoke-interface {v0, v4}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    return-object p0

    :catchall_0
    move-exception p0

    invoke-interface {v0, v4}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    throw p0
.end method

.method public static final b(Lcom/inmobi/media/l7;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;
    .locals 5

    .line 1
    instance-of v0, p1, Lcom/inmobi/media/i7;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lcom/inmobi/media/i7;

    iget v1, v0, Lcom/inmobi/media/i7;->d:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/inmobi/media/i7;->d:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/inmobi/media/i7;

    invoke-direct {v0, p0, p1}, Lcom/inmobi/media/i7;-><init>(Lcom/inmobi/media/l7;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)V

    :goto_0
    iget-object p1, v0, Lcom/inmobi/media/i7;->b:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 134
    iget v2, v0, Lcom/inmobi/media/i7;->d:I

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object v0, v0, Lcom/inmobi/media/i7;->a:Lkotlinx/coroutines/sync/Mutex;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 135
    iget-object p1, p0, Lcom/inmobi/media/l7;->d:Lkotlinx/coroutines/sync/Mutex;

    .line 183
    iput-object p1, v0, Lcom/inmobi/media/i7;->a:Lkotlinx/coroutines/sync/Mutex;

    iput v3, v0, Lcom/inmobi/media/i7;->d:I

    invoke-interface {p1, v4, v0}, Lkotlinx/coroutines/sync/Mutex;->lock(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v1, :cond_3

    return-object v1

    :cond_3
    move-object v0, p1

    .line 184
    :goto_1
    :try_start_0
    iget-object p1, p0, Lcom/inmobi/media/l7;->e:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    .line 187
    iget-object v1, p0, Lcom/inmobi/media/l7;->g:Lcom/inmobi/media/tx;

    if-eqz p1, :cond_4

    .line 188
    invoke-virtual {v1}, Lcom/inmobi/media/tx;->a()V

    goto :goto_2

    .line 190
    :cond_4
    invoke-virtual {v1}, Lcom/inmobi/media/tx;->b()V

    .line 191
    :goto_2
    iget-object p1, p0, Lcom/inmobi/media/l7;->e:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-eqz p1, :cond_5

    .line 192
    invoke-virtual {p0}, Lcom/inmobi/media/l7;->b()Lcom/inmobi/media/ml0;

    move-result-object p0

    .line 193
    iget-object p0, p0, Lcom/inmobi/media/ml0;->a:Lcom/inmobi/media/d20;

    .line 194
    iget-object p1, p0, Lcom/inmobi/media/d20;->f:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    .line 195
    invoke-virtual {p1, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 196
    invoke-virtual {p0}, Lcom/inmobi/media/d20;->a()V

    goto :goto_3

    .line 197
    :cond_5
    invoke-virtual {p0}, Lcom/inmobi/media/l7;->b()Lcom/inmobi/media/ml0;

    move-result-object p0

    .line 198
    iget-object p0, p0, Lcom/inmobi/media/ml0;->a:Lcom/inmobi/media/d20;

    .line 199
    iget-object p1, p0, Lcom/inmobi/media/d20;->b:Lkotlinx/coroutines/flow/MutableStateFlow;

    sget-object v1, Lcom/inmobi/media/xl0;->a:Lcom/inmobi/media/xl0;

    invoke-interface {p1, v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    .line 200
    invoke-virtual {p0}, Lcom/inmobi/media/d20;->b()V

    .line 201
    :goto_3
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 250
    invoke-interface {v0, v4}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    return-object p0

    :catchall_0
    move-exception p0

    invoke-interface {v0, v4}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    throw p0
.end method


# virtual methods
.method public final a()Lkotlinx/coroutines/flow/Flow;
    .locals 10

    .line 255
    iget-object v0, p0, Lcom/inmobi/media/l7;->f:Lkotlinx/coroutines/Job;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 256
    iget-object v0, p0, Lcom/inmobi/media/l7;->c:Lkotlinx/coroutines/flow/Flow;

    iget-object v2, p0, Lcom/inmobi/media/l7;->a:Lkotlinx/coroutines/CoroutineScope;

    .line 313
    new-instance v5, Lcom/inmobi/media/g7;

    invoke-direct {v5, v0, v1, p0}, Lcom/inmobi/media/g7;-><init>(Lkotlinx/coroutines/flow/Flow;Lkotlin/coroutines/Continuation;Lcom/inmobi/media/l7;)V

    const/4 v6, 0x3

    const/4 v7, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v0

    .line 314
    iput-object v0, p0, Lcom/inmobi/media/l7;->f:Lkotlinx/coroutines/Job;

    .line 315
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 316
    :cond_0
    invoke-virtual {p0}, Lcom/inmobi/media/l7;->b()Lcom/inmobi/media/ml0;

    move-result-object v0

    .line 317
    iget-object v2, v0, Lcom/inmobi/media/ml0;->e:Lkotlinx/coroutines/Job;

    if-nez v2, :cond_1

    .line 318
    iget-object v2, v0, Lcom/inmobi/media/ml0;->a:Lcom/inmobi/media/d20;

    .line 319
    invoke-virtual {v2}, Lcom/inmobi/media/d20;->a()V

    .line 320
    iget-object v2, v2, Lcom/inmobi/media/d20;->b:Lkotlinx/coroutines/flow/MutableStateFlow;

    .line 321
    iget-object v3, v0, Lcom/inmobi/media/ml0;->b:Lcom/inmobi/media/ol0;

    .line 322
    iget-object v4, v3, Lcom/inmobi/media/ol0;->a:Lkotlinx/coroutines/CoroutineScope;

    .line 323
    new-instance v7, Lcom/inmobi/media/kl0;

    invoke-direct {v7, v2, v1, v0}, Lcom/inmobi/media/kl0;-><init>(Lkotlinx/coroutines/flow/Flow;Lkotlin/coroutines/Continuation;Lcom/inmobi/media/ml0;)V

    const/4 v8, 0x3

    const/4 v9, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v2

    .line 324
    iput-object v2, v0, Lcom/inmobi/media/ml0;->e:Lkotlinx/coroutines/Job;

    .line 325
    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 326
    :cond_1
    iget-object v0, v0, Lcom/inmobi/media/ml0;->c:Lkotlinx/coroutines/flow/MutableSharedFlow;

    .line 327
    new-instance v2, Lcom/inmobi/media/j7;

    invoke-direct {v2, p0, v1}, Lcom/inmobi/media/j7;-><init>(Lcom/inmobi/media/l7;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v2}, Lkotlinx/coroutines/flow/FlowKt;->onStart(Lkotlinx/coroutines/flow/Flow;Lkotlin/jvm/functions/Function2;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    .line 328
    new-instance v2, Lcom/inmobi/media/k7;

    invoke-direct {v2, p0, v1}, Lcom/inmobi/media/k7;-><init>(Lcom/inmobi/media/l7;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v2}, Lkotlinx/coroutines/flow/FlowKt;->onCompletion(Lkotlinx/coroutines/flow/Flow;Lkotlin/jvm/functions/Function3;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    return-object v0
.end method

.method public abstract b()Lcom/inmobi/media/ml0;
.end method

.method public final destroy()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/l7;->e:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 2
    iget-object v0, p0, Lcom/inmobi/media/l7;->g:Lcom/inmobi/media/tx;

    invoke-virtual {v0}, Lcom/inmobi/media/tx;->b()V

    .line 3
    invoke-virtual {p0}, Lcom/inmobi/media/l7;->b()Lcom/inmobi/media/ml0;

    move-result-object v0

    .line 4
    iget-object v1, v0, Lcom/inmobi/media/ml0;->a:Lcom/inmobi/media/d20;

    .line 5
    invoke-virtual {v1}, Lcom/inmobi/media/d20;->b()V

    .line 6
    iget-object v1, v0, Lcom/inmobi/media/ml0;->d:Lcom/inmobi/media/nl0;

    .line 7
    iget-object v1, v1, Lcom/inmobi/media/nl0;->a:Lkotlinx/coroutines/Job;

    .line 8
    invoke-static {v1}, Lcom/inmobi/media/hg;->a(Lkotlinx/coroutines/Job;)V

    .line 9
    iget-object v1, v0, Lcom/inmobi/media/ml0;->d:Lcom/inmobi/media/nl0;

    const/4 v2, 0x0

    .line 10
    iput-object v2, v1, Lcom/inmobi/media/nl0;->a:Lkotlinx/coroutines/Job;

    .line 11
    iget-object v1, v0, Lcom/inmobi/media/ml0;->e:Lkotlinx/coroutines/Job;

    invoke-static {v1}, Lcom/inmobi/media/hg;->a(Lkotlinx/coroutines/Job;)V

    .line 12
    iput-object v2, v0, Lcom/inmobi/media/ml0;->e:Lkotlinx/coroutines/Job;

    .line 13
    iget-object v0, p0, Lcom/inmobi/media/l7;->f:Lkotlinx/coroutines/Job;

    invoke-static {v0}, Lcom/inmobi/media/hg;->a(Lkotlinx/coroutines/Job;)V

    .line 14
    iput-object v2, p0, Lcom/inmobi/media/l7;->f:Lkotlinx/coroutines/Job;

    return-void
.end method
