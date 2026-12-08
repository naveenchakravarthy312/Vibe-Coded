.class public final Lcom/inmobi/media/kb0;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public a:I

.field public synthetic b:Ljava/lang/Object;

.field public final synthetic c:J


# direct methods
.method public constructor <init>(JLkotlin/coroutines/Continuation;)V
    .locals 0

    .line 1
    iput-wide p1, p0, Lcom/inmobi/media/kb0;->c:J

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 3

    .line 1
    new-instance v0, Lcom/inmobi/media/kb0;

    iget-wide v1, p0, Lcom/inmobi/media/kb0;->c:J

    invoke-direct {v0, v1, v2, p2}, Lcom/inmobi/media/kb0;-><init>(JLkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/inmobi/media/kb0;->b:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 1
    new-instance v0, Lcom/inmobi/media/kb0;

    iget-wide v1, p0, Lcom/inmobi/media/kb0;->c:J

    invoke-direct {v0, v1, v2, p2}, Lcom/inmobi/media/kb0;-><init>(JLkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/inmobi/media/kb0;->b:Ljava/lang/Object;

    .line 2
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, p1}, Lcom/inmobi/media/kb0;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 16

    move-object/from16 v8, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v9

    .line 1
    iget v0, v8, Lcom/inmobi/media/kb0;->a:I

    const/4 v10, 0x2

    const-string v11, "SynapseInit"

    const-string v12, "errorCode"

    const/4 v13, 0x0

    const/4 v14, 0x1

    if-eqz v0, :cond_2

    if-eq v0, v14, :cond_1

    if-ne v0, v10, :cond_0

    iget-object v0, v8, Lcom/inmobi/media/kb0;->b:Ljava/lang/Object;

    check-cast v0, Lcom/inmobi/media/js;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v15, v0

    move-object/from16 v0, p1

    goto/16 :goto_2

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    iget-object v0, v8, Lcom/inmobi/media/kb0;->b:Ljava/lang/Object;

    check-cast v0, Landroid/content/Context;

    :try_start_0
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/util/concurrent/CancellationException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object/from16 v1, p1

    goto :goto_0

    :cond_2
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    iget-object v0, v8, Lcom/inmobi/media/kb0;->b:Ljava/lang/Object;

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    .line 2
    sget-object v0, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-nez v0, :cond_3

    .line 3
    sget-object v0, Lcom/inmobi/media/lb0;->a:Lcom/inmobi/media/lb0;

    const/16 v0, 0x9e8

    .line 6
    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxShort(S)Ljava/lang/Short;

    move-result-object v0

    invoke-static {v12, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    new-array v1, v14, [Lkotlin/Pair;

    aput-object v0, v1, v13

    invoke-static {v1}, Lkotlin/collections/MapsKt;->hashMapOf([Lkotlin/Pair;)Ljava/util/HashMap;

    move-result-object v0

    .line 7
    invoke-static {v11, v0}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    .line 11
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    .line 12
    :cond_3
    :try_start_1
    sget-object v1, Lcom/inmobi/media/lb0;->e:Lkotlin/Lazy;

    invoke-interface {v1}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/inmobi/media/cc0;

    .line 13
    sget-object v2, Lcom/inmobi/media/lb0;->h:Lkotlin/Lazy;

    invoke-interface {v2}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/inmobi/media/core/config/models/SignalsConfig;

    .line 14
    invoke-virtual {v2}, Lcom/inmobi/media/core/config/models/SignalsConfig;->getSynapse()Lcom/inmobi/media/core/config/models/SignalsConfig$SynapseConfig;

    move-result-object v2

    .line 15
    sget-object v3, Lcom/inmobi/media/lb0;->c:Lkotlinx/coroutines/CoroutineScope;

    .line 16
    iput-object v0, v8, Lcom/inmobi/media/kb0;->b:Ljava/lang/Object;

    iput v14, v8, Lcom/inmobi/media/kb0;->a:I

    invoke-virtual {v1, v0, v2, v3, v8}, Lcom/inmobi/media/cc0;->a(Landroid/content/Context;Lcom/inmobi/media/core/config/models/SignalsConfig$SynapseConfig;Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v9, :cond_4

    goto :goto_1

    :cond_4
    :goto_0
    move-object v15, v1

    check-cast v15, Lcom/inmobi/media/js;
    :try_end_1
    .catch Ljava/util/concurrent/CancellationException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    move-object v1, v0

    .line 31
    sget-object v0, Lcom/inmobi/media/id0;->a:Lcom/inmobi/media/id0;

    .line 32
    iget-object v2, v15, Lcom/inmobi/media/js;->a:Lcom/inmobi/media/mb0;

    .line 33
    sget-object v3, Lcom/inmobi/media/lb0;->d:Lkotlin/Lazy;

    invoke-interface {v3}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/inmobi/media/sb0;

    .line 34
    sget-object v4, Lcom/inmobi/media/lb0;->h:Lkotlin/Lazy;

    invoke-interface {v4}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/inmobi/media/core/config/models/SignalsConfig;

    .line 35
    invoke-virtual {v4}, Lcom/inmobi/media/core/config/models/SignalsConfig;->getSynapse()Lcom/inmobi/media/core/config/models/SignalsConfig$SynapseConfig;

    move-result-object v4

    .line 36
    sget-object v5, Lcom/inmobi/media/lb0;->b:Lcom/inmobi/media/wc0;

    .line 37
    sget-object v6, Lcom/inmobi/media/hm0;->a:Lcom/inmobi/media/hm0;

    .line 38
    sget-object v7, Lcom/inmobi/media/lb0;->f:Lcom/inmobi/media/jb0;

    .line 39
    iput-object v15, v8, Lcom/inmobi/media/kb0;->b:Ljava/lang/Object;

    iput v10, v8, Lcom/inmobi/media/kb0;->a:I

    invoke-virtual/range {v0 .. v8}, Lcom/inmobi/media/id0;->a(Landroid/content/Context;Lcom/inmobi/media/mb0;Lcom/inmobi/media/sb0;Lcom/inmobi/media/core/config/models/SignalsConfig$SynapseConfig;Lcom/inmobi/media/wc0;Lcom/inmobi/media/hm0;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v9, :cond_5

    :goto_1
    return-object v9

    .line 40
    :cond_5
    :goto_2
    check-cast v0, Lcom/inmobi/media/o20;

    .line 41
    sget-object v1, Lcom/inmobi/media/lb0;->g:Lkotlin/Lazy;

    invoke-interface {v1}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/inmobi/media/pd0;

    .line 42
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 43
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 146
    iget-object v2, v1, Lcom/inmobi/media/pd0;->a:Lkotlinx/coroutines/CoroutineScope;

    new-instance v5, Lcom/inmobi/media/nd0;

    const/4 v3, 0x0

    invoke-direct {v5, v1, v0, v3}, Lcom/inmobi/media/nd0;-><init>(Lcom/inmobi/media/pd0;Lcom/inmobi/media/o20;Lkotlin/coroutines/Continuation;)V

    const/4 v6, 0x3

    const/4 v7, 0x0

    const/4 v4, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 147
    instance-of v1, v0, Lcom/inmobi/media/m20;

    if-eqz v1, :cond_7

    .line 150
    invoke-static {v13}, Lkotlin/coroutines/jvm/internal/Boxing;->boxShort(S)Ljava/lang/Short;

    move-result-object v0

    invoke-static {v12, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    .line 152
    iget-object v1, v15, Lcom/inmobi/media/js;->b:Ljava/lang/String;

    if-nez v1, :cond_6

    .line 153
    const-string v1, ""

    :cond_6
    const-string v2, "trigger"

    invoke-static {v2, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    .line 154
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iget-wide v4, v8, Lcom/inmobi/media/kb0;->c:J

    sub-long/2addr v2, v4

    invoke-static {v2, v3}, Lkotlin/coroutines/jvm/internal/Boxing;->boxLong(J)Ljava/lang/Long;

    move-result-object v2

    const-string v3, "latency"

    invoke-static {v3, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/4 v3, 0x3

    new-array v3, v3, [Lkotlin/Pair;

    aput-object v0, v3, v13

    aput-object v1, v3, v14

    aput-object v2, v3, v10

    .line 155
    invoke-static {v3}, Lkotlin/collections/MapsKt;->hashMapOf([Lkotlin/Pair;)Ljava/util/HashMap;

    move-result-object v0

    .line 156
    invoke-static {v11, v0}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    goto :goto_3

    .line 164
    :cond_7
    instance-of v1, v0, Lcom/inmobi/media/n20;

    if-eqz v1, :cond_8

    .line 166
    check-cast v0, Lcom/inmobi/media/n20;

    .line 167
    iget-short v0, v0, Lcom/inmobi/media/n20;->a:S

    .line 168
    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxShort(S)Ljava/lang/Short;

    move-result-object v0

    invoke-static {v12, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    new-array v1, v14, [Lkotlin/Pair;

    aput-object v0, v1, v13

    invoke-static {v1}, Lkotlin/collections/MapsKt;->hashMapOf([Lkotlin/Pair;)Ljava/util/HashMap;

    move-result-object v0

    .line 169
    invoke-static {v11, v0}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    .line 174
    :goto_3
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    .line 175
    :cond_8
    new-instance v0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v0

    :catch_0
    const/16 v0, 0x9e9

    .line 176
    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxShort(S)Ljava/lang/Short;

    move-result-object v0

    invoke-static {v12, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    new-array v1, v14, [Lkotlin/Pair;

    aput-object v0, v1, v13

    invoke-static {v1}, Lkotlin/collections/MapsKt;->hashMapOf([Lkotlin/Pair;)Ljava/util/HashMap;

    move-result-object v0

    .line 177
    invoke-static {v11, v0}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    .line 181
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    :catch_1
    move-exception v0

    .line 182
    sget-object v1, Lcom/inmobi/media/lb0;->a:Lcom/inmobi/media/lb0;

    const/16 v1, 0x9ea

    .line 185
    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxShort(S)Ljava/lang/Short;

    move-result-object v1

    invoke-static {v12, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    new-array v2, v14, [Lkotlin/Pair;

    aput-object v1, v2, v13

    invoke-static {v2}, Lkotlin/collections/MapsKt;->hashMapOf([Lkotlin/Pair;)Ljava/util/HashMap;

    move-result-object v1

    .line 186
    invoke-static {v11, v1}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    .line 190
    throw v0
.end method
