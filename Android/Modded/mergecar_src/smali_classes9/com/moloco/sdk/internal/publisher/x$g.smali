.class public final Lcom/moloco/sdk/internal/publisher/x$g;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moloco/sdk/internal/publisher/x;->b(Ljava/lang/String;Lcom/moloco/sdk/publisher/MediationInfo;Lcom/moloco/sdk/internal/services/init/n;Lcom/moloco/sdk/acm/recorder/MetricsRecorder;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Lkotlinx/coroutines/CoroutineScope;",
        "Lkotlin/coroutines/Continuation<",
        "-",
        "Lcom/moloco/sdk/internal/x<",
        "Lcom/moloco/sdk/Init$SDKInitResponse;",
        "Lcom/moloco/sdk/internal/services/init/j;",
        ">;>;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.moloco.sdk.internal.publisher.InitializationHandler$startInitialization$2"
    f = "InitializationHandler.kt"
    i = {
        0x0,
        0x0,
        0x1,
        0x2
    }
    l = {
        0x8a,
        0x8e,
        0x93
    }
    m = "invokeSuspend"
    n = {
        "acmInitTimer",
        "startTime",
        "result",
        "result"
    }
    s = {
        "L$0",
        "J$0",
        "L$0",
        "L$0"
    }
.end annotation


# instance fields
.field public a:Ljava/lang/Object;

.field public b:J

.field public c:I

.field public final synthetic d:Lcom/moloco/sdk/acm/recorder/MetricsRecorder;

.field public final synthetic e:Lcom/moloco/sdk/internal/publisher/x;

.field public final synthetic f:Ljava/lang/String;

.field public final synthetic g:Lcom/moloco/sdk/publisher/MediationInfo;

.field public final synthetic h:Lcom/moloco/sdk/internal/services/init/n;

.field public final synthetic i:Lkotlin/jvm/functions/Function2;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function2<",
            "Lcom/moloco/sdk/Init$SDKInitResponse;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/moloco/sdk/acm/recorder/MetricsRecorder;Lcom/moloco/sdk/internal/publisher/x;Ljava/lang/String;Lcom/moloco/sdk/publisher/MediationInfo;Lcom/moloco/sdk/internal/services/init/n;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/moloco/sdk/acm/recorder/MetricsRecorder;",
            "Lcom/moloco/sdk/internal/publisher/x;",
            "Ljava/lang/String;",
            "Lcom/moloco/sdk/publisher/MediationInfo;",
            "Lcom/moloco/sdk/internal/services/init/n;",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Lcom/moloco/sdk/Init$SDKInitResponse;",
            "-",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;+",
            "Ljava/lang/Object;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/moloco/sdk/internal/publisher/x$g;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/moloco/sdk/internal/publisher/x$g;->d:Lcom/moloco/sdk/acm/recorder/MetricsRecorder;

    iput-object p2, p0, Lcom/moloco/sdk/internal/publisher/x$g;->e:Lcom/moloco/sdk/internal/publisher/x;

    iput-object p3, p0, Lcom/moloco/sdk/internal/publisher/x$g;->f:Ljava/lang/String;

    iput-object p4, p0, Lcom/moloco/sdk/internal/publisher/x$g;->g:Lcom/moloco/sdk/publisher/MediationInfo;

    iput-object p5, p0, Lcom/moloco/sdk/internal/publisher/x$g;->h:Lcom/moloco/sdk/internal/services/init/n;

    iput-object p6, p0, Lcom/moloco/sdk/internal/publisher/x$g;->i:Lkotlin/jvm/functions/Function2;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p7}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final a(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/moloco/sdk/internal/x<",
            "Lcom/moloco/sdk/Init$SDKInitResponse;",
            "Lcom/moloco/sdk/internal/services/init/j;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/moloco/sdk/internal/publisher/x$g;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/moloco/sdk/internal/publisher/x$g;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/moloco/sdk/internal/publisher/x$g;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Lkotlin/coroutines/Continuation<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/moloco/sdk/internal/publisher/x$g;

    iget-object v1, p0, Lcom/moloco/sdk/internal/publisher/x$g;->d:Lcom/moloco/sdk/acm/recorder/MetricsRecorder;

    iget-object v2, p0, Lcom/moloco/sdk/internal/publisher/x$g;->e:Lcom/moloco/sdk/internal/publisher/x;

    iget-object v3, p0, Lcom/moloco/sdk/internal/publisher/x$g;->f:Ljava/lang/String;

    iget-object v4, p0, Lcom/moloco/sdk/internal/publisher/x$g;->g:Lcom/moloco/sdk/publisher/MediationInfo;

    iget-object v5, p0, Lcom/moloco/sdk/internal/publisher/x$g;->h:Lcom/moloco/sdk/internal/services/init/n;

    iget-object v6, p0, Lcom/moloco/sdk/internal/publisher/x$g;->i:Lkotlin/jvm/functions/Function2;

    move-object v7, p2

    invoke-direct/range {v0 .. v7}, Lcom/moloco/sdk/internal/publisher/x$g;-><init>(Lcom/moloco/sdk/acm/recorder/MetricsRecorder;Lcom/moloco/sdk/internal/publisher/x;Ljava/lang/String;Lcom/moloco/sdk/publisher/MediationInfo;Lcom/moloco/sdk/internal/services/init/n;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)V

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/moloco/sdk/internal/publisher/x$g;->a(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 14

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 1
    iget v1, p0, Lcom/moloco/sdk/internal/publisher/x$g;->c:I

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v1, :cond_3

    if-eq v1, v4, :cond_2

    if-eq v1, v3, :cond_1

    if-ne v1, v2, :cond_0

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/moloco/sdk/internal/publisher/x$g;->a:Ljava/lang/Object;

    check-cast v0, Lcom/moloco/sdk/internal/x;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    return-object v0

    :cond_2
    iget-wide v4, p0, Lcom/moloco/sdk/internal/publisher/x$g;->b:J

    iget-object v1, p0, Lcom/moloco/sdk/internal/publisher/x$g;->a:Ljava/lang/Object;

    check-cast v1, Lcom/moloco/sdk/acm/TimerEvent;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    :cond_3
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 2
    sget-object v6, Lcom/moloco/sdk/internal/MolocoLogger;->INSTANCE:Lcom/moloco/sdk/internal/MolocoLogger;

    const/16 v11, 0xc

    const/4 v12, 0x0

    const-string v7, "InitializationHandler"

    const-string v8, "startInitialization switch to Dispatchers.IO"

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-static/range {v6 .. v12}, Lcom/moloco/sdk/internal/MolocoLogger;->info$default(Lcom/moloco/sdk/internal/MolocoLogger;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;ZILjava/lang/Object;)V

    .line 5
    iget-object p1, p0, Lcom/moloco/sdk/internal/publisher/x$g;->d:Lcom/moloco/sdk/acm/recorder/MetricsRecorder;

    sget-object v1, Lcom/moloco/sdk/internal/client_metrics_data/e;->b:Lcom/moloco/sdk/internal/client_metrics_data/e;

    invoke-virtual {v1}, Lcom/moloco/sdk/internal/client_metrics_data/e;->c()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v1}, Lcom/moloco/sdk/acm/recorder/MetricsRecorder;->startTimerEvent(Ljava/lang/String;)Lcom/moloco/sdk/acm/TimerEvent;

    move-result-object v1

    .line 6
    iget-object p1, p0, Lcom/moloco/sdk/internal/publisher/x$g;->e:Lcom/moloco/sdk/internal/publisher/x;

    invoke-virtual {p1}, Lcom/moloco/sdk/internal/publisher/x;->f()Lcom/moloco/sdk/internal/services/I;

    move-result-object p1

    invoke-interface {p1}, Lcom/moloco/sdk/internal/services/I;->a()J

    move-result-wide v5

    .line 7
    sget-object p1, Lcom/moloco/sdk/service_locator/a$g;->a:Lcom/moloco/sdk/service_locator/a$g;

    invoke-virtual {p1}, Lcom/moloco/sdk/service_locator/a$g;->b()Lcom/moloco/sdk/internal/services/init/k;

    move-result-object p1

    iget-object v7, p0, Lcom/moloco/sdk/internal/publisher/x$g;->f:Ljava/lang/String;

    iget-object v8, p0, Lcom/moloco/sdk/internal/publisher/x$g;->g:Lcom/moloco/sdk/publisher/MediationInfo;

    iput-object v1, p0, Lcom/moloco/sdk/internal/publisher/x$g;->a:Ljava/lang/Object;

    iput-wide v5, p0, Lcom/moloco/sdk/internal/publisher/x$g;->b:J

    iput v4, p0, Lcom/moloco/sdk/internal/publisher/x$g;->c:I

    invoke-interface {p1, v7, v8, p0}, Lcom/moloco/sdk/internal/services/init/k;->a(Ljava/lang/String;Lcom/moloco/sdk/publisher/MediationInfo;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_4

    goto :goto_2

    :cond_4
    move-wide v4, v5

    :goto_1
    move-object v10, v1

    .line 8
    move-object v6, p1

    check-cast v6, Lcom/moloco/sdk/internal/x;

    .line 15
    iget-object p1, p0, Lcom/moloco/sdk/internal/publisher/x$g;->e:Lcom/moloco/sdk/internal/publisher/x;

    invoke-virtual {p1}, Lcom/moloco/sdk/internal/publisher/x;->f()Lcom/moloco/sdk/internal/services/I;

    move-result-object p1

    invoke-interface {p1}, Lcom/moloco/sdk/internal/services/I;->a()J

    move-result-wide v7

    sub-long v8, v7, v4

    .line 17
    instance-of p1, v6, Lcom/moloco/sdk/internal/x$b;

    if-eqz p1, :cond_5

    .line 18
    iget-object v7, p0, Lcom/moloco/sdk/internal/publisher/x$g;->e:Lcom/moloco/sdk/internal/publisher/x;

    new-instance v4, Lcom/moloco/sdk/internal/publisher/x$g$a;

    iget-object v5, p0, Lcom/moloco/sdk/internal/publisher/x$g;->i:Lkotlin/jvm/functions/Function2;

    move-object v12, v10

    iget-object v10, p0, Lcom/moloco/sdk/internal/publisher/x$g;->h:Lcom/moloco/sdk/internal/services/init/n;

    iget-object v11, p0, Lcom/moloco/sdk/internal/publisher/x$g;->d:Lcom/moloco/sdk/acm/recorder/MetricsRecorder;

    const/4 v13, 0x0

    invoke-direct/range {v4 .. v13}, Lcom/moloco/sdk/internal/publisher/x$g$a;-><init>(Lkotlin/jvm/functions/Function2;Lcom/moloco/sdk/internal/x;Lcom/moloco/sdk/internal/publisher/x;JLcom/moloco/sdk/internal/services/init/n;Lcom/moloco/sdk/acm/recorder/MetricsRecorder;Lcom/moloco/sdk/acm/TimerEvent;Lkotlin/coroutines/Continuation;)V

    move-object v5, v6

    iput-object v5, p0, Lcom/moloco/sdk/internal/publisher/x$g;->a:Ljava/lang/Object;

    iput v3, p0, Lcom/moloco/sdk/internal/publisher/x$g;->c:I

    invoke-virtual {v7, v4, p0}, Lcom/moloco/sdk/internal/publisher/x;->a(Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_6

    goto :goto_2

    :cond_5
    move-object v5, v6

    move-wide v6, v8

    move-object v12, v10

    .line 23
    iget-object v4, p0, Lcom/moloco/sdk/internal/publisher/x$g;->e:Lcom/moloco/sdk/internal/publisher/x;

    iget-object v8, p0, Lcom/moloco/sdk/internal/publisher/x$g;->h:Lcom/moloco/sdk/internal/services/init/n;

    iget-object v9, p0, Lcom/moloco/sdk/internal/publisher/x$g;->d:Lcom/moloco/sdk/acm/recorder/MetricsRecorder;

    iput-object v5, p0, Lcom/moloco/sdk/internal/publisher/x$g;->a:Ljava/lang/Object;

    iput v2, p0, Lcom/moloco/sdk/internal/publisher/x$g;->c:I

    move-object v11, p0

    invoke-static/range {v4 .. v11}, Lcom/moloco/sdk/internal/publisher/x;->a(Lcom/moloco/sdk/internal/publisher/x;Lcom/moloco/sdk/internal/x;JLcom/moloco/sdk/internal/services/init/n;Lcom/moloco/sdk/acm/recorder/MetricsRecorder;Lcom/moloco/sdk/acm/TimerEvent;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_6

    :goto_2
    return-object v0

    :cond_6
    return-object v5
.end method
