.class public final Lcom/moloco/sdk/internal/bidsession/c;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/moloco/sdk/internal/bidsession/c$a;,
        Lcom/moloco/sdk/internal/bidsession/c$b;,
        Lcom/moloco/sdk/internal/bidsession/c$c;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nBidSessionRepository.kt\nKotlin\n*S Kotlin\n*F\n+ 1 BidSessionRepository.kt\ncom/moloco/sdk/internal/bidsession/BidSessionRepository\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,367:1\n1#2:368\n*E\n"
.end annotation


# static fields
.field public static final n:Lcom/moloco/sdk/internal/bidsession/c$a;

.field public static final o:I

.field public static final p:Ljava/lang/String; = "BidSessionRepository"

.field public static final q:Ljava/lang/String; = "bid_session_store"


# instance fields
.field public final a:Lcom/moloco/sdk/internal/services/w;

.field public final b:Lcom/moloco/sdk/internal/services/I;

.field public final c:Lcom/moloco/sdk/acm/recorder/MetricsRecorder;

.field public final d:Lkotlinx/coroutines/CoroutineScope;

.field public e:Z

.field public f:Z

.field public g:J

.field public h:Lcom/moloco/sdk/internal/bidsession/d;

.field public i:J

.field public j:I

.field public k:Z

.field public l:Lkotlinx/coroutines/CompletableDeferred;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/CompletableDeferred<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field public final m:Lkotlinx/coroutines/sync/Mutex;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/moloco/sdk/internal/bidsession/c$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/moloco/sdk/internal/bidsession/c$a;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/moloco/sdk/internal/bidsession/c;->n:Lcom/moloco/sdk/internal/bidsession/c$a;

    const/16 v0, 0x8

    sput v0, Lcom/moloco/sdk/internal/bidsession/c;->o:I

    return-void
.end method

.method public constructor <init>(Lcom/moloco/sdk/internal/services/w;Lcom/moloco/sdk/internal/services/I;Lcom/moloco/sdk/acm/recorder/MetricsRecorder;Lkotlinx/coroutines/CoroutineScope;)V
    .locals 1

    const-string v0, "dataStoreService"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "timeProvider"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "metricsRecorder"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "scope"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/moloco/sdk/internal/bidsession/c;->a:Lcom/moloco/sdk/internal/services/w;

    .line 3
    iput-object p2, p0, Lcom/moloco/sdk/internal/bidsession/c;->b:Lcom/moloco/sdk/internal/services/I;

    .line 4
    iput-object p3, p0, Lcom/moloco/sdk/internal/bidsession/c;->c:Lcom/moloco/sdk/acm/recorder/MetricsRecorder;

    .line 5
    iput-object p4, p0, Lcom/moloco/sdk/internal/bidsession/c;->d:Lkotlinx/coroutines/CoroutineScope;

    const/4 p1, 0x1

    const/4 p2, 0x0

    const/4 p3, 0x0

    .line 37
    invoke-static {p3, p1, p2}, Lkotlinx/coroutines/sync/MutexKt;->Mutex$default(ZILjava/lang/Object;)Lkotlinx/coroutines/sync/Mutex;

    move-result-object p1

    iput-object p1, p0, Lcom/moloco/sdk/internal/bidsession/c;->m:Lkotlinx/coroutines/sync/Mutex;

    return-void
.end method

