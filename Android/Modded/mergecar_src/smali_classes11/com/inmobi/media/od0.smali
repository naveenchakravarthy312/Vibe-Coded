.class public final Lcom/inmobi/media/od0;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public a:Lkotlinx/coroutines/sync/Mutex;

.field public b:Lcom/inmobi/media/pd0;

.field public c:Z

.field public d:I

.field public final synthetic e:Lcom/inmobi/media/pd0;

.field public final synthetic f:Z


# direct methods
.method public constructor <init>(Lcom/inmobi/media/pd0;ZLkotlin/coroutines/Continuation;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/od0;->e:Lcom/inmobi/media/pd0;

    iput-boolean p2, p0, Lcom/inmobi/media/od0;->f:Z

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    .line 1
    new-instance p1, Lcom/inmobi/media/od0;

    iget-object v0, p0, Lcom/inmobi/media/od0;->e:Lcom/inmobi/media/pd0;

    iget-boolean v1, p0, Lcom/inmobi/media/od0;->f:Z

    invoke-direct {p1, v0, v1, p2}, Lcom/inmobi/media/od0;-><init>(Lcom/inmobi/media/pd0;ZLkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 1
    new-instance p1, Lcom/inmobi/media/od0;

    iget-object v0, p0, Lcom/inmobi/media/od0;->e:Lcom/inmobi/media/pd0;

    iget-boolean v1, p0, Lcom/inmobi/media/od0;->f:Z

    invoke-direct {p1, v0, v1, p2}, Lcom/inmobi/media/od0;-><init>(Lcom/inmobi/media/pd0;ZLkotlin/coroutines/Continuation;)V

    .line 2
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/inmobi/media/od0;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 1
    iget v1, p0, Lcom/inmobi/media/od0;->d:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v1, :cond_2

    if-eq v1, v3, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_4

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    iget-boolean v1, p0, Lcom/inmobi/media/od0;->c:Z

    iget-object v5, p0, Lcom/inmobi/media/od0;->b:Lcom/inmobi/media/pd0;

    iget-object v6, p0, Lcom/inmobi/media/od0;->a:Lkotlinx/coroutines/sync/Mutex;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 2
    iget-object v5, p0, Lcom/inmobi/media/od0;->e:Lcom/inmobi/media/pd0;

    .line 3
    iget-object v6, v5, Lcom/inmobi/media/pd0;->b:Lkotlinx/coroutines/sync/Mutex;

    .line 4
    iget-boolean v1, p0, Lcom/inmobi/media/od0;->f:Z

    .line 121
    iput-object v6, p0, Lcom/inmobi/media/od0;->a:Lkotlinx/coroutines/sync/Mutex;

    iput-object v5, p0, Lcom/inmobi/media/od0;->b:Lcom/inmobi/media/pd0;

    iput-boolean v1, p0, Lcom/inmobi/media/od0;->c:Z

    iput v3, p0, Lcom/inmobi/media/od0;->d:I

    invoke-interface {v6, v4, p0}, Lkotlinx/coroutines/sync/Mutex;->lock(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    goto :goto_3

    .line 122
    :cond_3
    :goto_0
    :try_start_0
    iput-boolean v1, v5, Lcom/inmobi/media/pd0;->f:Z

    if-eqz v1, :cond_5

    .line 123
    iget-object p1, v5, Lcom/inmobi/media/pd0;->c:Lcom/inmobi/media/jd0;

    .line 124
    sget-object v1, Lcom/inmobi/media/jd0;->b:Lcom/inmobi/media/jd0;

    if-ne p1, v1, :cond_5

    .line 125
    iget-boolean p1, v5, Lcom/inmobi/media/pd0;->e:Z

    if-nez p1, :cond_5

    .line 126
    iget-object p1, v5, Lcom/inmobi/media/pd0;->g:Ljava/util/LinkedHashSet;

    .line 127
    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 128
    iget-object p1, v5, Lcom/inmobi/media/pd0;->h:Ljava/util/LinkedHashSet;

    .line 129
    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_4

    goto :goto_1

    .line 130
    :cond_4
    iput-boolean v3, v5, Lcom/inmobi/media/pd0;->e:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :cond_5
    :goto_1
    const/4 v3, 0x0

    .line 131
    :goto_2
    invoke-interface {v6, v4}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    if-eqz v3, :cond_6

    .line 132
    iget-object p1, p0, Lcom/inmobi/media/od0;->e:Lcom/inmobi/media/pd0;

    iput-object v4, p0, Lcom/inmobi/media/od0;->a:Lkotlinx/coroutines/sync/Mutex;

    iput-object v4, p0, Lcom/inmobi/media/od0;->b:Lcom/inmobi/media/pd0;

    iput v2, p0, Lcom/inmobi/media/od0;->d:I

    .line 133
    invoke-virtual {p1, p0}, Lcom/inmobi/media/pd0;->a(Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_6

    :goto_3
    return-object v0

    .line 134
    :cond_6
    :goto_4
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    :catchall_0
    move-exception p1

    .line 243
    invoke-interface {v6, v4}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    throw p1
.end method
