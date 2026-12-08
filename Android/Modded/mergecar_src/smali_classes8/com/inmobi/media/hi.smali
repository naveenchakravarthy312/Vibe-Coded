.class public final Lcom/inmobi/media/hi;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic a:Lcom/inmobi/media/qi;


# direct methods
.method public constructor <init>(Lkotlin/coroutines/Continuation;Lcom/inmobi/media/qi;)V
    .locals 0

    .line 1
    iput-object p2, p0, Lcom/inmobi/media/hi;->a:Lcom/inmobi/media/qi;

    const/4 p2, 0x2

    invoke-direct {p0, p2, p1}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    .line 1
    new-instance p1, Lcom/inmobi/media/hi;

    iget-object v0, p0, Lcom/inmobi/media/hi;->a:Lcom/inmobi/media/qi;

    invoke-direct {p1, p2, v0}, Lcom/inmobi/media/hi;-><init>(Lkotlin/coroutines/Continuation;Lcom/inmobi/media/qi;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 1
    new-instance p1, Lcom/inmobi/media/hi;

    iget-object v0, p0, Lcom/inmobi/media/hi;->a:Lcom/inmobi/media/qi;

    invoke-direct {p1, p2, v0}, Lcom/inmobi/media/hi;-><init>(Lkotlin/coroutines/Continuation;Lcom/inmobi/media/qi;)V

    .line 2
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/inmobi/media/hi;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 330
    iget-object p1, p0, Lcom/inmobi/media/hi;->a:Lcom/inmobi/media/qi;

    .line 331
    iget-object p1, p1, Lcom/inmobi/media/qi;->j:Ljava/util/concurrent/atomic/AtomicReference;

    .line 332
    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast p1, Lcom/inmobi/media/z10;

    .line 333
    sget-object v0, Lcom/inmobi/media/z10;->f:Lcom/inmobi/media/z10;

    if-ne p1, v0, :cond_0

    .line 334
    iget-object p1, p0, Lcom/inmobi/media/hi;->a:Lcom/inmobi/media/qi;

    .line 335
    iget-object p1, p1, Lcom/inmobi/media/qi;->n:Landroidx/media3/exoplayer/ExoPlayer;

    const-wide/16 v0, 0x0

    .line 336
    invoke-interface {p1, v0, v1}, Landroidx/media3/exoplayer/ExoPlayer;->seekTo(J)V

    .line 337
    iget-object p1, p0, Lcom/inmobi/media/hi;->a:Lcom/inmobi/media/qi;

    sget-object v0, Lcom/inmobi/media/z10;->c:Lcom/inmobi/media/z10;

    .line 338
    iget-object p1, p1, Lcom/inmobi/media/qi;->j:Ljava/util/concurrent/atomic/AtomicReference;

    .line 339
    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 340
    :cond_0
    iget-object p1, p0, Lcom/inmobi/media/hi;->a:Lcom/inmobi/media/qi;

    .line 341
    iget-object p1, p1, Lcom/inmobi/media/qi;->y:Lcom/inmobi/media/vi;

    .line 342
    iget-boolean v0, p1, Lcom/inmobi/media/vi;->e:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 343
    invoke-virtual {p1}, Lcom/inmobi/media/vi;->a()V

    .line 344
    iget-object p1, p1, Lcom/inmobi/media/vi;->d:Lcom/inmobi/media/f6;

    invoke-virtual {p1}, Lcom/inmobi/media/f6;->a()V

    goto :goto_0

    .line 345
    :cond_1
    iget-object v0, p1, Lcom/inmobi/media/vi;->a:Lkotlinx/coroutines/CoroutineScope;

    new-instance v2, Lcom/inmobi/media/ui;

    invoke-direct {v2, p1, v1}, Lcom/inmobi/media/ui;-><init>(Lcom/inmobi/media/vi;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v2}, Lcom/inmobi/media/kc;->a(Lkotlinx/coroutines/CoroutineScope;Lkotlin/jvm/functions/Function2;)Lkotlinx/coroutines/Job;

    .line 346
    :goto_0
    iget-object p1, p0, Lcom/inmobi/media/hi;->a:Lcom/inmobi/media/qi;

    .line 347
    iget-object p1, p1, Lcom/inmobi/media/qi;->x:Lcom/inmobi/media/vf;

    .line 348
    iget-object v0, p1, Lcom/inmobi/media/vf;->d:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x1

    .line 349
    invoke-virtual {v0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->getAndSet(Z)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_1

    .line 352
    :cond_2
    iget-object v2, p1, Lcom/inmobi/media/vf;->b:Lkotlinx/coroutines/CoroutineScope;

    .line 354
    iget-wide v3, p1, Lcom/inmobi/media/vf;->k:J

    .line 355
    new-instance v0, Lcom/inmobi/media/tf;

    invoke-direct {v0, p1, v1}, Lcom/inmobi/media/tf;-><init>(Lcom/inmobi/media/vf;Lkotlin/coroutines/Continuation;)V

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 356
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v5

    invoke-virtual {v5}, Lkotlinx/coroutines/MainCoroutineDispatcher;->getImmediate()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v5

    move-wide v6, v3

    move-object v3, v5

    new-instance v5, Lcom/inmobi/media/y9;

    invoke-direct {v5, v6, v7, v1, v0}, Lcom/inmobi/media/y9;-><init>(JLkotlin/coroutines/Continuation;Lkotlin/jvm/functions/Function1;)V

    const/4 v6, 0x2

    const/4 v7, 0x0

    const/4 v4, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v0

    .line 357
    iput-object v0, p1, Lcom/inmobi/media/vf;->e:Lkotlinx/coroutines/Job;

    .line 369
    iget-object v2, p1, Lcom/inmobi/media/vf;->b:Lkotlinx/coroutines/CoroutineScope;

    .line 371
    iget-wide v3, p1, Lcom/inmobi/media/vf;->l:J

    .line 372
    new-instance v0, Lcom/inmobi/media/uf;

    invoke-direct {v0, p1, v1}, Lcom/inmobi/media/uf;-><init>(Lcom/inmobi/media/vf;Lkotlin/coroutines/Continuation;)V

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 373
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v5

    invoke-virtual {v5}, Lkotlinx/coroutines/MainCoroutineDispatcher;->getImmediate()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v5

    move-wide v6, v3

    move-object v3, v5

    new-instance v5, Lcom/inmobi/media/y9;

    invoke-direct {v5, v6, v7, v1, v0}, Lcom/inmobi/media/y9;-><init>(JLkotlin/coroutines/Continuation;Lkotlin/jvm/functions/Function1;)V

    const/4 v6, 0x2

    const/4 v7, 0x0

    const/4 v4, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v0

    .line 374
    iput-object v0, p1, Lcom/inmobi/media/vf;->f:Lkotlinx/coroutines/Job;

    .line 375
    :goto_1
    iget-object p1, p0, Lcom/inmobi/media/hi;->a:Lcom/inmobi/media/qi;

    .line 376
    iget-object p1, p1, Lcom/inmobi/media/qi;->n:Landroidx/media3/exoplayer/ExoPlayer;

    .line 377
    invoke-static {p1}, Lcom/safedk/android/internal/partials/InMobiVideoBridge;->exoPlayer3Play(Landroidx/media3/common/Player;)V

    .line 378
    iget-object p1, p0, Lcom/inmobi/media/hi;->a:Lcom/inmobi/media/qi;

    sget-object v0, Lcom/inmobi/media/z10;->d:Lcom/inmobi/media/z10;

    .line 379
    iget-object p1, p1, Lcom/inmobi/media/qi;->j:Ljava/util/concurrent/atomic/AtomicReference;

    .line 380
    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 381
    iget-object p1, p0, Lcom/inmobi/media/hi;->a:Lcom/inmobi/media/qi;

    new-instance v0, Lcom/inmobi/media/sk0;

    .line 382
    iget-object v1, p1, Lcom/inmobi/media/qi;->n:Landroidx/media3/exoplayer/ExoPlayer;

    .line 383
    invoke-interface {v1}, Landroidx/media3/exoplayer/ExoPlayer;->getCurrentPosition()J

    move-result-wide v1

    invoke-direct {v0, v1, v2}, Lcom/inmobi/media/sk0;-><init>(J)V

    .line 384
    invoke-virtual {p1, v0}, Lcom/inmobi/media/qi;->a(Lcom/inmobi/media/bi0;)V

    .line 385
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
