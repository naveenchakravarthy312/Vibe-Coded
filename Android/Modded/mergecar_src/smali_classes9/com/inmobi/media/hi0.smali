.class public final Lcom/inmobi/media/hi0;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# instance fields
.field public final synthetic a:Lcom/inmobi/media/zi0;


# direct methods
.method public constructor <init>(Lkotlinx/coroutines/CoroutineScope;Lcom/inmobi/media/zi0;)V
    .locals 0

    .line 1
    iput-object p2, p0, Lcom/inmobi/media/hi0;->a:Lcom/inmobi/media/zi0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 12

    .line 1
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    .line 2
    iget-object p2, p0, Lcom/inmobi/media/hi0;->a:Lcom/inmobi/media/zi0;

    .line 3
    iget-object p2, p2, Lcom/inmobi/media/zi0;->e:Lcom/inmobi/media/am;

    const-string v0, "VideoExperienceManager"

    if-eqz p2, :cond_0

    .line 4
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "attachWindowLifecycleObserver - window visibility changed: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast p2, Lcom/inmobi/media/bm;

    invoke-virtual {p2, v0, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 5
    :cond_0
    iget-object p2, p0, Lcom/inmobi/media/hi0;->a:Lcom/inmobi/media/zi0;

    if-eqz p1, :cond_5

    .line 6
    iget-object p1, p2, Lcom/inmobi/media/zi0;->e:Lcom/inmobi/media/am;

    if-eqz p1, :cond_1

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v1, "handleOnWindowVisible called - starting media player and setting up observers"

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 8
    :cond_1
    iget-object p1, p2, Lcom/inmobi/media/zi0;->i:Lcom/inmobi/media/qs;

    const-string v1, "mediaPlayer"

    const/4 v2, 0x0

    if-nez p1, :cond_2

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v2

    :cond_2
    check-cast p1, Lcom/inmobi/media/hw;

    .line 9
    iget-object v3, p1, Lcom/inmobi/media/hw;->m:Lcom/inmobi/media/al0;

    .line 10
    iget-object v4, v3, Lcom/inmobi/media/al0;->d:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v5, 0x1

    .line 11
    invoke-virtual {v4, v5}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 14
    iget-object v4, v3, Lcom/inmobi/media/al0;->i:Lcom/inmobi/media/hk0;

    .line 15
    iget-object v4, v4, Lcom/inmobi/media/hk0;->d:Lkotlin/Lazy;

    .line 16
    invoke-interface {v4}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/inmobi/media/d20;

    .line 17
    iget-object v5, v4, Lcom/inmobi/media/d20;->b:Lkotlinx/coroutines/flow/MutableStateFlow;

    .line 18
    sget-object v6, Lcom/inmobi/media/xl0;->a:Lcom/inmobi/media/xl0;

    invoke-interface {v5, v6}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    .line 19
    invoke-virtual {v4}, Lcom/inmobi/media/d20;->b()V

    .line 20
    iget-object v4, v3, Lcom/inmobi/media/al0;->i:Lcom/inmobi/media/hk0;

    .line 21
    iget-object v4, v4, Lcom/inmobi/media/hk0;->d:Lkotlin/Lazy;

    .line 22
    invoke-interface {v4}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/inmobi/media/d20;

    .line 23
    invoke-virtual {v4}, Lcom/inmobi/media/d20;->a()V

    .line 24
    iget-object v4, v4, Lcom/inmobi/media/d20;->b:Lkotlinx/coroutines/flow/MutableStateFlow;

    .line 25
    new-instance v5, Lcom/inmobi/media/gk0;

    invoke-direct {v5, v4}, Lcom/inmobi/media/gk0;-><init>(Lkotlinx/coroutines/flow/MutableStateFlow;)V

    .line 26
    iget-object v6, v3, Lcom/inmobi/media/al0;->a:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v7

    .line 88
    new-instance v9, Lcom/inmobi/media/yk0;

    invoke-direct {v9, v5, v2, v3}, Lcom/inmobi/media/yk0;-><init>(Lcom/inmobi/media/gk0;Lkotlin/coroutines/Continuation;Lcom/inmobi/media/al0;)V

    const/4 v10, 0x2

    const/4 v11, 0x0

    const/4 v8, 0x0

    invoke-static/range {v6 .. v11}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v4

    .line 89
    iget-object v5, v3, Lcom/inmobi/media/al0;->e:Ljava/util/ArrayList;

    .line 90
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 110
    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 111
    invoke-virtual {v3}, Lcom/inmobi/media/al0;->a()V

    .line 112
    iget-object v3, p1, Lcom/inmobi/media/hw;->o:Lkotlinx/coroutines/flow/MutableSharedFlow;

    .line 113
    new-instance v4, Lcom/inmobi/media/cw;

    invoke-direct {v4, v3}, Lcom/inmobi/media/cw;-><init>(Lkotlinx/coroutines/flow/Flow;)V

    .line 114
    iget-object v5, p1, Lcom/inmobi/media/hw;->a:Lkotlinx/coroutines/CoroutineScope;

    .line 209
    new-instance v8, Lcom/inmobi/media/zv;

    invoke-direct {v8, v4, v2, p1}, Lcom/inmobi/media/zv;-><init>(Lcom/inmobi/media/cw;Lkotlin/coroutines/Continuation;Lcom/inmobi/media/hw;)V

    const/4 v9, 0x3

    const/4 v10, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v5 .. v10}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v3

    .line 210
    iget-object v4, p1, Lcom/inmobi/media/hw;->d:Ljava/util/ArrayList;

    .line 211
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 231
    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 232
    iget-object p1, p1, Lcom/inmobi/media/hw;->l:Lcom/inmobi/media/qk0;

    invoke-virtual {p1}, Lcom/inmobi/media/qk0;->b()V

    .line 233
    iget-object p1, p2, Lcom/inmobi/media/zi0;->e:Lcom/inmobi/media/am;

    if-eqz p1, :cond_3

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v3, "observeMediaEvents - setting up media event observers"

    invoke-virtual {p1, v0, v3}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 234
    :cond_3
    iget-object p1, p2, Lcom/inmobi/media/zi0;->i:Lcom/inmobi/media/qs;

    if-nez p1, :cond_4

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v2

    :cond_4
    check-cast p1, Lcom/inmobi/media/hw;

    .line 235
    iget-object p1, p1, Lcom/inmobi/media/hw;->o:Lkotlinx/coroutines/flow/MutableSharedFlow;

    .line 236
    new-instance v0, Lcom/inmobi/media/ti0;

    invoke-direct {v0, p2, v2}, Lcom/inmobi/media/ti0;-><init>(Lcom/inmobi/media/zi0;Lkotlin/coroutines/Continuation;)V

    invoke-static {p1, v0}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lkotlin/jvm/functions/Function2;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    .line 397
    new-instance v0, Lcom/inmobi/media/si0;

    invoke-direct {v0, p1}, Lcom/inmobi/media/si0;-><init>(Lkotlinx/coroutines/flow/Flow;)V

    .line 398
    new-instance p1, Lcom/inmobi/media/ui0;

    invoke-direct {p1, p2, v2}, Lcom/inmobi/media/ui0;-><init>(Lcom/inmobi/media/zi0;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, p1}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lkotlin/jvm/functions/Function2;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    .line 399
    iget-object v0, p2, Lcom/inmobi/media/zi0;->b:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {p1, v0}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    move-result-object p1

    .line 400
    iget-object v0, p2, Lcom/inmobi/media/zi0;->f:Ljava/util/ArrayList;

    .line 401
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 421
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 422
    iget-object p1, p2, Lcom/inmobi/media/zi0;->b:Lkotlinx/coroutines/CoroutineScope;

    new-instance v0, Lcom/inmobi/media/yi0;

    invoke-direct {v0, p2, v2}, Lcom/inmobi/media/yi0;-><init>(Lcom/inmobi/media/zi0;Lkotlin/coroutines/Continuation;)V

    invoke-static {p1, v0}, Lcom/inmobi/media/kc;->a(Lkotlinx/coroutines/CoroutineScope;Lkotlin/jvm/functions/Function2;)Lkotlinx/coroutines/Job;

    .line 423
    invoke-virtual {p2}, Lcom/inmobi/media/zi0;->c()V

    goto :goto_0

    .line 424
    :cond_5
    invoke-virtual {p2}, Lcom/inmobi/media/zi0;->b()V

    .line 425
    :goto_0
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
