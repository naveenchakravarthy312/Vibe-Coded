.class public final Lcom/moloco/sdk/internal/publisher/w$g;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moloco/sdk/internal/publisher/w;->show(Lcom/moloco/sdk/publisher/AdShowListener;)V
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
    c = "com.moloco.sdk.internal.publisher.FullscreenAdImpl$show$2"
    f = "FullscreenAdImpl.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field public a:I

.field public final synthetic b:Lcom/moloco/sdk/publisher/AdShowListener;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field public final synthetic c:Lcom/moloco/sdk/internal/publisher/w;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/moloco/sdk/internal/publisher/w<",
            "TT;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/moloco/sdk/publisher/AdShowListener;Lcom/moloco/sdk/internal/publisher/w;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Lcom/moloco/sdk/internal/publisher/w<",
            "-TT;>;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/moloco/sdk/internal/publisher/w$g;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/moloco/sdk/internal/publisher/w$g;->b:Lcom/moloco/sdk/publisher/AdShowListener;

    iput-object p2, p0, Lcom/moloco/sdk/internal/publisher/w$g;->c:Lcom/moloco/sdk/internal/publisher/w;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method

.method public static final a(Lcom/moloco/sdk/internal/publisher/w;)Lcom/moloco/sdk/internal/ortb/model/D;
    .locals 0

    .line 2
    invoke-virtual {p0}, Lcom/moloco/sdk/internal/publisher/w;->e()Lcom/moloco/sdk/internal/ortb/model/D;

    move-result-object p0

    return-object p0
.end method

.method public static final b(Lcom/moloco/sdk/internal/publisher/w;)Lcom/moloco/sdk/internal/publisher/k;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/moloco/sdk/internal/publisher/w;->a()Lcom/moloco/sdk/internal/publisher/k;

    move-result-object p0

    return-object p0
.end method

