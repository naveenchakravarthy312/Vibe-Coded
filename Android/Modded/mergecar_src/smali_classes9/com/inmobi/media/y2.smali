.class public abstract Lcom/inmobi/media/y2;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# direct methods
.method public static final a(Lcom/inmobi/media/u3;Lcom/inmobi/media/ads/network/common/model/AdResponse;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;)V
    .locals 29

    move-object/from16 v0, p0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-object v2, v0, Lcom/inmobi/media/u3;->a:Lcom/inmobi/media/v3;

    .line 2
    invoke-virtual/range {p1 .. p1}, Lcom/inmobi/media/ads/network/common/model/AdResponse;->getAdSets()Ljava/util/List;

    move-result-object v3

    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/inmobi/media/ads/network/common/model/AdSet;

    const/16 v4, 0xa

    const-string v5, "native"

    const/4 v6, 0x0

    if-nez v3, :cond_0

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    :goto_0
    move v0, v4

    move-object/from16 v28, v5

    goto/16 :goto_7

    .line 4
    :cond_0
    iget-object v7, v2, Lcom/inmobi/media/v3;->b:Lcom/inmobi/media/core/config/models/AdConfig;

    move-object v8, v3

    .line 5
    new-instance v3, Lcom/inmobi/media/k0;

    .line 6
    invoke-virtual {v8}, Lcom/inmobi/media/ads/network/common/model/AdSet;->isPod()Z

    .line 7
    invoke-virtual {v8}, Lcom/inmobi/media/ads/network/common/model/AdSet;->isRewarded()Z

    move-result v9

    .line 8
    invoke-virtual {v8}, Lcom/inmobi/media/ads/network/common/model/AdSet;->getAdSetId()Ljava/lang/String;

    move-result-object v10

    .line 9
    invoke-virtual/range {p1 .. p1}, Lcom/inmobi/media/ads/network/common/model/AdResponse;->getRequestId()Ljava/lang/String;

    move-result-object v11

    .line 10
    invoke-direct {v3, v10, v11, v9}, Lcom/inmobi/media/k0;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 17
    invoke-virtual {v8}, Lcom/inmobi/media/ads/network/common/model/AdSet;->getAds()Ljava/util/LinkedList;

    move-result-object v8

    .line 289
    new-instance v9, Ljava/util/ArrayList;

    invoke-static {v8, v4}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v10

    invoke-direct {v9, v10}, Ljava/util/ArrayList;-><init>(I)V

    .line 291
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v20

    move v8, v6

    :goto_1
    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_c

    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    add-int/lit8 v21, v8, 0x1

    if-gez v8, :cond_1

    .line 292
    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_1
    check-cast v10, Lcom/inmobi/media/ads/network/common/model/Ad;

    .line 293
    invoke-virtual {v10}, Lcom/inmobi/media/ads/network/common/model/Ad;->getMetaInfo()Lcom/inmobi/media/ads/network/common/model/MetaInfo;

    move-result-object v8

    if-eqz v8, :cond_2

    invoke-virtual {v8}, Lcom/inmobi/media/ads/network/common/model/MetaInfo;->getCreativeType()Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_3

    :cond_2
    const-string v8, "unknown"

    .line 294
    :cond_3
    invoke-virtual {v10}, Lcom/inmobi/media/ads/network/common/model/Ad;->getViewability()Ljava/util/List;

    move-result-object v11

    invoke-static {v11, v6}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/inmobi/media/ads/network/common/model/Viewability;

    const/4 v12, -0x1

    if-eqz v11, :cond_7

    invoke-virtual {v11}, Lcom/inmobi/media/ads/network/common/model/Viewability;->getInmobi()Lcom/inmobi/media/ads/network/common/model/ViewabilityParams;

    move-result-object v11

    if-nez v11, :cond_4

    goto :goto_2

    .line 298
    :cond_4
    invoke-virtual {v11}, Lcom/inmobi/media/ads/network/common/model/ViewabilityParams;->getTime()Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Lcom/inmobi/media/o0;->a(Ljava/lang/String;)I

    move-result v13

    .line 299
    invoke-virtual {v11}, Lcom/inmobi/media/ads/network/common/model/ViewabilityParams;->getView()Ljava/lang/String;

    move-result-object v14

    invoke-static {v14}, Lcom/inmobi/media/o0;->a(Ljava/lang/String;)I

    move-result v14

    .line 300
    invoke-virtual {v11}, Lcom/inmobi/media/ads/network/common/model/ViewabilityParams;->getPixel()Ljava/lang/String;

    move-result-object v15

    invoke-static {v15}, Lcom/inmobi/media/o0;->a(Ljava/lang/String;)I

    if-ne v13, v12, :cond_5

    .line 303
    invoke-static {v8, v5, v7}, Lcom/inmobi/media/o0;->b(Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/core/config/models/AdConfig;)I

    move-result v13

    :cond_5
    move/from16 v25, v13

    if-ne v14, v12, :cond_6

    .line 308
    invoke-static {v8, v5, v7}, Lcom/inmobi/media/o0;->a(Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/core/config/models/AdConfig;)I

    move-result v14

    :cond_6
    move/from16 v26, v14

    .line 311
    new-instance v22, Lcom/inmobi/media/m0;

    .line 312
    invoke-virtual {v11}, Lcom/inmobi/media/ads/network/common/model/ViewabilityParams;->getType()B

    move-result v23

    .line 313
    invoke-virtual {v10}, Lcom/inmobi/media/ads/network/common/model/Ad;->getImpressionId()Ljava/lang/String;

    move-result-object v24

    .line 317
    invoke-virtual {v11}, Lcom/inmobi/media/ads/network/common/model/ViewabilityParams;->getFrame()[I

    move-result-object v27

    .line 318
    invoke-direct/range {v22 .. v27}, Lcom/inmobi/media/m0;-><init>(BLjava/lang/String;II[I)V

    move-object/from16 v17, v22

    goto :goto_3

    .line 319
    :cond_7
    :goto_2
    invoke-virtual {v10}, Lcom/inmobi/media/ads/network/common/model/Ad;->getImpressionId()Ljava/lang/String;

    move-result-object v15

    .line 320
    invoke-virtual {v7}, Lcom/inmobi/media/core/config/models/AdConfig;->getNative()Lcom/inmobi/media/core/config/models/AdConfig$NativeConfig;

    move-result-object v11

    invoke-virtual {v11}, Lcom/inmobi/media/core/config/models/AdConfig$NativeConfig;->getViewabilityConfig()Lcom/inmobi/media/core/config/models/AdConfig$NativeViewabilityConfig;

    move-result-object v11

    invoke-virtual {v11}, Lcom/inmobi/media/core/config/models/AdConfig$NativeViewabilityConfig;->getImpressionConfig()Lcom/inmobi/media/core/config/models/AdConfig$NativeViewabilityConfig$ImpressionConfig;

    move-result-object v11

    invoke-virtual {v11}, Lcom/inmobi/media/core/config/models/AdConfig$NativeViewabilityConfig$ImpressionConfig;->getImpressionType()B

    move-result v14

    .line 321
    invoke-static {v8, v5, v7}, Lcom/inmobi/media/o0;->b(Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/core/config/models/AdConfig;)I

    move-result v16

    .line 322
    invoke-static {v8, v5, v7}, Lcom/inmobi/media/o0;->a(Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/core/config/models/AdConfig;)I

    move-result v17

    .line 328
    new-instance v13, Lcom/inmobi/media/m0;

    .line 329
    new-array v8, v6, [I

    move-object/from16 v18, v8

    invoke-direct/range {v13 .. v18}, Lcom/inmobi/media/m0;-><init>(BLjava/lang/String;II[I)V

    move-object/from16 v17, v13

    .line 330
    :goto_3
    invoke-virtual {v10}, Lcom/inmobi/media/ads/network/common/model/Ad;->getViewability()Ljava/util/List;

    move-result-object v8

    invoke-static {v8, v6}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/inmobi/media/ads/network/common/model/Viewability;

    if-eqz v8, :cond_b

    invoke-virtual {v8}, Lcom/inmobi/media/ads/network/common/model/Viewability;->getMrc50()Lcom/inmobi/media/ads/network/common/model/MRC50Params;

    move-result-object v8

    if-nez v8, :cond_8

    goto :goto_5

    .line 333
    :cond_8
    invoke-virtual {v8}, Lcom/inmobi/media/ads/network/common/model/MRC50Params;->getTime()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lcom/inmobi/media/o0;->a(Ljava/lang/String;)I

    move-result v11

    .line 334
    invoke-virtual {v8}, Lcom/inmobi/media/ads/network/common/model/MRC50Params;->getView()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/inmobi/media/o0;->a(Ljava/lang/String;)I

    move-result v8

    if-eq v11, v12, :cond_a

    if-ne v8, v12, :cond_9

    goto :goto_4

    .line 340
    :cond_9
    new-instance v12, Lcom/inmobi/media/l0;

    invoke-direct {v12, v11, v8}, Lcom/inmobi/media/l0;-><init>(II)V

    goto :goto_6

    .line 341
    :cond_a
    :goto_4
    invoke-static {v10, v7}, Lcom/inmobi/media/o0;->a(Lcom/inmobi/media/ads/network/common/model/Ad;Lcom/inmobi/media/core/config/models/AdConfig;)Lcom/inmobi/media/l0;

    move-result-object v12

    goto :goto_6

    .line 342
    :cond_b
    :goto_5
    invoke-static {v10, v7}, Lcom/inmobi/media/o0;->a(Lcom/inmobi/media/ads/network/common/model/Ad;Lcom/inmobi/media/core/config/models/AdConfig;)Lcom/inmobi/media/l0;

    move-result-object v12

    :goto_6
    move-object/from16 v19, v2

    move-object/from16 v18, v12

    .line 343
    new-instance v2, Lcom/inmobi/media/n0;

    move v8, v4

    .line 345
    invoke-virtual {v10}, Lcom/inmobi/media/ads/network/common/model/Ad;->getMarkupType()Ljava/lang/String;

    move-result-object v4

    move-object v11, v5

    .line 346
    invoke-virtual {v10}, Lcom/inmobi/media/ads/network/common/model/Ad;->getMetaInfo()Lcom/inmobi/media/ads/network/common/model/MetaInfo;

    move-result-object v5

    move v12, v6

    .line 347
    invoke-virtual {v10}, Lcom/inmobi/media/ads/network/common/model/Ad;->getCreativeId()Ljava/lang/String;

    move-result-object v6

    move-object v13, v7

    .line 348
    invoke-virtual {v10}, Lcom/inmobi/media/ads/network/common/model/Ad;->getTracking()Ljava/lang/String;

    move-result-object v7

    move v14, v8

    .line 349
    invoke-virtual {v10}, Lcom/inmobi/media/ads/network/common/model/Ad;->getTrackers$media_release()Ljava/util/List;

    move-result-object v8

    move-object v15, v9

    .line 350
    invoke-virtual {v10}, Lcom/inmobi/media/ads/network/common/model/Ad;->getTrackingInfo$media_release()Ljava/util/List;

    move-result-object v9

    .line 351
    invoke-virtual {v10}, Lcom/inmobi/media/ads/network/common/model/Ad;->getAllowAutoRedirection()Z

    move-object/from16 v16, v10

    .line 352
    invoke-virtual/range {v16 .. v16}, Lcom/inmobi/media/ads/network/common/model/Ad;->getContextData()Lcom/inmobi/media/ads/network/common/model/ContextData;

    move-result-object v10

    move-object/from16 v22, v11

    .line 353
    invoke-virtual/range {v16 .. v16}, Lcom/inmobi/media/ads/network/common/model/Ad;->getTelemetryMetadataBlob()Ljava/lang/String;

    move-result-object v11

    move/from16 v24, v12

    move-object/from16 v23, v13

    .line 354
    invoke-virtual/range {v16 .. v16}, Lcom/inmobi/media/ads/network/common/model/Ad;->getInsertionTimestampInMillis()J

    move-result-wide v12

    move/from16 v26, v14

    move-object/from16 v25, v15

    .line 355
    invoke-virtual/range {v16 .. v16}, Lcom/inmobi/media/ads/network/common/model/Ad;->getExpiryTimestampInMillis()J

    move-result-wide v14

    .line 356
    invoke-virtual/range {v16 .. v16}, Lcom/inmobi/media/ads/network/common/model/Ad;->getTransaction()Lorg/json/JSONObject;

    move-result-object v16

    move-object/from16 v28, v22

    move-object/from16 v1, v25

    move/from16 v0, v26

    .line 357
    invoke-direct/range {v2 .. v19}, Lcom/inmobi/media/n0;-><init>(Lcom/inmobi/media/k0;Ljava/lang/String;Lcom/inmobi/media/ads/network/common/model/MetaInfo;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Lcom/inmobi/media/ads/network/common/model/ContextData;Ljava/lang/String;JJLorg/json/JSONObject;Lcom/inmobi/media/m0;Lcom/inmobi/media/l0;Lcom/inmobi/media/v3;)V

    .line 628
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move v4, v0

    move-object v9, v1

    move-object/from16 v2, v19

    move/from16 v8, v21

    move-object/from16 v7, v23

    move-object/from16 v5, v28

    const/4 v6, 0x0

    move-object/from16 v0, p0

    goto/16 :goto_1

    :cond_c
    move-object v1, v9

    move-object v2, v1

    goto/16 :goto_0

    .line 629
    :goto_7
    new-instance v1, Ljava/util/ArrayList;

    invoke-static {v2, v0}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v0

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 630
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 631
    check-cast v3, Lcom/inmobi/media/n0;

    .line 632
    new-instance v4, Lcom/inmobi/media/e0;

    move-object/from16 v5, p0

    invoke-direct {v4, v5, v3}, Lcom/inmobi/media/e0;-><init>(Lcom/inmobi/media/u3;Lcom/inmobi/media/n0;)V

    .line 662
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_8

    :cond_d
    move-object/from16 v5, p0

    .line 663
    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/inmobi/media/e0;

    .line 664
    invoke-virtual/range {p1 .. p1}, Lcom/inmobi/media/ads/network/common/model/AdResponse;->getAdSets()Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/inmobi/media/ads/network/common/model/AdSet;

    const/4 v3, 0x0

    if-eqz v1, :cond_e

    .line 665
    invoke-virtual {v1}, Lcom/inmobi/media/ads/network/common/model/AdSet;->getAds()Ljava/util/LinkedList;

    move-result-object v1

    if-eqz v1, :cond_e

    const/4 v12, 0x0

    invoke-static {v1, v12}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/inmobi/media/ads/network/common/model/Ad;

    if-eqz v1, :cond_f

    invoke-virtual {v1}, Lcom/inmobi/media/ads/network/common/model/Ad;->getPubContent()Lcom/inmobi/media/q20;

    move-result-object v1

    if-eqz v1, :cond_f

    invoke-interface {v1}, Lcom/inmobi/media/q20;->b()Ljava/lang/Object;

    move-result-object v1

    goto :goto_9

    :cond_e
    const/4 v12, 0x0

    :cond_f
    move-object v1, v3

    .line 666
    :goto_9
    iget-object v4, v5, Lcom/inmobi/media/u3;->d:Lcom/inmobi/media/i1;

    .line 667
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/inmobi/media/n0;

    if-eqz v2, :cond_10

    .line 668
    iget-object v5, v2, Lcom/inmobi/media/n0;->a:Lcom/inmobi/media/v3;

    .line 669
    iget-object v5, v5, Lcom/inmobi/media/v3;->b:Lcom/inmobi/media/core/config/models/AdConfig;

    move-object/from16 v11, v28

    .line 670
    invoke-virtual {v5, v11}, Lcom/inmobi/media/core/config/models/AdConfig;->getCacheConfig(Ljava/lang/String;)Lcom/inmobi/media/core/config/models/AdConfig$CacheConfig;

    move-result-object v5

    invoke-virtual {v5}, Lcom/inmobi/media/core/config/models/AdConfig$CacheConfig;->getTimeToLive()J

    move-result-wide v5

    .line 671
    iget-wide v7, v2, Lcom/inmobi/media/n0;->k:J

    const-wide/16 v9, -0x1

    cmp-long v9, v7, v9

    if-nez v9, :cond_11

    .line 672
    iget-wide v7, v2, Lcom/inmobi/media/n0;->j:J

    .line 673
    sget-object v2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v2, v5, v6}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v5

    add-long/2addr v7, v5

    goto :goto_a

    :cond_10
    const-wide/16 v7, 0x0

    .line 674
    :cond_11
    :goto_a
    iput-wide v7, v4, Lcom/inmobi/media/i1;->h:J

    if-nez v0, :cond_12

    const/16 v0, 0x37

    .line 675
    invoke-static {v0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v0

    move-object/from16 v2, p3

    invoke-interface {v2, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_12
    move-object/from16 v2, p3

    .line 679
    instance-of v4, v1, Lcom/inmobi/media/ads/network/inmobiJson/model/InMobiJsonResponse;

    if-nez v4, :cond_13

    const/16 v0, 0x38

    .line 680
    invoke-static {v0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v0

    invoke-interface {v2, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 684
    :cond_13
    move-object v4, v1

    check-cast v4, Lcom/inmobi/media/ads/network/inmobiJson/model/InMobiJsonResponse;

    .line 685
    invoke-virtual {v4}, Lcom/inmobi/media/ads/network/inmobiJson/model/InMobiJsonResponse;->getAssetsObject()Lcom/inmobi/media/ads/network/inmobiJson/model/JsonAssetObject;

    move-result-object v5

    if-nez v5, :cond_14

    const/16 v6, 0x8fc

    goto/16 :goto_13

    .line 687
    :cond_14
    invoke-virtual {v4}, Lcom/inmobi/media/ads/network/inmobiJson/model/InMobiJsonResponse;->getAssetsObject()Lcom/inmobi/media/ads/network/inmobiJson/model/JsonAssetObject;

    move-result-object v6

    .line 688
    invoke-virtual {v6}, Lcom/inmobi/media/ads/network/inmobiJson/model/JsonAssetObject;->getIcon()Lcom/inmobi/media/ads/network/inmobiJson/model/Icon;

    move-result-object v7

    if-nez v7, :cond_16

    invoke-virtual {v6}, Lcom/inmobi/media/ads/network/inmobiJson/model/JsonAssetObject;->getMedia()Lcom/inmobi/media/ads/network/inmobiJson/model/NativeMedia;

    move-result-object v6

    if-eqz v6, :cond_15

    goto :goto_b

    :cond_15
    const/16 v6, 0x8fd

    goto/16 :goto_13

    .line 689
    :cond_16
    :goto_b
    invoke-virtual {v4}, Lcom/inmobi/media/ads/network/inmobiJson/model/InMobiJsonResponse;->getAssetsObject()Lcom/inmobi/media/ads/network/inmobiJson/model/JsonAssetObject;

    move-result-object v4

    .line 690
    invoke-virtual {v4}, Lcom/inmobi/media/ads/network/inmobiJson/model/JsonAssetObject;->getIcon()Lcom/inmobi/media/ads/network/inmobiJson/model/Icon;

    move-result-object v6

    if-eqz v6, :cond_17

    invoke-virtual {v6}, Lcom/inmobi/media/ads/network/inmobiJson/model/Icon;->getRequired()Z

    move-result v6

    goto :goto_c

    :cond_17
    move v6, v12

    .line 691
    :goto_c
    invoke-virtual {v4}, Lcom/inmobi/media/ads/network/inmobiJson/model/JsonAssetObject;->getMedia()Lcom/inmobi/media/ads/network/inmobiJson/model/NativeMedia;

    move-result-object v7

    if-eqz v7, :cond_18

    invoke-virtual {v7}, Lcom/inmobi/media/ads/network/inmobiJson/model/NativeMedia;->getType()Ljava/lang/String;

    move-result-object v3

    :cond_18
    const-string v7, "static"

    invoke-static {v3, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_19

    .line 692
    invoke-virtual {v4}, Lcom/inmobi/media/ads/network/inmobiJson/model/JsonAssetObject;->getMedia()Lcom/inmobi/media/ads/network/inmobiJson/model/NativeMedia;

    move-result-object v3

    invoke-virtual {v3}, Lcom/inmobi/media/ads/network/inmobiJson/model/NativeMedia;->getImage()Lcom/inmobi/media/ads/network/inmobiJson/model/NativeImage;

    move-result-object v3

    if-eqz v3, :cond_1a

    invoke-virtual {v3}, Lcom/inmobi/media/ads/network/inmobiJson/model/NativeImage;->getRequired()Z

    move-result v3

    goto :goto_d

    .line 694
    :cond_19
    invoke-virtual {v4}, Lcom/inmobi/media/ads/network/inmobiJson/model/JsonAssetObject;->getMedia()Lcom/inmobi/media/ads/network/inmobiJson/model/NativeMedia;

    move-result-object v3

    if-eqz v3, :cond_1a

    invoke-virtual {v3}, Lcom/inmobi/media/ads/network/inmobiJson/model/NativeMedia;->getVideo()Lcom/inmobi/media/ads/network/inmobiJson/model/NativeVideo;

    move-result-object v3

    if-eqz v3, :cond_1a

    invoke-virtual {v3}, Lcom/inmobi/media/ads/network/inmobiJson/model/NativeVideo;->getRequired()Z

    move-result v3

    goto :goto_d

    :cond_1a
    move v3, v12

    :goto_d
    if-nez v6, :cond_1c

    if-eqz v3, :cond_1b

    goto :goto_e

    :cond_1b
    const/16 v6, 0x8fe

    goto/16 :goto_13

    .line 695
    :cond_1c
    :goto_e
    invoke-virtual {v5}, Lcom/inmobi/media/ads/network/inmobiJson/model/JsonAssetObject;->getIcon()Lcom/inmobi/media/ads/network/inmobiJson/model/Icon;

    move-result-object v3

    if-nez v3, :cond_1d

    goto :goto_f

    .line 696
    :cond_1d
    invoke-virtual {v3}, Lcom/inmobi/media/ads/network/inmobiJson/model/Icon;->getRequired()Z

    move-result v4

    if-eqz v4, :cond_1f

    invoke-virtual {v3}, Lcom/inmobi/media/ads/network/inmobiJson/model/Icon;->getUrl()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/webkit/URLUtil;->isNetworkUrl(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1e

    goto :goto_f

    :cond_1e
    const/16 v6, 0x8ff

    goto/16 :goto_13

    .line 697
    :cond_1f
    :goto_f
    invoke-virtual {v5}, Lcom/inmobi/media/ads/network/inmobiJson/model/JsonAssetObject;->getMedia()Lcom/inmobi/media/ads/network/inmobiJson/model/NativeMedia;

    move-result-object v3

    if-nez v3, :cond_20

    goto/16 :goto_12

    .line 698
    :cond_20
    invoke-virtual {v3}, Lcom/inmobi/media/ads/network/inmobiJson/model/NativeMedia;->getType()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_21

    goto :goto_10

    .line 699
    :cond_21
    invoke-virtual {v3}, Lcom/inmobi/media/ads/network/inmobiJson/model/NativeMedia;->getType()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    invoke-static {v4, v7, v5}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    const-string v6, "video"

    if-nez v4, :cond_23

    .line 700
    invoke-virtual {v3}, Lcom/inmobi/media/ads/network/inmobiJson/model/NativeMedia;->getType()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v6, v5}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_22

    goto :goto_11

    :cond_22
    :goto_10
    const/16 v6, 0x902

    goto :goto_13

    .line 701
    :cond_23
    :goto_11
    invoke-virtual {v3}, Lcom/inmobi/media/ads/network/inmobiJson/model/NativeMedia;->getType()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v7, v5}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_25

    .line 702
    invoke-virtual {v3}, Lcom/inmobi/media/ads/network/inmobiJson/model/NativeMedia;->getImage()Lcom/inmobi/media/ads/network/inmobiJson/model/NativeImage;

    move-result-object v4

    if-nez v4, :cond_24

    const/16 v6, 0x900

    goto :goto_13

    .line 706
    :cond_24
    invoke-virtual {v3}, Lcom/inmobi/media/ads/network/inmobiJson/model/NativeMedia;->getImage()Lcom/inmobi/media/ads/network/inmobiJson/model/NativeImage;

    move-result-object v4

    invoke-virtual {v4}, Lcom/inmobi/media/ads/network/inmobiJson/model/NativeImage;->getRequired()Z

    move-result v4

    if-eqz v4, :cond_25

    invoke-virtual {v3}, Lcom/inmobi/media/ads/network/inmobiJson/model/NativeMedia;->getImage()Lcom/inmobi/media/ads/network/inmobiJson/model/NativeImage;

    move-result-object v4

    invoke-virtual {v4}, Lcom/inmobi/media/ads/network/inmobiJson/model/NativeImage;->getAssets()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_25

    const/16 v6, 0x903

    goto :goto_13

    .line 711
    :cond_25
    invoke-virtual {v3}, Lcom/inmobi/media/ads/network/inmobiJson/model/NativeMedia;->getType()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v6, v5}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_27

    .line 712
    invoke-virtual {v3}, Lcom/inmobi/media/ads/network/inmobiJson/model/NativeMedia;->getVideo()Lcom/inmobi/media/ads/network/inmobiJson/model/NativeVideo;

    move-result-object v4

    if-nez v4, :cond_26

    const/16 v6, 0x901

    goto :goto_13

    .line 716
    :cond_26
    invoke-virtual {v3}, Lcom/inmobi/media/ads/network/inmobiJson/model/NativeMedia;->getVideo()Lcom/inmobi/media/ads/network/inmobiJson/model/NativeVideo;

    move-result-object v4

    invoke-virtual {v4}, Lcom/inmobi/media/ads/network/inmobiJson/model/NativeVideo;->getRequired()Z

    move-result v4

    if-eqz v4, :cond_27

    invoke-virtual {v3}, Lcom/inmobi/media/ads/network/inmobiJson/model/NativeMedia;->getVideo()Lcom/inmobi/media/ads/network/inmobiJson/model/NativeVideo;

    move-result-object v3

    invoke-virtual {v3}, Lcom/inmobi/media/ads/network/inmobiJson/model/NativeVideo;->getVastTag()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_27

    const/16 v6, 0x904

    goto :goto_13

    :cond_27
    :goto_12
    move v6, v12

    :goto_13
    if-eqz v6, :cond_28

    .line 717
    invoke-static {v6}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v0

    invoke-interface {v2, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_28
    move-object/from16 v2, p2

    .line 721
    invoke-interface {v2, v0, v1}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
