.class public final Lcom/moloco/sdk/internal/bidresponsecapture/e$d;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moloco/sdk/internal/bidresponsecapture/e;->a(Ljava/lang/String;ILcom/moloco/sdk/publisher/AdFormatType;Lcom/moloco/sdk/acm/recorder/MetricsRecorder;)Lkotlinx/coroutines/Job;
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
        "Lkotlin/Unit;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.moloco.sdk.internal.bidresponsecapture.BidResponseUploaderImpl$upload$1"
    f = "BidResponseUploader.kt"
    i = {}
    l = {
        0x3b
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field public a:I

.field public final synthetic b:Lcom/moloco/sdk/internal/bidresponsecapture/e;

.field public final synthetic c:Lcom/moloco/sdk/internal/bidresponsecapture/a;

.field public final synthetic d:Ljava/lang/String;

.field public final synthetic e:I

.field public final synthetic f:Lcom/moloco/sdk/publisher/AdFormatType;

.field public final synthetic g:Lcom/moloco/sdk/acm/recorder/MetricsRecorder;


# direct methods
.method public constructor <init>(Lcom/moloco/sdk/internal/bidresponsecapture/e;Lcom/moloco/sdk/internal/bidresponsecapture/a;Ljava/lang/String;ILcom/moloco/sdk/publisher/AdFormatType;Lcom/moloco/sdk/acm/recorder/MetricsRecorder;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/moloco/sdk/internal/bidresponsecapture/e;",
            "Lcom/moloco/sdk/internal/bidresponsecapture/a;",
            "Ljava/lang/String;",
            "I",
            "Lcom/moloco/sdk/publisher/AdFormatType;",
            "Lcom/moloco/sdk/acm/recorder/MetricsRecorder;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/moloco/sdk/internal/bidresponsecapture/e$d;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/moloco/sdk/internal/bidresponsecapture/e$d;->b:Lcom/moloco/sdk/internal/bidresponsecapture/e;

    iput-object p2, p0, Lcom/moloco/sdk/internal/bidresponsecapture/e$d;->c:Lcom/moloco/sdk/internal/bidresponsecapture/a;

    iput-object p3, p0, Lcom/moloco/sdk/internal/bidresponsecapture/e$d;->d:Ljava/lang/String;

    iput p4, p0, Lcom/moloco/sdk/internal/bidresponsecapture/e$d;->e:I

    iput-object p5, p0, Lcom/moloco/sdk/internal/bidresponsecapture/e$d;->f:Lcom/moloco/sdk/publisher/AdFormatType;

    iput-object p6, p0, Lcom/moloco/sdk/internal/bidresponsecapture/e$d;->g:Lcom/moloco/sdk/acm/recorder/MetricsRecorder;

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
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/moloco/sdk/internal/bidresponsecapture/e$d;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/moloco/sdk/internal/bidresponsecapture/e$d;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/moloco/sdk/internal/bidresponsecapture/e$d;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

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

    new-instance v0, Lcom/moloco/sdk/internal/bidresponsecapture/e$d;

    iget-object v1, p0, Lcom/moloco/sdk/internal/bidresponsecapture/e$d;->b:Lcom/moloco/sdk/internal/bidresponsecapture/e;

    iget-object v2, p0, Lcom/moloco/sdk/internal/bidresponsecapture/e$d;->c:Lcom/moloco/sdk/internal/bidresponsecapture/a;

    iget-object v3, p0, Lcom/moloco/sdk/internal/bidresponsecapture/e$d;->d:Ljava/lang/String;

    iget v4, p0, Lcom/moloco/sdk/internal/bidresponsecapture/e$d;->e:I

    iget-object v5, p0, Lcom/moloco/sdk/internal/bidresponsecapture/e$d;->f:Lcom/moloco/sdk/publisher/AdFormatType;

    iget-object v6, p0, Lcom/moloco/sdk/internal/bidresponsecapture/e$d;->g:Lcom/moloco/sdk/acm/recorder/MetricsRecorder;

    move-object v7, p2

    invoke-direct/range {v0 .. v7}, Lcom/moloco/sdk/internal/bidresponsecapture/e$d;-><init>(Lcom/moloco/sdk/internal/bidresponsecapture/e;Lcom/moloco/sdk/internal/bidresponsecapture/a;Ljava/lang/String;ILcom/moloco/sdk/publisher/AdFormatType;Lcom/moloco/sdk/acm/recorder/MetricsRecorder;Lkotlin/coroutines/Continuation;)V

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/moloco/sdk/internal/bidresponsecapture/e$d;->a(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 1
    iget v1, p0, Lcom/moloco/sdk/internal/bidresponsecapture/e$d;->a:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    iget-object v1, p0, Lcom/moloco/sdk/internal/bidresponsecapture/e$d;->b:Lcom/moloco/sdk/internal/bidresponsecapture/e;

    move p1, v2

    iget-object v2, p0, Lcom/moloco/sdk/internal/bidresponsecapture/e$d;->c:Lcom/moloco/sdk/internal/bidresponsecapture/a;

    iget-object v3, p0, Lcom/moloco/sdk/internal/bidresponsecapture/e$d;->d:Ljava/lang/String;

    iget v4, p0, Lcom/moloco/sdk/internal/bidresponsecapture/e$d;->e:I

    iget-object v5, p0, Lcom/moloco/sdk/internal/bidresponsecapture/e$d;->f:Lcom/moloco/sdk/publisher/AdFormatType;

    iget-object v6, p0, Lcom/moloco/sdk/internal/bidresponsecapture/e$d;->g:Lcom/moloco/sdk/acm/recorder/MetricsRecorder;

    iput p1, p0, Lcom/moloco/sdk/internal/bidresponsecapture/e$d;->a:I

    move-object v7, p0

    invoke-static/range {v1 .. v7}, Lcom/moloco/sdk/internal/bidresponsecapture/e;->a(Lcom/moloco/sdk/internal/bidresponsecapture/e;Lcom/moloco/sdk/internal/bidresponsecapture/a;Ljava/lang/String;ILcom/moloco/sdk/publisher/AdFormatType;Lcom/moloco/sdk/acm/recorder/MetricsRecorder;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
