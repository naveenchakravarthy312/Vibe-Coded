.class public final Lcom/moloco/sdk/internal/publisher/x$g$a;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moloco/sdk/internal/publisher/x$g;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Lkotlin/coroutines/Continuation<",
        "-",
        "Lkotlin/Unit;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.moloco.sdk.internal.publisher.InitializationHandler$startInitialization$2$1"
    f = "InitializationHandler.kt"
    i = {}
    l = {
        0x8f,
        0x90
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field public a:I

.field public final synthetic b:Lkotlin/jvm/functions/Function2;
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

.field public final synthetic c:Lcom/moloco/sdk/internal/x;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/moloco/sdk/internal/x<",
            "Lcom/moloco/sdk/Init$SDKInitResponse;",
            "Lcom/moloco/sdk/internal/services/init/j;",
            ">;"
        }
    .end annotation
.end field

.field public final synthetic d:Lcom/moloco/sdk/internal/publisher/x;

.field public final synthetic e:J

.field public final synthetic f:Lcom/moloco/sdk/internal/services/init/n;

.field public final synthetic g:Lcom/moloco/sdk/acm/recorder/MetricsRecorder;

.field public final synthetic h:Lcom/moloco/sdk/acm/TimerEvent;


# direct methods
.method public constructor <init>(Lkotlin/jvm/functions/Function2;Lcom/moloco/sdk/internal/x;Lcom/moloco/sdk/internal/publisher/x;JLcom/moloco/sdk/internal/services/init/n;Lcom/moloco/sdk/acm/recorder/MetricsRecorder;Lcom/moloco/sdk/acm/TimerEvent;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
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
            "Lcom/moloco/sdk/internal/x<",
            "Lcom/moloco/sdk/Init$SDKInitResponse;",
            "Lcom/moloco/sdk/internal/services/init/j;",
            ">;",
            "Lcom/moloco/sdk/internal/publisher/x;",
            "J",
            "Lcom/moloco/sdk/internal/services/init/n;",
            "Lcom/moloco/sdk/acm/recorder/MetricsRecorder;",
            "Lcom/moloco/sdk/acm/TimerEvent;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/moloco/sdk/internal/publisher/x$g$a;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/moloco/sdk/internal/publisher/x$g$a;->b:Lkotlin/jvm/functions/Function2;

    iput-object p2, p0, Lcom/moloco/sdk/internal/publisher/x$g$a;->c:Lcom/moloco/sdk/internal/x;

    iput-object p3, p0, Lcom/moloco/sdk/internal/publisher/x$g$a;->d:Lcom/moloco/sdk/internal/publisher/x;

    iput-wide p4, p0, Lcom/moloco/sdk/internal/publisher/x$g$a;->e:J

    iput-object p6, p0, Lcom/moloco/sdk/internal/publisher/x$g$a;->f:Lcom/moloco/sdk/internal/services/init/n;

    iput-object p7, p0, Lcom/moloco/sdk/internal/publisher/x$g$a;->g:Lcom/moloco/sdk/acm/recorder/MetricsRecorder;

    iput-object p8, p0, Lcom/moloco/sdk/internal/publisher/x$g$a;->h:Lcom/moloco/sdk/acm/TimerEvent;

    const/4 p1, 0x1

    invoke-direct {p0, p1, p9}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final a(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/moloco/sdk/internal/publisher/x$g$a;->create(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/moloco/sdk/internal/publisher/x$g$a;

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, v0}, Lcom/moloco/sdk/internal/publisher/x$g$a;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final create(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Lkotlin/coroutines/Continuation<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/moloco/sdk/internal/publisher/x$g$a;

    iget-object v1, p0, Lcom/moloco/sdk/internal/publisher/x$g$a;->b:Lkotlin/jvm/functions/Function2;

    iget-object v2, p0, Lcom/moloco/sdk/internal/publisher/x$g$a;->c:Lcom/moloco/sdk/internal/x;

    iget-object v3, p0, Lcom/moloco/sdk/internal/publisher/x$g$a;->d:Lcom/moloco/sdk/internal/publisher/x;

    iget-wide v4, p0, Lcom/moloco/sdk/internal/publisher/x$g$a;->e:J

    iget-object v6, p0, Lcom/moloco/sdk/internal/publisher/x$g$a;->f:Lcom/moloco/sdk/internal/services/init/n;

    iget-object v7, p0, Lcom/moloco/sdk/internal/publisher/x$g$a;->g:Lcom/moloco/sdk/acm/recorder/MetricsRecorder;

    iget-object v8, p0, Lcom/moloco/sdk/internal/publisher/x$g$a;->h:Lcom/moloco/sdk/acm/TimerEvent;

    move-object v9, p1

    invoke-direct/range {v0 .. v9}, Lcom/moloco/sdk/internal/publisher/x$g$a;-><init>(Lkotlin/jvm/functions/Function2;Lcom/moloco/sdk/internal/x;Lcom/moloco/sdk/internal/publisher/x;JLcom/moloco/sdk/internal/services/init/n;Lcom/moloco/sdk/acm/recorder/MetricsRecorder;Lcom/moloco/sdk/acm/TimerEvent;Lkotlin/coroutines/Continuation;)V

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1}, Lcom/moloco/sdk/internal/publisher/x$g$a;->a(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 1
    iget v1, p0, Lcom/moloco/sdk/internal/publisher/x$g$a;->a:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eqz v1, :cond_2

    if-eq v1, v3, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_2

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 2
    iget-object p1, p0, Lcom/moloco/sdk/internal/publisher/x$g$a;->b:Lkotlin/jvm/functions/Function2;

    iget-object v1, p0, Lcom/moloco/sdk/internal/publisher/x$g$a;->c:Lcom/moloco/sdk/internal/x;

    check-cast v1, Lcom/moloco/sdk/internal/x$b;

    invoke-virtual {v1}, Lcom/moloco/sdk/internal/x$b;->a()Ljava/lang/Object;

    move-result-object v1

    iput v3, p0, Lcom/moloco/sdk/internal/publisher/x$g$a;->a:I

    invoke-interface {p1, v1, p0}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    goto :goto_1

    .line 3
    :cond_3
    :goto_0
    iget-object v3, p0, Lcom/moloco/sdk/internal/publisher/x$g$a;->d:Lcom/moloco/sdk/internal/publisher/x;

    iget-object v4, p0, Lcom/moloco/sdk/internal/publisher/x$g$a;->c:Lcom/moloco/sdk/internal/x;

    iget-wide v5, p0, Lcom/moloco/sdk/internal/publisher/x$g$a;->e:J

    iget-object v7, p0, Lcom/moloco/sdk/internal/publisher/x$g$a;->f:Lcom/moloco/sdk/internal/services/init/n;

    iget-object v8, p0, Lcom/moloco/sdk/internal/publisher/x$g$a;->g:Lcom/moloco/sdk/acm/recorder/MetricsRecorder;

    iget-object v9, p0, Lcom/moloco/sdk/internal/publisher/x$g$a;->h:Lcom/moloco/sdk/acm/TimerEvent;

    iput v2, p0, Lcom/moloco/sdk/internal/publisher/x$g$a;->a:I

    move-object v10, p0

    invoke-static/range {v3 .. v10}, Lcom/moloco/sdk/internal/publisher/x;->a(Lcom/moloco/sdk/internal/publisher/x;Lcom/moloco/sdk/internal/x;JLcom/moloco/sdk/internal/services/init/n;Lcom/moloco/sdk/acm/recorder/MetricsRecorder;Lcom/moloco/sdk/acm/TimerEvent;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_4

    :goto_1
    return-object v0

    .line 4
    :cond_4
    :goto_2
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
