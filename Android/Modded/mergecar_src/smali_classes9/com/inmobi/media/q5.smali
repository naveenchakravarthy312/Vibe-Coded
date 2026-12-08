.class public final Lcom/inmobi/media/q5;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lcom/inmobi/media/ic0;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/content/Context;Ljava/util/List;)Lorg/json/JSONArray;
    .locals 5

    .line 414
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 415
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/inmobi/media/o5;

    .line 416
    invoke-static {p0, v1}, Lcom/inmobi/media/n5;->a(Landroid/content/Context;Lcom/inmobi/media/o5;)Ljava/util/LinkedHashMap;

    move-result-object v2

    .line 417
    invoke-interface {v2}, Ljava/util/Map;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    .line 418
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 419
    iget-object v1, v1, Lcom/inmobi/media/o5;->a:Ljava/lang/String;

    .line 420
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, v2}, Lorg/json/JSONObject;-><init>(Ljava/util/Map;)V

    invoke-virtual {v3, v1, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    :cond_1
    return-object v0
.end method


# virtual methods
.method public final a(Landroid/content/Context;Lcom/inmobi/media/rb0;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 19

    move-object/from16 v0, p1

    .line 3
    sget-object v1, Lcom/inmobi/media/ua;->a:Lcom/inmobi/media/eb;

    const-class v2, Lcom/inmobi/media/core/config/models/SignalsConfig;

    invoke-virtual {v1, v2}, Lcom/inmobi/media/eb;->a(Ljava/lang/Class;)Lcom/inmobi/media/core/config/models/Config;

    move-result-object v1

    .line 4
    check-cast v1, Lcom/inmobi/media/core/config/models/SignalsConfig;

    .line 5
    sget-object v2, Lcom/inmobi/media/xg;->a:Lcom/inmobi/media/xg;

    invoke-virtual {v1}, Lcom/inmobi/media/core/config/models/SignalsConfig;->getFraudSignalsConfig()Lcom/inmobi/media/core/config/models/SignalsConfig$FraudSignals;

    move-result-object v3

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 142
    invoke-virtual {v3}, Lcom/inmobi/media/core/config/models/SignalsConfig$FraudSignals;->getDebuggerAttachedEnabled()Z

    move-result v3

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v3, :cond_0

    .line 143
    sget-object v3, Lcom/inmobi/media/xg;->e:Lcom/inmobi/media/x5;

    sget-object v6, Lcom/inmobi/media/xg;->b:[Lkotlin/reflect/KProperty;

    aget-object v6, v6, v4

    invoke-virtual {v3, v2, v6}, Lcom/inmobi/media/x5;->getValue(Ljava/lang/Object;Lkotlin/reflect/KProperty;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    goto :goto_0

    :cond_0
    move v2, v5

    :goto_0
    const-string v3, "a_app_prefs"

    if-eqz v2, :cond_1

    .line 144
    new-instance v0, Lcom/inmobi/media/bb0;

    invoke-direct {v0, v3}, Lcom/inmobi/media/bb0;-><init>(Ljava/lang/String;)V

    return-object v0

    .line 147
    :cond_1
    invoke-virtual {v1}, Lcom/inmobi/media/core/config/models/SignalsConfig;->getSynapse()Lcom/inmobi/media/core/config/models/SignalsConfig$SynapseConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/inmobi/media/core/config/models/SignalsConfig$SynapseConfig;->getAppPrefsConfig()Lcom/inmobi/media/core/config/models/SignalsConfig$SynapseConfig$AppPrefsConfig;

    move-result-object v1

    .line 149
    invoke-virtual {v1}, Lcom/inmobi/media/core/config/models/SignalsConfig$SynapseConfig$AppPrefsConfig;->getMaxCandidates()I

    move-result v2

    move-object/from16 v6, p2

    .line 150
    iget-object v6, v6, Lcom/inmobi/media/rb0;->b:Lcom/inmobi/media/lc0;

    .line 151
    instance-of v7, v6, Lcom/inmobi/media/jc0;

    const/4 v8, 0x0

    if-eqz v7, :cond_2

    check-cast v6, Lcom/inmobi/media/jc0;

    goto :goto_1

    :cond_2
    move-object v6, v8

    :goto_1
    if-eqz v6, :cond_3

    .line 152
    iget-object v6, v6, Lcom/inmobi/media/jc0;->a:Lorg/json/JSONArray;

    goto :goto_2

    :cond_3
    move-object v6, v8

    :goto_2
    const-string v7, "AppPrefsLimitExceeded"

    const/4 v9, 0x2

    const-string v10, "errorCode"

    const-string v11, "source"

    if-eqz v6, :cond_14

    .line 153
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v12

    if-nez v12, :cond_4

    goto/16 :goto_a

    :cond_4
    if-lez v2, :cond_5

    .line 156
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v12

    if-le v12, v2, :cond_5

    move v12, v4

    goto :goto_3

    :cond_5
    move v12, v5

    :goto_3
    if-eqz v12, :cond_6

    goto :goto_4

    .line 157
    :cond_6
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v2

    :goto_4
    if-eqz v12, :cond_7

    .line 158
    invoke-static {v11, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v12

    const/16 v13, 0x9f0

    .line 159
    invoke-static {v13}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v13

    invoke-static {v10, v13}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v13

    new-array v14, v9, [Lkotlin/Pair;

    aput-object v12, v14, v5

    aput-object v13, v14, v4

    .line 160
    invoke-static {v14}, Lkotlin/collections/MapsKt;->mutableMapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v12

    .line 161
    invoke-static {v7, v12}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    .line 162
    :cond_7
    invoke-static {v5, v2}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v2

    .line 196
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    .line 205
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_5
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_13

    move-object v13, v2

    check-cast v13, Lkotlin/collections/IntIterator;

    invoke-virtual {v13}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v13

    .line 206
    invoke-virtual {v6, v13}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v13

    if-nez v13, :cond_8

    move/from16 p3, v4

    goto/16 :goto_8

    .line 207
    :cond_8
    const-string v14, "file_name"

    invoke-virtual {v13, v14}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v14

    if-eqz v14, :cond_a

    .line 208
    invoke-virtual {v14}, Lorg/json/JSONArray;->length()I

    move-result v15

    invoke-static {v5, v15}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v15

    move/from16 p3, v4

    .line 231
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 240
    invoke-interface {v15}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :goto_6
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_b

    move-object/from16 v16, v15

    check-cast v16, Lkotlin/collections/IntIterator;

    invoke-virtual/range {v16 .. v16}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v9

    .line 241
    invoke-virtual {v14, v9, v8}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_9

    .line 271
    invoke-virtual {v4, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_9
    const/4 v9, 0x2

    goto :goto_6

    :cond_a
    move/from16 p3, v4

    move-object v4, v8

    .line 272
    :cond_b
    const-string v9, "keys"

    invoke-virtual {v13, v9}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v9

    if-eqz v9, :cond_d

    .line 273
    invoke-virtual {v9}, Lorg/json/JSONArray;->length()I

    move-result v13

    invoke-static {v5, v13}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v13

    .line 296
    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    .line 305
    invoke-interface {v13}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :cond_c
    :goto_7
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_e

    move-object v15, v13

    check-cast v15, Lkotlin/collections/IntIterator;

    invoke-virtual {v15}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v15

    .line 306
    invoke-virtual {v9, v15, v8}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v15

    if-eqz v15, :cond_c

    .line 336
    invoke-virtual {v14, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_7

    :cond_d
    move-object v14, v8

    :cond_e
    if-eqz v4, :cond_11

    .line 337
    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_f

    goto :goto_8

    :cond_f
    if-eqz v14, :cond_11

    invoke-interface {v14}, Ljava/util/Collection;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_10

    goto :goto_8

    .line 338
    :cond_10
    new-instance v9, Lcom/inmobi/media/m5;

    invoke-direct {v9, v4, v14}, Lcom/inmobi/media/m5;-><init>(Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    goto :goto_9

    :cond_11
    :goto_8
    move-object v9, v8

    :goto_9
    if-eqz v9, :cond_12

    .line 339
    invoke-virtual {v12, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_12
    move/from16 v4, p3

    const/4 v9, 0x2

    goto/16 :goto_5

    :cond_13
    move/from16 p3, v4

    goto :goto_b

    :cond_14
    :goto_a
    move/from16 p3, v4

    .line 340
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v12

    .line 341
    :goto_b
    invoke-interface {v12}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_15

    .line 342
    new-instance v13, Lcom/inmobi/media/ab0;

    const/16 v17, 0x0

    const/16 v18, 0x8

    const-string v14, "a_app_prefs"

    const/16 v15, 0x9ed

    const-string v16, "a_app_prefs params missing or malformed."

    invoke-direct/range {v13 .. v18}, Lcom/inmobi/media/ab0;-><init>(Ljava/lang/String;SLjava/lang/String;Ljava/lang/Exception;I)V

    return-object v13

    .line 349
    :cond_15
    new-instance v2, Lcom/inmobi/media/p5;

    .line 351
    invoke-virtual {v1}, Lcom/inmobi/media/core/config/models/SignalsConfig$SynapseConfig$AppPrefsConfig;->getMaxKeysPerCandidate()I

    move-result v4

    .line 352
    invoke-virtual {v1}, Lcom/inmobi/media/core/config/models/SignalsConfig$SynapseConfig$AppPrefsConfig;->getMaxPrefsFileSizeBytes()J

    move-result-wide v8

    .line 353
    invoke-direct {v2, v0, v4, v8, v9}, Lcom/inmobi/media/p5;-><init>(Landroid/content/Context;IJ)V

    .line 354
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    .line 357
    invoke-interface {v12}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move v6, v5

    move v8, v6

    :cond_16
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_1b

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/inmobi/media/m5;

    .line 358
    iget-object v13, v9, Lcom/inmobi/media/m5;->a:Ljava/util/List;

    .line 359
    invoke-interface {v13}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_c
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_16

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/String;

    .line 360
    invoke-virtual {v2, v14}, Lcom/inmobi/media/p5;->b(Ljava/lang/String;)Lkotlin/Pair;

    move-result-object v15

    invoke-virtual {v15}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Ljava/lang/Boolean;

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v16

    invoke-virtual {v15}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/Boolean;

    invoke-virtual {v15}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v15

    if-eqz v15, :cond_17

    if-nez v8, :cond_17

    .line 361
    invoke-static {v11, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v8

    const/16 v15, 0x9f2

    .line 362
    invoke-static {v15}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v15

    invoke-static {v10, v15}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v15

    move-object/from16 v18, v4

    move/from16 v17, v5

    const/4 v5, 0x2

    new-array v4, v5, [Lkotlin/Pair;

    aput-object v8, v4, v17

    aput-object v15, v4, p3

    .line 363
    invoke-static {v4}, Lkotlin/collections/MapsKt;->mutableMapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v4

    .line 364
    invoke-static {v7, v4}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    move/from16 v8, p3

    goto :goto_d

    :cond_17
    move-object/from16 v18, v4

    move/from16 v17, v5

    :goto_d
    if-eqz v16, :cond_1a

    .line 365
    invoke-virtual {v1, v14}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/inmobi/media/o5;

    if-nez v4, :cond_18

    .line 366
    iget-object v4, v9, Lcom/inmobi/media/m5;->b:Ljava/util/List;

    goto :goto_e

    .line 367
    :cond_18
    iget-object v4, v4, Lcom/inmobi/media/o5;->b:Ljava/util/List;

    .line 368
    iget-object v5, v9, Lcom/inmobi/media/m5;->b:Ljava/util/List;

    .line 369
    invoke-static {v4, v5}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v4

    .line 370
    :goto_e
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->distinct(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v4

    .line 373
    iget v5, v2, Lcom/inmobi/media/p5;->b:I

    if-lez v5, :cond_19

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v5

    iget v15, v2, Lcom/inmobi/media/p5;->b:I

    if-le v5, v15, :cond_19

    .line 375
    invoke-static {v4, v15}, Lkotlin/collections/CollectionsKt;->take(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v4

    move/from16 v6, p3

    .line 380
    :cond_19
    new-instance v5, Lcom/inmobi/media/o5;

    invoke-direct {v5, v14, v4}, Lcom/inmobi/media/o5;-><init>(Ljava/lang/String;Ljava/util/List;)V

    invoke-interface {v1, v14, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1a
    move/from16 v5, v17

    move-object/from16 v4, v18

    goto/16 :goto_c

    :cond_1b
    move/from16 v17, v5

    if-eqz v6, :cond_1c

    .line 381
    invoke-static {v11, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v4, 0x9f1

    .line 382
    invoke-static {v4}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v4

    invoke-static {v10, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    const/4 v5, 0x2

    new-array v5, v5, [Lkotlin/Pair;

    aput-object v2, v5, v17

    aput-object v4, v5, p3

    .line 383
    invoke-static {v5}, Lkotlin/collections/MapsKt;->mutableMapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v2

    .line 384
    invoke-static {v7, v2}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    .line 385
    :cond_1c
    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v1

    .line 386
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Resolved "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " of "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " candidates."

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 389
    :try_start_0
    invoke-static {v0, v1}, Lcom/inmobi/media/q5;->a(Landroid/content/Context;Ljava/util/List;)Lorg/json/JSONArray;

    move-result-object v0
    :try_end_0
    .catch Ljava/util/concurrent/CancellationException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 402
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-nez v1, :cond_1d

    .line 403
    new-instance v0, Lcom/inmobi/media/bb0;

    invoke-direct {v0, v3}, Lcom/inmobi/media/bb0;-><init>(Ljava/lang/String;)V

    return-object v0

    .line 406
    :cond_1d
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "App prefs signal ready ("

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " entries)."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 407
    new-instance v1, Lcom/inmobi/media/za0;

    .line 409
    new-instance v2, Lcom/inmobi/media/wa0;

    invoke-direct {v2, v0}, Lcom/inmobi/media/wa0;-><init>(Lorg/json/JSONArray;)V

    .line 410
    invoke-direct {v1, v3, v2}, Lcom/inmobi/media/za0;-><init>(Ljava/lang/String;Lcom/inmobi/media/ya0;)V

    return-object v1

    :catch_0
    move-exception v0

    .line 411
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "Failed to read app prefs: "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 412
    new-instance v1, Lcom/inmobi/media/ab0;

    const/16 v2, 0x9ee

    const-string v4, "Unable to read a resolved app prefs file."

    invoke-direct {v1, v3, v2, v4, v0}, Lcom/inmobi/media/ab0;-><init>(Ljava/lang/String;SLjava/lang/String;Ljava/lang/Throwable;)V

    return-object v1

    :catch_1
    move-exception v0

    .line 413
    throw v0
.end method

.method public final a()Ljava/lang/String;
    .locals 1

    .line 2
    const-string v0, "a_app_prefs"

    return-object v0
.end method

.method public final a(Landroid/content/Context;)V
    .locals 0

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void
.end method

.method public final b(Landroid/content/Context;)V
    .locals 0

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void
.end method
