.class public abstract Lcom/inmobi/media/h8;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# direct methods
.method public static a(Lcom/inmobi/media/g4;)Ljava/util/LinkedHashMap;
    .locals 20

    move-object/from16 v0, p0

    .line 1
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    .line 2
    iget-object v2, v0, Lcom/inmobi/media/g4;->c:Ljava/util/Set;

    const-string v3, "s-ho"

    invoke-interface {v2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    const-string v4, "s-iso"

    const-string v5, "s-co"

    const-string v6, "phone"

    const/4 v7, 0x0

    const/4 v8, 0x1

    if-eqz v2, :cond_0

    .line 3
    iget-object v2, v0, Lcom/inmobi/media/g4;->c:Ljava/util/Set;

    invoke-interface {v2, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 4
    iget-object v2, v0, Lcom/inmobi/media/g4;->c:Ljava/util/Set;

    invoke-interface {v2, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto/16 :goto_3

    .line 5
    :cond_0
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 6
    sget-object v9, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-nez v9, :cond_1

    goto/16 :goto_2

    .line 7
    :cond_1
    invoke-static {}, Lcom/inmobi/media/k90;->a()Lcom/inmobi/media/core/config/models/SignalsConfig$IceConfig;

    move-result-object v10

    invoke-virtual {v10}, Lcom/inmobi/media/core/config/models/SignalsConfig$IceConfig;->getCellOperatorFlag()I

    move-result v10

    and-int/lit8 v11, v10, 0x2

    const/4 v12, 0x2

    if-ne v11, v12, :cond_2

    move v11, v8

    goto :goto_0

    :cond_2
    move v11, v7

    :goto_0
    and-int/2addr v10, v8

    if-ne v10, v8, :cond_3

    move v10, v8

    goto :goto_1

    :cond_3
    move v10, v7

    .line 12
    :goto_1
    new-instance v12, Lcom/inmobi/media/f8;

    invoke-direct {v12}, Lcom/inmobi/media/f8;-><init>()V

    .line 14
    invoke-virtual {v9, v6}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v9, Landroid/telephony/TelephonyManager;

    if-nez v11, :cond_4

    .line 18
    invoke-virtual {v9}, Landroid/telephony/TelephonyManager;->getNetworkOperator()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lcom/inmobi/media/h8;->a(Ljava/lang/String;)[I

    move-result-object v11

    .line 19
    aget v13, v11, v7

    .line 20
    iput v13, v12, Lcom/inmobi/media/f8;->a:I

    .line 21
    aget v11, v11, v8

    .line 22
    iput v11, v12, Lcom/inmobi/media/f8;->b:I

    .line 23
    invoke-virtual {v9}, Landroid/telephony/TelephonyManager;->getNetworkCountryIso()Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_4

    .line 24
    sget-object v13, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v11, v13}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object v11, v12, Lcom/inmobi/media/f8;->e:Ljava/lang/String;

    :cond_4
    if-nez v10, :cond_5

    .line 25
    invoke-virtual {v9}, Landroid/telephony/TelephonyManager;->getSimOperator()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lcom/inmobi/media/h8;->a(Ljava/lang/String;)[I

    move-result-object v9

    .line 26
    aget v10, v9, v7

    .line 27
    iput v10, v12, Lcom/inmobi/media/f8;->c:I

    .line 28
    aget v9, v9, v8

    .line 29
    iput v9, v12, Lcom/inmobi/media/f8;->d:I

    .line 30
    :cond_5
    invoke-virtual {v12}, Lcom/inmobi/media/f8;->b()Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_6

    invoke-virtual {v2, v3, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 31
    :cond_6
    invoke-virtual {v12}, Lcom/inmobi/media/f8;->a()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_7

    invoke-virtual {v2, v5, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 32
    :cond_7
    iget-object v3, v12, Lcom/inmobi/media/f8;->e:Ljava/lang/String;

    if-eqz v3, :cond_8

    .line 33
    invoke-virtual {v2, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 34
    :cond_8
    :goto_2
    invoke-interface {v1, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 35
    :goto_3
    iget-object v2, v0, Lcom/inmobi/media/g4;->c:Ljava/util/Set;

    const-string v3, "s-cn"

    invoke-interface {v2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    const/4 v4, 0x0

    if-nez v2, :cond_d

    .line 36
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 37
    sget-object v5, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-nez v5, :cond_9

    goto :goto_5

    .line 38
    :cond_9
    sget-object v9, Lcom/inmobi/media/ud;->a:Lcom/inmobi/media/ud;

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 39
    invoke-virtual {v5, v6}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    instance-of v9, v5, Landroid/telephony/TelephonyManager;

    if-eqz v9, :cond_a

    check-cast v5, Landroid/telephony/TelephonyManager;

    goto :goto_4

    :cond_a
    move-object v5, v4

    :goto_4
    if-eqz v5, :cond_b

    .line 40
    invoke-virtual {v5}, Landroid/telephony/TelephonyManager;->getNetworkOperatorName()Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_c

    :cond_b
    const-string v5, ""

    .line 41
    :cond_c
    invoke-virtual {v2, v3, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 42
    :goto_5
    invoke-interface {v1, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 43
    :cond_d
    iget-object v2, v0, Lcom/inmobi/media/g4;->c:Ljava/util/Set;

    const-string v3, "c-sc"

    invoke-interface {v2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    const-string v5, "im_accid"

    const-string v9, "coppa_store"

    const/16 v10, 0x1e

    if-nez v2, :cond_1e

    .line 44
    sget-object v2, Lcom/inmobi/media/k90;->a:Lcom/inmobi/media/k50;

    .line 45
    sget-object v2, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-eqz v2, :cond_e

    .line 46
    sget-object v11, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v2, v9}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object v2

    .line 47
    iget-object v2, v2, Lcom/inmobi/media/lp;->a:Landroid/content/SharedPreferences;

    invoke-interface {v2, v5, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_6

    :cond_e
    move-object v2, v4

    :goto_6
    if-eqz v2, :cond_f

    .line 48
    invoke-static {}, Lcom/inmobi/media/k90;->a()Lcom/inmobi/media/core/config/models/SignalsConfig$IceConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/inmobi/media/core/config/models/SignalsConfig$IceConfig;->isConnectedCellTowerEnabled()Z

    move-result v2

    if-eqz v2, :cond_1b

    .line 49
    :cond_f
    invoke-static {}, Lcom/inmobi/media/h8;->a()Z

    move-result v2

    if-eqz v2, :cond_1b

    invoke-static {}, Lcom/inmobi/media/h8;->b()Z

    move-result v2

    if-nez v2, :cond_10

    goto/16 :goto_c

    .line 50
    :cond_10
    sget-object v2, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-nez v2, :cond_11

    goto/16 :goto_c

    .line 51
    :cond_11
    invoke-virtual {v2, v6}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v2, Landroid/telephony/TelephonyManager;

    .line 52
    invoke-virtual {v2}, Landroid/telephony/TelephonyManager;->getNetworkOperator()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lcom/inmobi/media/h8;->a(Ljava/lang/String;)[I

    move-result-object v11

    .line 53
    aget v12, v11, v7

    invoke-static {v12}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v13

    .line 54
    aget v12, v11, v8

    invoke-static {v12}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v14

    .line 57
    invoke-virtual {v2}, Landroid/telephony/TelephonyManager;->getAllCellInfo()Ljava/util/List;

    move-result-object v12

    if-eqz v12, :cond_15

    .line 60
    invoke-interface {v12}, Ljava/util/Collection;->size()I

    move-result v15

    move-object/from16 v16, v4

    move/from16 v19, v7

    :goto_7
    if-ge v7, v15, :cond_13

    .line 61
    invoke-interface {v12, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Landroid/telephony/CellInfo;

    .line 62
    invoke-virtual/range {v16 .. v16}, Landroid/telephony/CellInfo;->isRegistered()Z

    move-result v17

    if-eqz v17, :cond_12

    goto :goto_8

    :cond_12
    add-int/lit8 v7, v7, 0x1

    goto :goto_7

    :cond_13
    :goto_8
    move-object/from16 v7, v16

    if-eqz v7, :cond_16

    .line 67
    new-instance v11, Lcom/inmobi/media/g8;

    .line 68
    sget v12, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v12, v10, :cond_14

    .line 69
    invoke-virtual {v2}, Landroid/telephony/TelephonyManager;->getDataNetworkType()I

    move-result v2

    goto :goto_9

    .line 71
    :cond_14
    invoke-virtual {v2}, Landroid/telephony/TelephonyManager;->getNetworkType()I

    move-result v2

    .line 72
    :goto_9
    invoke-direct {v11, v7, v13, v14, v2}, Lcom/inmobi/media/g8;-><init>(Landroid/telephony/CellInfo;Ljava/lang/String;Ljava/lang/String;I)V

    goto/16 :goto_e

    :cond_15
    move/from16 v19, v7

    .line 76
    :cond_16
    invoke-virtual {v2}, Landroid/telephony/TelephonyManager;->getCellLocation()Landroid/telephony/CellLocation;

    move-result-object v7

    if-eqz v7, :cond_1c

    .line 77
    aget v11, v11, v19

    const/4 v12, -0x1

    if-ne v11, v12, :cond_17

    goto :goto_d

    .line 80
    :cond_17
    new-instance v11, Lcom/inmobi/media/g8;

    invoke-direct {v11}, Lcom/inmobi/media/g8;-><init>()V

    .line 81
    instance-of v12, v7, Landroid/telephony/cdma/CdmaCellLocation;

    const v15, 0x7fffffff

    if-eqz v12, :cond_19

    .line 82
    iput v15, v11, Lcom/inmobi/media/g8;->b:I

    .line 83
    sget v12, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v12, v10, :cond_18

    .line 84
    invoke-virtual {v2}, Landroid/telephony/TelephonyManager;->getDataNetworkType()I

    move-result v2

    goto :goto_a

    .line 86
    :cond_18
    invoke-virtual {v2}, Landroid/telephony/TelephonyManager;->getNetworkType()I

    move-result v2

    .line 87
    :goto_a
    iput v2, v11, Lcom/inmobi/media/g8;->c:I

    .line 88
    check-cast v7, Landroid/telephony/cdma/CdmaCellLocation;

    invoke-virtual {v7}, Landroid/telephony/cdma/CdmaCellLocation;->getSystemId()I

    move-result v2

    .line 89
    invoke-virtual {v7}, Landroid/telephony/cdma/CdmaCellLocation;->getNetworkId()I

    move-result v12

    .line 90
    invoke-virtual {v7}, Landroid/telephony/cdma/CdmaCellLocation;->getBaseStationId()I

    move-result v7

    .line 91
    invoke-static {v13, v2, v12, v7}, Lcom/inmobi/media/g8;->a(Ljava/lang/String;III)Ljava/lang/String;

    move-result-object v2

    .line 92
    iput-object v2, v11, Lcom/inmobi/media/g8;->a:Ljava/lang/String;

    goto :goto_e

    .line 93
    :cond_19
    check-cast v7, Landroid/telephony/gsm/GsmCellLocation;

    .line 94
    iput v15, v11, Lcom/inmobi/media/g8;->b:I

    .line 95
    sget v12, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v12, v10, :cond_1a

    .line 96
    invoke-virtual {v2}, Landroid/telephony/TelephonyManager;->getDataNetworkType()I

    move-result v2

    goto :goto_b

    .line 98
    :cond_1a
    invoke-virtual {v2}, Landroid/telephony/TelephonyManager;->getNetworkType()I

    move-result v2

    .line 99
    :goto_b
    iput v2, v11, Lcom/inmobi/media/g8;->c:I

    .line 100
    invoke-virtual {v7}, Landroid/telephony/gsm/GsmCellLocation;->getLac()I

    move-result v15

    .line 101
    invoke-virtual {v7}, Landroid/telephony/gsm/GsmCellLocation;->getCid()I

    move-result v16

    .line 102
    invoke-virtual {v7}, Landroid/telephony/gsm/GsmCellLocation;->getPsc()I

    move-result v17

    const v18, 0x7fffffff

    .line 103
    invoke-static/range {v13 .. v18}, Lcom/inmobi/media/g8;->a(Ljava/lang/String;Ljava/lang/String;IIII)Ljava/lang/String;

    move-result-object v2

    .line 104
    iput-object v2, v11, Lcom/inmobi/media/g8;->a:Ljava/lang/String;

    goto :goto_e

    :cond_1b
    :goto_c
    move/from16 v19, v7

    :cond_1c
    :goto_d
    move-object v11, v4

    .line 105
    :goto_e
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    if-eqz v11, :cond_1d

    .line 107
    invoke-virtual {v11}, Lcom/inmobi/media/g8;->a()Lorg/json/JSONObject;

    move-result-object v7

    invoke-virtual {v7}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v3, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 108
    :cond_1d
    invoke-interface {v1, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    goto :goto_f

    :cond_1e
    move/from16 v19, v7

    .line 109
    :goto_f
    iget-object v2, v0, Lcom/inmobi/media/g4;->c:Ljava/util/Set;

    const-string v3, "v-sc"

    invoke-interface {v2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_27

    .line 110
    invoke-static {}, Lcom/inmobi/media/k80;->c()Z

    move-result v2

    if-eqz v2, :cond_25

    invoke-static {}, Lcom/inmobi/media/h8;->a()Z

    move-result v2

    if-eqz v2, :cond_25

    invoke-static {}, Lcom/inmobi/media/h8;->b()Z

    move-result v2

    if-eqz v2, :cond_25

    .line 111
    sget-object v2, Lcom/inmobi/media/k90;->a:Lcom/inmobi/media/k50;

    .line 112
    sget-object v2, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-eqz v2, :cond_1f

    .line 113
    sget-object v7, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v2, v9}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object v2

    .line 114
    iget-object v2, v2, Lcom/inmobi/media/lp;->a:Landroid/content/SharedPreferences;

    invoke-interface {v2, v5, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    :cond_1f
    if-eqz v4, :cond_20

    .line 115
    invoke-static {}, Lcom/inmobi/media/k90;->a()Lcom/inmobi/media/core/config/models/SignalsConfig$IceConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/inmobi/media/core/config/models/SignalsConfig$IceConfig;->isVisibleCellTowerEnabled()Z

    move-result v2

    if-eqz v2, :cond_25

    .line 116
    :cond_20
    sget-object v2, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-nez v2, :cond_21

    .line 117
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    goto :goto_12

    .line 120
    :cond_21
    invoke-virtual {v2, v6}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v2, Landroid/telephony/TelephonyManager;

    .line 121
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 122
    invoke-virtual {v2}, Landroid/telephony/TelephonyManager;->getNetworkOperator()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/inmobi/media/h8;->a(Ljava/lang/String;)[I

    move-result-object v5

    .line 123
    aget v6, v5, v19

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    .line 124
    aget v5, v5, v8

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    .line 127
    invoke-virtual {v2}, Landroid/telephony/TelephonyManager;->getAllCellInfo()Ljava/util/List;

    move-result-object v7

    if-eqz v7, :cond_24

    .line 202
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_22
    :goto_10
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_24

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/telephony/CellInfo;

    .line 203
    invoke-virtual {v9}, Landroid/telephony/CellInfo;->isRegistered()Z

    move-result v11

    if-nez v11, :cond_22

    .line 205
    new-instance v11, Lcom/inmobi/media/g8;

    .line 206
    sget v12, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v12, v10, :cond_23

    .line 207
    invoke-virtual {v2}, Landroid/telephony/TelephonyManager;->getDataNetworkType()I

    move-result v12

    goto :goto_11

    .line 209
    :cond_23
    invoke-virtual {v2}, Landroid/telephony/TelephonyManager;->getNetworkType()I

    move-result v12

    .line 210
    :goto_11
    invoke-direct {v11, v9, v6, v5, v12}, Lcom/inmobi/media/g8;-><init>(Landroid/telephony/CellInfo;Ljava/lang/String;Ljava/lang/String;I)V

    .line 211
    invoke-virtual {v4, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_10

    :cond_24
    move-object v2, v4

    goto :goto_12

    .line 212
    :cond_25
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 213
    :goto_12
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    .line 214
    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_26

    .line 215
    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5}, Lorg/json/JSONArray;-><init>()V

    .line 216
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v6

    sub-int/2addr v6, v8

    invoke-interface {v2, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/inmobi/media/g8;

    invoke-virtual {v2}, Lcom/inmobi/media/g8;->a()Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v5, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 217
    invoke-virtual {v5}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 218
    :cond_26
    invoke-interface {v1, v4}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 220
    :cond_27
    invoke-virtual {v0, v1}, Lcom/inmobi/media/g4;->a(Ljava/util/Map;)V

    return-object v1
.end method

.method public static a()Z
    .locals 6

    .line 234
    invoke-static {}, Lcom/inmobi/media/k80;->c()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 235
    :cond_0
    sget-object v0, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    .line 236
    const-string v2, "android.permission.READ_PHONE_STATE"

    invoke-static {v0, v2}, Lcom/inmobi/media/d00;->a(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    .line 237
    sget-object v2, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    .line 238
    const-string v3, "android.permission.ACCESS_FINE_LOCATION"

    invoke-static {v2, v3}, Lcom/inmobi/media/d00;->a(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v2

    .line 242
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1d

    if-ne v3, v4, :cond_1

    return v2

    :cond_1
    const/16 v4, 0x1e

    const/4 v5, 0x1

    if-lt v3, v4, :cond_3

    if-eqz v2, :cond_2

    if-eqz v0, :cond_2

    return v5

    :cond_2
    return v1

    .line 243
    :cond_3
    sget-object v0, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    .line 244
    const-string v3, "android.permission.ACCESS_COARSE_LOCATION"

    invoke-static {v0, v3}, Lcom/inmobi/media/d00;->a(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_5

    if-eqz v2, :cond_4

    goto :goto_0

    :cond_4
    return v1

    :cond_5
    :goto_0
    return v5
.end method

.method public static a(Ljava/lang/String;)[I
    .locals 5

    const/4 v0, 0x2

    .line 221
    new-array v0, v0, [I

    const/4 v1, 0x0

    const/4 v2, -0x1

    .line 222
    aput v2, v0, v1

    const/4 v3, 0x1

    .line 223
    aput v2, v0, v3

    if-eqz p0, :cond_1

    .line 225
    const-string v2, ""

    invoke-static {v2, p0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x3

    .line 230
    :try_start_0
    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    .line 231
    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    .line 232
    aput v4, v0, v1

    .line 233
    aput p0, v0, v3
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    :goto_0
    return-object v0
.end method

.method public static b()Z
    .locals 4

    .line 1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    const/4 v2, 0x1

    if-lt v0, v1, :cond_3

    .line 2
    sget-object v0, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 3
    const-string v3, "location"

    invoke-virtual {v0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    instance-of v3, v0, Landroid/location/LocationManager;

    if-eqz v3, :cond_1

    move-object v1, v0

    check-cast v1, Landroid/location/LocationManager;

    :cond_1
    if-eqz v1, :cond_2

    .line 4
    invoke-virtual {v1}, Landroid/location/LocationManager;->isLocationEnabled()Z

    move-result v0

    if-eqz v0, :cond_2

    return v2

    :cond_2
    const/4 v0, 0x0

    return v0

    :cond_3
    return v2
.end method
