.class public abstract Lcom/inmobi/media/j1;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# direct methods
.method public static a()Ljava/lang/String;
    .locals 5

    .line 942
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 943
    sget-object v1, Lcom/inmobi/media/ua;->a:Lcom/inmobi/media/eb;

    const-class v2, Lcom/inmobi/media/core/config/models/RootConfig;

    invoke-virtual {v1, v2}, Lcom/inmobi/media/eb;->a(Ljava/lang/Class;)Lcom/inmobi/media/core/config/models/Config;

    move-result-object v2

    .line 944
    check-cast v2, Lcom/inmobi/media/core/config/models/RootConfig;

    .line 945
    invoke-virtual {v2}, Lcom/inmobi/media/core/config/models/Config;->getLastUpdateTimeStamp()J

    move-result-wide v2

    .line 946
    const-string v4, "root"

    invoke-virtual {v0, v4, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 947
    const-class v2, Lcom/inmobi/media/core/config/models/AdConfig;

    invoke-virtual {v1, v2}, Lcom/inmobi/media/eb;->a(Ljava/lang/Class;)Lcom/inmobi/media/core/config/models/Config;

    move-result-object v2

    .line 948
    check-cast v2, Lcom/inmobi/media/core/config/models/AdConfig;

    .line 949
    invoke-virtual {v2}, Lcom/inmobi/media/core/config/models/Config;->getLastUpdateTimeStamp()J

    move-result-wide v2

    .line 950
    const-string v4, "ads"

    invoke-virtual {v0, v4, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 951
    const-class v2, Lcom/inmobi/media/core/config/models/TelemetryConfig;

    invoke-virtual {v1, v2}, Lcom/inmobi/media/eb;->a(Ljava/lang/Class;)Lcom/inmobi/media/core/config/models/Config;

    move-result-object v2

    .line 952
    check-cast v2, Lcom/inmobi/media/core/config/models/TelemetryConfig;

    .line 953
    invoke-virtual {v2}, Lcom/inmobi/media/core/config/models/Config;->getLastUpdateTimeStamp()J

    move-result-wide v2

    .line 954
    const-string v4, "telemetry"

    invoke-virtual {v0, v4, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 955
    const-class v2, Lcom/inmobi/media/core/config/models/CrashConfig;

    invoke-virtual {v1, v2}, Lcom/inmobi/media/eb;->a(Ljava/lang/Class;)Lcom/inmobi/media/core/config/models/Config;

    move-result-object v2

    .line 956
    check-cast v2, Lcom/inmobi/media/core/config/models/CrashConfig;

    .line 957
    invoke-virtual {v2}, Lcom/inmobi/media/core/config/models/Config;->getLastUpdateTimeStamp()J

    move-result-wide v2

    .line 958
    const-string v4, "crashReporting"

    invoke-virtual {v0, v4, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 959
    const-class v2, Lcom/inmobi/media/core/config/models/SignalsConfig;

    invoke-virtual {v1, v2}, Lcom/inmobi/media/eb;->a(Ljava/lang/Class;)Lcom/inmobi/media/core/config/models/Config;

    move-result-object v1

    .line 960
    check-cast v1, Lcom/inmobi/media/core/config/models/SignalsConfig;

    .line 961
    invoke-virtual {v1}, Lcom/inmobi/media/core/config/models/Config;->getLastUpdateTimeStamp()J

    move-result-wide v1

    .line 962
    const-string v3, "signals"

    invoke-virtual {v0, v3, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 966
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-object v0
.end method

.method public static a(Lcom/inmobi/media/ads/network/common/model/AdResponse;Lcom/inmobi/media/am;)V
    .locals 4

    const-string v0, "AdLogResponseHandler"

    const-string v1, "server side logger lever - "

    const/4 v2, 0x0

    .line 936
    :try_start_0
    invoke-virtual {p0}, Lcom/inmobi/media/ads/network/common/model/AdResponse;->getAdSets()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/inmobi/media/ads/network/common/model/AdSet;

    invoke-virtual {p0}, Lcom/inmobi/media/ads/network/common/model/AdSet;->getLogEnabled()Z

    move-result p0

    .line 937
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    move-object v3, p1

    check-cast v3, Lcom/inmobi/media/bm;

    invoke-virtual {v3, v0, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 938
    invoke-virtual {v3, p0}, Lcom/inmobi/media/bm;->a(Z)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 940
    check-cast p1, Lcom/inmobi/media/bm;

    const-string v1, "error while setting server-side lever"

    invoke-virtual {p1, v0, v1, p0}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Exception;)V

    .line 941
    invoke-virtual {p1, v2}, Lcom/inmobi/media/bm;->a(Z)V

    return-void
.end method

.method public static a(Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/ads/network/common/model/AdResponse;Lcom/inmobi/media/bm;)V
    .locals 18

    move-object/from16 v1, p3

    const-string v2, "AdLogResponseHandler"

    invoke-virtual/range {p2 .. p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-nez v1, :cond_0

    return-void

    .line 1
    :cond_0
    :try_start_0
    invoke-virtual/range {p2 .. p2}, Lcom/inmobi/media/ads/network/common/model/AdResponse;->getAdSets()Ljava/util/List;

    move-result-object v0

    const/4 v3, 0x0

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/inmobi/media/ads/network/common/model/AdSet;

    .line 4
    const-string v4, "requestID"

    invoke-virtual/range {p2 .. p2}, Lcom/inmobi/media/ads/network/common/model/AdResponse;->getRequestId()Ljava/lang/String;

    move-result-object v5

    .line 5
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 77
    iget-object v6, v1, Lcom/inmobi/media/bm;->a:Lcom/inmobi/media/a60;

    if-eqz v6, :cond_1

    invoke-virtual {v6, v4, v5}, Lcom/inmobi/media/a60;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 78
    :cond_1
    const-string v4, "placementID"

    invoke-virtual/range {p2 .. p2}, Lcom/inmobi/media/ads/network/common/model/AdResponse;->getPlacementId()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v5

    .line 79
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 151
    iget-object v6, v1, Lcom/inmobi/media/bm;->a:Lcom/inmobi/media/a60;

    if-eqz v6, :cond_2

    invoke-virtual {v6, v4, v5}, Lcom/inmobi/media/a60;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 152
    :cond_2
    const-string v4, "adType"

    invoke-static/range {p0 .. p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    .line 153
    iget-object v6, v1, Lcom/inmobi/media/bm;->a:Lcom/inmobi/media/a60;

    if-eqz v6, :cond_3

    invoke-virtual {v6, v4, v5}, Lcom/inmobi/media/a60;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 154
    :cond_3
    const-string v4, "placementType"

    invoke-static/range {p1 .. p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    .line 155
    iget-object v6, v1, Lcom/inmobi/media/bm;->a:Lcom/inmobi/media/a60;

    if-eqz v6, :cond_4

    invoke-virtual {v6, v4, v5}, Lcom/inmobi/media/a60;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 156
    :cond_4
    const-string v4, "bundleID"

    .line 157
    sget-object v5, Lcom/inmobi/media/l5;->a:Ljava/lang/String;

    .line 158
    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    .line 159
    iget-object v6, v1, Lcom/inmobi/media/bm;->a:Lcom/inmobi/media/a60;

    if-eqz v6, :cond_5

    invoke-virtual {v6, v4, v5}, Lcom/inmobi/media/a60;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 160
    :cond_5
    const-string v4, "deviceOSVersion"

    sget-object v5, Lcom/inmobi/media/ud;->a:Lcom/inmobi/media/ud;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 161
    sget-object v5, Lcom/inmobi/media/ud;->j:Lkotlin/Pair;

    .line 162
    invoke-virtual {v5}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 163
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 235
    iget-object v6, v1, Lcom/inmobi/media/bm;->a:Lcom/inmobi/media/a60;

    if-eqz v6, :cond_6

    invoke-virtual {v6, v4, v5}, Lcom/inmobi/media/a60;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 236
    :cond_6
    const-string v4, "networkType"

    invoke-static {}, Lcom/inmobi/media/ud;->o()Ljava/lang/String;

    move-result-object v5

    .line 237
    iget-object v6, v1, Lcom/inmobi/media/bm;->a:Lcom/inmobi/media/a60;

    if-eqz v6, :cond_7

    invoke-virtual {v6, v4, v5}, Lcom/inmobi/media/a60;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 238
    :cond_7
    const-string v4, "deviceModel"

    sget-object v5, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 239
    iget-object v6, v1, Lcom/inmobi/media/bm;->a:Lcom/inmobi/media/a60;

    if-eqz v6, :cond_8

    invoke-virtual {v6, v4, v5}, Lcom/inmobi/media/a60;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 240
    :cond_8
    const-string v4, "publisherID"

    .line 241
    sget-object v5, Lcom/inmobi/media/k80;->d:Ljava/lang/String;

    .line 242
    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    .line 243
    iget-object v6, v1, Lcom/inmobi/media/bm;->a:Lcom/inmobi/media/a60;

    if-eqz v6, :cond_9

    invoke-virtual {v6, v4, v5}, Lcom/inmobi/media/a60;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 244
    :cond_9
    const-string v4, "sdkVersion"

    const-string v5, "11.5.0"

    .line 245
    iget-object v6, v1, Lcom/inmobi/media/bm;->a:Lcom/inmobi/media/a60;

    if-eqz v6, :cond_a

    invoke-virtual {v6, v4, v5}, Lcom/inmobi/media/a60;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 246
    :cond_a
    const-string v4, "tpName"

    .line 247
    sget-object v5, Lcom/inmobi/media/l80;->b:Ljava/lang/String;

    .line 248
    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    .line 249
    iget-object v6, v1, Lcom/inmobi/media/bm;->a:Lcom/inmobi/media/a60;

    if-eqz v6, :cond_b

    invoke-virtual {v6, v4, v5}, Lcom/inmobi/media/a60;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 250
    :cond_b
    const-string v4, "tpVersion"

    .line 251
    sget-object v5, Lcom/inmobi/media/l80;->a:Ljava/lang/String;

    .line 252
    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    .line 253
    iget-object v6, v1, Lcom/inmobi/media/bm;->a:Lcom/inmobi/media/a60;

    if-eqz v6, :cond_c

    invoke-virtual {v6, v4, v5}, Lcom/inmobi/media/a60;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 254
    :cond_c
    const-string v4, "source"

    const-string v5, "sdk_android"

    .line 255
    iget-object v6, v1, Lcom/inmobi/media/bm;->a:Lcom/inmobi/media/a60;

    if-eqz v6, :cond_d

    invoke-virtual {v6, v4, v5}, Lcom/inmobi/media/a60;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 256
    :cond_d
    const-string v4, "mkVersion"

    invoke-static {}, Lcom/inmobi/media/l80;->a()Ljava/lang/String;

    move-result-object v5

    .line 257
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 329
    iget-object v6, v1, Lcom/inmobi/media/bm;->a:Lcom/inmobi/media/a60;

    if-eqz v6, :cond_e

    invoke-virtual {v6, v4, v5}, Lcom/inmobi/media/a60;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 330
    :cond_e
    const-string v4, "webViewUserAgent"

    invoke-static {}, Lcom/inmobi/media/k80;->b()Ljava/lang/String;

    move-result-object v5

    .line 331
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 403
    iget-object v6, v1, Lcom/inmobi/media/bm;->a:Lcom/inmobi/media/a60;

    if-eqz v6, :cond_f

    invoke-virtual {v6, v4, v5}, Lcom/inmobi/media/a60;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 404
    :cond_f
    const-string v4, "sdkAdPod"

    invoke-virtual {v0}, Lcom/inmobi/media/ads/network/common/model/AdSet;->isPod()Z

    move-result v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v5

    .line 405
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 477
    iget-object v6, v1, Lcom/inmobi/media/bm;->a:Lcom/inmobi/media/a60;

    if-eqz v6, :cond_10

    invoke-virtual {v6, v4, v5}, Lcom/inmobi/media/a60;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 478
    :cond_10
    const-string v4, "isServerSideLogging"

    invoke-virtual {v0}, Lcom/inmobi/media/ads/network/common/model/AdSet;->getLogEnabled()Z

    move-result v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v5

    .line 479
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 551
    iget-object v6, v1, Lcom/inmobi/media/bm;->a:Lcom/inmobi/media/a60;

    if-eqz v6, :cond_11

    invoke-virtual {v6, v4, v5}, Lcom/inmobi/media/a60;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 552
    :cond_11
    const-string v4, "transactionID"

    invoke-virtual {v0}, Lcom/inmobi/media/ads/network/common/model/AdSet;->getTransactionId()Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_12

    const-string v5, "Not Set"

    .line 553
    :cond_12
    iget-object v6, v1, Lcom/inmobi/media/bm;->a:Lcom/inmobi/media/a60;

    if-eqz v6, :cond_13

    invoke-virtual {v6, v4, v5}, Lcom/inmobi/media/a60;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 554
    :cond_13
    const-string v4, "configData"

    invoke-static {}, Lcom/inmobi/media/j1;->a()Ljava/lang/String;

    move-result-object v5

    .line 555
    iget-object v6, v1, Lcom/inmobi/media/bm;->a:Lcom/inmobi/media/a60;

    if-eqz v6, :cond_14

    invoke-virtual {v6, v4, v5}, Lcom/inmobi/media/a60;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 556
    :cond_14
    invoke-virtual {v0}, Lcom/inmobi/media/ads/network/common/model/AdSet;->isPod()Z

    move-result v4
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v5, "impressionID"

    const-string v6, "creativeID"

    const-string v7, "no ads. cannot update vitals"

    if-eqz v4, :cond_19

    .line 557
    :try_start_1
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 558
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 560
    invoke-virtual {v0}, Lcom/inmobi/media/ads/network/common/model/AdSet;->getAds()Ljava/util/LinkedList;

    move-result-object v9

    invoke-virtual {v9}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_15

    .line 561
    invoke-virtual {v1, v2, v7}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_1

    .line 565
    :cond_15
    invoke-virtual {v0}, Lcom/inmobi/media/ads/network/common/model/AdSet;->getAds()Ljava/util/LinkedList;

    move-result-object v0

    .line 627
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_17

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v9, v3, 0x1

    if-gez v3, :cond_16

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_16
    check-cast v7, Lcom/inmobi/media/ads/network/common/model/Ad;

    .line 628
    invoke-virtual {v7}, Lcom/inmobi/media/ads/network/common/model/Ad;->getCreativeId()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v3, v10}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 629
    invoke-virtual {v7}, Lcom/inmobi/media/ads/network/common/model/Ad;->getImpressionId()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v3, v7}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    move v3, v9

    goto :goto_0

    .line 632
    :cond_17
    const-string v9, " , "

    const/16 v15, 0x3e

    const/16 v16, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-static/range {v8 .. v16}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 633
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 705
    iget-object v3, v1, Lcom/inmobi/media/bm;->a:Lcom/inmobi/media/a60;

    if-eqz v3, :cond_18

    invoke-virtual {v3, v6, v0}, Lcom/inmobi/media/a60;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 706
    :cond_18
    const-string v10, " , "

    const/16 v16, 0x3e

    const/16 v17, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    move-object v9, v4

    invoke-static/range {v9 .. v17}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 707
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 779
    iget-object v3, v1, Lcom/inmobi/media/bm;->a:Lcom/inmobi/media/a60;

    if-eqz v3, :cond_1c

    invoke-virtual {v3, v5, v0}, Lcom/inmobi/media/a60;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 780
    :cond_19
    invoke-virtual {v0}, Lcom/inmobi/media/ads/network/common/model/AdSet;->getAds()Ljava/util/LinkedList;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_1a

    .line 781
    invoke-virtual {v1, v2, v7}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 785
    :cond_1a
    invoke-virtual {v0}, Lcom/inmobi/media/ads/network/common/model/AdSet;->getAds()Ljava/util/LinkedList;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/inmobi/media/ads/network/common/model/Ad;

    .line 786
    invoke-virtual {v0}, Lcom/inmobi/media/ads/network/common/model/Ad;->getCreativeId()Ljava/lang/String;

    move-result-object v3

    .line 787
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 859
    iget-object v4, v1, Lcom/inmobi/media/bm;->a:Lcom/inmobi/media/a60;

    if-eqz v4, :cond_1b

    invoke-virtual {v4, v6, v3}, Lcom/inmobi/media/a60;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 860
    :cond_1b
    invoke-virtual {v0}, Lcom/inmobi/media/ads/network/common/model/Ad;->getImpressionId()Ljava/lang/String;

    move-result-object v0

    .line 861
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 933
    iget-object v3, v1, Lcom/inmobi/media/bm;->a:Lcom/inmobi/media/a60;

    if-eqz v3, :cond_1c

    invoke-virtual {v3, v5, v0}, Lcom/inmobi/media/a60;->a(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 934
    const-string v3, "error while update vitals"

    invoke-virtual {v1, v2, v3, v0}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Exception;)V

    .line 935
    :cond_1c
    :goto_1
    invoke-static/range {p2 .. p3}, Lcom/inmobi/media/j1;->a(Lcom/inmobi/media/ads/network/common/model/AdResponse;Lcom/inmobi/media/am;)V

    return-void
.end method
