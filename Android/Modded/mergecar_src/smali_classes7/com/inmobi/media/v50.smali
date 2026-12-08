.class public final Lcom/inmobi/media/v50;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final a:Lcom/inmobi/media/hm;

.field public final b:Lcom/inmobi/media/kb;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/hm;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/inmobi/media/v50;->a:Lcom/inmobi/media/hm;

    .line 5
    new-instance p1, Lcom/inmobi/media/kb;

    invoke-direct {p1}, Lcom/inmobi/media/kb;-><init>()V

    iput-object p1, p0, Lcom/inmobi/media/v50;->b:Lcom/inmobi/media/kb;

    return-void
.end method

.method public static a(ILjava/util/List;Ljava/util/List;)V
    .locals 3

    .line 2004
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const-string v0, "errorCode"

    invoke-static {v0, p0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p0

    .line 2005
    const-string v0, "name"

    invoke-static {v0, p1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p1

    .line 2006
    const-string v0, "lts"

    invoke-static {v0, p2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p2

    .line 2007
    invoke-static {}, Lcom/inmobi/media/ud;->o()Ljava/lang/String;

    move-result-object v0

    const-string v1, "networkType"

    invoke-static {v1, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v1, 0x4

    new-array v1, v1, [Lkotlin/Pair;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    const/4 p0, 0x1

    aput-object p1, v1, p0

    const/4 p0, 0x2

    aput-object p2, v1, p0

    const/4 p0, 0x3

    aput-object v0, v1, p0

    .line 2008
    invoke-static {v1}, Lkotlin/collections/MapsKt;->mutableMapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object p0

    .line 2014
    const-string p1, "InvalidConfig"

    invoke-static {p1, p0}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public static a(Ljava/util/List;I)V
    .locals 5

    .line 2015
    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0xa

    invoke-static {p0, v1}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 2016
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 2017
    check-cast v3, Lcom/inmobi/media/ib;

    .line 2018
    iget-object v3, v3, Lcom/inmobi/media/ib;->b:Lcom/inmobi/media/core/config/models/Config;

    .line 2019
    invoke-virtual {v3}, Lcom/inmobi/media/core/config/models/Config;->getType()Ljava/lang/String;

    move-result-object v3

    .line 2020
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 2022
    :cond_0
    new-instance v2, Ljava/util/ArrayList;

    invoke-static {p0, v1}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {v2, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 2023
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 2024
    check-cast v1, Lcom/inmobi/media/ib;

    .line 2025
    iget-object v1, v1, Lcom/inmobi/media/ib;->b:Lcom/inmobi/media/core/config/models/Config;

    .line 2026
    invoke-virtual {v1}, Lcom/inmobi/media/core/config/models/Config;->getLastUpdateTimeStamp()J

    move-result-wide v3

    .line 2027
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    .line 2186
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 2187
    :cond_1
    invoke-static {p1, v0, v2}, Lcom/inmobi/media/v50;->a(ILjava/util/List;Ljava/util/List;)V

    return-void
.end method

.method public static final a(Ljava/util/Set;Lcom/inmobi/media/ib;)Z
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-object p1, p1, Lcom/inmobi/media/ib;->b:Lcom/inmobi/media/core/config/models/Config;

    .line 2
    invoke-virtual {p1}, Lcom/inmobi/media/core/config/models/Config;->getType()Ljava/lang/String;

    move-result-object p1

    .line 3
    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public final a(Lcom/inmobi/media/jb;Lcom/inmobi/media/ib;)Lcom/inmobi/media/lb;
    .locals 5

    .line 4
    iget-object v0, p2, Lcom/inmobi/media/ib;->b:Lcom/inmobi/media/core/config/models/Config;

    .line 5
    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/Config;->getType()Ljava/lang/String;

    move-result-object v0

    .line 6
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 71
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v1, "signals"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 74
    :cond_0
    invoke-virtual {p1}, Lcom/inmobi/media/jb;->d()Lcom/inmobi/media/l90;

    move-result-object p1

    goto :goto_1

    .line 75
    :sswitch_1
    const-string v1, "telemetry"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 79
    :cond_1
    invoke-virtual {p1}, Lcom/inmobi/media/jb;->e()Lcom/inmobi/media/je0;

    move-result-object p1

    goto :goto_1

    .line 80
    :sswitch_2
    const-string v1, "root"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    .line 81
    :cond_2
    invoke-virtual {p1}, Lcom/inmobi/media/jb;->c()Lcom/inmobi/media/b80;

    move-result-object p1

    goto :goto_1

    .line 82
    :sswitch_3
    const-string v1, "ads"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    .line 84
    :cond_3
    invoke-virtual {p1}, Lcom/inmobi/media/jb;->a()Lcom/inmobi/media/h0;

    move-result-object p1

    goto :goto_1

    .line 85
    :sswitch_4
    const-string v1, "crashReporting"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    goto :goto_0

    .line 90
    :cond_4
    invoke-virtual {p1}, Lcom/inmobi/media/jb;->b()Lcom/inmobi/media/nc;

    move-result-object p1

    goto :goto_1

    :goto_0
    const/4 p1, 0x0

    :goto_1
    if-nez p1, :cond_5

    .line 91
    new-instance p1, Lcom/inmobi/media/xa;

    .line 92
    iget-object v0, p2, Lcom/inmobi/media/ib;->b:Lcom/inmobi/media/core/config/models/Config;

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/Config;->getType()Ljava/lang/String;

    move-result-object v0

    .line 93
    iget-object p2, p2, Lcom/inmobi/media/ib;->b:Lcom/inmobi/media/core/config/models/Config;

    invoke-virtual {p2}, Lcom/inmobi/media/core/config/models/Config;->getLastUpdateTimeStamp()J

    move-result-wide v1

    const/4 p2, 0x5

    .line 94
    invoke-direct {p1, p2, v1, v2, v0}, Lcom/inmobi/media/xa;-><init>(IJLjava/lang/String;)V

    return-object p1

    .line 100
    :cond_5
    iget-object v0, p0, Lcom/inmobi/media/v50;->b:Lcom/inmobi/media/kb;

    invoke-virtual {v0, p1, p2}, Lcom/inmobi/media/kb;->a(Lcom/inmobi/media/z6;Lcom/inmobi/media/ib;)Lcom/inmobi/media/tg0;

    move-result-object p1

    .line 101
    iget v0, p1, Lcom/inmobi/media/tg0;->a:I

    const-string v1, "Config cached successfully: "

    const/16 v2, 0xc8

    if-eq v0, v2, :cond_7

    const/16 v2, 0x130

    if-eq v0, v2, :cond_6

    .line 102
    new-instance v0, Lcom/inmobi/media/xa;

    .line 103
    iget-object v1, p2, Lcom/inmobi/media/ib;->b:Lcom/inmobi/media/core/config/models/Config;

    invoke-virtual {v1}, Lcom/inmobi/media/core/config/models/Config;->getType()Ljava/lang/String;

    move-result-object v1

    .line 104
    iget p1, p1, Lcom/inmobi/media/tg0;->a:I

    .line 105
    iget-object p2, p2, Lcom/inmobi/media/ib;->b:Lcom/inmobi/media/core/config/models/Config;

    invoke-virtual {p2}, Lcom/inmobi/media/core/config/models/Config;->getLastUpdateTimeStamp()J

    move-result-wide v2

    .line 106
    invoke-direct {v0, p1, v2, v3, v1}, Lcom/inmobi/media/xa;-><init>(IJLjava/lang/String;)V

    return-object v0

    .line 107
    :cond_6
    iget-object p1, p1, Lcom/inmobi/media/tg0;->b:Lcom/inmobi/media/core/config/models/Config;

    .line 108
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 109
    invoke-virtual {p1, v3, v4}, Lcom/inmobi/media/core/config/models/Config;->setLastUpdateTimeStamp(J)V

    .line 110
    iget-object p2, p2, Lcom/inmobi/media/ib;->b:Lcom/inmobi/media/core/config/models/Config;

    invoke-virtual {p2}, Lcom/inmobi/media/core/config/models/Config;->getType()Ljava/lang/String;

    move-result-object p2

    .line 111
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 113
    new-instance p2, Lcom/inmobi/media/mb;

    invoke-direct {p2, v2, p1}, Lcom/inmobi/media/mb;-><init>(ILcom/inmobi/media/core/config/models/Config;)V

    return-object p2

    .line 114
    :cond_7
    iget-object p1, p1, Lcom/inmobi/media/tg0;->b:Lcom/inmobi/media/core/config/models/Config;

    .line 115
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 116
    invoke-virtual {p1, v3, v4}, Lcom/inmobi/media/core/config/models/Config;->setLastUpdateTimeStamp(J)V

    .line 117
    iget-object p2, p2, Lcom/inmobi/media/ib;->b:Lcom/inmobi/media/core/config/models/Config;

    invoke-virtual {p2}, Lcom/inmobi/media/core/config/models/Config;->getType()Ljava/lang/String;

    move-result-object p2

    .line 118
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 120
    new-instance p2, Lcom/inmobi/media/mb;

    invoke-direct {p2, v2, p1}, Lcom/inmobi/media/mb;-><init>(ILcom/inmobi/media/core/config/models/Config;)V

    return-object p2

    nop

    :sswitch_data_0
    .sparse-switch
        -0x39d51b9 -> :sswitch_4
        0x178b0 -> :sswitch_3
        0x3580e2 -> :sswitch_2
        0x2e8323b9 -> :sswitch_1
        0x7c7866cb -> :sswitch_0
    .end sparse-switch
.end method

.method public final a(Lcom/inmobi/media/dy;Ljava/util/List;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;
    .locals 6

    instance-of v0, p3, Lcom/inmobi/media/u50;

    if-eqz v0, :cond_0

    move-object v0, p3

    check-cast v0, Lcom/inmobi/media/u50;

    iget v1, v0, Lcom/inmobi/media/u50;->e:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/inmobi/media/u50;->e:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/inmobi/media/u50;

    invoke-direct {v0, p0, p3}, Lcom/inmobi/media/u50;-><init>(Lcom/inmobi/media/v50;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)V

    :goto_0
    iget-object p3, v0, Lcom/inmobi/media/u50;->c:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 1802
    iget v2, v0, Lcom/inmobi/media/u50;->e:I

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v4, :cond_1

    iget-object p1, v0, Lcom/inmobi/media/u50;->b:Ljava/util/ArrayList;

    iget-object p2, v0, Lcom/inmobi/media/u50;->a:Ljava/util/List;

    :try_start_0
    invoke-static {p3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_1

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    invoke-static {p3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 1806
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    .line 1808
    :try_start_1
    iput-object p2, v0, Lcom/inmobi/media/u50;->a:Ljava/util/List;

    iput-object p3, v0, Lcom/inmobi/media/u50;->b:Ljava/util/ArrayList;

    iput v4, v0, Lcom/inmobi/media/u50;->e:I

    invoke-interface {p1}, Lcom/inmobi/media/dy;->b()Ljava/lang/Object;

    move-result-object p1
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/ClassCastException; {:try_start_1 .. :try_end_1} :catch_0

    if-ne p1, v1, :cond_3

    return-object v1

    :cond_3
    move-object v5, p3

    move-object p3, p1

    move-object p1, v5

    :goto_1
    :try_start_2
    check-cast p3, Lcom/inmobi/media/jb;

    if-eqz p3, :cond_5

    .line 1988
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/inmobi/media/ib;

    .line 1989
    invoke-virtual {p0, p3, v1}, Lcom/inmobi/media/v50;->a(Lcom/inmobi/media/jb;Lcom/inmobi/media/ib;)Lcom/inmobi/media/lb;

    move-result-object v1

    .line 1990
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_4
    return-object p1

    .line 1991
    :cond_5
    new-instance p3, Lorg/json/JSONException;

    const-string v0, "Error parsing config response"

    invoke-direct {p3, v0}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p3
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_3
    .catch Ljava/lang/ClassCastException; {:try_start_2 .. :try_end_2} :catch_1

    :catch_0
    move-object p1, p3

    .line 2002
    :catch_1
    invoke-static {p2, v3}, Lcom/inmobi/media/v50;->a(Ljava/util/List;I)V

    goto :goto_3

    :catch_2
    move-object p1, p3

    .line 2003
    :catch_3
    invoke-static {p2, v3}, Lcom/inmobi/media/v50;->a(Ljava/util/List;I)V

    :goto_3
    return-object p1
.end method

.method public final a(Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/core/config/models/RootConfig;Ljava/util/List;Lkotlinx/coroutines/channels/ProducerScope;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;
    .locals 23

    move-object/from16 v0, p0

    move-object/from16 v1, p4

    move-object/from16 v2, p6

    instance-of v3, v2, Lcom/inmobi/media/t50;

    if-eqz v3, :cond_0

    move-object v3, v2

    check-cast v3, Lcom/inmobi/media/t50;

    iget v4, v3, Lcom/inmobi/media/t50;->q:I

    const/high16 v5, -0x80000000

    and-int v6, v4, v5

    if-eqz v6, :cond_0

    sub-int/2addr v4, v5

    iput v4, v3, Lcom/inmobi/media/t50;->q:I

    goto :goto_0

    :cond_0
    new-instance v3, Lcom/inmobi/media/t50;

    invoke-direct {v3, v0, v2}, Lcom/inmobi/media/t50;-><init>(Lcom/inmobi/media/v50;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)V

    :goto_0
    iget-object v2, v3, Lcom/inmobi/media/t50;->o:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    .line 121
    iget v5, v3, Lcom/inmobi/media/t50;->q:I

    const/4 v6, 0x4

    const/4 v7, 0x3

    const/4 v8, 0x2

    const/4 v12, 0x1

    if-eqz v5, :cond_5

    if-eq v5, v12, :cond_4

    if-eq v5, v8, :cond_3

    if-eq v5, v7, :cond_2

    if-ne v5, v6, :cond_1

    iget-wide v13, v3, Lcom/inmobi/media/t50;->n:J

    iget v1, v3, Lcom/inmobi/media/t50;->k:I

    iget-boolean v5, v3, Lcom/inmobi/media/t50;->m:Z

    iget v15, v3, Lcom/inmobi/media/t50;->j:I

    iget v6, v3, Lcom/inmobi/media/t50;->i:I

    iget-object v10, v3, Lcom/inmobi/media/t50;->d:Ljava/util/List;

    iget-object v7, v3, Lcom/inmobi/media/t50;->c:Lkotlinx/coroutines/channels/ProducerScope;

    iget-object v8, v3, Lcom/inmobi/media/t50;->b:Ljava/lang/String;

    iget-object v9, v3, Lcom/inmobi/media/t50;->a:Ljava/lang/String;

    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v11, v4

    move-wide v12, v13

    const/4 v4, 0x0

    const/4 v14, 0x4

    const/16 v17, 0x0

    const/16 v19, 0xa

    goto/16 :goto_17

    :cond_1
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_2
    iget v1, v3, Lcom/inmobi/media/t50;->l:I

    iget v5, v3, Lcom/inmobi/media/t50;->k:I

    iget-boolean v6, v3, Lcom/inmobi/media/t50;->m:Z

    iget v7, v3, Lcom/inmobi/media/t50;->j:I

    iget v8, v3, Lcom/inmobi/media/t50;->i:I

    iget-object v9, v3, Lcom/inmobi/media/t50;->h:Ljava/util/List;

    iget-object v10, v3, Lcom/inmobi/media/t50;->g:Ljava/util/Iterator;

    iget-object v13, v3, Lcom/inmobi/media/t50;->f:Ljava/util/List;

    iget-object v14, v3, Lcom/inmobi/media/t50;->e:Lcom/inmobi/media/dy;

    iget-object v15, v3, Lcom/inmobi/media/t50;->d:Ljava/util/List;

    iget-object v12, v3, Lcom/inmobi/media/t50;->c:Lkotlinx/coroutines/channels/ProducerScope;

    iget-object v11, v3, Lcom/inmobi/media/t50;->b:Ljava/lang/String;

    move/from16 p1, v1

    iget-object v1, v3, Lcom/inmobi/media/t50;->a:Ljava/lang/String;

    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v2, v1

    const/4 v0, 0x3

    move/from16 v1, p1

    goto/16 :goto_f

    :cond_3
    iget v1, v3, Lcom/inmobi/media/t50;->l:I

    iget v5, v3, Lcom/inmobi/media/t50;->k:I

    iget-boolean v6, v3, Lcom/inmobi/media/t50;->m:Z

    iget v7, v3, Lcom/inmobi/media/t50;->j:I

    iget v8, v3, Lcom/inmobi/media/t50;->i:I

    iget-object v9, v3, Lcom/inmobi/media/t50;->e:Lcom/inmobi/media/dy;

    iget-object v10, v3, Lcom/inmobi/media/t50;->d:Ljava/util/List;

    iget-object v11, v3, Lcom/inmobi/media/t50;->c:Lkotlinx/coroutines/channels/ProducerScope;

    iget-object v12, v3, Lcom/inmobi/media/t50;->b:Ljava/lang/String;

    iget-object v13, v3, Lcom/inmobi/media/t50;->a:Ljava/lang/String;

    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_9

    :cond_4
    iget v1, v3, Lcom/inmobi/media/t50;->l:I

    iget v5, v3, Lcom/inmobi/media/t50;->k:I

    iget-boolean v6, v3, Lcom/inmobi/media/t50;->m:Z

    iget v7, v3, Lcom/inmobi/media/t50;->j:I

    iget v8, v3, Lcom/inmobi/media/t50;->i:I

    iget-object v9, v3, Lcom/inmobi/media/t50;->d:Ljava/util/List;

    iget-object v10, v3, Lcom/inmobi/media/t50;->c:Lkotlinx/coroutines/channels/ProducerScope;

    iget-object v11, v3, Lcom/inmobi/media/t50;->b:Ljava/lang/String;

    iget-object v12, v3, Lcom/inmobi/media/t50;->a:Ljava/lang/String;

    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v13, v12

    move-object v12, v11

    move-object v11, v10

    move-object v10, v9

    goto/16 :goto_7

    :cond_5
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 122
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 123
    invoke-static {}, Lcom/inmobi/media/yg;->a()Z

    move-result v2

    if-nez v2, :cond_a

    .line 124
    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_6

    goto :goto_2

    .line 125
    :cond_6
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_7
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_9

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/inmobi/media/ib;

    .line 126
    iget-object v5, v5, Lcom/inmobi/media/ib;->b:Lcom/inmobi/media/core/config/models/Config;

    .line 127
    invoke-virtual {v5}, Lcom/inmobi/media/core/config/models/Config;->getType()Ljava/lang/String;

    move-result-object v5

    .line 128
    const-string v6, "root"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_7

    .line 145
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 146
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_8
    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_b

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    move-object v8, v7

    check-cast v8, Lcom/inmobi/media/ib;

    .line 147
    iget-object v8, v8, Lcom/inmobi/media/ib;->b:Lcom/inmobi/media/core/config/models/Config;

    .line 148
    invoke-virtual {v8}, Lcom/inmobi/media/core/config/models/Config;->getType()Ljava/lang/String;

    move-result-object v8

    .line 149
    invoke-static {v8, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_8

    .line 161
    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 162
    :cond_9
    :goto_2
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    goto :goto_3

    :cond_a
    move-object v2, v1

    .line 163
    :cond_b
    :goto_3
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->toMutableList(Ljava/util/Collection;)Ljava/util/List;

    move-result-object v2

    .line 165
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_e

    .line 386
    new-instance v2, Ljava/util/ArrayList;

    const/16 v3, 0xa

    invoke-static {v1, v3}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v2, v4}, Ljava/util/ArrayList;-><init>(I)V

    .line 387
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_4
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_c

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 388
    check-cast v4, Lcom/inmobi/media/ib;

    .line 389
    iget-object v4, v4, Lcom/inmobi/media/ib;->b:Lcom/inmobi/media/core/config/models/Config;

    .line 390
    invoke-virtual {v4}, Lcom/inmobi/media/core/config/models/Config;->getType()Ljava/lang/String;

    move-result-object v4

    .line 391
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 393
    :cond_c
    new-instance v3, Ljava/util/ArrayList;

    const/16 v4, 0xa

    invoke-static {v1, v4}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    .line 394
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_5
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_d

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 395
    check-cast v4, Lcom/inmobi/media/ib;

    .line 396
    iget-object v4, v4, Lcom/inmobi/media/ib;->b:Lcom/inmobi/media/core/config/models/Config;

    .line 397
    invoke-virtual {v4}, Lcom/inmobi/media/core/config/models/Config;->getLastUpdateTimeStamp()J

    move-result-wide v4

    .line 398
    invoke-static {v4, v5}, Lkotlin/coroutines/jvm/internal/Boxing;->boxLong(J)Ljava/lang/Long;

    move-result-object v4

    .line 620
    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_d
    const/4 v1, 0x6

    .line 621
    invoke-static {v1, v2, v3}, Lcom/inmobi/media/v50;->a(ILjava/util/List;Ljava/util/List;)V

    .line 626
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    .line 629
    :cond_e
    invoke-virtual/range {p3 .. p3}, Lcom/inmobi/media/core/config/models/RootConfig;->getRetryInterval()I

    move-result v1

    .line 630
    invoke-virtual/range {p3 .. p3}, Lcom/inmobi/media/core/config/models/RootConfig;->getMaxRetries()I

    move-result v5

    .line 631
    invoke-static {}, Lcom/inmobi/media/ak;->d()Z

    move-result v6

    move-object v7, v3

    move v8, v5

    move v9, v6

    const/4 v10, 0x0

    move-object/from16 v3, p5

    move v5, v1

    move-object v6, v2

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    :goto_6
    if-ge v10, v8, :cond_23

    .line 635
    :try_start_0
    new-instance v11, Lcom/inmobi/media/hb;

    invoke-direct {v11, v1, v2, v6, v9}, Lcom/inmobi/media/hb;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Z)V

    invoke-virtual {v11}, Lcom/inmobi/media/jm;->a()Lcom/inmobi/media/ay;

    move-result-object v11
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 641
    iget-object v12, v0, Lcom/inmobi/media/v50;->a:Lcom/inmobi/media/hm;

    iput-object v1, v7, Lcom/inmobi/media/t50;->a:Ljava/lang/String;

    iput-object v2, v7, Lcom/inmobi/media/t50;->b:Ljava/lang/String;

    iput-object v3, v7, Lcom/inmobi/media/t50;->c:Lkotlinx/coroutines/channels/ProducerScope;

    iput-object v6, v7, Lcom/inmobi/media/t50;->d:Ljava/util/List;

    iput v5, v7, Lcom/inmobi/media/t50;->i:I

    iput v8, v7, Lcom/inmobi/media/t50;->j:I

    iput-boolean v9, v7, Lcom/inmobi/media/t50;->m:Z

    iput v10, v7, Lcom/inmobi/media/t50;->k:I

    iput v10, v7, Lcom/inmobi/media/t50;->l:I

    const/4 v13, 0x1

    iput v13, v7, Lcom/inmobi/media/t50;->q:I

    .line 642
    iget-object v12, v12, Lcom/inmobi/media/hm;->a:Lcom/inmobi/media/tb;

    .line 643
    invoke-virtual {v12, v11, v7}, Lcom/inmobi/media/tb;->a(Lcom/inmobi/media/cy;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object v11

    if-ne v11, v4, :cond_f

    goto/16 :goto_e

    :cond_f
    move-object v13, v1

    move-object v12, v2

    move v1, v10

    move-object v2, v11

    move-object v11, v3

    move-object v10, v6

    move-object v3, v7

    move v7, v8

    move v6, v9

    move v8, v5

    move v5, v1

    .line 644
    :goto_7
    move-object v9, v2

    check-cast v9, Lcom/inmobi/media/dy;

    .line 645
    sget-object v2, Lcom/inmobi/media/iy;->a:Lkotlin/ranges/IntRange;

    .line 646
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 709
    sget-object v2, Lcom/inmobi/media/iy;->a:Lkotlin/ranges/IntRange;

    invoke-virtual {v2}, Lkotlin/ranges/IntRange;->getFirst()I

    move-result v14

    invoke-virtual {v2}, Lkotlin/ranges/IntRange;->getLast()I

    move-result v2

    invoke-interface {v9}, Lcom/inmobi/media/dy;->a()I

    move-result v15

    if-gt v14, v15, :cond_10

    if-gt v15, v2, :cond_10

    goto/16 :goto_14

    .line 710
    :cond_10
    invoke-interface {v9}, Lcom/inmobi/media/dy;->e()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_1f

    if-eqz v6, :cond_12

    .line 711
    sget-object v2, Lcom/inmobi/media/ak;->a:Ljava/lang/String;

    invoke-interface {v9}, Lcom/inmobi/media/dy;->c()Lcom/inmobi/media/xx;

    move-result-object v2

    .line 712
    iget-object v2, v2, Lcom/inmobi/media/xx;->b:Ljava/util/Map;

    .line 713
    const-string v14, "cip"

    invoke-interface {v2, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    if-eqz v2, :cond_11

    const/4 v14, 0x0

    invoke-static {v2, v14}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    goto :goto_8

    :cond_11
    const/4 v2, 0x0

    :goto_8
    invoke-static {v2}, Lcom/inmobi/media/ak;->a(Ljava/lang/String;)V

    .line 715
    :cond_12
    iput-object v13, v3, Lcom/inmobi/media/t50;->a:Ljava/lang/String;

    iput-object v12, v3, Lcom/inmobi/media/t50;->b:Ljava/lang/String;

    iput-object v11, v3, Lcom/inmobi/media/t50;->c:Lkotlinx/coroutines/channels/ProducerScope;

    iput-object v10, v3, Lcom/inmobi/media/t50;->d:Ljava/util/List;

    iput-object v9, v3, Lcom/inmobi/media/t50;->e:Lcom/inmobi/media/dy;

    iput v8, v3, Lcom/inmobi/media/t50;->i:I

    iput v7, v3, Lcom/inmobi/media/t50;->j:I

    iput-boolean v6, v3, Lcom/inmobi/media/t50;->m:Z

    iput v5, v3, Lcom/inmobi/media/t50;->k:I

    iput v1, v3, Lcom/inmobi/media/t50;->l:I

    const/4 v2, 0x2

    iput v2, v3, Lcom/inmobi/media/t50;->q:I

    invoke-virtual {v0, v9, v10, v3}, Lcom/inmobi/media/v50;->a(Lcom/inmobi/media/dy;Ljava/util/List;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v4, :cond_13

    goto/16 :goto_e

    .line 716
    :cond_13
    :goto_9
    check-cast v2, Ljava/util/List;

    .line 956
    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    .line 965
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :goto_a
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v20

    if-eqz v20, :cond_15

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move/from16 p1, v1

    instance-of v1, v0, Lcom/inmobi/media/mb;

    if-eqz v1, :cond_14

    invoke-virtual {v14, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_14
    move-object/from16 v0, p0

    move/from16 v1, p1

    goto :goto_a

    :cond_15
    move/from16 p1, v1

    .line 967
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 976
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_16
    :goto_b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_17

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    instance-of v15, v2, Lcom/inmobi/media/xa;

    if-eqz v15, :cond_16

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_b

    .line 978
    :cond_17
    new-instance v1, Ljava/util/ArrayList;

    const/16 v2, 0xa

    invoke-static {v14, v2}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v15

    invoke-direct {v1, v15}, Ljava/util/ArrayList;-><init>(I)V

    .line 979
    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v15, 0x0

    :goto_c
    if-ge v15, v2, :cond_18

    invoke-virtual {v14, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v20

    add-int/lit8 v15, v15, 0x1

    move-object/from16 p2, v0

    .line 980
    move-object/from16 v0, v20

    check-cast v0, Lcom/inmobi/media/mb;

    .line 981
    iget-object v0, v0, Lcom/inmobi/media/mb;->b:Lcom/inmobi/media/core/config/models/Config;

    .line 982
    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/Config;->getType()Ljava/lang/String;

    move-result-object v0

    .line 1202
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object/from16 v0, p2

    goto :goto_c

    :cond_18
    move-object/from16 p2, v0

    .line 1203
    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->toSet(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v0

    .line 1204
    new-instance v1, Lcom/inmobi/media/v50$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0}, Lcom/inmobi/media/v50$$ExternalSyntheticLambda0;-><init>(Ljava/util/Set;)V

    invoke-static {v10, v1}, Lkotlin/collections/CollectionsKt;->removeAll(Ljava/util/List;Lkotlin/jvm/functions/Function1;)Z

    .line 1425
    invoke-virtual {v14}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move-object v1, v14

    move-object v14, v9

    move-object v9, v1

    move-object v1, v12

    move-object v12, v11

    move-object v11, v1

    move/from16 v1, p1

    move-object v15, v10

    move-object v10, v0

    move-object/from16 v0, p2

    :goto_d
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1a

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/inmobi/media/mb;

    .line 1426
    iput-object v13, v3, Lcom/inmobi/media/t50;->a:Ljava/lang/String;

    iput-object v11, v3, Lcom/inmobi/media/t50;->b:Ljava/lang/String;

    iput-object v12, v3, Lcom/inmobi/media/t50;->c:Lkotlinx/coroutines/channels/ProducerScope;

    iput-object v15, v3, Lcom/inmobi/media/t50;->d:Ljava/util/List;

    iput-object v14, v3, Lcom/inmobi/media/t50;->e:Lcom/inmobi/media/dy;

    iput-object v0, v3, Lcom/inmobi/media/t50;->f:Ljava/util/List;

    iput-object v10, v3, Lcom/inmobi/media/t50;->g:Ljava/util/Iterator;

    iput-object v9, v3, Lcom/inmobi/media/t50;->h:Ljava/util/List;

    iput v8, v3, Lcom/inmobi/media/t50;->i:I

    iput v7, v3, Lcom/inmobi/media/t50;->j:I

    iput-boolean v6, v3, Lcom/inmobi/media/t50;->m:Z

    iput v5, v3, Lcom/inmobi/media/t50;->k:I

    iput v1, v3, Lcom/inmobi/media/t50;->l:I

    move-object/from16 v20, v0

    const/4 v0, 0x3

    iput v0, v3, Lcom/inmobi/media/t50;->q:I

    invoke-interface {v12, v2, v3}, Lkotlinx/coroutines/channels/ProducerScope;->send(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v4, :cond_19

    :goto_e
    move-object v11, v4

    goto/16 :goto_16

    :cond_19
    move-object v2, v13

    move-object/from16 v13, v20

    :goto_f
    move-object v0, v13

    move-object v13, v2

    goto :goto_d

    :cond_1a
    move-object/from16 v20, v0

    const/4 v0, 0x3

    .line 1427
    invoke-interface {v9}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1b

    move/from16 v19, v1

    const/4 v2, 0x2

    const/16 v10, 0xa

    const/16 v17, 0x0

    goto :goto_12

    .line 1516
    :cond_1b
    new-instance v2, Ljava/util/ArrayList;

    const/16 v10, 0xa

    invoke-static {v9, v10}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v0

    invoke-direct {v2, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 1517
    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_10
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_1c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .line 1518
    check-cast v10, Lcom/inmobi/media/mb;

    .line 1519
    iget-object v10, v10, Lcom/inmobi/media/mb;->b:Lcom/inmobi/media/core/config/models/Config;

    .line 1520
    invoke-virtual {v10}, Lcom/inmobi/media/core/config/models/Config;->getType()Ljava/lang/String;

    move-result-object v10

    .line 1607
    invoke-virtual {v2, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_10

    .line 1609
    :cond_1c
    new-instance v0, Ljava/util/ArrayList;

    move/from16 v19, v1

    const/16 v10, 0xa

    invoke-static {v9, v10}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 1610
    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_11
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_1d

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .line 1611
    check-cast v9, Lcom/inmobi/media/mb;

    .line 1612
    iget-object v9, v9, Lcom/inmobi/media/mb;->b:Lcom/inmobi/media/core/config/models/Config;

    .line 1613
    invoke-virtual {v9}, Lcom/inmobi/media/core/config/models/Config;->getLastUpdateTimeStamp()J

    move-result-wide v21

    invoke-static/range {v21 .. v22}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    .line 1703
    invoke-virtual {v0, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_11

    .line 1704
    :cond_1d
    const-string v1, "name"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    .line 1705
    const-string v2, "lts"

    invoke-static {v2, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v2, 0x2

    new-array v9, v2, [Lkotlin/Pair;

    const/16 v17, 0x0

    aput-object v1, v9, v17

    const/16 v18, 0x1

    aput-object v0, v9, v18

    .line 1706
    invoke-static {v9}, Lkotlin/collections/MapsKt;->mutableMapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v0

    .line 1710
    const-string v1, "ConfigFetched"

    invoke-static {v1, v0}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    .line 1711
    :goto_12
    invoke-interface/range {v20 .. v20}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_13
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/inmobi/media/xa;

    .line 1712
    iget v9, v1, Lcom/inmobi/media/xa;->b:I

    .line 1713
    iget-object v2, v1, Lcom/inmobi/media/xa;->a:Ljava/lang/String;

    .line 1714
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    move-object/from16 v20, v11

    .line 1715
    iget-wide v10, v1, Lcom/inmobi/media/xa;->c:J

    .line 1716
    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 1717
    invoke-static {v9, v2, v1}, Lcom/inmobi/media/v50;->a(ILjava/util/List;Ljava/util/List;)V

    move-object/from16 v11, v20

    const/4 v2, 0x2

    const/16 v10, 0xa

    goto :goto_13

    :cond_1e
    move-object/from16 v20, v11

    move-object v9, v14

    move/from16 v1, v19

    move/from16 v19, v10

    move-object v10, v15

    move v15, v7

    move-object v7, v12

    move-object/from16 v12, v20

    goto :goto_15

    :cond_1f
    :goto_14
    const/16 v17, 0x0

    const/16 v19, 0xa

    .line 1718
    invoke-interface {v9}, Lcom/inmobi/media/dy;->a()I

    move-result v0

    invoke-static {v10, v0}, Lcom/inmobi/media/v50;->a(Ljava/util/List;I)V

    move v15, v7

    move-object v7, v11

    .line 1721
    :goto_15
    invoke-interface {v10}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_20

    .line 1723
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    .line 1726
    :cond_20
    sget-object v0, Lcom/inmobi/media/iy;->a:Lkotlin/ranges/IntRange;

    .line 1727
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1792
    sget-object v0, Lcom/inmobi/media/iy;->b:Lkotlin/ranges/IntRange;

    invoke-virtual {v0}, Lkotlin/ranges/IntRange;->getFirst()I

    move-result v2

    invoke-virtual {v0}, Lkotlin/ranges/IntRange;->getLast()I

    move-result v0

    invoke-interface {v9}, Lcom/inmobi/media/dy;->a()I

    move-result v9

    if-gt v2, v9, :cond_21

    if-gt v9, v0, :cond_21

    .line 1793
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    :cond_21
    mul-int/lit16 v0, v8, 0x3e8

    move-object v11, v4

    move v2, v5

    int-to-long v4, v0

    int-to-double v0, v1

    move-wide/from16 v20, v4

    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    .line 1794
    invoke-static {v4, v5, v0, v1}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    double-to-long v0, v0

    mul-long v0, v0, v20

    .line 1795
    iput-object v13, v3, Lcom/inmobi/media/t50;->a:Ljava/lang/String;

    iput-object v12, v3, Lcom/inmobi/media/t50;->b:Ljava/lang/String;

    iput-object v7, v3, Lcom/inmobi/media/t50;->c:Lkotlinx/coroutines/channels/ProducerScope;

    iput-object v10, v3, Lcom/inmobi/media/t50;->d:Ljava/util/List;

    const/4 v4, 0x0

    iput-object v4, v3, Lcom/inmobi/media/t50;->e:Lcom/inmobi/media/dy;

    iput-object v4, v3, Lcom/inmobi/media/t50;->f:Ljava/util/List;

    iput-object v4, v3, Lcom/inmobi/media/t50;->g:Ljava/util/Iterator;

    iput-object v4, v3, Lcom/inmobi/media/t50;->h:Ljava/util/List;

    iput v8, v3, Lcom/inmobi/media/t50;->i:I

    iput v15, v3, Lcom/inmobi/media/t50;->j:I

    iput-boolean v6, v3, Lcom/inmobi/media/t50;->m:Z

    iput v2, v3, Lcom/inmobi/media/t50;->k:I

    iput-wide v0, v3, Lcom/inmobi/media/t50;->n:J

    const/4 v14, 0x4

    iput v14, v3, Lcom/inmobi/media/t50;->q:I

    invoke-static {v0, v1, v3}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v11, :cond_22

    :goto_16
    return-object v11

    :cond_22
    move v5, v6

    move v6, v8

    move-object v8, v12

    move-object v9, v13

    move-wide v12, v0

    move v1, v2

    .line 1797
    :goto_17
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Retrying config fetch after "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " ms"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-object v2, v10

    move v10, v1

    move-object v1, v9

    move v9, v5

    move v5, v6

    move-object v6, v2

    move-object v2, v7

    move-object v7, v3

    move-object v3, v2

    move-object v2, v8

    move v8, v15

    const/16 v16, 0x2

    :goto_18
    const/16 v18, 0x1

    goto :goto_19

    :catch_0
    move-object v11, v4

    const/4 v4, 0x0

    const/4 v14, 0x4

    const/16 v16, 0x2

    const/16 v17, 0x0

    const/16 v19, 0xa

    goto :goto_18

    :goto_19
    add-int/lit8 v10, v10, 0x1

    move-object/from16 v0, p0

    move-object v4, v11

    goto/16 :goto_6

    .line 1801
    :cond_23
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method