.method public static final c(Lcom/moloco/sdk/internal/publisher/w;)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/j;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/moloco/sdk/internal/publisher/w;->b()Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/j;

    move-result-object p0

    return-object p0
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

    .line 1
    invoke-virtual {p0, p1, p2}, Lcom/moloco/sdk/internal/publisher/w$g;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/moloco/sdk/internal/publisher/w$g;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/moloco/sdk/internal/publisher/w$g;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2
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

    new-instance p1, Lcom/moloco/sdk/internal/publisher/w$g;

    iget-object v0, p0, Lcom/moloco/sdk/internal/publisher/w$g;->b:Lcom/moloco/sdk/publisher/AdShowListener;

    iget-object v1, p0, Lcom/moloco/sdk/internal/publisher/w$g;->c:Lcom/moloco/sdk/internal/publisher/w;

    invoke-direct {p1, v0, v1, p2}, Lcom/moloco/sdk/internal/publisher/w$g;-><init>(Lcom/moloco/sdk/publisher/AdShowListener;Lcom/moloco/sdk/internal/publisher/w;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/moloco/sdk/internal/publisher/w$g;->a(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1
    iget v0, p0, Lcom/moloco/sdk/internal/publisher/w$g;->a:I

    if-nez v0, :cond_a

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 2
    iget-object p1, p0, Lcom/moloco/sdk/internal/publisher/w$g;->b:Lcom/moloco/sdk/publisher/AdShowListener;

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 3
    iget-object p1, p0, Lcom/moloco/sdk/internal/publisher/w$g;->c:Lcom/moloco/sdk/internal/publisher/w;

    invoke-static {p1}, Lcom/moloco/sdk/internal/publisher/w;->a(Lcom/moloco/sdk/internal/publisher/w;)Lcom/moloco/sdk/internal/publisher/v;

    move-result-object p1

    new-instance v1, Lcom/moloco/sdk/internal/publisher/E;

    .line 4
    iget-object v2, p0, Lcom/moloco/sdk/internal/publisher/w$g;->b:Lcom/moloco/sdk/publisher/AdShowListener;

    .line 5
    iget-object v3, p0, Lcom/moloco/sdk/internal/publisher/w$g;->c:Lcom/moloco/sdk/internal/publisher/w;

    invoke-static {v3}, Lcom/moloco/sdk/internal/publisher/w;->e(Lcom/moloco/sdk/internal/publisher/w;)Lcom/moloco/sdk/internal/services/f;

    move-result-object v3

    .line 6
    iget-object v4, p0, Lcom/moloco/sdk/internal/publisher/w$g;->c:Lcom/moloco/sdk/internal/publisher/w;

    invoke-static {v4}, Lcom/moloco/sdk/internal/publisher/w;->g(Lcom/moloco/sdk/internal/publisher/w;)Lcom/moloco/sdk/xenoss/sdkdevkit/android/core/services/a;

    move-result-object v4

    .line 7
    iget-object v5, p0, Lcom/moloco/sdk/internal/publisher/w$g;->c:Lcom/moloco/sdk/internal/publisher/w;

    move-object v6, v5

    new-instance v5, Lcom/moloco/sdk/internal/publisher/w$g$$ExternalSyntheticLambda0;

    invoke-direct {v5, v6}, Lcom/moloco/sdk/internal/publisher/w$g$$ExternalSyntheticLambda0;-><init>(Lcom/moloco/sdk/internal/publisher/w;)V

    iget-object v6, p0, Lcom/moloco/sdk/internal/publisher/w$g;->c:Lcom/moloco/sdk/internal/publisher/w;

    move-object v7, v6

    new-instance v6, Lcom/moloco/sdk/internal/publisher/w$g$$ExternalSyntheticLambda1;

    invoke-direct {v6, v7}, Lcom/moloco/sdk/internal/publisher/w$g$$ExternalSyntheticLambda1;-><init>(Lcom/moloco/sdk/internal/publisher/w;)V

    .line 13
    iget-object v7, p0, Lcom/moloco/sdk/internal/publisher/w$g;->c:Lcom/moloco/sdk/internal/publisher/w;

    invoke-static {v7}, Lcom/moloco/sdk/internal/publisher/w;->b(Lcom/moloco/sdk/internal/publisher/w;)Lcom/moloco/sdk/publisher/AdFormatType;

    move-result-object v7

    .line 14
    iget-object v8, p0, Lcom/moloco/sdk/internal/publisher/w$g;->c:Lcom/moloco/sdk/internal/publisher/w;

    invoke-static {v8}, Lcom/moloco/sdk/internal/publisher/w;->h(Lcom/moloco/sdk/internal/publisher/w;)Lcom/moloco/sdk/acm/recorder/MetricsRecorder;

    move-result-object v8

    .line 15
    iget-object v9, p0, Lcom/moloco/sdk/internal/publisher/w$g;->c:Lcom/moloco/sdk/internal/publisher/w;

    move-object v10, v9

    new-instance v9, Lcom/moloco/sdk/internal/publisher/w$g$$ExternalSyntheticLambda2;

    invoke-direct {v9, v10}, Lcom/moloco/sdk/internal/publisher/w$g$$ExternalSyntheticLambda2;-><init>(Lcom/moloco/sdk/internal/publisher/w;)V

    invoke-direct/range {v1 .. v9}, Lcom/moloco/sdk/internal/publisher/E;-><init>(Lcom/moloco/sdk/publisher/AdShowListener;Lcom/moloco/sdk/internal/services/f;Lcom/moloco/sdk/xenoss/sdkdevkit/android/core/services/a;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lcom/moloco/sdk/publisher/AdFormatType;Lcom/moloco/sdk/acm/recorder/MetricsRecorder;Lkotlin/jvm/functions/Function0;)V

    invoke-virtual {p1, v1}, Lcom/moloco/sdk/internal/publisher/v;->a(Lcom/moloco/sdk/internal/publisher/A;)V

    goto :goto_0

    .line 25
    :cond_0
    iget-object p1, p0, Lcom/moloco/sdk/internal/publisher/w$g;->c:Lcom/moloco/sdk/internal/publisher/w;

    invoke-static {p1}, Lcom/moloco/sdk/internal/publisher/w;->a(Lcom/moloco/sdk/internal/publisher/w;)Lcom/moloco/sdk/internal/publisher/v;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/moloco/sdk/internal/publisher/v;->a(Lcom/moloco/sdk/internal/publisher/A;)V

    .line 27
    :goto_0
    iget-object p1, p0, Lcom/moloco/sdk/internal/publisher/w$g;->c:Lcom/moloco/sdk/internal/publisher/w;

    invoke-static {p1}, Lcom/moloco/sdk/internal/publisher/w;->a(Lcom/moloco/sdk/internal/publisher/w;)Lcom/moloco/sdk/internal/publisher/v;

    move-result-object p1

    invoke-virtual {p1}, Lcom/moloco/sdk/internal/publisher/v;->d()Lcom/moloco/sdk/internal/publisher/A;

    move-result-object p1

    .line 29
    iget-object v1, p0, Lcom/moloco/sdk/internal/publisher/w$g;->c:Lcom/moloco/sdk/internal/publisher/w;

    invoke-static {v1}, Lcom/moloco/sdk/internal/publisher/w;->a(Lcom/moloco/sdk/internal/publisher/w;)Lcom/moloco/sdk/internal/publisher/v;

    move-result-object v1

    invoke-virtual {v1}, Lcom/moloco/sdk/internal/publisher/v;->a()Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/m;

    move-result-object v1

    instance-of v1, v1, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/w;

    if-eqz v1, :cond_1

    .line 30
    iget-object v1, p0, Lcom/moloco/sdk/internal/publisher/w$g;->c:Lcom/moloco/sdk/internal/publisher/w;

    invoke-static {v1}, Lcom/moloco/sdk/internal/publisher/w;->a(Lcom/moloco/sdk/internal/publisher/w;)Lcom/moloco/sdk/internal/publisher/v;

    move-result-object v1

    invoke-virtual {v1}, Lcom/moloco/sdk/internal/publisher/v;->a()Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/m;

    move-result-object v1

    instance-of v2, v1, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/w;

    if-eqz v2, :cond_2

    move-object v0, v1

    check-cast v0, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/w;

    goto :goto_1

    .line 32
    :cond_1
    iget-object v1, p0, Lcom/moloco/sdk/internal/publisher/w$g;->c:Lcom/moloco/sdk/internal/publisher/w;

    invoke-static {v1}, Lcom/moloco/sdk/internal/publisher/w;->a(Lcom/moloco/sdk/internal/publisher/w;)Lcom/moloco/sdk/internal/publisher/v;

    move-result-object v1

    invoke-virtual {v1}, Lcom/moloco/sdk/internal/publisher/v;->a()Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/m;

    move-result-object v1

    instance-of v2, v1, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/p;

    if-eqz v2, :cond_2

    move-object v0, v1

    check-cast v0, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/p;

    :cond_2
    :goto_1
    if-eqz v0, :cond_8

    .line 35
    iget-object v1, p0, Lcom/moloco/sdk/internal/publisher/w$g;->c:Lcom/moloco/sdk/internal/publisher/w;

    invoke-virtual {v1}, Lcom/moloco/sdk/internal/publisher/w;->isLoaded()Z

    move-result v1

    if-nez v1, :cond_3

    goto :goto_3

    .line 41
    :cond_3
    invoke-interface {v0}, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/a;->l()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_5

    if-eqz p1, :cond_4

    .line 43
    iget-object v0, p0, Lcom/moloco/sdk/internal/publisher/w$g;->c:Lcom/moloco/sdk/internal/publisher/w;

    invoke-static {v0}, Lcom/moloco/sdk/internal/publisher/w;->d(Lcom/moloco/sdk/internal/publisher/w;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/moloco/sdk/publisher/MolocoAdError$ErrorType;->AD_SHOW_ERROR_ALREADY_DISPLAYING:Lcom/moloco/sdk/publisher/MolocoAdError$ErrorType;

    sget-object v3, Lcom/moloco/sdk/internal/o;->g:Lcom/moloco/sdk/internal/o;

    const/16 v5, 0x8

    const/4 v6, 0x0

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Lcom/moloco/sdk/internal/u;->a(Ljava/lang/String;Lcom/moloco/sdk/publisher/MolocoAdError$ErrorType;Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/errors/c;Ljava/util/Map;ILjava/lang/Object;)Lcom/moloco/sdk/internal/t;

    move-result-object v0

    .line 44
    invoke-interface {p1, v0}, Lcom/moloco/sdk/internal/publisher/A;->a(Lcom/moloco/sdk/internal/t;)V

    .line 46
    :cond_4
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 49
    :cond_5
    iget-object v1, p0, Lcom/moloco/sdk/internal/publisher/w$g;->c:Lcom/moloco/sdk/internal/publisher/w;

    invoke-static {v1, v0, p1}, Lcom/moloco/sdk/internal/publisher/w;->a(Lcom/moloco/sdk/internal/publisher/w;Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/a;Lcom/moloco/sdk/internal/publisher/A;)V

    .line 51
    instance-of v1, v0, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/w;

    if-eqz v1, :cond_6

    check-cast v0, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/w;

    new-instance v1, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/u;

    invoke-direct {v1}, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/u;-><init>()V

    iget-object v2, p0, Lcom/moloco/sdk/internal/publisher/w$g;->c:Lcom/moloco/sdk/internal/publisher/w;

    invoke-static {v2, p1}, Lcom/moloco/sdk/internal/publisher/w;->b(Lcom/moloco/sdk/internal/publisher/w;Lcom/moloco/sdk/internal/publisher/A;)Lcom/moloco/sdk/internal/publisher/w$f;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/m;->a(Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/c;Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/e;)V

    goto :goto_2

    .line 52
    :cond_6
    instance-of v1, v0, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/p;

    if-eqz v1, :cond_7

    check-cast v0, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/p;

    iget-object v1, p0, Lcom/moloco/sdk/internal/publisher/w$g;->c:Lcom/moloco/sdk/internal/publisher/w;

    invoke-static {v1}, Lcom/moloco/sdk/internal/publisher/w;->i(Lcom/moloco/sdk/internal/publisher/w;)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/i;

    move-result-object v1

    iget-object v2, p0, Lcom/moloco/sdk/internal/publisher/w$g;->c:Lcom/moloco/sdk/internal/publisher/w;

    invoke-static {v2, p1}, Lcom/moloco/sdk/internal/publisher/w;->a(Lcom/moloco/sdk/internal/publisher/w;Lcom/moloco/sdk/internal/publisher/A;)Lcom/moloco/sdk/internal/publisher/w$e;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/m;->a(Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/c;Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/e;)V

    .line 54
    :cond_7
    :goto_2
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    :cond_8
    :goto_3
    if-eqz p1, :cond_9

    .line 55
    iget-object v0, p0, Lcom/moloco/sdk/internal/publisher/w$g;->c:Lcom/moloco/sdk/internal/publisher/w;

    invoke-static {v0}, Lcom/moloco/sdk/internal/publisher/w;->d(Lcom/moloco/sdk/internal/publisher/w;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/moloco/sdk/publisher/MolocoAdError$ErrorType;->AD_SHOW_ERROR_NOT_LOADED:Lcom/moloco/sdk/publisher/MolocoAdError$ErrorType;

    sget-object v3, Lcom/moloco/sdk/internal/o;->f:Lcom/moloco/sdk/internal/o;

    const/16 v5, 0x8

    const/4 v6, 0x0

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Lcom/moloco/sdk/internal/u;->a(Ljava/lang/String;Lcom/moloco/sdk/publisher/MolocoAdError$ErrorType;Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/errors/c;Ljava/util/Map;ILjava/lang/Object;)Lcom/moloco/sdk/internal/t;

    move-result-object v0

    .line 56
    invoke-interface {p1, v0}, Lcom/moloco/sdk/internal/publisher/A;->a(Lcom/moloco/sdk/internal/t;)V

    .line 58
    :cond_9
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 59
    :cond_a
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
