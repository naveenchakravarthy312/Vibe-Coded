.class public final Lcom/inmobi/media/bk;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic a:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/bk;->a:Ljava/lang/String;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    .line 1
    new-instance p1, Lcom/inmobi/media/bk;

    iget-object v0, p0, Lcom/inmobi/media/bk;->a:Ljava/lang/String;

    invoke-direct {p1, v0, p2}, Lcom/inmobi/media/bk;-><init>(Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 1
    new-instance p1, Lcom/inmobi/media/bk;

    iget-object v0, p0, Lcom/inmobi/media/bk;->a:Ljava/lang/String;

    invoke-direct {p1, v0, p2}, Lcom/inmobi/media/bk;-><init>(Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    .line 2
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/inmobi/media/bk;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    const-string v0, "IPv6 resolve start. trigger="

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    const/4 p1, 0x0

    .line 3
    :try_start_0
    sget-object v1, Lcom/inmobi/media/ck;->a:Ljava/util/concurrent/atomic/AtomicBoolean;

    iget-object v1, p0, Lcom/inmobi/media/bk;->a:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 8
    const-string v0, "IPv6ResolveStarted"

    .line 9
    const-string v1, "trigger"

    iget-object v2, p0, Lcom/inmobi/media/bk;->a:Ljava/lang/String;

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Lkotlin/Pair;

    aput-object v1, v2, p1

    invoke-static {v2}, Lkotlin/collections/MapsKt;->hashMapOf([Lkotlin/Pair;)Ljava/util/HashMap;

    move-result-object v1

    .line 10
    invoke-static {v0, v1}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    .line 11
    const-class v0, Lcom/inmobi/media/core/config/models/SignalsConfig;

    .line 12
    sget-object v1, Lcom/inmobi/media/ua;->a:Lcom/inmobi/media/eb;

    invoke-virtual {v1, v0}, Lcom/inmobi/media/eb;->a(Ljava/lang/Class;)Lcom/inmobi/media/core/config/models/Config;

    move-result-object v0

    .line 13
    check-cast v0, Lcom/inmobi/media/core/config/models/SignalsConfig;

    .line 14
    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/SignalsConfig;->getIpv6()Lcom/inmobi/media/core/config/models/SignalsConfig$Ipv6Config;

    move-result-object v0

    .line 15
    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/SignalsConfig$Ipv6Config;->getUdpDestinationIp()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 16
    new-instance v0, Lcom/inmobi/media/core/config/models/SignalsConfig$Ipv6Config;

    invoke-direct {v0}, Lcom/inmobi/media/core/config/models/SignalsConfig$Ipv6Config;-><init>()V

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/SignalsConfig$Ipv6Config;->getUdpDestinationIp()Ljava/lang/String;

    move-result-object v0

    .line 18
    :cond_0
    iget-object v1, p0, Lcom/inmobi/media/bk;->a:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/inmobi/media/oo;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/inmobi/media/so;

    move-result-object v0

    .line 19
    instance-of v1, v0, Lcom/inmobi/media/ro;

    if-eqz v1, :cond_1

    check-cast v0, Lcom/inmobi/media/ro;

    .line 20
    iget-object v0, v0, Lcom/inmobi/media/ro;->a:Ljava/lang/String;

    .line 21
    invoke-static {v0}, Lcom/inmobi/media/ck;->a(Ljava/lang/String;)V

    goto :goto_0

    .line 22
    :cond_1
    instance-of v1, v0, Lcom/inmobi/media/qo;

    if-eqz v1, :cond_3

    check-cast v0, Lcom/inmobi/media/qo;

    .line 23
    iget-short v0, v0, Lcom/inmobi/media/qo;->a:S

    const/16 v1, 0xa2a

    if-ne v0, v1, :cond_2

    const/4 v0, 0x0

    .line 24
    invoke-static {v0}, Lcom/inmobi/media/ck;->a(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 25
    :cond_2
    :goto_0
    sget-object v0, Lcom/inmobi/media/ck;->a:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 26
    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 28
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 29
    :cond_3
    :try_start_1
    new-instance v0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception v0

    .line 30
    sget-object v1, Lcom/inmobi/media/ck;->a:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 31
    invoke-virtual {v1, p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    throw v0
.end method
