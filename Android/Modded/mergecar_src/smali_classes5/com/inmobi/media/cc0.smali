.class public final Lcom/inmobi/media/cc0;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# static fields
.field public static final a:Ljava/util/Set;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const/16 v0, 0x1ad

    .line 1
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Lkotlin/collections/SetsKt;->setOf(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    .line 2
    new-instance v1, Lkotlin/ranges/IntRange;

    const/16 v2, 0x1f4

    const/16 v3, 0x257

    invoke-direct {v1, v2, v3}, Lkotlin/ranges/IntRange;-><init>(II)V

    .line 3
    invoke-static {v0, v1}, Lkotlin/collections/SetsKt;->plus(Ljava/util/Set;Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lcom/inmobi/media/cc0;->a:Ljava/util/Set;

    return-void
.end method

.method public constructor <init>(Lcom/inmobi/media/nb0;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Landroid/content/Context;Lcom/inmobi/media/core/config/models/SignalsConfig$SynapseConfig;Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;
    .locals 18

    move-object/from16 v0, p4

    instance-of v1, v0, Lcom/inmobi/media/ac0;

    if-eqz v1, :cond_0

    move-object v1, v0

    check-cast v1, Lcom/inmobi/media/ac0;

    iget v2, v1, Lcom/inmobi/media/ac0;->g:I

    const/high16 v3, -0x80000000

    and-int v4, v2, v3

    if-eqz v4, :cond_0

    sub-int/2addr v2, v3

    iput v2, v1, Lcom/inmobi/media/ac0;->g:I

    move-object/from16 v2, p0

    goto :goto_0

    :cond_0
    new-instance v1, Lcom/inmobi/media/ac0;

    move-object/from16 v2, p0

    invoke-direct {v1, v2, v0}, Lcom/inmobi/media/ac0;-><init>(Lcom/inmobi/media/cc0;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)V

    :goto_0
    move-object v7, v1

    iget-object v0, v7, Lcom/inmobi/media/ac0;->e:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 1
    iget v3, v7, Lcom/inmobi/media/ac0;->g:I

    const/4 v8, 0x2

    const/4 v4, 0x1

    if-eqz v3, :cond_3

    if-eq v3, v4, :cond_2

    if-ne v3, v8, :cond_1

    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_8

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget-object v3, v7, Lcom/inmobi/media/ac0;->d:Ljava/lang/String;

    iget-object v4, v7, Lcom/inmobi/media/ac0;->c:Lkotlinx/coroutines/CoroutineScope;

    iget-object v5, v7, Lcom/inmobi/media/ac0;->b:Lcom/inmobi/media/core/config/models/SignalsConfig$SynapseConfig;

    iget-object v6, v7, Lcom/inmobi/media/ac0;->a:Landroid/content/Context;

    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v12, v4

    move-object v11, v5

    goto :goto_1

    :cond_3
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 2
    sget-object v0, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-eqz v0, :cond_f

    .line 3
    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_4

    goto/16 :goto_a

    .line 4
    :cond_4
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 21
    sget-object v3, Lcom/inmobi/media/lb0;->a:Lcom/inmobi/media/lb0;

    invoke-static/range {p1 .. p1}, Lcom/inmobi/media/wc0;->a(Landroid/content/Context;)[B

    move-result-object v3

    if-nez v3, :cond_5

    const/4 v3, 0x0

    :cond_5
    if-eqz v3, :cond_7

    move-object/from16 v10, p1

    .line 22
    iput-object v10, v7, Lcom/inmobi/media/ac0;->a:Landroid/content/Context;

    move-object/from16 v11, p2

    iput-object v11, v7, Lcom/inmobi/media/ac0;->b:Lcom/inmobi/media/core/config/models/SignalsConfig$SynapseConfig;

    move-object/from16 v12, p3

    iput-object v12, v7, Lcom/inmobi/media/ac0;->c:Lkotlinx/coroutines/CoroutineScope;

    iput-object v0, v7, Lcom/inmobi/media/ac0;->d:Ljava/lang/String;

    iput v4, v7, Lcom/inmobi/media/ac0;->g:I

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v4, v0

    .line 23
    invoke-virtual/range {v2 .. v7}, Lcom/inmobi/media/cc0;->a([BLjava/lang/String;ZZLkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v1, :cond_6

    goto/16 :goto_7

    :cond_6
    move-object v3, v4

    move-object v6, v10

    .line 24
    :goto_1
    check-cast v0, Lkotlin/Pair;

    move-object v4, v3

    move-object v3, v6

    :goto_2
    move-object v5, v11

    move-object v10, v12

    goto :goto_3

    :cond_7
    move-object/from16 v10, p1

    move-object/from16 v11, p2

    move-object/from16 v12, p3

    move-object v4, v0

    move-object v3, v10

    const/4 v0, 0x0

    goto :goto_2

    :goto_3
    if-eqz v0, :cond_8

    .line 25
    invoke-virtual {v0}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/inmobi/media/mb0;

    move-object v11, v2

    goto :goto_4

    :cond_8
    const/4 v11, 0x0

    :goto_4
    const-string v12, "cache"

    if-eqz v11, :cond_a

    .line 26
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 49
    sget-object v2, Lcom/inmobi/media/lb0;->a:Lcom/inmobi/media/lb0;

    .line 50
    invoke-static {v3}, Lcom/inmobi/media/wc0;->b(Landroid/content/Context;)Lcom/inmobi/media/lp;

    move-result-object v2

    .line 51
    iget-object v2, v2, Lcom/inmobi/media/lp;->a:Landroid/content/SharedPreferences;

    const-string v6, "synapse_manifest_fetch_time"

    const-wide/16 v13, -0x1

    invoke-interface {v2, v6, v13, v14}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v15

    cmp-long v2, v15, v13

    if-nez v2, :cond_9

    const/4 v2, 0x0

    goto :goto_5

    .line 52
    :cond_9
    invoke-static/range {v15 .. v16}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    :goto_5
    if-eqz v2, :cond_a

    .line 53
    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v13

    .line 54
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v15

    sub-long v13, v15, v13

    const-wide/16 v8, 0x0

    .line 55
    invoke-static {v13, v14, v8, v9}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v8

    .line 56
    iget-wide v13, v11, Lcom/inmobi/media/mb0;->a:J

    const-wide/16 v16, 0x3e8

    mul-long v13, v13, v16

    cmp-long v2, v8, v13

    if-gez v2, :cond_a

    .line 57
    new-instance v0, Lcom/inmobi/media/js;

    invoke-direct {v0, v11, v12}, Lcom/inmobi/media/js;-><init>(Lcom/inmobi/media/mb0;Ljava/lang/String;)V

    return-object v0

    :cond_a
    if-eqz v11, :cond_b

    .line 62
    new-instance v13, Lcom/inmobi/media/bc0;

    const/4 v7, 0x0

    move-object v6, v5

    move-object v2, v13

    move-object v5, v4

    move-object v4, v3

    move-object/from16 v3, p0

    invoke-direct/range {v2 .. v7}, Lcom/inmobi/media/bc0;-><init>(Lcom/inmobi/media/cc0;Landroid/content/Context;Ljava/lang/String;Lcom/inmobi/media/core/config/models/SignalsConfig$SynapseConfig;Lkotlin/coroutines/Continuation;)V

    const/4 v14, 0x3

    const/4 v15, 0x0

    move-object v2, v11

    const/4 v11, 0x0

    move-object v0, v12

    const/4 v12, 0x0

    invoke-static/range {v10 .. v15}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 65
    new-instance v1, Lcom/inmobi/media/js;

    invoke-direct {v1, v2, v0}, Lcom/inmobi/media/js;-><init>(Lcom/inmobi/media/mb0;Ljava/lang/String;)V

    return-object v1

    :cond_b
    if-eqz v0, :cond_c

    .line 68
    invoke-virtual {v0}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Short;

    if-eqz v0, :cond_c

    invoke-virtual {v0}, Ljava/lang/Short;->shortValue()S

    move-result v0

    goto :goto_6

    :cond_c
    const/16 v0, 0x9eb

    :goto_6
    int-to-short v6, v0

    const/4 v15, 0x0

    .line 70
    iput-object v15, v7, Lcom/inmobi/media/ac0;->a:Landroid/content/Context;

    iput-object v15, v7, Lcom/inmobi/media/ac0;->b:Lcom/inmobi/media/core/config/models/SignalsConfig$SynapseConfig;

    iput-object v15, v7, Lcom/inmobi/media/ac0;->c:Lkotlinx/coroutines/CoroutineScope;

    iput-object v15, v7, Lcom/inmobi/media/ac0;->d:Ljava/lang/String;

    const/4 v0, 0x2

    iput v0, v7, Lcom/inmobi/media/ac0;->g:I

    move-object/from16 v2, p0

    invoke-virtual/range {v2 .. v7}, Lcom/inmobi/media/cc0;->a(Landroid/content/Context;Ljava/lang/String;Lcom/inmobi/media/core/config/models/SignalsConfig$SynapseConfig;SLkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v1, :cond_d

    :goto_7
    return-object v1

    .line 71
    :cond_d
    :goto_8
    check-cast v0, Lcom/inmobi/media/mb0;

    .line 101
    new-instance v1, Lcom/inmobi/media/js;

    if-eqz v0, :cond_e

    const-string v9, "network"

    goto :goto_9

    :cond_e
    const/4 v9, 0x0

    :goto_9
    invoke-direct {v1, v0, v9}, Lcom/inmobi/media/js;-><init>(Lcom/inmobi/media/mb0;Ljava/lang/String;)V

    return-object v1

    .line 102
    :cond_f
    :goto_a
    new-instance v0, Lcom/inmobi/media/js;

    const/4 v15, 0x0

    invoke-direct {v0, v15, v15}, Lcom/inmobi/media/js;-><init>(Lcom/inmobi/media/mb0;Ljava/lang/String;)V

    return-object v0
.end method

.method public final a(Landroid/content/Context;Ljava/lang/String;Lcom/inmobi/media/core/config/models/SignalsConfig$SynapseConfig;SLkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;
    .locals 18

    move-object/from16 v0, p5

    instance-of v1, v0, Lcom/inmobi/media/zb0;

    if-eqz v1, :cond_0

    move-object v1, v0

    check-cast v1, Lcom/inmobi/media/zb0;

    iget v2, v1, Lcom/inmobi/media/zb0;->f:I

    const/high16 v3, -0x80000000

    and-int v4, v2, v3

    if-eqz v4, :cond_0

    sub-int/2addr v2, v3

    iput v2, v1, Lcom/inmobi/media/zb0;->f:I

    move-object/from16 v2, p0

    goto :goto_0

    :cond_0
    new-instance v1, Lcom/inmobi/media/zb0;

    move-object/from16 v2, p0

    invoke-direct {v1, v2, v0}, Lcom/inmobi/media/zb0;-><init>(Lcom/inmobi/media/cc0;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)V

    :goto_0
    move-object v7, v1

    iget-object v0, v7, Lcom/inmobi/media/zb0;->d:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 103
    iget v3, v7, Lcom/inmobi/media/zb0;->f:I

    const/4 v4, 0x2

    const-string v8, "SynapseManifestFetchFailure"

    const/4 v9, 0x0

    const-string v10, "errorCode"

    const/4 v11, 0x0

    const/4 v12, 0x1

    if-eqz v3, :cond_3

    if-eq v3, v12, :cond_2

    if-ne v3, v4, :cond_1

    iget-wide v3, v7, Lcom/inmobi/media/zb0;->c:J

    iget-object v1, v7, Lcom/inmobi/media/zb0;->b:Ljava/io/Serializable;

    check-cast v1, [B

    iget-object v5, v7, Lcom/inmobi/media/zb0;->a:Landroid/content/Context;

    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_3

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget-wide v5, v7, Lcom/inmobi/media/zb0;->c:J

    iget-object v3, v7, Lcom/inmobi/media/zb0;->b:Ljava/io/Serializable;

    check-cast v3, Ljava/lang/String;

    iget-object v13, v7, Lcom/inmobi/media/zb0;->a:Landroid/content/Context;

    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v15, v3

    goto :goto_1

    :cond_3
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 109
    invoke-virtual/range {p3 .. p3}, Lcom/inmobi/media/core/config/models/SignalsConfig$SynapseConfig;->hasValidHandshakeUrl()Z

    move-result v0

    const-string v3, "SynapseManifestFetchStart"

    if-nez v0, :cond_4

    const/16 v0, 0x9db

    .line 110
    invoke-static {v0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v0

    invoke-static {v10, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    new-array v1, v12, [Lkotlin/Pair;

    aput-object v0, v1, v11

    invoke-static {v1}, Lkotlin/collections/MapsKt;->hashMapOf([Lkotlin/Pair;)Ljava/util/HashMap;

    move-result-object v0

    .line 111
    invoke-static {v3, v0}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    return-object v9

    :cond_4
    move/from16 v0, p4

    int-to-short v0, v0

    .line 113
    invoke-static {v0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v0

    invoke-static {v10, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    new-array v5, v12, [Lkotlin/Pair;

    aput-object v0, v5, v11

    invoke-static {v5}, Lkotlin/collections/MapsKt;->hashMapOf([Lkotlin/Pair;)Ljava/util/HashMap;

    move-result-object v0

    .line 114
    invoke-static {v3, v0}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    .line 115
    new-instance v0, Lcom/inmobi/media/z70;

    .line 116
    invoke-virtual/range {p3 .. p3}, Lcom/inmobi/media/core/config/models/SignalsConfig$SynapseConfig;->getMaxRetryCount()I

    move-result v3

    .line 117
    invoke-virtual/range {p3 .. p3}, Lcom/inmobi/media/core/config/models/SignalsConfig$SynapseConfig;->getRetryInterval()I

    move-result v5

    sget-object v6, Lcom/inmobi/media/iy;->a:Lkotlin/ranges/IntRange;

    mul-int/lit16 v5, v5, 0x3e8

    int-to-long v5, v5

    .line 118
    invoke-direct {v0, v3, v5, v6, v11}, Lcom/inmobi/media/z70;-><init>(IJI)V

    .line 122
    sget-object v3, Lcom/inmobi/media/cc0;->a:Ljava/util/Set;

    .line 123
    iput-object v3, v0, Lcom/inmobi/media/z70;->c:Ljava/util/Set;

    .line 124
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    .line 125
    sget-object v3, Lcom/inmobi/media/ub0;->a:Lcom/inmobi/media/ub0;

    invoke-virtual/range {p3 .. p3}, Lcom/inmobi/media/core/config/models/SignalsConfig$SynapseConfig;->getHandshakeUrl()Ljava/lang/String;

    move-result-object v13

    move-object/from16 v14, p1

    iput-object v14, v7, Lcom/inmobi/media/zb0;->a:Landroid/content/Context;

    move-object/from16 v15, p2

    iput-object v15, v7, Lcom/inmobi/media/zb0;->b:Ljava/io/Serializable;

    iput-wide v5, v7, Lcom/inmobi/media/zb0;->c:J

    iput v12, v7, Lcom/inmobi/media/zb0;->f:I

    invoke-virtual {v3, v13, v0, v7}, Lcom/inmobi/media/ub0;->a(Ljava/lang/String;Lcom/inmobi/media/z70;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v1, :cond_5

    goto :goto_2

    :cond_5
    move-object v13, v14

    .line 126
    :goto_1
    check-cast v0, Lcom/inmobi/media/ib0;

    .line 147
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v16

    sub-long v5, v16, v5

    .line 150
    instance-of v3, v0, Lcom/inmobi/media/hb0;

    if-eqz v3, :cond_8

    check-cast v0, Lcom/inmobi/media/hb0;

    .line 151
    iget-object v3, v0, Lcom/inmobi/media/hb0;->a:[B

    .line 152
    iput-object v13, v7, Lcom/inmobi/media/zb0;->a:Landroid/content/Context;

    iput-object v3, v7, Lcom/inmobi/media/zb0;->b:Ljava/io/Serializable;

    iput-wide v5, v7, Lcom/inmobi/media/zb0;->c:J

    iput v4, v7, Lcom/inmobi/media/zb0;->f:I

    move-wide/from16 v16, v5

    const/4 v5, 0x1

    const/4 v6, 0x1

    move-object v4, v15

    invoke-virtual/range {v2 .. v7}, Lcom/inmobi/media/cc0;->a([BLjava/lang/String;ZZLkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v1, :cond_6

    :goto_2
    return-object v1

    :cond_6
    move-object v1, v3

    move-object v5, v13

    move-wide/from16 v3, v16

    :goto_3
    check-cast v0, Lkotlin/Pair;

    invoke-virtual {v0}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/inmobi/media/mb0;

    invoke-virtual {v0}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Short;

    if-eqz v0, :cond_7

    .line 153
    invoke-static {v10, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    new-array v1, v12, [Lkotlin/Pair;

    aput-object v0, v1, v11

    invoke-static {v1}, Lkotlin/collections/MapsKt;->hashMapOf([Lkotlin/Pair;)Ljava/util/HashMap;

    move-result-object v0

    .line 154
    invoke-static {v8, v0}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    return-object v9

    .line 155
    :cond_7
    :try_start_0
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 184
    sget-object v0, Lcom/inmobi/media/lb0;->a:Lcom/inmobi/media/lb0;

    invoke-static {v5, v1}, Lcom/inmobi/media/wc0;->a(Landroid/content/Context;[B)V

    .line 185
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 186
    invoke-static {v5}, Lcom/inmobi/media/wc0;->b(Landroid/content/Context;)Lcom/inmobi/media/lp;

    move-result-object v5

    const-string v6, "synapse_manifest_fetch_time"

    .line 187
    invoke-virtual {v5, v6, v0, v1, v11}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;JZ)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 188
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const-string v1, "latency"

    invoke-static {v1, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    new-array v1, v12, [Lkotlin/Pair;

    aput-object v0, v1, v11

    invoke-static {v1}, Lkotlin/collections/MapsKt;->hashMapOf([Lkotlin/Pair;)Ljava/util/HashMap;

    move-result-object v0

    .line 189
    const-string v1, "SynapseManifestFetchSuccess"

    invoke-static {v1, v0}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    return-object v2

    :catch_0
    move-exception v0

    .line 190
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Synapse manifest persistence failed: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    const/16 v0, 0x9e5

    .line 191
    invoke-static {v0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v0

    invoke-static {v10, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    new-array v1, v12, [Lkotlin/Pair;

    aput-object v0, v1, v11

    invoke-static {v1}, Lkotlin/collections/MapsKt;->hashMapOf([Lkotlin/Pair;)Ljava/util/HashMap;

    move-result-object v0

    .line 192
    invoke-static {v8, v0}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    return-object v2

    .line 193
    :cond_8
    instance-of v1, v0, Lcom/inmobi/media/gb0;

    if-eqz v1, :cond_9

    .line 195
    check-cast v0, Lcom/inmobi/media/gb0;

    .line 196
    iget-short v0, v0, Lcom/inmobi/media/gb0;->a:S

    .line 197
    invoke-static {v0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v0

    invoke-static {v10, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    new-array v1, v12, [Lkotlin/Pair;

    aput-object v0, v1, v11

    invoke-static {v1}, Lkotlin/collections/MapsKt;->hashMapOf([Lkotlin/Pair;)Ljava/util/HashMap;

    move-result-object v0

    .line 198
    invoke-static {v8, v0}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    return-object v9

    .line 199
    :cond_9
    new-instance v0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v0
.end method

.method public final a([BLjava/lang/String;ZZLkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;
    .locals 10

    instance-of v0, p5, Lcom/inmobi/media/yb0;

    if-eqz v0, :cond_0

    move-object v0, p5

    check-cast v0, Lcom/inmobi/media/yb0;

    iget v1, v0, Lcom/inmobi/media/yb0;->f:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/inmobi/media/yb0;->f:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/inmobi/media/yb0;

    invoke-direct {v0, p0, p5}, Lcom/inmobi/media/yb0;-><init>(Lcom/inmobi/media/cc0;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)V

    :goto_0
    iget-object p5, v0, Lcom/inmobi/media/yb0;->d:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 200
    iget v2, v0, Lcom/inmobi/media/yb0;->f:I

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-boolean p4, v0, Lcom/inmobi/media/yb0;->b:Z

    iget-boolean p3, v0, Lcom/inmobi/media/yb0;->a:Z

    iget-object p1, v0, Lcom/inmobi/media/yb0;->c:Lorg/json/JSONObject;

    invoke-static {p5}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_8

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    invoke-static {p5}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 206
    invoke-static {p2, p1}, Lcom/inmobi/media/ob0;->a(Ljava/lang/String;[B)Lorg/json/JSONObject;

    move-result-object p1

    if-nez p1, :cond_3

    .line 208
    new-instance p1, Lkotlin/Pair;

    const/16 p2, 0x9e3

    invoke-static {p2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxShort(S)Ljava/lang/Short;

    move-result-object p2

    invoke-direct {p1, v4, p2}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p1

    .line 210
    :cond_3
    iput-object p1, v0, Lcom/inmobi/media/yb0;->c:Lorg/json/JSONObject;

    iput-boolean p3, v0, Lcom/inmobi/media/yb0;->a:Z

    iput-boolean p4, v0, Lcom/inmobi/media/yb0;->b:Z

    iput v3, v0, Lcom/inmobi/media/yb0;->f:I

    .line 211
    sget-object p2, Lcom/inmobi/media/r4;->a:Lcom/inmobi/media/r4;

    .line 212
    const-string p5, "signal_collection"

    invoke-virtual {p1, p5}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p5

    if-eqz p5, :cond_8

    .line 213
    new-instance v2, Lcom/inmobi/media/f4;

    .line 214
    const-string v5, "anonymisation"

    const/4 v6, 0x0

    invoke-virtual {p5, v5, v6}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v5

    .line 215
    const-string v7, "reason"

    invoke-virtual {p5, v7}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p5

    if-nez p5, :cond_4

    .line 216
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p5

    goto :goto_3

    .line 217
    :cond_4
    invoke-virtual {p5}, Lorg/json/JSONArray;->length()I

    move-result v7

    invoke-static {v6, v7}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v6

    .line 261
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 270
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_5
    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_7

    move-object v8, v6

    check-cast v8, Lkotlin/collections/IntIterator;

    invoke-virtual {v8}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v8

    .line 271
    invoke-virtual {p5, v8}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v9

    if-lez v9, :cond_6

    goto :goto_2

    :cond_6
    move-object v8, v4

    :goto_2
    if-eqz v8, :cond_5

    .line 322
    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_7
    move-object p5, v7

    .line 323
    :goto_3
    invoke-direct {v2, v5, p5}, Lcom/inmobi/media/f4;-><init>(ZLjava/util/List;)V

    goto :goto_4

    :cond_8
    move-object v2, v4

    :goto_4
    if-nez v2, :cond_9

    .line 324
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto/16 :goto_6

    .line 325
    :cond_9
    sget-object p5, Lcom/inmobi/media/ua;->a:Lcom/inmobi/media/eb;

    const-class v5, Lcom/inmobi/media/core/config/models/SignalsConfig;

    invoke-virtual {p5, v5}, Lcom/inmobi/media/eb;->a(Ljava/lang/Class;)Lcom/inmobi/media/core/config/models/Config;

    move-result-object v5

    .line 326
    check-cast v5, Lcom/inmobi/media/core/config/models/SignalsConfig;

    .line 327
    invoke-virtual {v5}, Lcom/inmobi/media/core/config/models/SignalsConfig;->getAnon()Lcom/inmobi/media/core/config/models/SignalsConfig$AnonConfig;

    move-result-object v5

    invoke-virtual {v5}, Lcom/inmobi/media/core/config/models/SignalsConfig$AnonConfig;->getEnabled()Z

    move-result v5

    if-nez v5, :cond_a

    .line 328
    sget-object p2, Lcom/inmobi/media/r4;->b:Ljava/util/concurrent/atomic/AtomicReference;

    new-instance p5, Lcom/inmobi/media/h4;

    const/16 v0, 0xb

    invoke-direct {p5, v0}, Lcom/inmobi/media/h4;-><init>(I)V

    invoke-virtual {p2, p5}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 329
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_6

    .line 331
    :cond_a
    sget-object v5, Lcom/inmobi/media/r4;->b:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/inmobi/media/h4;

    .line 332
    iget-boolean v7, v2, Lcom/inmobi/media/f4;->a:Z

    if-eqz v7, :cond_b

    .line 333
    sget-object v7, Lcom/inmobi/media/s4;->a:Ljava/util/Set;

    .line 334
    const-class v8, Lcom/inmobi/media/core/config/models/SignalsConfig;

    invoke-virtual {p5, v8}, Lcom/inmobi/media/eb;->a(Ljava/lang/Class;)Lcom/inmobi/media/core/config/models/Config;

    move-result-object p5

    .line 335
    check-cast p5, Lcom/inmobi/media/core/config/models/SignalsConfig;

    .line 336
    invoke-virtual {p5}, Lcom/inmobi/media/core/config/models/SignalsConfig;->getAnon()Lcom/inmobi/media/core/config/models/SignalsConfig$AnonConfig;

    move-result-object p5

    invoke-virtual {p5}, Lcom/inmobi/media/core/config/models/SignalsConfig$AnonConfig;->getPSignals()Ljava/util/List;

    move-result-object p5

    invoke-static {p5}, Lkotlin/collections/CollectionsKt;->toSet(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object p5

    .line 337
    invoke-static {v7, p5}, Lkotlin/collections/SetsKt;->plus(Ljava/util/Set;Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object p5

    goto :goto_5

    .line 340
    :cond_b
    invoke-static {}, Lkotlin/collections/SetsKt;->emptySet()Ljava/util/Set;

    move-result-object p5

    .line 341
    :goto_5
    new-instance v7, Lcom/inmobi/media/h4;

    .line 342
    iget-boolean v8, v2, Lcom/inmobi/media/f4;->a:Z

    .line 343
    iget-object v9, v2, Lcom/inmobi/media/f4;->b:Ljava/util/List;

    .line 344
    invoke-static {v9}, Lkotlin/collections/CollectionsKt;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v9

    .line 345
    invoke-direct {v7, v8, v9, v3, p5}, Lcom/inmobi/media/h4;-><init>(ZLjava/util/List;ZLjava/util/Set;)V

    .line 346
    invoke-virtual {v5, v7}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 354
    new-instance v3, Lcom/inmobi/media/i4;

    .line 355
    iget-object v5, v6, Lcom/inmobi/media/h4;->d:Ljava/util/Set;

    .line 356
    invoke-static {p5, v5}, Lkotlin/collections/SetsKt;->minus(Ljava/util/Set;Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object p5

    .line 357
    invoke-direct {v3, p5, v2}, Lcom/inmobi/media/i4;-><init>(Ljava/util/Set;Lcom/inmobi/media/f4;)V

    .line 361
    invoke-virtual {p2, v3, v0}, Lcom/inmobi/media/r4;->a(Lcom/inmobi/media/i4;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p2

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p5

    if-ne p2, p5, :cond_c

    goto :goto_6

    :cond_c
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 362
    :goto_6
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p5

    if-ne p2, p5, :cond_d

    goto :goto_7

    :cond_d
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    :goto_7
    if-ne p2, v1, :cond_e

    return-object v1

    :cond_e
    :goto_8
    if-eqz p4, :cond_10

    .line 363
    const-string p2, "ipv4"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p4

    if-nez p4, :cond_f

    goto :goto_9

    :cond_f
    move-object p2, v4

    :goto_9
    if-eqz p2, :cond_10

    invoke-static {p2}, Lcom/inmobi/media/ak;->a(Ljava/lang/String;)V

    .line 364
    :cond_10
    invoke-static {p1, p3}, Lcom/inmobi/media/wb0;->a(Lorg/json/JSONObject;Z)Lcom/inmobi/media/mb0;

    move-result-object p1

    if-nez p1, :cond_11

    .line 369
    new-instance p1, Lkotlin/Pair;

    const/16 p2, 0x9e4

    invoke-static {p2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxShort(S)Ljava/lang/Short;

    move-result-object p2

    invoke-direct {p1, v4, p2}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p1

    .line 371
    :cond_11
    new-instance p2, Lkotlin/Pair;

    invoke-direct {p2, p1, v4}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p2
.end method
