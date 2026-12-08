.class public final Lcom/inmobi/media/v;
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
    iput-object p1, p0, Lcom/inmobi/media/v;->a:Lcom/inmobi/media/am;

    iput-object p2, p0, Lcom/inmobi/media/v;->b:Lcom/inmobi/media/k;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    .line 1
    new-instance p1, Lcom/inmobi/media/v;

    iget-object v0, p0, Lcom/inmobi/media/v;->a:Lcom/inmobi/media/am;

    iget-object v1, p0, Lcom/inmobi/media/v;->b:Lcom/inmobi/media/k;

    invoke-direct {p1, v0, v1, p2}, Lcom/inmobi/media/v;-><init>(Lcom/inmobi/media/am;Lcom/inmobi/media/k;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 1
    new-instance p1, Lcom/inmobi/media/v;

    iget-object v0, p0, Lcom/inmobi/media/v;->a:Lcom/inmobi/media/am;

    iget-object v1, p0, Lcom/inmobi/media/v;->b:Lcom/inmobi/media/k;

    invoke-direct {p1, v0, v1, p2}, Lcom/inmobi/media/v;-><init>(Lcom/inmobi/media/am;Lcom/inmobi/media/k;Lkotlin/coroutines/Continuation;)V

    .line 2
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/inmobi/media/v;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 2
    iget-object p1, p0, Lcom/inmobi/media/v;->a:Lcom/inmobi/media/am;

    const-string v0, "AdAudioTrackerV2"

    if-eqz p1, :cond_0

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v1, "Removing audio volume change listener"

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 3
    :cond_0
    sget-object p1, Lcom/inmobi/media/x;->h:Ljava/util/concurrent/CopyOnWriteArraySet;

    .line 4
    iget-object v1, p0, Lcom/inmobi/media/v;->b:Lcom/inmobi/media/k;

    .line 240
    invoke-virtual {p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/ref/WeakReference;

    .line 241
    invoke-virtual {v2}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    invoke-virtual {v2}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_1

    .line 242
    :cond_2
    sget-object v3, Lcom/inmobi/media/x;->h:Ljava/util/concurrent/CopyOnWriteArraySet;

    .line 243
    invoke-virtual {v3, v2}, Ljava/util/concurrent/CopyOnWriteArraySet;->remove(Ljava/lang/Object;)Z

    goto :goto_0

    .line 244
    :cond_3
    sget-object p1, Lcom/inmobi/media/x;->h:Ljava/util/concurrent/CopyOnWriteArraySet;

    .line 245
    invoke-virtual {p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_5

    .line 246
    iget-object p1, p0, Lcom/inmobi/media/v;->a:Lcom/inmobi/media/am;

    if-eqz p1, :cond_4

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v1, "Stopping audio volume change listener"

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 247
    :cond_4
    sget-object p1, Lcom/inmobi/media/x;->a:Lcom/inmobi/media/x;

    iget-object p1, p0, Lcom/inmobi/media/v;->a:Lcom/inmobi/media/am;

    .line 248
    invoke-static {p1}, Lcom/inmobi/media/x;->b(Lcom/inmobi/media/am;)V

    .line 249
    :cond_5
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
