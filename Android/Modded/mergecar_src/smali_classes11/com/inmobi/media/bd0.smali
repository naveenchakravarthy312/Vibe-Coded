.class public final Lcom/inmobi/media/bd0;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic a:Lcom/inmobi/media/fd0;

.field public final synthetic b:Lcom/inmobi/media/gc0;

.field public final synthetic c:Lcom/inmobi/media/db0;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/fd0;Lcom/inmobi/media/gc0;Lcom/inmobi/media/db0;Lkotlin/coroutines/Continuation;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/bd0;->a:Lcom/inmobi/media/fd0;

    iput-object p2, p0, Lcom/inmobi/media/bd0;->b:Lcom/inmobi/media/gc0;

    iput-object p3, p0, Lcom/inmobi/media/bd0;->c:Lcom/inmobi/media/db0;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 3

    .line 1
    new-instance p1, Lcom/inmobi/media/bd0;

    iget-object v0, p0, Lcom/inmobi/media/bd0;->a:Lcom/inmobi/media/fd0;

    iget-object v1, p0, Lcom/inmobi/media/bd0;->b:Lcom/inmobi/media/gc0;

    iget-object v2, p0, Lcom/inmobi/media/bd0;->c:Lcom/inmobi/media/db0;

    invoke-direct {p1, v0, v1, v2, p2}, Lcom/inmobi/media/bd0;-><init>(Lcom/inmobi/media/fd0;Lcom/inmobi/media/gc0;Lcom/inmobi/media/db0;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 1
    invoke-virtual {p0, p1, p2}, Lcom/inmobi/media/bd0;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/inmobi/media/bd0;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/inmobi/media/bd0;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/inmobi/media/bd0;->a:Lcom/inmobi/media/fd0;

    .line 2
    iget-object p1, p1, Lcom/inmobi/media/fd0;->a:Landroid/content/Context;

    .line 3
    iget-object v1, p0, Lcom/inmobi/media/bd0;->b:Lcom/inmobi/media/gc0;

    iget-object v0, p0, Lcom/inmobi/media/bd0;->c:Lcom/inmobi/media/db0;

    .line 4
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    .line 6
    :try_start_0
    invoke-virtual {v0, p1}, Lcom/inmobi/media/db0;->d(Landroid/content/Context;)Lcom/inmobi/media/cb0;

    move-result-object p1
    :try_end_0
    .catch Ljava/util/concurrent/CancellationException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    move-object v8, v0

    .line 10
    sget-object p1, Lcom/inmobi/media/cn;->a:Lkotlin/Lazy;

    new-instance p1, Lcom/inmobi/media/e8;

    invoke-direct {p1, v8}, Lcom/inmobi/media/e8;-><init>(Ljava/lang/Throwable;)V

    invoke-static {p1}, Lcom/inmobi/media/cn;->a(Lcom/inmobi/media/e8;)V

    .line 11
    new-instance v4, Lcom/inmobi/media/ab0;

    .line 12
    iget-object v5, v1, Lcom/inmobi/media/gc0;->a:Ljava/lang/String;

    const/4 v7, 0x0

    const/4 v9, 0x4

    const/16 v6, 0x9cd

    .line 13
    invoke-direct/range {v4 .. v9}, Lcom/inmobi/media/ab0;-><init>(Ljava/lang/String;SLjava/lang/String;Ljava/lang/Exception;I)V

    move-object p1, v4

    .line 19
    :goto_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sub-long/2addr v0, v2

    invoke-static {p1, v0, v1}, Lcom/inmobi/media/fd0;->a(Lcom/inmobi/media/cb0;J)V

    return-object p1

    :catch_1
    move-exception v0

    move-object p1, v0

    .line 20
    throw p1
.end method