.method public synthetic constructor <init>(Lcom/moloco/sdk/internal/services/w;Lcom/moloco/sdk/internal/services/I;Lcom/moloco/sdk/acm/recorder/MetricsRecorder;Lkotlinx/coroutines/CoroutineScope;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_0

    .line 38
    sget-object p3, Lcom/moloco/sdk/acm/recorder/MetricsRecorder;->Companion:Lcom/moloco/sdk/acm/recorder/MetricsRecorder$Companion;

    invoke-virtual {p3}, Lcom/moloco/sdk/acm/recorder/MetricsRecorder$Companion;->withNoMediation()Lcom/moloco/sdk/acm/recorder/MetricsRecorder;

    move-result-object p3

    :cond_0
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_1

    .line 39
    invoke-static {}, Lcom/moloco/sdk/internal/scheduling/b;->a()Lcom/moloco/sdk/internal/scheduling/DispatcherProvider;

    move-result-object p4

    invoke-interface {p4}, Lcom/moloco/sdk/internal/scheduling/DispatcherProvider;->getIo()Lkotlin/coroutines/CoroutineContext;

    move-result-object p4

    const/4 p5, 0x1

    const/4 p6, 0x0

    invoke-static {p6, p5, p6}, Lkotlinx/coroutines/SupervisorKt;->SupervisorJob$default(Lkotlinx/coroutines/Job;ILjava/lang/Object;)Lkotlinx/coroutines/CompletableJob;

    move-result-object p5

    invoke-interface {p4, p5}, Lkotlin/coroutines/CoroutineContext;->plus(Lkotlin/coroutines/CoroutineContext;)Lkotlin/coroutines/CoroutineContext;

    move-result-object p4

    invoke-static {p4}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object p4

    .line 40
    :cond_1
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/moloco/sdk/internal/bidsession/c;-><init>(Lcom/moloco/sdk/internal/services/w;Lcom/moloco/sdk/internal/services/I;Lcom/moloco/sdk/acm/recorder/MetricsRecorder;Lkotlinx/coroutines/CoroutineScope;)V

    return-void
.end method

.method public static final synthetic a(Lcom/moloco/sdk/internal/bidsession/c;)Lcom/moloco/sdk/internal/services/w;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/moloco/sdk/internal/bidsession/c;->a:Lcom/moloco/sdk/internal/services/w;

    return-object p0
.end method

.method public static final synthetic a(Lcom/moloco/sdk/internal/bidsession/c;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    .line 2
    invoke-virtual {p0, p1, p2}, Lcom/moloco/sdk/internal/bidsession/c;->a(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic b(Lcom/moloco/sdk/internal/bidsession/c;)Lkotlinx/coroutines/sync/Mutex;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/moloco/sdk/internal/bidsession/c;->m:Lkotlinx/coroutines/sync/Mutex;

    return-object p0
.end method

.method public static final synthetic c(Lcom/moloco/sdk/internal/bidsession/c;)Lcom/moloco/sdk/internal/bidsession/c$c;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/moloco/sdk/internal/bidsession/c;->f()Lcom/moloco/sdk/internal/bidsession/c$c;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final declared-synchronized a()J
    .locals 2

    monitor-enter p0

    .line 145
    :try_start_0
    iget-wide v0, p0, Lcom/moloco/sdk/internal/bidsession/c;->i:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-wide v0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public final declared-synchronized a(ZJ)Ljava/lang/Integer;
    .locals 0

    monitor-enter p0

    .line 40
    :try_start_0
    invoke-virtual {p0, p1, p2, p3}, Lcom/moloco/sdk/internal/bidsession/c;->b(ZJ)Ljava/lang/Integer;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final a(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p2, Lcom/moloco/sdk/internal/bidsession/c$e;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lcom/moloco/sdk/internal/bidsession/c$e;

    iget v1, v0, Lcom/moloco/sdk/internal/bidsession/c$e;->e:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/moloco/sdk/internal/bidsession/c$e;->e:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/moloco/sdk/internal/bidsession/c$e;

    invoke-direct {v0, p0, p2}, Lcom/moloco/sdk/internal/bidsession/c$e;-><init>(Lcom/moloco/sdk/internal/bidsession/c;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p2, v0, Lcom/moloco/sdk/internal/bidsession/c$e;->c:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 16
    iget v2, v0, Lcom/moloco/sdk/internal/bidsession/c$e;->e:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget p1, v0, Lcom/moloco/sdk/internal/bidsession/c$e;->b:I

    iget-object v0, v0, Lcom/moloco/sdk/internal/bidsession/c$e;->a:Ljava/lang/Object;

    move-object v1, v0

    check-cast v1, Lcom/moloco/sdk/internal/bidsession/c;

    :try_start_0
    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/util/concurrent/CancellationException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    move-object p2, v0

    move-object v3, p2

    move-object p2, v1

    goto :goto_2

    :catch_1
    move-exception v0

    move-object p2, v0

    goto :goto_3

    .line 17
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 23
    :try_start_1
    iget-object p2, p0, Lcom/moloco/sdk/internal/bidsession/c;->a:Lcom/moloco/sdk/internal/services/w;

    const-string v2, "bid_session_store"

    iput-object p0, v0, Lcom/moloco/sdk/internal/bidsession/c$e;->a:Ljava/lang/Object;

    iput p1, v0, Lcom/moloco/sdk/internal/bidsession/c$e;->b:I

    iput v3, v0, Lcom/moloco/sdk/internal/bidsession/c$e;->e:I

    invoke-interface {p2, v2, v0}, Lcom/moloco/sdk/internal/services/w;->d(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p2
    :try_end_1
    .catch Ljava/util/concurrent/CancellationException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    if-ne p2, v1, :cond_3

    return-object v1

    :cond_3
    move-object v1, p0

    .line 24
    :goto_1
    :try_start_2
    check-cast p2, Ljava/lang/String;
    :try_end_2
    .catch Ljava/util/concurrent/CancellationException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 33
    invoke-virtual {v1, p2, p1}, Lcom/moloco/sdk/internal/bidsession/c;->a(Ljava/lang/String;I)V

    .line 34
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    :catch_2
    move-exception v0

    move-object p2, v0

    move-object v3, p2

    move-object p2, p0

    .line 35
    :goto_2
    sget-object v0, Lcom/moloco/sdk/internal/MolocoLogger;->INSTANCE:Lcom/moloco/sdk/internal/MolocoLogger;

    const/16 v5, 0x8

    const/4 v6, 0x0

    const-string v1, "BidSessionRepository"

    const-string v2, "Error reading persisted bid session"

    const/4 v4, 0x0

    invoke-static/range {v0 .. v6}, Lcom/moloco/sdk/internal/MolocoLogger;->error$default(Lcom/moloco/sdk/internal/MolocoLogger;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;ZILjava/lang/Object;)V

    .line 36
    invoke-virtual {p2, p1}, Lcom/moloco/sdk/internal/bidsession/c;->a(I)V

    .line 37
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    :catch_3
    move-exception v0

    move-object p2, v0

    move-object v1, p0

    .line 38
    :goto_3
    invoke-virtual {v1, p1}, Lcom/moloco/sdk/internal/bidsession/c;->a(I)V

    .line 39
    throw p2
.end method

.method public final a(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/Long;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p1, Lcom/moloco/sdk/internal/bidsession/c$f;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lcom/moloco/sdk/internal/bidsession/c$f;

    iget v1, v0, Lcom/moloco/sdk/internal/bidsession/c$f;->d:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/moloco/sdk/internal/bidsession/c$f;->d:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/moloco/sdk/internal/bidsession/c$f;

    invoke-direct {v0, p0, p1}, Lcom/moloco/sdk/internal/bidsession/c$f;-><init>(Lcom/moloco/sdk/internal/bidsession/c;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p1, v0, Lcom/moloco/sdk/internal/bidsession/c$f;->b:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 6
    iget v2, v0, Lcom/moloco/sdk/internal/bidsession/c$f;->d:I

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v2, :cond_3

    if-eq v2, v4, :cond_2

    if-ne v2, v3, :cond_1

    goto :goto_1

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    :goto_1
    iget-object v2, v0, Lcom/moloco/sdk/internal/bidsession/c$f;->a:Ljava/lang/Object;

    check-cast v2, Lcom/moloco/sdk/internal/bidsession/c;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_3

    :cond_3
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v2, p0

    .line 8
    :cond_4
    invoke-virtual {v2}, Lcom/moloco/sdk/internal/bidsession/c;->e()Lcom/moloco/sdk/internal/bidsession/c$b;

    move-result-object p1

    .line 9
    invoke-virtual {p1}, Lcom/moloco/sdk/internal/bidsession/c$b;->c()Ljava/lang/Integer;

    move-result-object v5

    if-eqz v5, :cond_5

    .line 10
    invoke-virtual {p1}, Lcom/moloco/sdk/internal/bidsession/c$b;->c()Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput-object v2, v0, Lcom/moloco/sdk/internal/bidsession/c$f;->a:Ljava/lang/Object;

    iput v4, v0, Lcom/moloco/sdk/internal/bidsession/c$f;->d:I

    invoke-virtual {v2, p1, v0}, Lcom/moloco/sdk/internal/bidsession/c;->a(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_6

    goto :goto_2

    .line 12
    :cond_5
    invoke-virtual {p1}, Lcom/moloco/sdk/internal/bidsession/c$b;->d()Lkotlinx/coroutines/CompletableDeferred;

    move-result-object p1

    if-eqz p1, :cond_6

    iput-object v2, v0, Lcom/moloco/sdk/internal/bidsession/c$f;->a:Ljava/lang/Object;

    iput v3, v0, Lcom/moloco/sdk/internal/bidsession/c$f;->d:I

    invoke-interface {p1, v0}, Lkotlinx/coroutines/CompletableDeferred;->await(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_6

    :goto_2
    return-object v1

    .line 15
    :cond_6
    :goto_3
    invoke-virtual {v2}, Lcom/moloco/sdk/internal/bidsession/c;->h()Ljava/lang/Long;

    move-result-object p1

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    invoke-static {v0, v1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxLong(J)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public final a(ZJLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZJ",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 3
    invoke-virtual {p0, p1, p2, p3}, Lcom/moloco/sdk/internal/bidsession/c;->a(ZJ)Ljava/lang/Integer;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 4
    invoke-virtual {p0, p1, p4}, Lcom/moloco/sdk/internal/bidsession/c;->a(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p2

    if-ne p1, p2, :cond_0

    return-object p1

    :cond_0
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 5
    :cond_1
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final declared-synchronized a(I)V
    .locals 1

    monitor-enter p0

    .line 41
    :try_start_0
    iget v0, p0, Lcom/moloco/sdk/internal/bidsession/c;->j:I

    if-ne p1, v0, :cond_0

    const/4 p1, 0x0

    .line 42
    iput-boolean p1, p0, Lcom/moloco/sdk/internal/bidsession/c;->k:Z

    .line 43
    iget-object p1, p0, Lcom/moloco/sdk/internal/bidsession/c;->l:Lkotlinx/coroutines/CompletableDeferred;

    const/4 v0, 0x0

    .line 44
    iput-object v0, p0, Lcom/moloco/sdk/internal/bidsession/c;->l:Lkotlinx/coroutines/CompletableDeferred;

    if-eqz p1, :cond_0

    .line 45
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-interface {p1, v0}, Lkotlinx/coroutines/CompletableDeferred;->complete(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final declared-synchronized a(Ljava/lang/String;I)V
    .locals 9

    monitor-enter p0

    .line 46
    :try_start_0
    iget v0, p0, Lcom/moloco/sdk/internal/bidsession/c;->j:I

    if-ne p2, v0, :cond_c

    iget-boolean p2, p0, Lcom/moloco/sdk/internal/bidsession/c;->f:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez p2, :cond_0

    goto/16 :goto_3

    :cond_0
    const/4 p2, 0x0

    const/4 v1, 0x0

    .line 49
    :try_start_1
    iget-object v0, p0, Lcom/moloco/sdk/internal/bidsession/c;->h:Lcom/moloco/sdk/internal/bidsession/d;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v0, :cond_9

    if-nez p1, :cond_1

    goto/16 :goto_2

    .line 52
    :cond_1
    :try_start_2
    sget-object v0, Lkotlinx/serialization/json/Json;->Default:Lkotlinx/serialization/json/Json$Default;

    sget-object v2, Lcom/moloco/sdk/internal/bidsession/c$c;->Companion:Lcom/moloco/sdk/internal/bidsession/c$c$b;

    invoke-virtual {v2}, Lcom/moloco/sdk/internal/bidsession/c$c$b;->serializer()Lkotlinx/serialization/KSerializer;

    move-result-object v2

    invoke-virtual {v0, v2, p1}, Lkotlinx/serialization/json/Json$Default;->decodeFromString(Lkotlinx/serialization/DeserializationStrategy;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/moloco/sdk/internal/bidsession/c$c;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 59
    :try_start_3
    invoke-virtual {p1}, Lcom/moloco/sdk/internal/bidsession/c$c;->e()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v0
    :try_end_3
    .catch Ljava/lang/IllegalArgumentException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_0

    :catch_0
    move-object v0, v1

    :goto_0
    if-eqz v0, :cond_6

    .line 63
    :try_start_4
    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/moloco/sdk/internal/bidsession/c$c;->e()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    invoke-static {v0, v2, v3}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_1

    .line 68
    :cond_2
    iget-object v0, p0, Lcom/moloco/sdk/internal/bidsession/c;->b:Lcom/moloco/sdk/internal/services/I;

    invoke-interface {v0}, Lcom/moloco/sdk/internal/services/I;->a()J

    move-result-wide v2

    .line 69
    invoke-virtual {p1}, Lcom/moloco/sdk/internal/bidsession/c$c;->f()J

    move-result-wide v4

    invoke-virtual {p0, v4, v5, v2, v3}, Lcom/moloco/sdk/internal/bidsession/c;->a(JJ)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 70
    iget-object p1, p0, Lcom/moloco/sdk/internal/bidsession/c;->c:Lcom/moloco/sdk/acm/recorder/MetricsRecorder;

    new-instance v0, Lcom/moloco/sdk/acm/CountEvent;

    sget-object v2, Lcom/moloco/sdk/internal/client_metrics_data/b;->s0:Lcom/moloco/sdk/internal/client_metrics_data/b;

    invoke-virtual {v2}, Lcom/moloco/sdk/internal/client_metrics_data/b;->c()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/moloco/sdk/acm/CountEvent;-><init>(Ljava/lang/String;)V

    invoke-interface {p1, v0}, Lcom/moloco/sdk/acm/recorder/MetricsRecorder;->recordCountEvent(Lcom/moloco/sdk/acm/CountEvent;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 77
    :try_start_5
    iput-boolean p2, p0, Lcom/moloco/sdk/internal/bidsession/c;->k:Z

    .line 78
    iget-object p1, p0, Lcom/moloco/sdk/internal/bidsession/c;->l:Lkotlinx/coroutines/CompletableDeferred;

    .line 79
    iput-object v1, p0, Lcom/moloco/sdk/internal/bidsession/c;->l:Lkotlinx/coroutines/CompletableDeferred;

    if-eqz p1, :cond_3

    .line 80
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-interface {p1, p2}, Lkotlinx/coroutines/CompletableDeferred;->complete(Ljava/lang/Object;)Z
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :cond_3
    monitor-exit p0

    return-void

    .line 81
    :cond_4
    :try_start_6
    new-instance v2, Lcom/moloco/sdk/internal/bidsession/d;

    invoke-virtual {p1}, Lcom/moloco/sdk/internal/bidsession/c$c;->e()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lcom/moloco/sdk/internal/bidsession/c$c;->d()J

    move-result-wide v4

    invoke-virtual {p1}, Lcom/moloco/sdk/internal/bidsession/c$c;->f()J

    move-result-wide v6

    invoke-direct/range {v2 .. v7}, Lcom/moloco/sdk/internal/bidsession/d;-><init>(Ljava/lang/String;JJ)V

    iput-object v2, p0, Lcom/moloco/sdk/internal/bidsession/c;->h:Lcom/moloco/sdk/internal/bidsession/d;

    .line 82
    iget-object p1, p0, Lcom/moloco/sdk/internal/bidsession/c;->c:Lcom/moloco/sdk/acm/recorder/MetricsRecorder;

    new-instance v0, Lcom/moloco/sdk/acm/CountEvent;

    sget-object v2, Lcom/moloco/sdk/internal/client_metrics_data/b;->r0:Lcom/moloco/sdk/internal/client_metrics_data/b;

    invoke-virtual {v2}, Lcom/moloco/sdk/internal/client_metrics_data/b;->c()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/moloco/sdk/acm/CountEvent;-><init>(Ljava/lang/String;)V

    invoke-interface {p1, v0}, Lcom/moloco/sdk/acm/recorder/MetricsRecorder;->recordCountEvent(Lcom/moloco/sdk/acm/CountEvent;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 84
    :try_start_7
    iput-boolean p2, p0, Lcom/moloco/sdk/internal/bidsession/c;->k:Z

    .line 85
    iget-object p1, p0, Lcom/moloco/sdk/internal/bidsession/c;->l:Lkotlinx/coroutines/CompletableDeferred;

    .line 86
    iput-object v1, p0, Lcom/moloco/sdk/internal/bidsession/c;->l:Lkotlinx/coroutines/CompletableDeferred;

    if-eqz p1, :cond_5

    .line 87
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-interface {p1, p2}, Lkotlinx/coroutines/CompletableDeferred;->complete(Ljava/lang/Object;)Z
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    :cond_5
    monitor-exit p0

    return-void

    .line 88
    :cond_6
    :goto_1
    :try_start_8
    sget-object v2, Lcom/moloco/sdk/internal/MolocoLogger;->INSTANCE:Lcom/moloco/sdk/internal/MolocoLogger;

    const-string v3, "BidSessionRepository"

    const-string v4, "Discarding persisted bid session with invalid sessionId"

    const/16 v7, 0xc

    const/4 v8, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v2 .. v8}, Lcom/moloco/sdk/internal/MolocoLogger;->error$default(Lcom/moloco/sdk/internal/MolocoLogger;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;ZILjava/lang/Object;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 101
    :try_start_9
    iput-boolean p2, p0, Lcom/moloco/sdk/internal/bidsession/c;->k:Z

    .line 102
    iget-object p1, p0, Lcom/moloco/sdk/internal/bidsession/c;->l:Lkotlinx/coroutines/CompletableDeferred;

    .line 103
    iput-object v1, p0, Lcom/moloco/sdk/internal/bidsession/c;->l:Lkotlinx/coroutines/CompletableDeferred;

    if-eqz p1, :cond_7

    .line 104
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-interface {p1, p2}, Lkotlinx/coroutines/CompletableDeferred;->complete(Ljava/lang/Object;)Z
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    :cond_7
    monitor-exit p0

    return-void

    :catch_1
    move-exception v0

    move-object p1, v0

    move-object v5, p1

    .line 105
    :try_start_a
    sget-object v2, Lcom/moloco/sdk/internal/MolocoLogger;->INSTANCE:Lcom/moloco/sdk/internal/MolocoLogger;

    const-string v3, "BidSessionRepository"

    const-string v4, "Error deserializing persisted bid session"

    const/16 v7, 0x8

    const/4 v8, 0x0

    const/4 v6, 0x0

    invoke-static/range {v2 .. v8}, Lcom/moloco/sdk/internal/MolocoLogger;->error$default(Lcom/moloco/sdk/internal/MolocoLogger;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;ZILjava/lang/Object;)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    .line 128
    :try_start_b
    iput-boolean p2, p0, Lcom/moloco/sdk/internal/bidsession/c;->k:Z

    .line 129
    iget-object p1, p0, Lcom/moloco/sdk/internal/bidsession/c;->l:Lkotlinx/coroutines/CompletableDeferred;

    .line 130
    iput-object v1, p0, Lcom/moloco/sdk/internal/bidsession/c;->l:Lkotlinx/coroutines/CompletableDeferred;

    if-eqz p1, :cond_8

    .line 131
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-interface {p1, p2}, Lkotlinx/coroutines/CompletableDeferred;->complete(Ljava/lang/Object;)Z
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_1

    :cond_8
    monitor-exit p0

    return-void

    .line 132
    :cond_9
    :goto_2
    :try_start_c
    iput-boolean p2, p0, Lcom/moloco/sdk/internal/bidsession/c;->k:Z

    .line 133
    iget-object p1, p0, Lcom/moloco/sdk/internal/bidsession/c;->l:Lkotlinx/coroutines/CompletableDeferred;

    .line 134
    iput-object v1, p0, Lcom/moloco/sdk/internal/bidsession/c;->l:Lkotlinx/coroutines/CompletableDeferred;

    if-eqz p1, :cond_a

    .line 135
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-interface {p1, p2}, Lkotlinx/coroutines/CompletableDeferred;->complete(Ljava/lang/Object;)Z
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_1

    :cond_a
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    move-object p1, v0

    .line 136
    :try_start_d
    iput-boolean p2, p0, Lcom/moloco/sdk/internal/bidsession/c;->k:Z

    .line 137
    iget-object p2, p0, Lcom/moloco/sdk/internal/bidsession/c;->l:Lkotlinx/coroutines/CompletableDeferred;

    .line 138
    iput-object v1, p0, Lcom/moloco/sdk/internal/bidsession/c;->l:Lkotlinx/coroutines/CompletableDeferred;

    if-eqz p2, :cond_b

    .line 139
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-interface {p2, v0}, Lkotlinx/coroutines/CompletableDeferred;->complete(Ljava/lang/Object;)Z

    :cond_b
    throw p1
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_1

    :cond_c
    :goto_3
    monitor-exit p0

    return-void

    :catchall_1
    move-exception v0

    move-object p1, v0

    :try_start_e
    monitor-exit p0
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_1

    throw p1
.end method

.method public final a(JJ)Z
    .locals 2

    cmp-long v0, p3, p1

    const/4 v1, 0x0

    if-gtz v0, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x1

    .line 140
    :try_start_0
    invoke-static {p3, p4, p1, p2}, Ljava/lang/Math;->subtractExact(JJ)J

    move-result-wide p1
    :try_end_0
    .catch Ljava/lang/ArithmeticException; {:try_start_0 .. :try_end_0} :catch_0

    .line 144
    iget-wide p3, p0, Lcom/moloco/sdk/internal/bidsession/c;->g:J

    cmp-long p1, p1, p3

    if-lez p1, :cond_1

    return v0

    :cond_1
    return v1

    :catch_0
    return v0
.end method

.method public final declared-synchronized b()Lcom/moloco/sdk/internal/bidsession/d;
    .locals 1

    monitor-enter p0

    .line 19
    :try_start_0
    iget-boolean v0, p0, Lcom/moloco/sdk/internal/bidsession/c;->e:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/moloco/sdk/internal/bidsession/c;->f:Z

    if-nez v0, :cond_0

    goto :goto_0

    .line 20
    :cond_0
    iget-object v0, p0, Lcom/moloco/sdk/internal/bidsession/c;->h:Lcom/moloco/sdk/internal/bidsession/d;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :cond_1
    :goto_0
    monitor-exit p0

    const/4 v0, 0x0

    return-object v0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public final b(ZJ)Ljava/lang/Integer;
    .locals 2

    .line 2
    iget-object v0, p0, Lcom/moloco/sdk/internal/bidsession/c;->l:Lkotlinx/coroutines/CompletableDeferred;

    const/4 v1, 0x1

    .line 3
    iput-boolean v1, p0, Lcom/moloco/sdk/internal/bidsession/c;->e:Z

    .line 4
    iput-boolean p1, p0, Lcom/moloco/sdk/internal/bidsession/c;->f:Z

    .line 5
    iput-wide p2, p0, Lcom/moloco/sdk/internal/bidsession/c;->g:J

    .line 6
    iget p2, p0, Lcom/moloco/sdk/internal/bidsession/c;->j:I

    add-int/2addr p2, v1

    iput p2, p0, Lcom/moloco/sdk/internal/bidsession/c;->j:I

    const/4 p3, 0x0

    if-nez p1, :cond_1

    .line 9
    iput-object p3, p0, Lcom/moloco/sdk/internal/bidsession/c;->h:Lcom/moloco/sdk/internal/bidsession/d;

    const/4 p1, 0x0

    .line 10
    iput-boolean p1, p0, Lcom/moloco/sdk/internal/bidsession/c;->k:Z

    .line 11
    iput-object p3, p0, Lcom/moloco/sdk/internal/bidsession/c;->l:Lkotlinx/coroutines/CompletableDeferred;

    if-eqz v0, :cond_0

    .line 12
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-interface {v0, p1}, Lkotlinx/coroutines/CompletableDeferred;->complete(Ljava/lang/Object;)Z

    :cond_0
    return-object p3

    .line 15
    :cond_1
    iput-boolean v1, p0, Lcom/moloco/sdk/internal/bidsession/c;->k:Z

    .line 16
    invoke-static {p3, v1, p3}, Lkotlinx/coroutines/CompletableDeferredKt;->CompletableDeferred$default(Lkotlinx/coroutines/Job;ILjava/lang/Object;)Lkotlinx/coroutines/CompletableDeferred;

    move-result-object p1

    iput-object p1, p0, Lcom/moloco/sdk/internal/bidsession/c;->l:Lkotlinx/coroutines/CompletableDeferred;

    if-eqz v0, :cond_2

    .line 17
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-interface {v0, p1}, Lkotlinx/coroutines/CompletableDeferred;->complete(Ljava/lang/Object;)Z

    .line 18
    :cond_2
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

.method public final declared-synchronized c()V
    .locals 4

    monitor-enter p0

    .line 2
    :try_start_0
    iget-wide v0, p0, Lcom/moloco/sdk/internal/bidsession/c;->i:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/moloco/sdk/internal/bidsession/c;->i:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public final d()V
    .locals 6

    .line 1
    iget-object v0, p0, Lcom/moloco/sdk/internal/bidsession/c;->d:Lkotlinx/coroutines/CoroutineScope;

    new-instance v3, Lcom/moloco/sdk/internal/bidsession/c$d;

    const/4 v1, 0x0

    invoke-direct {v3, p0, v1}, Lcom/moloco/sdk/internal/bidsession/c$d;-><init>(Lcom/moloco/sdk/internal/bidsession/c;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    const/4 v2, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final declared-synchronized e()Lcom/moloco/sdk/internal/bidsession/c$b;
    .locals 5

    monitor-enter p0

    .line 1
    :try_start_0
    iget-boolean v0, p0, Lcom/moloco/sdk/internal/bidsession/c;->e:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 2
    new-instance v0, Lcom/moloco/sdk/internal/bidsession/c$b;

    const/4 v2, 0x1

    const-wide/32 v3, 0x1b7740

    .line 3
    invoke-virtual {p0, v2, v3, v4}, Lcom/moloco/sdk/internal/bidsession/c;->b(ZJ)Ljava/lang/Integer;

    move-result-object v2

    .line 4
    invoke-direct {v0, v2, v1}, Lcom/moloco/sdk/internal/bidsession/c$b;-><init>(Ljava/lang/Integer;Lkotlinx/coroutines/CompletableDeferred;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    .line 9
    :cond_0
    :try_start_1
    new-instance v0, Lcom/moloco/sdk/internal/bidsession/c$b;

    iget-object v2, p0, Lcom/moloco/sdk/internal/bidsession/c;->l:Lkotlinx/coroutines/CompletableDeferred;

    invoke-direct {v0, v1, v2}, Lcom/moloco/sdk/internal/bidsession/c$b;-><init>(Ljava/lang/Integer;Lkotlinx/coroutines/CompletableDeferred;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method

.method public final declared-synchronized f()Lcom/moloco/sdk/internal/bidsession/c$c;
    .locals 7

    monitor-enter p0

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/moloco/sdk/internal/bidsession/c;->h:Lcom/moloco/sdk/internal/bidsession/d;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    monitor-exit p0

    const/4 v0, 0x0

    return-object v0

    .line 2
    :cond_0
    :try_start_1
    new-instance v1, Lcom/moloco/sdk/internal/bidsession/c$c;

    invoke-virtual {v0}, Lcom/moloco/sdk/internal/bidsession/d;->e()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Lcom/moloco/sdk/internal/bidsession/d;->d()J

    move-result-wide v3

    invoke-virtual {v0}, Lcom/moloco/sdk/internal/bidsession/d;->f()J

    move-result-wide v5

    invoke-direct/range {v1 .. v6}, Lcom/moloco/sdk/internal/bidsession/c$c;-><init>(Ljava/lang/String;JJ)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object v1

    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method

.method public final declared-synchronized g()V
    .locals 9

    monitor-enter p0

    .line 1
    :try_start_0
    iget-boolean v0, p0, Lcom/moloco/sdk/internal/bidsession/c;->e:Z

    if-eqz v0, :cond_5

    iget-boolean v0, p0, Lcom/moloco/sdk/internal/bidsession/c;->f:Z

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 3
    :cond_0
    iget-object v0, p0, Lcom/moloco/sdk/internal/bidsession/c;->b:Lcom/moloco/sdk/internal/services/I;

    invoke-interface {v0}, Lcom/moloco/sdk/internal/services/I;->a()J

    move-result-wide v3

    .line 4
    iget-object v1, p0, Lcom/moloco/sdk/internal/bidsession/c;->h:Lcom/moloco/sdk/internal/bidsession/d;

    if-eqz v1, :cond_1

    .line 5
    invoke-virtual {v1}, Lcom/moloco/sdk/internal/bidsession/d;->f()J

    move-result-wide v5

    invoke-virtual {p0, v5, v6, v3, v4}, Lcom/moloco/sdk/internal/bidsession/c;->a(JJ)Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_2

    .line 6
    iget-boolean v2, p0, Lcom/moloco/sdk/internal/bidsession/c;->k:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_2

    monitor-exit p0

    return-void

    :cond_2
    if-eqz v0, :cond_3

    .line 9
    :try_start_1
    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const/4 v7, 0x3

    const/4 v8, 0x0

    const/4 v2, 0x0

    move-wide v5, v3

    const-wide/16 v3, 0x0

    invoke-static/range {v1 .. v8}, Lcom/moloco/sdk/internal/bidsession/d;->a(Lcom/moloco/sdk/internal/bidsession/d;Ljava/lang/String;JJILjava/lang/Object;)Lcom/moloco/sdk/internal/bidsession/d;

    move-result-object v0

    goto :goto_1

    :cond_3
    move-wide v5, v3

    if-eqz v1, :cond_4

    .line 12
    iget-object v0, p0, Lcom/moloco/sdk/internal/bidsession/c;->c:Lcom/moloco/sdk/acm/recorder/MetricsRecorder;

    new-instance v1, Lcom/moloco/sdk/acm/CountEvent;

    sget-object v2, Lcom/moloco/sdk/internal/client_metrics_data/b;->s0:Lcom/moloco/sdk/internal/client_metrics_data/b;

    invoke-virtual {v2}, Lcom/moloco/sdk/internal/client_metrics_data/b;->c()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/moloco/sdk/acm/CountEvent;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v1}, Lcom/moloco/sdk/acm/recorder/MetricsRecorder;->recordCountEvent(Lcom/moloco/sdk/acm/CountEvent;)V

    .line 14
    :cond_4
    iget-object v0, p0, Lcom/moloco/sdk/internal/bidsession/c;->c:Lcom/moloco/sdk/acm/recorder/MetricsRecorder;

    new-instance v1, Lcom/moloco/sdk/acm/CountEvent;

    sget-object v2, Lcom/moloco/sdk/internal/client_metrics_data/b;->q0:Lcom/moloco/sdk/internal/client_metrics_data/b;

    invoke-virtual {v2}, Lcom/moloco/sdk/internal/client_metrics_data/b;->c()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/moloco/sdk/acm/CountEvent;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v1}, Lcom/moloco/sdk/acm/recorder/MetricsRecorder;->recordCountEvent(Lcom/moloco/sdk/acm/CountEvent;)V

    .line 15
    new-instance v1, Lcom/moloco/sdk/internal/bidsession/d;

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v0, "toString(...)"

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-wide v3, v5

    move-wide v5, v3

    invoke-direct/range {v1 .. v6}, Lcom/moloco/sdk/internal/bidsession/d;-><init>(Ljava/lang/String;JJ)V

    move-object v0, v1

    .line 18
    :goto_1
    iput-object v0, p0, Lcom/moloco/sdk/internal/bidsession/c;->h:Lcom/moloco/sdk/internal/bidsession/d;

    .line 19
    invoke-virtual {p0}, Lcom/moloco/sdk/internal/bidsession/c;->d()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-void

    :cond_5
    :goto_2
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method

.method public final declared-synchronized h()Ljava/lang/Long;
    .locals 2

    monitor-enter p0

    .line 1
    :try_start_0
    iget-boolean v0, p0, Lcom/moloco/sdk/internal/bidsession/c;->k:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    monitor-exit p0

    const/4 v0, 0x0

    return-object v0

    .line 2
    :cond_0
    :try_start_1
    invoke-virtual {p0}, Lcom/moloco/sdk/internal/bidsession/c;->g()V

    .line 5
    iget-wide v0, p0, Lcom/moloco/sdk/internal/bidsession/c;->i:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method
