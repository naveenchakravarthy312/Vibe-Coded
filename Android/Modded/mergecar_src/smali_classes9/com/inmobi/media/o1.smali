.class public final Lcom/inmobi/media/o1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic a:Lcom/inmobi/media/n0;

.field public final synthetic b:Lcom/inmobi/media/s1;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/n0;Lcom/inmobi/media/s1;Lkotlin/coroutines/Continuation;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/o1;->a:Lcom/inmobi/media/n0;

    iput-object p2, p0, Lcom/inmobi/media/o1;->b:Lcom/inmobi/media/s1;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    .line 1
    new-instance p1, Lcom/inmobi/media/o1;

    iget-object v0, p0, Lcom/inmobi/media/o1;->a:Lcom/inmobi/media/n0;

    iget-object v1, p0, Lcom/inmobi/media/o1;->b:Lcom/inmobi/media/s1;

    invoke-direct {p1, v0, v1, p2}, Lcom/inmobi/media/o1;-><init>(Lcom/inmobi/media/n0;Lcom/inmobi/media/s1;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 1
    new-instance p1, Lcom/inmobi/media/o1;

    iget-object v0, p0, Lcom/inmobi/media/o1;->a:Lcom/inmobi/media/n0;

    iget-object v1, p0, Lcom/inmobi/media/o1;->b:Lcom/inmobi/media/s1;

    invoke-direct {p1, v0, v1, p2}, Lcom/inmobi/media/o1;-><init>(Lcom/inmobi/media/n0;Lcom/inmobi/media/s1;Lkotlin/coroutines/Continuation;)V

    .line 2
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/inmobi/media/o1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 2
    iget-object p1, p0, Lcom/inmobi/media/o1;->a:Lcom/inmobi/media/n0;

    invoke-static {p1}, Lcom/inmobi/media/se0;->a(Lcom/inmobi/media/n0;)Ljava/util/Map;

    move-result-object p1

    iget-object v0, p0, Lcom/inmobi/media/o1;->b:Lcom/inmobi/media/s1;

    .line 3
    invoke-static {}, Lcom/inmobi/media/ud;->o()Ljava/lang/String;

    move-result-object v1

    const-string v2, "networkType"

    invoke-interface {p1, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    iget-object v0, v0, Lcom/inmobi/media/s1;->c:Lcom/inmobi/media/i1;

    .line 5
    iget-wide v0, v0, Lcom/inmobi/media/i1;->f:J

    .line 6
    sget-object v2, Lcom/inmobi/media/sg0;->a:Lkotlinx/coroutines/CoroutineScope;

    .line 7
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sub-long/2addr v2, v0

    .line 8
    invoke-static {v2, v3}, Lkotlin/coroutines/jvm/internal/Boxing;->boxLong(J)Ljava/lang/Long;

    move-result-object v0

    const-string v1, "latency"

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 10
    const-string v0, "ParseSuccess"

    invoke-static {v0, p1}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    .line 11
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
