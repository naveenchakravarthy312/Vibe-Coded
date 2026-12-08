.class public final Lcom/inmobi/media/zi0;
.super Lcom/inmobi/media/c7;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final b:Lkotlinx/coroutines/CoroutineScope;

.field public final c:Lcom/inmobi/media/aj0;

.field public final d:Lkotlinx/coroutines/flow/MutableSharedFlow;

.field public final e:Lcom/inmobi/media/am;

.field public final f:Ljava/util/ArrayList;

.field public final g:Ljava/util/ArrayList;

.field public final h:Ljava/util/ArrayList;

.field public i:Lcom/inmobi/media/qs;

.field public j:Lcom/inmobi/media/ga;

.field public k:Landroid/view/ViewGroup;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lcom/inmobi/media/aj0;Lkotlinx/coroutines/flow/MutableSharedFlow;Lcom/inmobi/media/am;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0, p1}, Lcom/inmobi/media/c7;-><init>(Landroid/content/Context;)V

    .line 2
    iput-object p2, p0, Lcom/inmobi/media/zi0;->b:Lkotlinx/coroutines/CoroutineScope;

    .line 3
    iput-object p3, p0, Lcom/inmobi/media/zi0;->c:Lcom/inmobi/media/aj0;

    .line 4
    iput-object p4, p0, Lcom/inmobi/media/zi0;->d:Lkotlinx/coroutines/flow/MutableSharedFlow;

    .line 5
    iput-object p5, p0, Lcom/inmobi/media/zi0;->e:Lcom/inmobi/media/am;

    .line 8
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/inmobi/media/zi0;->f:Ljava/util/ArrayList;

    .line 9
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/inmobi/media/zi0;->g:Ljava/util/ArrayList;

    .line 17
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/inmobi/media/zi0;->h:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final a(Landroid/widget/FrameLayout;Lcom/inmobi/media/ws;)Ljava/lang/Object;
    .locals 3

    .line 46
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v0

    new-instance v1, Lcom/inmobi/media/ki0;

    const/4 v2, 0x0

    invoke-direct {v1, p0, p1, v2}, Lcom/inmobi/media/ki0;-><init>(Lcom/inmobi/media/zi0;Landroid/widget/FrameLayout;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v1, p2}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p2

    if-ne p1, p2, :cond_0

    return-object p1

    :cond_0
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final a(Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;
    .locals 9

    instance-of v0, p1, Lcom/inmobi/media/li0;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lcom/inmobi/media/li0;

    iget v1, v0, Lcom/inmobi/media/li0;->d:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/inmobi/media/li0;->d:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/inmobi/media/li0;

    invoke-direct {v0, p0, p1}, Lcom/inmobi/media/li0;-><init>(Lcom/inmobi/media/zi0;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)V

    :goto_0
    iget-object p1, v0, Lcom/inmobi/media/li0;->b:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 1
    iget v2, v0, Lcom/inmobi/media/li0;->d:I

    const/4 v3, 0x2

    const-string v4, "VideoExperienceManager"

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eqz v2, :cond_3

    if-eq v2, v5, :cond_2

    if-ne v2, v3, :cond_1

    :try_start_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_3

    :catch_0
    move-exception p1

    goto/16 :goto_4

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    iget-object v2, v0, Lcom/inmobi/media/li0;->a:Lcom/inmobi/media/zi0;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    :cond_3
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 3
    iget-object p1, p0, Lcom/inmobi/media/zi0;->e:Lcom/inmobi/media/am;

    if-eqz p1, :cond_4

    iget-object v2, p0, Lcom/inmobi/media/zi0;->c:Lcom/inmobi/media/aj0;

    .line 4
    iget-object v2, v2, Lcom/inmobi/media/aj0;->c:Ljava/util/List;

    .line 5
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "load Called - mediaFiles count: "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast p1, Lcom/inmobi/media/bm;

    invoke-virtual {p1, v4, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 6
    :cond_4
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object p1

    new-instance v2, Lcom/inmobi/media/mi0;

    invoke-direct {v2, p0, v6}, Lcom/inmobi/media/mi0;-><init>(Lcom/inmobi/media/zi0;Lkotlin/coroutines/Continuation;)V

    iput-object p0, v0, Lcom/inmobi/media/li0;->a:Lcom/inmobi/media/zi0;

    iput v5, v0, Lcom/inmobi/media/li0;->d:I

    invoke-static {p1, v2, v0}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_5

    goto :goto_2

    :cond_5
    move-object v2, p0

    .line 7
    :goto_1
    check-cast p1, Lcom/inmobi/media/qs;

    iput-object p1, v2, Lcom/inmobi/media/zi0;->i:Lcom/inmobi/media/qs;

    .line 8
    iget-object p1, p0, Lcom/inmobi/media/zi0;->e:Lcom/inmobi/media/am;

    if-eqz p1, :cond_6

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v2, "observeMediaEventsForTelemetry - setting up telemetry observer"

    invoke-virtual {p1, v4, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 9
    :cond_6
    iget-object p1, p0, Lcom/inmobi/media/zi0;->i:Lcom/inmobi/media/qs;

    if-nez p1, :cond_7

    const-string p1, "mediaPlayer"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v6

    :cond_7
    check-cast p1, Lcom/inmobi/media/hw;

    .line 10
    iget-object p1, p1, Lcom/inmobi/media/hw;->o:Lkotlinx/coroutines/flow/MutableSharedFlow;

    .line 11
    new-instance v2, Lcom/inmobi/media/vi0;

    invoke-direct {v2, p0, v6}, Lcom/inmobi/media/vi0;-><init>(Lcom/inmobi/media/zi0;Lkotlin/coroutines/Continuation;)V

    invoke-static {p1, v2}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lkotlin/jvm/functions/Function2;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    .line 12
    iget-object v2, p0, Lcom/inmobi/media/zi0;->b:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {p1, v2}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    move-result-object p1

    .line 13
    iget-object v2, p0, Lcom/inmobi/media/zi0;->h:Ljava/util/ArrayList;

    .line 14
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 34
    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 35
    :try_start_1
    iput-object v6, v0, Lcom/inmobi/media/li0;->a:Lcom/inmobi/media/zi0;

    iput v3, v0, Lcom/inmobi/media/li0;->d:I

    invoke-virtual {p0, v0}, Lcom/inmobi/media/zi0;->b(Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    if-ne p1, v1, :cond_8

    :goto_2
    return-object v1

    .line 43
    :cond_8
    :goto_3
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 44
    :goto_4
    iget-object v0, p0, Lcom/inmobi/media/zi0;->h:Ljava/util/ArrayList;

    invoke-static {v0}, Lcom/inmobi/media/kc;->a(Ljava/util/List;)V

    .line 45
    throw p1
.end method

.method public final a()V
    .locals 3

    .line 287
    iget-object v0, p0, Lcom/inmobi/media/zi0;->e:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v1, "VideoExperienceManager"

    const-string v2, "destroy"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 288
    :cond_0
    invoke-virtual {p0}, Lcom/inmobi/media/zi0;->b()V

    .line 289
    iget-object v0, p0, Lcom/inmobi/media/zi0;->i:Lcom/inmobi/media/qs;

    if-eqz v0, :cond_1

    .line 290
    check-cast v0, Lcom/inmobi/media/hw;

    invoke-virtual {v0}, Lcom/inmobi/media/hw;->a()V

    .line 292
    :cond_1
    iget-object v0, p0, Lcom/inmobi/media/zi0;->g:Ljava/util/ArrayList;

    invoke-static {v0}, Lcom/inmobi/media/kc;->a(Ljava/util/List;)V

    .line 293
    iget-object v0, p0, Lcom/inmobi/media/zi0;->h:Ljava/util/ArrayList;

    invoke-static {v0}, Lcom/inmobi/media/kc;->a(Ljava/util/List;)V

    .line 294
    iget-object v0, p0, Lcom/inmobi/media/zi0;->j:Lcom/inmobi/media/ga;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/inmobi/media/ga;->a()V

    :cond_2
    return-void
.end method

.method public final a(Lkotlinx/coroutines/flow/MutableStateFlow;)V
    .locals 6

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 47
    iget-object v0, p0, Lcom/inmobi/media/zi0;->b:Lkotlinx/coroutines/CoroutineScope;

    .line 264
    new-instance v3, Lcom/inmobi/media/ii0;

    const/4 v1, 0x0

    invoke-direct {v3, p1, v1, p0}, Lcom/inmobi/media/ii0;-><init>(Lkotlinx/coroutines/flow/Flow;Lkotlin/coroutines/Continuation;Lcom/inmobi/media/zi0;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    const/4 v2, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p1

    .line 265
    iget-object v0, p0, Lcom/inmobi/media/zi0;->g:Ljava/util/ArrayList;

    .line 266
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 286
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public final b(Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;
    .locals 11

    instance-of v0, p1, Lcom/inmobi/media/ni0;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lcom/inmobi/media/ni0;

    iget v1, v0, Lcom/inmobi/media/ni0;->d:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/inmobi/media/ni0;->d:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/inmobi/media/ni0;

    invoke-direct {v0, p0, p1}, Lcom/inmobi/media/ni0;-><init>(Lcom/inmobi/media/zi0;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)V

    :goto_0
    iget-object p1, v0, Lcom/inmobi/media/ni0;->b:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 1
    iget v2, v0, Lcom/inmobi/media/ni0;->d:I

    const/4 v3, 0x2

    const-string v4, "VideoExperienceManager"

    const/4 v5, 0x1

    if-eqz v2, :cond_3

    if-eq v2, v5, :cond_2

    if-ne v2, v3, :cond_1

    iget-object v0, v0, Lcom/inmobi/media/ni0;->a:Lcom/inmobi/media/zi0;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_5

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_2

    :cond_3
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 3
    iget-object p1, p0, Lcom/inmobi/media/zi0;->e:Lcom/inmobi/media/am;

    if-eqz p1, :cond_4

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v2, "loadVideoExperience - getting sorted media files"

    invoke-virtual {p1, v4, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 4
    :cond_4
    iput v5, v0, Lcom/inmobi/media/ni0;->d:I

    .line 5
    iget-object p1, p0, Lcom/inmobi/media/zi0;->c:Lcom/inmobi/media/aj0;

    .line 6
    iget-object p1, p1, Lcom/inmobi/media/aj0;->c:Ljava/util/List;

    .line 7
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 186
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 187
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_5
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Lcom/inmobi/media/zg0;

    .line 188
    iget-object v7, v5, Lcom/inmobi/media/zg0;->b:Ljava/lang/String;

    .line 189
    invoke-static {v7}, Landroid/webkit/URLUtil;->isHttpUrl(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_6

    .line 190
    iget-object v5, v5, Lcom/inmobi/media/zg0;->b:Ljava/lang/String;

    .line 191
    invoke-static {v5}, Landroid/webkit/URLUtil;->isHttpsUrl(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_5

    .line 340
    :cond_6
    invoke-virtual {v6, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 341
    :cond_7
    iget-object p1, p0, Lcom/inmobi/media/zi0;->c:Lcom/inmobi/media/aj0;

    .line 342
    iget-object p1, p1, Lcom/inmobi/media/aj0;->a:Ljava/lang/String;

    .line 343
    invoke-static {p1}, Lcom/inmobi/media/th0;->a(Ljava/lang/String;)I

    move-result p1

    int-to-double v7, p1

    const-wide v9, 0x408f400000000000L    # 1000.0

    div-double/2addr v7, v9

    .line 347
    iget-object p1, p0, Lcom/inmobi/media/zi0;->c:Lcom/inmobi/media/aj0;

    .line 348
    iget-object v9, p1, Lcom/inmobi/media/aj0;->d:Lcom/inmobi/media/core/config/models/AdConfig$VastVideoConfig;

    .line 349
    new-instance v5, Lcom/inmobi/media/fj0;

    const/4 v10, 0x0

    invoke-direct/range {v5 .. v10}, Lcom/inmobi/media/fj0;-><init>(Ljava/util/ArrayList;DLcom/inmobi/media/core/config/models/AdConfig$VastVideoConfig;Lkotlin/coroutines/Continuation;)V

    invoke-static {v5, v0}, Lkotlinx/coroutines/CoroutineScopeKt;->coroutineScope(Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_8

    goto :goto_4

    .line 350
    :cond_8
    :goto_2
    check-cast p1, Ljava/util/List;

    .line 499
    new-instance v2, Ljava/util/ArrayList;

    const/16 v5, 0xa

    invoke-static {p1, v5}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v5

    invoke-direct {v2, v5}, Ljava/util/ArrayList;-><init>(I)V

    .line 500
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_9

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 501
    check-cast v5, Lcom/inmobi/media/zg0;

    .line 502
    iget-object v5, v5, Lcom/inmobi/media/zg0;->b:Ljava/lang/String;

    .line 503
    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 504
    :cond_9
    iget-object p1, p0, Lcom/inmobi/media/zi0;->i:Lcom/inmobi/media/qs;

    if-nez p1, :cond_a

    const-string p1, "mediaPlayer"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p1, 0x0

    :cond_a
    iput-object p0, v0, Lcom/inmobi/media/ni0;->a:Lcom/inmobi/media/zi0;

    iput v3, v0, Lcom/inmobi/media/ni0;->d:I

    check-cast p1, Lcom/inmobi/media/hw;

    invoke-virtual {p1, v2, v0}, Lcom/inmobi/media/hw;->a(Ljava/util/ArrayList;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_b

    :goto_4
    return-object v1

    :cond_b
    move-object v0, p0

    .line 505
    :goto_5
    check-cast p1, Landroid/view/ViewGroup;

    iput-object p1, v0, Lcom/inmobi/media/zi0;->k:Landroid/view/ViewGroup;

    .line 511
    iget-object p1, p0, Lcom/inmobi/media/zi0;->e:Lcom/inmobi/media/am;

    if-eqz p1, :cond_c

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v0, "Video Experience Load Success"

    invoke-virtual {p1, v4, v0}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 512
    :cond_c
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final b()V
    .locals 4

    .line 513
    iget-object v0, p0, Lcom/inmobi/media/zi0;->b:Lkotlinx/coroutines/CoroutineScope;

    new-instance v1, Lcom/inmobi/media/ji0;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/inmobi/media/ji0;-><init>(Lcom/inmobi/media/zi0;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v1}, Lcom/inmobi/media/kc;->a(Lkotlinx/coroutines/CoroutineScope;Lkotlin/jvm/functions/Function2;)Lkotlinx/coroutines/Job;

    .line 514
    iget-object v0, p0, Lcom/inmobi/media/zi0;->i:Lcom/inmobi/media/qs;

    if-nez v0, :cond_0

    const-string v0, "mediaPlayer"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    move-object v2, v0

    :goto_0
    check-cast v2, Lcom/inmobi/media/hw;

    .line 515
    iget-object v0, v2, Lcom/inmobi/media/hw;->l:Lcom/inmobi/media/qk0;

    .line 516
    invoke-virtual {v0}, Lcom/inmobi/media/qk0;->c()V

    .line 517
    iget-object v0, v2, Lcom/inmobi/media/hw;->m:Lcom/inmobi/media/al0;

    .line 518
    iget-object v1, v0, Lcom/inmobi/media/al0;->h:Lcom/inmobi/media/ua0;

    if-eqz v1, :cond_1

    .line 519
    invoke-interface {v1}, Lcom/inmobi/media/ua0;->a()V

    .line 520
    :cond_1
    iget-object v1, v0, Lcom/inmobi/media/al0;->d:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 521
    iget-object v1, v0, Lcom/inmobi/media/al0;->i:Lcom/inmobi/media/hk0;

    .line 522
    iget-object v1, v1, Lcom/inmobi/media/hk0;->d:Lkotlin/Lazy;

    .line 523
    invoke-interface {v1}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/inmobi/media/d20;

    .line 524
    invoke-virtual {v1}, Lcom/inmobi/media/d20;->b()V

    .line 525
    iget-object v0, v0, Lcom/inmobi/media/al0;->e:Ljava/util/ArrayList;

    invoke-static {v0}, Lcom/inmobi/media/kc;->a(Ljava/util/List;)V

    .line 526
    iget-object v0, v2, Lcom/inmobi/media/hw;->d:Ljava/util/ArrayList;

    invoke-static {v0}, Lcom/inmobi/media/kc;->a(Ljava/util/List;)V

    .line 527
    iget-object v0, p0, Lcom/inmobi/media/zi0;->f:Ljava/util/ArrayList;

    invoke-static {v0}, Lcom/inmobi/media/kc;->a(Ljava/util/List;)V

    return-void
.end method

.method public final c()V
    .locals 8

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/zi0;->e:Lcom/inmobi/media/am;

    const-string v1, "VideoExperienceManager"

    if-eqz v0, :cond_0

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "observeCompanionAdEvents - setting up companion ad event observers"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/zi0;->c:Lcom/inmobi/media/aj0;

    .line 3
    iget-object v0, v0, Lcom/inmobi/media/aj0;->b:Ljava/util/List;

    .line 4
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 7
    :cond_1
    iget-object v0, p0, Lcom/inmobi/media/zi0;->e:Lcom/inmobi/media/am;

    if-eqz v0, :cond_2

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "observeCompanionAdEvents - collecting companion ad events"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 8
    :cond_2
    iget-object v0, p0, Lcom/inmobi/media/zi0;->j:Lcom/inmobi/media/ga;

    if-eqz v0, :cond_3

    .line 9
    iget-object v0, v0, Lcom/inmobi/media/ga;->d:Lkotlinx/coroutines/flow/MutableSharedFlow;

    if-eqz v0, :cond_3

    .line 10
    iget-object v2, p0, Lcom/inmobi/media/zi0;->b:Lkotlinx/coroutines/CoroutineScope;

    .line 31
    new-instance v5, Lcom/inmobi/media/pi0;

    const/4 v3, 0x0

    invoke-direct {v5, v0, v3, p0}, Lcom/inmobi/media/pi0;-><init>(Lkotlinx/coroutines/flow/Flow;Lkotlin/coroutines/Continuation;Lcom/inmobi/media/zi0;)V

    const/4 v6, 0x3

    const/4 v7, 0x0

    const/4 v4, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 32
    iget-object v2, p0, Lcom/inmobi/media/zi0;->f:Ljava/util/ArrayList;

    .line 33
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 53
    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 54
    :cond_3
    iget-object v0, p0, Lcom/inmobi/media/zi0;->e:Lcom/inmobi/media/am;

    if-eqz v0, :cond_4

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "observeCompanionAdEvents - companion ad event observer setup complete"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    :goto_0
    return-void
.end method
