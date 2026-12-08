.class public final Lcom/inmobi/media/y4;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lcom/inmobi/media/ic0;
.implements Lcom/inmobi/media/vb0;


# instance fields
.field public a:Z

.field public final b:Lcom/inmobi/media/g5;

.field public final c:Lkotlin/Lazy;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    new-instance v0, Lcom/inmobi/media/g5;

    new-instance v1, Lcom/inmobi/media/t4;

    invoke-direct {v1}, Lcom/inmobi/media/t4;-><init>()V

    invoke-direct {v0, v1}, Lcom/inmobi/media/g5;-><init>(Lcom/inmobi/media/t4;)V

    iput-object v0, p0, Lcom/inmobi/media/y4;->b:Lcom/inmobi/media/g5;

    .line 8
    new-instance v0, Lcom/inmobi/media/y4$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/inmobi/media/y4$$ExternalSyntheticLambda0;-><init>(Lcom/inmobi/media/y4;)V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    iput-object v0, p0, Lcom/inmobi/media/y4;->c:Lkotlin/Lazy;

    return-void
.end method

.method public static final a(Lcom/inmobi/media/y4;)Lcom/inmobi/media/w4;
    .locals 1

    .line 3
    new-instance v0, Lcom/inmobi/media/w4;

    invoke-direct {v0, p0}, Lcom/inmobi/media/w4;-><init>(Lcom/inmobi/media/y4;)V

    return-object v0
.end method


