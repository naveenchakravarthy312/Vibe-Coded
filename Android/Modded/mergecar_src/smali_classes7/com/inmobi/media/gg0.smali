.class public final Lcom/inmobi/media/gg0;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public a:I

.field public final synthetic b:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lkotlin/coroutines/Continuation;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/gg0;->b:Landroid/content/Context;

    const/4 p1, 0x1

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    .line 1
    new-instance v0, Lcom/inmobi/media/gg0;

    iget-object v1, p0, Lcom/inmobi/media/gg0;->b:Landroid/content/Context;

    invoke-direct {v0, v1, p1}, Lcom/inmobi/media/gg0;-><init>(Landroid/content/Context;Lkotlin/coroutines/Continuation;)V

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    check-cast p1, Lkotlin/coroutines/Continuation;

    .line 1
    new-instance v0, Lcom/inmobi/media/gg0;

    iget-object v1, p0, Lcom/inmobi/media/gg0;->b:Landroid/content/Context;

    invoke-direct {v0, v1, p1}, Lcom/inmobi/media/gg0;-><init>(Landroid/content/Context;Lkotlin/coroutines/Continuation;)V

    .line 2
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, p1}, Lcom/inmobi/media/gg0;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 21

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 1
    iget v2, v0, Lcom/inmobi/media/gg0;->a:I

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v2, :cond_1

    if-ne v2, v5, :cond_0

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_c

    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 2
    sget-object v2, Lcom/inmobi/media/vl;->a:Lkotlin/Lazy;

    .line 3
    sget-object v2, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-nez v2, :cond_2

    goto :goto_2

    .line 5
    :cond_2
    invoke-virtual {v2}, Landroid/content/Context;->databaseList()[Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_4

    .line 26
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 27
    array-length v8, v6

    move v9, v3

    :goto_0
    if-ge v9, v8, :cond_5

    aget-object v10, v6, v9

    .line 28
    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v11, Lkotlin/text/Regex;

    const-string v12, "com\\.im_([0-9]+\\.){2}[0-9]+([-.\\w]*).db(-wal)?(-shm)?"

    invoke-direct {v11, v12}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v10}, Lkotlin/text/Regex;->matches(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_3

    const-string v11, "com.im_11.5.0.db"

    invoke-static {v10, v11}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_3

    .line 49
    invoke-virtual {v7, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_3
    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    .line 50
    :cond_4
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v7

    .line 51
    :cond_5
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_6
    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_7

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 52
    invoke-virtual {v2, v7}, Landroid/content/Context;->getDatabasePath(Ljava/lang/String;)Ljava/io/File;

    move-result-object v8

    if-eqz v8, :cond_6

    .line 53
    invoke-virtual {v8}, Ljava/io/File;->exists()Z

    move-result v8

    if-eqz v8, :cond_6

    .line 54
    invoke-virtual {v2, v7}, Landroid/content/Context;->deleteDatabase(Ljava/lang/String;)Z

    goto :goto_1

    .line 55
    :cond_7
    :goto_2
    sget-object v2, Lcom/inmobi/media/fl;->d:Lcom/inmobi/media/fl;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 56
    sget-object v6, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    const-string v7, "user_mute_count"

    if-nez v6, :cond_8

    goto :goto_3

    .line 57
    :cond_8
    iget-object v2, v2, Lcom/inmobi/media/x6;->c:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 58
    sget-object v8, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    const-string v8, "audio_pref_file"

    invoke-static {v6, v8}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object v6

    .line 59
    iget-object v6, v6, Lcom/inmobi/media/lp;->a:Landroid/content/SharedPreferences;

    invoke-interface {v6, v7, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v6

    .line 60
    invoke-virtual {v2, v6}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 61
    :goto_3
    sget-object v2, Lcom/inmobi/media/jl;->d:Lcom/inmobi/media/jl;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 62
    sget-object v6, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-nez v6, :cond_9

    goto :goto_4

    .line 63
    :cond_9
    iget-object v2, v2, Lcom/inmobi/media/x6;->c:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 64
    sget-object v8, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    const-string v8, "banner_audio_pref_file"

    invoke-static {v6, v8}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object v6

    .line 65
    iget-object v6, v6, Lcom/inmobi/media/lp;->a:Landroid/content/SharedPreferences;

    invoke-interface {v6, v7, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v6

    .line 66
    invoke-virtual {v2, v6}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 67
    :goto_4
    sget-object v2, Lcom/inmobi/media/fc;->a:Lcom/inmobi/media/fc;

    .line 68
    sget-object v6, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    const-string v7, "akv"

    const-string v8, "c_data_store"

    if-eqz v6, :cond_a

    .line 69
    sget-object v9, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v6, v8}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object v6

    .line 70
    iget-object v9, v6, Lcom/inmobi/media/lp;->a:Landroid/content/SharedPreferences;

    invoke-interface {v9, v7, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v9

    .line 71
    sput v9, Lcom/inmobi/media/fc;->e:I

    .line 72
    iget-object v6, v6, Lcom/inmobi/media/lp;->a:Landroid/content/SharedPreferences;

    const-string v9, "isEnabled"

    invoke-interface {v6, v9, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v6

    .line 73
    sput-boolean v6, Lcom/inmobi/media/fc;->f:Z

    .line 74
    :cond_a
    sget-object v6, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-eqz v6, :cond_b

    .line 75
    sget-object v9, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v6, v8}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object v6

    .line 76
    sget v8, Lcom/inmobi/media/fc;->e:I

    .line 77
    sget-object v9, Lcom/inmobi/media/ua;->a:Lcom/inmobi/media/eb;

    const-class v10, Lcom/inmobi/media/core/config/models/SignalsConfig;

    invoke-virtual {v9, v10}, Lcom/inmobi/media/eb;->a(Ljava/lang/Class;)Lcom/inmobi/media/core/config/models/Config;

    move-result-object v10

    .line 78
    check-cast v10, Lcom/inmobi/media/core/config/models/SignalsConfig;

    .line 79
    invoke-virtual {v10}, Lcom/inmobi/media/core/config/models/SignalsConfig;->getAKV()I

    move-result v10

    if-eq v10, v8, :cond_b

    .line 80
    const-class v8, Lcom/inmobi/media/core/config/models/SignalsConfig;

    invoke-virtual {v9, v8}, Lcom/inmobi/media/eb;->a(Ljava/lang/Class;)Lcom/inmobi/media/core/config/models/Config;

    move-result-object v8

    .line 81
    check-cast v8, Lcom/inmobi/media/core/config/models/SignalsConfig;

    .line 82
    invoke-virtual {v8}, Lcom/inmobi/media/core/config/models/SignalsConfig;->getAKV()I

    move-result v8

    sput v8, Lcom/inmobi/media/fc;->e:I

    .line 83
    sget v8, Lcom/inmobi/media/fc;->e:I

    .line 84
    invoke-virtual {v6, v7, v8, v3}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;IZ)V

    .line 85
    invoke-virtual {v2}, Lcom/inmobi/media/fc;->f()V

    .line 86
    :cond_b
    new-instance v2, Lcom/inmobi/media/ac;

    invoke-direct {v2, v4}, Lcom/inmobi/media/ac;-><init>(Lkotlin/coroutines/Continuation;)V

    invoke-static {v4, v2, v5, v4}, Lkotlinx/coroutines/BuildersKt;->runBlocking$default(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Ljava/lang/Object;

    .line 87
    sget-object v2, Lcom/inmobi/media/k2;->b:Lcom/inmobi/media/g2;

    if-nez v2, :cond_c

    .line 88
    new-instance v2, Lcom/inmobi/media/g2;

    invoke-direct {v2}, Lcom/inmobi/media/g2;-><init>()V

    sput-object v2, Lcom/inmobi/media/k2;->b:Lcom/inmobi/media/g2;

    .line 91
    :cond_c
    sget-object v2, Lcom/inmobi/media/ua;->a:Lcom/inmobi/media/eb;

    sget-object v2, Lcom/inmobi/media/k2;->d:Lcom/inmobi/media/h2;

    const-string v6, "ads"

    invoke-static {v6, v2}, Lcom/inmobi/media/ua;->a(Ljava/lang/String;Lcom/inmobi/media/ob;)V

    .line 93
    sget-object v2, Lcom/inmobi/media/k2;->b:Lcom/inmobi/media/g2;

    const-string v6, "executor"

    if-nez v2, :cond_d

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v2, v4

    .line 94
    :cond_d
    iget-object v2, v2, Lcom/inmobi/media/g2;->a:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 95
    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v2

    if-nez v2, :cond_11

    .line 96
    sget-object v2, Lcom/inmobi/media/k2;->b:Lcom/inmobi/media/g2;

    if-nez v2, :cond_e

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v2, v4

    .line 97
    :cond_e
    iget-object v6, v2, Lcom/inmobi/media/g2;->a:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 98
    invoke-virtual {v6}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v6

    if-eqz v6, :cond_f

    goto :goto_5

    .line 99
    :cond_f
    sget-object v6, Lcom/inmobi/media/ua;->a:Lcom/inmobi/media/eb;

    const-class v7, Lcom/inmobi/media/core/config/models/AdConfig;

    invoke-virtual {v6, v7}, Lcom/inmobi/media/eb;->a(Ljava/lang/Class;)Lcom/inmobi/media/core/config/models/Config;

    move-result-object v6

    .line 100
    check-cast v6, Lcom/inmobi/media/core/config/models/AdConfig;

    .line 101
    invoke-virtual {v6}, Lcom/inmobi/media/core/config/models/AdConfig;->getAdQuality()Lcom/inmobi/media/core/config/models/AdConfig$AdQualityConfig;

    move-result-object v6

    invoke-virtual {v6}, Lcom/inmobi/media/core/config/models/AdConfig$AdQualityConfig;->getEnabled()Z

    move-result v6

    if-nez v6, :cond_10

    goto :goto_5

    .line 107
    :cond_10
    invoke-virtual {v2}, Lcom/inmobi/media/g2;->a()V

    .line 108
    :cond_11
    :goto_5
    invoke-static {}, Lcom/inmobi/media/sm;->b()Lorg/json/JSONObject;

    .line 109
    invoke-static {}, Lcom/inmobi/media/sm;->a()Lorg/json/JSONObject;

    .line 110
    sget-object v2, Lcom/inmobi/media/ie;->a:Lcom/inmobi/media/ke;

    .line 111
    sget-object v2, Lcom/inmobi/media/ua;->a:Lcom/inmobi/media/eb;

    const-class v6, Lcom/inmobi/media/core/config/models/AdConfig;

    invoke-virtual {v2, v6}, Lcom/inmobi/media/eb;->a(Ljava/lang/Class;)Lcom/inmobi/media/core/config/models/Config;

    move-result-object v2

    .line 112
    check-cast v2, Lcom/inmobi/media/core/config/models/AdConfig;

    .line 113
    invoke-virtual {v2}, Lcom/inmobi/media/core/config/models/AdConfig;->getAdReqDeprecateChecker()Lcom/inmobi/media/t2;

    move-result-object v6

    if-eqz v6, :cond_12

    .line 114
    iget-object v6, v6, Lcom/inmobi/media/ig;->a:Lcom/inmobi/media/w7;

    .line 115
    iget-object v6, v6, Lcom/inmobi/media/w7;->a:Ljava/util/BitSet;

    if-eqz v6, :cond_12

    .line 116
    invoke-virtual {v6, v3}, Ljava/util/BitSet;->get(I)Z

    move-result v6

    goto :goto_6

    :cond_12
    move v6, v5

    .line 117
    :goto_6
    sput-boolean v6, Lcom/inmobi/media/ie;->e:Z

    if-eqz v6, :cond_13

    goto :goto_8

    .line 118
    :cond_13
    sget-object v6, Lcom/inmobi/media/ie;->c:Ljava/lang/String;

    if-eqz v6, :cond_14

    goto :goto_8

    .line 119
    :cond_14
    sget-object v6, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-nez v6, :cond_15

    move-object v6, v4

    goto :goto_7

    .line 120
    :cond_15
    sget-object v7, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    const-string v7, "display_info_store"

    invoke-static {v6, v7}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object v6

    .line 121
    iget-object v6, v6, Lcom/inmobi/media/lp;->a:Landroid/content/SharedPreferences;

    const-string v7, "gesture_margin"

    invoke-interface {v6, v7, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 122
    :goto_7
    sput-object v6, Lcom/inmobi/media/ie;->c:Ljava/lang/String;

    .line 123
    :goto_8
    invoke-virtual {v2}, Lcom/inmobi/media/core/config/models/AdConfig;->getRendering()Lcom/inmobi/media/core/config/models/AdConfig$RenderingConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/inmobi/media/core/config/models/AdConfig$RenderingConfig;->getEnableImmersive()Z

    move-result v2

    if-eqz v2, :cond_16

    .line 124
    invoke-static {}, Lcom/inmobi/media/ie;->j()V

    .line 125
    invoke-static {}, Lcom/inmobi/media/ie;->i()V

    .line 126
    :cond_16
    sget-object v6, Lcom/inmobi/media/d40;->b:Lkotlinx/coroutines/CoroutineScope;

    new-instance v9, Lcom/inmobi/media/z30;

    invoke-direct {v9, v4}, Lcom/inmobi/media/z30;-><init>(Lkotlin/coroutines/Continuation;)V

    const/4 v10, 0x3

    const/4 v11, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v6 .. v11}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 127
    sget-object v2, Lcom/inmobi/media/lb0;->a:Lcom/inmobi/media/lb0;

    iget-object v2, v0, Lcom/inmobi/media/gg0;->b:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 128
    sget-object v6, Lcom/inmobi/media/lb0;->h:Lkotlin/Lazy;

    invoke-interface {v6}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/inmobi/media/core/config/models/SignalsConfig;

    .line 129
    invoke-virtual {v6}, Lcom/inmobi/media/core/config/models/SignalsConfig;->getSynapse()Lcom/inmobi/media/core/config/models/SignalsConfig$SynapseConfig;

    move-result-object v6

    invoke-virtual {v6}, Lcom/inmobi/media/core/config/models/SignalsConfig$SynapseConfig;->isEnabled()Z

    move-result v6

    if-nez v6, :cond_17

    const/16 v2, 0x9c5

    .line 133
    invoke-static {v2}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v2

    const-string v6, "errorCode"

    invoke-static {v6, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    new-array v6, v5, [Lkotlin/Pair;

    aput-object v2, v6, v3

    invoke-static {v6}, Lkotlin/collections/MapsKt;->hashMapOf([Lkotlin/Pair;)Ljava/util/HashMap;

    move-result-object v2

    .line 134
    const-string v6, "SynapseInit"

    invoke-static {v6, v2}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    goto/16 :goto_b

    .line 140
    :cond_17
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    .line 141
    sget-object v8, Lcom/inmobi/media/lb0;->d:Lkotlin/Lazy;

    invoke-interface {v8}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/inmobi/media/sb0;

    .line 142
    iget-object v8, v8, Lcom/inmobi/media/sb0;->a:Ljava/util/LinkedHashMap;

    .line 143
    invoke-static {v8}, Lkotlin/collections/MapsKt;->toMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v8

    .line 144
    invoke-interface {v8}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v8

    .line 229
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 238
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_18
    :goto_9
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_19

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    instance-of v11, v10, Lcom/inmobi/media/db0;

    if-eqz v11, :cond_18

    invoke-virtual {v9, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_9

    .line 240
    :cond_19
    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v8

    move v10, v3

    :goto_a
    if-ge v10, v8, :cond_1a

    invoke-virtual {v9, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    add-int/lit8 v10, v10, 0x1

    check-cast v11, Lcom/inmobi/media/db0;

    .line 241
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 242
    iget-object v12, v11, Lcom/inmobi/media/db0;->b:Ljava/util/concurrent/atomic/AtomicInteger;

    sget-object v13, Lcom/inmobi/media/lb0;->a:Lcom/inmobi/media/lb0;

    iget-object v11, v11, Lcom/inmobi/media/db0;->a:Ljava/lang/String;

    .line 243
    invoke-static {v2}, Lcom/inmobi/media/wc0;->b(Landroid/content/Context;)Lcom/inmobi/media/lp;

    move-result-object v13

    invoke-static {v11}, Lcom/inmobi/media/wc0;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 244
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 321
    iget-object v13, v13, Lcom/inmobi/media/lp;->a:Landroid/content/SharedPreferences;

    const-wide/16 v14, 0x0

    invoke-interface {v13, v11, v14, v15}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v13

    long-to-int v11, v13

    .line 322
    invoke-virtual {v12, v11}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    goto :goto_a

    .line 323
    :cond_1a
    sget-object v2, Lcom/inmobi/media/lb0;->g:Lkotlin/Lazy;

    invoke-interface {v2}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/inmobi/media/pd0;

    .line 324
    sget-object v8, Lcom/inmobi/media/oc0;->c:Lcom/inmobi/media/oc0;

    .line 325
    iget-object v9, v2, Lcom/inmobi/media/pd0;->a:Lkotlinx/coroutines/CoroutineScope;

    .line 326
    new-instance v12, Lcom/inmobi/media/ld0;

    invoke-direct {v12, v2, v8, v4}, Lcom/inmobi/media/ld0;-><init>(Lcom/inmobi/media/pd0;Lcom/inmobi/media/oc0;Lkotlin/coroutines/Continuation;)V

    const/4 v13, 0x3

    const/4 v14, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-static/range {v9 .. v14}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 327
    sget-object v15, Lcom/inmobi/media/lb0;->c:Lkotlinx/coroutines/CoroutineScope;

    .line 328
    new-instance v2, Lcom/inmobi/media/kb0;

    invoke-direct {v2, v6, v7, v4}, Lcom/inmobi/media/kb0;-><init>(JLkotlin/coroutines/Continuation;)V

    const/16 v19, 0x3

    const/16 v20, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    move-object/from16 v18, v2

    invoke-static/range {v15 .. v20}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 329
    :goto_b
    sget-object v2, Lcom/inmobi/media/ig0;->a:Lcom/inmobi/media/ig0;

    iput v5, v0, Lcom/inmobi/media/gg0;->a:I

    .line 330
    invoke-virtual {v2, v0}, Lcom/inmobi/media/ig0;->b(Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_1b

    return-object v1

    .line 331
    :cond_1b
    :goto_c
    sget-object v1, Lcom/inmobi/media/ck;->a:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 332
    sget-object v1, Lcom/inmobi/media/ua;->a:Lcom/inmobi/media/eb;

    const-class v2, Lcom/inmobi/media/core/config/models/SignalsConfig;

    invoke-virtual {v1, v2}, Lcom/inmobi/media/eb;->a(Ljava/lang/Class;)Lcom/inmobi/media/core/config/models/Config;

    move-result-object v1

    .line 333
    check-cast v1, Lcom/inmobi/media/core/config/models/SignalsConfig;

    .line 334
    invoke-virtual {v1}, Lcom/inmobi/media/core/config/models/SignalsConfig;->getIpv6()Lcom/inmobi/media/core/config/models/SignalsConfig$Ipv6Config;

    move-result-object v1

    .line 335
    invoke-virtual {v1}, Lcom/inmobi/media/core/config/models/SignalsConfig$Ipv6Config;->isEnabled()Z

    move-result v1

    if-nez v1, :cond_1c

    .line 336
    invoke-static {v4}, Lcom/inmobi/media/ck;->a(Ljava/lang/String;)V

    .line 337
    :cond_1c
    sget-object v1, Lcom/inmobi/media/ck;->b:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1, v3, v5}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v1

    if-nez v1, :cond_1d

    goto :goto_d

    .line 338
    :cond_1d
    sget-object v1, Lcom/inmobi/media/k80;->g:Lkotlin/Lazy;

    invoke-interface {v1}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/inmobi/media/lt;

    const/16 v2, 0xc

    .line 339
    filled-new-array {v2}, [I

    move-result-object v2

    .line 341
    sget-object v6, Lcom/inmobi/media/ck;->c:Lkotlin/jvm/functions/Function1;

    .line 342
    const-string v7, "ck"

    invoke-virtual {v1, v2, v7, v6}, Lcom/inmobi/media/lt;->a([ILjava/lang/String;Lkotlin/jvm/functions/Function1;)V

    .line 343
    :goto_d
    const-string v1, "sdk_init"

    invoke-static {v1}, Lcom/inmobi/media/ck;->b(Ljava/lang/String;)V

    .line 344
    iget-object v1, v0, Lcom/inmobi/media/gg0;->b:Landroid/content/Context;

    .line 345
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 371
    :try_start_0
    const-class v2, Landroidx/window/embedding/ActivityFilter;

    invoke-static {v2}, Lkotlin/jvm/internal/Reflection;->getOrCreateKotlinClass(Ljava/lang/Class;)Lkotlin/reflect/KClass;

    move-result-object v2

    .line 372
    invoke-interface {v2}, Lkotlin/reflect/KClass;->getSimpleName()Ljava/lang/String;

    const-class v2, Landroidx/window/embedding/ActivityRule;

    invoke-static {v2}, Lkotlin/jvm/internal/Reflection;->getOrCreateKotlinClass(Ljava/lang/Class;)Lkotlin/reflect/KClass;

    move-result-object v2

    .line 373
    invoke-interface {v2}, Lkotlin/reflect/KClass;->getSimpleName()Ljava/lang/String;

    const-class v2, Landroidx/window/embedding/RuleController;

    invoke-static {v2}, Lkotlin/jvm/internal/Reflection;->getOrCreateKotlinClass(Ljava/lang/Class;)Lkotlin/reflect/KClass;

    move-result-object v2

    .line 374
    invoke-interface {v2}, Lkotlin/reflect/KClass;->getSimpleName()Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/NoClassDefFoundError; {:try_start_0 .. :try_end_0} :catch_0

    .line 378
    new-instance v2, Landroidx/window/embedding/ActivityFilter;

    .line 379
    new-instance v6, Landroid/content/ComponentName;

    const-class v7, Lcom/inmobi/ads/rendering/InMobiAdActivity;

    invoke-direct {v6, v1, v7}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 380
    invoke-direct {v2, v6, v4}, Landroidx/window/embedding/ActivityFilter;-><init>(Landroid/content/ComponentName;Ljava/lang/String;)V

    .line 384
    invoke-static {v2}, Lkotlin/collections/SetsKt;->setOf(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v2

    .line 385
    new-instance v4, Landroidx/window/embedding/ActivityRule$Builder;

    invoke-direct {v4, v2}, Landroidx/window/embedding/ActivityRule$Builder;-><init>(Ljava/util/Set;)V

    .line 386
    invoke-virtual {v4, v5}, Landroidx/window/embedding/ActivityRule$Builder;->setAlwaysExpand(Z)Landroidx/window/embedding/ActivityRule$Builder;

    move-result-object v2

    .line 387
    invoke-virtual {v2}, Landroidx/window/embedding/ActivityRule$Builder;->build()Landroidx/window/embedding/ActivityRule;

    move-result-object v2

    .line 388
    sget-object v4, Landroidx/window/embedding/RuleController;->Companion:Landroidx/window/embedding/RuleController$Companion;

    invoke-virtual {v4, v1}, Landroidx/window/embedding/RuleController$Companion;->getInstance(Landroid/content/Context;)Landroidx/window/embedding/RuleController;

    move-result-object v1

    .line 389
    invoke-virtual {v1, v2}, Landroidx/window/embedding/RuleController;->addRule(Landroidx/window/embedding/EmbeddingRule;)V

    .line 390
    :catch_0
    iget-object v1, v0, Lcom/inmobi/media/gg0;->b:Landroid/content/Context;

    .line 391
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 459
    sget-object v2, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    const-string v2, "sdk_version_store"

    invoke-static {v1, v2}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object v1

    .line 460
    const-string v2, "sdk_version"

    const-string v4, "11.5.0"

    invoke-virtual {v1, v2, v4, v3}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 461
    sput-boolean v5, Lcom/inmobi/media/ig0;->b:Z

    .line 462
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1
.end method
