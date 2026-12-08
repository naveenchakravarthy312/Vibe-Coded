.class public final Lcom/inmobi/media/t;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic a:Lcom/inmobi/media/am;

.field public final synthetic b:Lcom/inmobi/media/k;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/am;Lcom/inmobi/media/k;Lkotlin/coroutines/Continuation;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/t;->a:Lcom/inmobi/media/am;

    iput-object p2, p0, Lcom/inmobi/media/t;->b:Lcom/inmobi/media/k;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    .line 1
    new-instance p1, Lcom/inmobi/media/t;

    iget-object v0, p0, Lcom/inmobi/media/t;->a:Lcom/inmobi/media/am;

    iget-object v1, p0, Lcom/inmobi/media/t;->b:Lcom/inmobi/media/k;

    invoke-direct {p1, v0, v1, p2}, Lcom/inmobi/media/t;-><init>(Lcom/inmobi/media/am;Lcom/inmobi/media/k;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 1
    new-instance p1, Lcom/inmobi/media/t;

    iget-object v0, p0, Lcom/inmobi/media/t;->a:Lcom/inmobi/media/am;

    iget-object v1, p0, Lcom/inmobi/media/t;->b:Lcom/inmobi/media/k;

    invoke-direct {p1, v0, v1, p2}, Lcom/inmobi/media/t;-><init>(Lcom/inmobi/media/am;Lcom/inmobi/media/k;Lkotlin/coroutines/Continuation;)V

    .line 2
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/inmobi/media/t;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 2
    iget-object p1, p0, Lcom/inmobi/media/t;->a:Lcom/inmobi/media/am;

    const-string v0, "AdAudioTrackerV2"

    if-eqz p1, :cond_0

    .line 3
    sget-object v1, Lcom/inmobi/media/x;->h:Ljava/util/concurrent/CopyOnWriteArraySet;

    .line 4
    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->size()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Adding audio volume change listener. Existing listeners - "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 5
    check-cast p1, Lcom/inmobi/media/bm;

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 6
    :cond_0
    sget-object p1, Lcom/inmobi/media/x;->h:Ljava/util/concurrent/CopyOnWriteArraySet;

    .line 7
    invoke-virtual {p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/ref/WeakReference;

    .line 8
    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_1

    .line 9
    sget-object v2, Lcom/inmobi/media/x;->h:Ljava/util/concurrent/CopyOnWriteArraySet;

    .line 10
    invoke-virtual {v2, v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->remove(Ljava/lang/Object;)Z

    goto :goto_0

    .line 11
    :cond_2
    sget-object p1, Lcom/inmobi/media/x;->h:Ljava/util/concurrent/CopyOnWriteArraySet;

    .line 12
    invoke-virtual {p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->isEmpty()Z

    move-result v1

    .line 13
    new-instance v2, Ljava/lang/ref/WeakReference;

    iget-object v3, p0, Lcom/inmobi/media/t;->b:Lcom/inmobi/media/k;

    invoke-direct {v2, v3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {p1, v2}, Ljava/util/concurrent/CopyOnWriteArraySet;->add(Ljava/lang/Object;)Z

    .line 15
    iget-object p1, p0, Lcom/inmobi/media/t;->b:Lcom/inmobi/media/k;

    .line 16
    sget-object v2, Lcom/inmobi/media/x;->e:Ljava/util/concurrent/atomic/AtomicReference;

    .line 17
    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Float;

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    const/high16 v3, 0x42c80000    # 100.0f

    mul-float/2addr v2, v3

    .line 18
    invoke-static {v2}, Lcom/inmobi/media/ba;->a(F)F

    move-result v2

    .line 19
    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxFloat(F)Ljava/lang/Float;

    move-result-object v2

    goto :goto_1

    :cond_3
    const/4 v2, 0x0

    :goto_1
    check-cast p1, Lcom/inmobi/media/k60;

    invoke-virtual {p1, v2}, Lcom/inmobi/media/k60;->a(Ljava/lang/Float;)V

    .line 24
    iget-object p1, p0, Lcom/inmobi/media/t;->a:Lcom/inmobi/media/am;

    if-eqz v1, :cond_5

    if-eqz p1, :cond_4

    .line 25
    check-cast p1, Lcom/inmobi/media/bm;

    const-string v1, "Starting audio volume change listener"

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 26
    :cond_4
    sget-object p1, Lcom/inmobi/media/x;->a:Lcom/inmobi/media/x;

    iget-object p1, p0, Lcom/inmobi/media/t;->a:Lcom/inmobi/media/am;

    .line 27
    invoke-static {p1}, Lcom/inmobi/media/x;->a(Lcom/inmobi/media/am;)V

    goto :goto_2

    :cond_5
    if-eqz p1, :cond_6

    .line 28
    check-cast p1, Lcom/inmobi/media/bm;

    const-string v1, "Resuming audio volume change listener"

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 30
    :cond_6
    :goto_2
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