# virtual methods
.method public final a(Landroid/content/Context;Lcom/inmobi/media/rb0;Lcom/inmobi/media/hd0;)Ljava/lang/Object;
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p3

    .line 4
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-object/from16 v3, p2

    .line 5
    iget-object v3, v3, Lcom/inmobi/media/rb0;->b:Lcom/inmobi/media/lc0;

    .line 6
    instance-of v4, v3, Lcom/inmobi/media/kc0;

    if-eqz v4, :cond_0

    check-cast v3, Lcom/inmobi/media/kc0;

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    if-eqz v3, :cond_1

    .line 7
    iget-object v3, v3, Lcom/inmobi/media/kc0;->a:Lorg/json/JSONObject;

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    :goto_1
    if-nez v3, :cond_2

    .line 8
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v3

    :goto_2
    move-object/from16 v17, v2

    const/16 p1, 0x0

    goto/16 :goto_9

    .line 11
    :cond_2
    new-instance v6, Ljava/util/LinkedHashMap;

    invoke-direct {v6}, Ljava/util/LinkedHashMap;-><init>()V

    .line 12
    const-string v7, "networks"

    invoke-virtual {v3, v7}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    if-nez v3, :cond_3

    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v3

    goto :goto_2

    .line 14
    :cond_3
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v7

    const/4 v8, 0x0

    :goto_3
    if-ge v8, v7, :cond_e

    .line 15
    invoke-virtual {v3, v8}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    if-nez v9, :cond_5

    :cond_4
    :goto_4
    move-object/from16 v17, v2

    const/16 p1, 0x0

    goto/16 :goto_8

    .line 16
    :cond_5
    const-string v10, "nn"

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v10}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v10

    .line 17
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v11

    if-nez v11, :cond_6

    goto :goto_4

    .line 21
    :cond_6
    const-string v11, "activities"

    invoke-virtual {v9, v11}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v9

    if-nez v9, :cond_7

    goto :goto_4

    .line 22
    :cond_7
    invoke-virtual {v9}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v11

    .line 23
    :cond_8
    :goto_5
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_4

    .line 24
    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    .line 25
    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v12}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v13

    .line 26
    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v14

    if-nez v14, :cond_9

    goto :goto_5

    .line 27
    :cond_9
    invoke-virtual {v9, v12}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v12

    if-nez v12, :cond_a

    goto :goto_5

    .line 28
    :cond_a
    invoke-virtual {v12}, Lorg/json/JSONArray;->length()I

    move-result v14

    const/4 v15, 0x0

    :goto_6
    if-ge v15, v14, :cond_8

    .line 29
    invoke-virtual {v12, v15}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static/range {v16 .. v16}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v16

    const/16 p1, 0x0

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    .line 30
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v16

    if-nez v16, :cond_b

    move-object/from16 v17, v2

    goto :goto_7

    .line 33
    :cond_b
    new-instance v5, Lcom/inmobi/media/u4;

    invoke-direct {v5, v10, v13}, Lcom/inmobi/media/u4;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 42
    invoke-virtual {v6, v4}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v17, v2

    if-nez v16, :cond_c

    .line 43
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 54
    invoke-interface {v6, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v16, v2

    .line 55
    :cond_c
    move-object/from16 v2, v16

    check-cast v2, Ljava/util/List;

    .line 56
    invoke-interface {v2, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_d

    .line 57
    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_d
    :goto_7
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v2, v17

    goto :goto_6

    :goto_8
    add-int/lit8 v8, v8, 0x1

    move-object/from16 v2, v17

    goto/16 :goto_3

    :cond_e
    move-object/from16 v17, v2

    const/16 p1, 0x0

    move-object v3, v6

    .line 58
    :goto_9
    invoke-interface {v3}, Ljava/util/Map;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_11

    .line 59
    iget-object v2, v0, Lcom/inmobi/media/y4;->b:Lcom/inmobi/media/g5;

    invoke-virtual/range {v17 .. v17}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 60
    sget-object v4, Lcom/inmobi/media/nm;->c:Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    .line 61
    new-instance v5, Lcom/inmobi/media/b5;

    const/4 v6, 0x0

    invoke-direct {v5, v2, v3, v6}, Lcom/inmobi/media/b5;-><init>(Lcom/inmobi/media/g5;Landroid/content/Context;Lkotlin/coroutines/Continuation;)V

    invoke-static {v4, v5, v1}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v2

    if-ne v1, v2, :cond_f

    goto :goto_a

    :cond_f
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 62
    :goto_a
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v2

    if-ne v1, v2, :cond_10

    goto/16 :goto_e

    .line 63
    :cond_10
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto/16 :goto_e

    .line 66
    :cond_11
    iget-boolean v2, v0, Lcom/inmobi/media/y4;->a:Z

    if-nez v2, :cond_14

    .line 67
    invoke-virtual/range {v17 .. v17}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    instance-of v4, v2, Landroid/app/Application;

    if-eqz v4, :cond_12

    move-object v6, v2

    check-cast v6, Landroid/app/Application;

    goto :goto_b

    :cond_12
    const/4 v6, 0x0

    :goto_b
    const/4 v2, 0x1

    if-eqz v6, :cond_13

    .line 68
    iget-object v4, v0, Lcom/inmobi/media/y4;->c:Lkotlin/Lazy;

    invoke-interface {v4}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/inmobi/media/w4;

    .line 69
    invoke-virtual {v6, v4}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    .line 70
    iput-boolean v2, v0, Lcom/inmobi/media/y4;->a:Z

    goto :goto_c

    .line 71
    :cond_13
    const-string v4, "source"

    const-string v5, "act"

    invoke-static {v4, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    const/16 v5, 0x9da

    .line 72
    invoke-static {v5}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v5

    const-string v6, "errorCode"

    invoke-static {v6, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    const/4 v6, 0x2

    new-array v6, v6, [Lkotlin/Pair;

    aput-object v4, v6, p1

    aput-object v5, v6, v2

    .line 73
    invoke-static {v6}, Lkotlin/collections/MapsKt;->mutableMapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v2

    .line 78
    const-string v4, "reason"

    const-string v5, "Application context unavailable"

    invoke-interface {v2, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 79
    const-string v4, "AppActivityAnalyticsFailure"

    invoke-static {v4, v2}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    .line 80
    :cond_14
    :goto_c
    iget-object v2, v0, Lcom/inmobi/media/y4;->b:Lcom/inmobi/media/g5;

    invoke-virtual/range {v17 .. v17}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 81
    sget-object v5, Lcom/inmobi/media/nm;->c:Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    .line 82
    new-instance v6, Lcom/inmobi/media/z4;

    const/4 v7, 0x0

    invoke-direct {v6, v4, v3, v2, v7}, Lcom/inmobi/media/z4;-><init>(Landroid/content/Context;Ljava/util/Map;Lcom/inmobi/media/g5;Lkotlin/coroutines/Continuation;)V

    invoke-static {v5, v6, v1}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v2

    if-ne v1, v2, :cond_15

    goto :goto_d

    :cond_15
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 83
    :goto_d
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v2

    if-ne v1, v2, :cond_16

    goto :goto_e

    :cond_16
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 84
    :goto_e
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v2

    if-ne v1, v2, :cond_17

    return-object v1

    :cond_17
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1
.end method

.method public final a(Landroid/content/Context;Lcom/inmobi/media/rb0;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 3

    instance-of p1, p3, Lcom/inmobi/media/v4;

    if-eqz p1, :cond_0

    move-object p1, p3

    check-cast p1, Lcom/inmobi/media/v4;

    iget p2, p1, Lcom/inmobi/media/v4;->c:I

    const/high16 v0, -0x80000000

    and-int v1, p2, v0

    if-eqz v1, :cond_0

    sub-int/2addr p2, v0

    iput p2, p1, Lcom/inmobi/media/v4;->c:I

    goto :goto_0

    :cond_0
    new-instance p1, Lcom/inmobi/media/v4;

    check-cast p3, Lkotlin/coroutines/jvm/internal/ContinuationImpl;

    invoke-direct {p1, p0, p3}, Lcom/inmobi/media/v4;-><init>(Lcom/inmobi/media/y4;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)V

    :goto_0
    iget-object p2, p1, Lcom/inmobi/media/v4;->a:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p3

    .line 85
    iget v0, p1, Lcom/inmobi/media/v4;->c:I

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    if-ne v0, v1, :cond_1

    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 89
    iget-object p2, p0, Lcom/inmobi/media/y4;->b:Lcom/inmobi/media/g5;

    iput v1, p1, Lcom/inmobi/media/v4;->c:I

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 90
    sget-object v0, Lcom/inmobi/media/nm;->c:Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    .line 91
    new-instance v1, Lcom/inmobi/media/a5;

    const/4 v2, 0x0

    invoke-direct {v1, p2, v2}, Lcom/inmobi/media/a5;-><init>(Lcom/inmobi/media/g5;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v1, p1}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, p3, :cond_3

    return-object p3

    .line 92
    :cond_3
    :goto_1
    check-cast p2, Lorg/json/JSONArray;

    const-string p1, "act"

    if-nez p2, :cond_4

    .line 93
    new-instance p2, Lcom/inmobi/media/bb0;

    invoke-direct {p2, p1}, Lcom/inmobi/media/bb0;-><init>(Ljava/lang/String;)V

    return-object p2

    .line 96
    :cond_4
    new-instance p3, Lcom/inmobi/media/za0;

    .line 98
    new-instance v0, Lcom/inmobi/media/wa0;

    invoke-direct {v0, p2}, Lcom/inmobi/media/wa0;-><init>(Lorg/json/JSONArray;)V

    .line 99
    invoke-direct {p3, p1, v0}, Lcom/inmobi/media/za0;-><init>(Ljava/lang/String;Lcom/inmobi/media/ya0;)V

    return-object p3
.end method

.method public final a()Ljava/lang/String;
    .locals 1

    .line 2
    const-string v0, "act"

    return-object v0
.end method

.method public final a(Landroid/content/Context;)V
    .locals 0

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void
.end method

.method public final b(Landroid/content/Context;)V
    .locals 6

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    sget-object v0, Lcom/inmobi/media/nm;->d:Lkotlinx/coroutines/CoroutineScope;

    .line 2
    new-instance v3, Lcom/inmobi/media/x4;

    const/4 v1, 0x0

    invoke-direct {v3, p0, p1, v1}, Lcom/inmobi/media/x4;-><init>(Lcom/inmobi/media/y4;Landroid/content/Context;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    const/4 v2, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method
