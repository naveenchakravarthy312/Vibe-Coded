.class public final Lcom/inmobi/media/fd0;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Lcom/inmobi/media/hm0;

.field public final c:Lkotlin/jvm/functions/Function2;

.field public final d:Lcom/inmobi/media/pb0;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/inmobi/media/sb0;Lcom/inmobi/media/wc0;Lcom/inmobi/media/hm0;Lkotlin/jvm/functions/Function2;Ljava/util/List;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/inmobi/media/fd0;->a:Landroid/content/Context;

    .line 5
    iput-object p4, p0, Lcom/inmobi/media/fd0;->b:Lcom/inmobi/media/hm0;

    .line 6
    iput-object p5, p0, Lcom/inmobi/media/fd0;->c:Lkotlin/jvm/functions/Function2;

    .line 9
    new-instance p1, Lcom/inmobi/media/pb0;

    invoke-direct {p1, p3, p4, p6, p2}, Lcom/inmobi/media/pb0;-><init>(Lcom/inmobi/media/wc0;Lcom/inmobi/media/hm0;Ljava/util/List;Lcom/inmobi/media/sb0;)V

    iput-object p1, p0, Lcom/inmobi/media/fd0;->d:Lcom/inmobi/media/pb0;

    return-void
.end method

.method public static final a(Lcom/inmobi/media/fd0;Landroid/content/Context;Lcom/inmobi/media/gc0;Lcom/inmobi/media/ic0;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;
    .locals 11

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    instance-of v2, p4, Lcom/inmobi/media/ed0;

    if-eqz v2, :cond_0

    move-object v2, p4

    check-cast v2, Lcom/inmobi/media/ed0;

    iget v3, v2, Lcom/inmobi/media/ed0;->e:I

    const/high16 v4, -0x80000000

    and-int v5, v3, v4

    if-eqz v5, :cond_0

    sub-int/2addr v3, v4

    iput v3, v2, Lcom/inmobi/media/ed0;->e:I

    goto :goto_0

    :cond_0
    new-instance v2, Lcom/inmobi/media/ed0;

    invoke-direct {v2, p0, p4}, Lcom/inmobi/media/ed0;-><init>(Lcom/inmobi/media/fd0;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)V

    :goto_0
    iget-object v0, v2, Lcom/inmobi/media/ed0;->c:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v3

    .line 148
    iget v4, v2, Lcom/inmobi/media/ed0;->e:I

    const/4 v5, 0x1

    if-eqz v4, :cond_2

    if-ne v4, v5, :cond_1

    iget-wide v3, v2, Lcom/inmobi/media/ed0;->b:J

    iget-object v1, v2, Lcom/inmobi/media/ed0;->a:Lcom/inmobi/media/gc0;

    :try_start_0
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/util/concurrent/CancellationException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    goto :goto_2

    :catch_1
    move-exception v0

    goto :goto_3

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 153
    new-instance v0, Lcom/inmobi/media/rb0;

    .line 154
    iget-object v4, p2, Lcom/inmobi/media/gc0;->a:Ljava/lang/String;

    .line 155
    iget-object v6, p2, Lcom/inmobi/media/gc0;->c:Lcom/inmobi/media/lc0;

    .line 156
    invoke-direct {v0, v4, v6}, Lcom/inmobi/media/rb0;-><init>(Ljava/lang/String;Lcom/inmobi/media/lc0;)V

    .line 157
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    .line 159
    :try_start_1
    iput-object p2, v2, Lcom/inmobi/media/ed0;->a:Lcom/inmobi/media/gc0;

    iput-wide v6, v2, Lcom/inmobi/media/ed0;->b:J

    iput v5, v2, Lcom/inmobi/media/ed0;->e:I

    invoke-interface {p3, p1, v0, v2}, Lcom/inmobi/media/ic0;->a(Landroid/content/Context;Lcom/inmobi/media/rb0;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0
    :try_end_1
    .catch Ljava/util/concurrent/CancellationException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    if-ne v0, v3, :cond_3

    return-object v3

    :cond_3
    move-object v1, p2

    move-wide v3, v6

    :goto_1
    :try_start_2
    check-cast v0, Lcom/inmobi/media/cb0;
    :try_end_2
    .catch Ljava/util/concurrent/CancellationException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_6

    :goto_2
    move-wide v8, v3

    goto :goto_4

    :goto_3
    move-wide v9, v3

    goto :goto_5

    :catch_2
    move-exception v0

    move-object v1, p2

    move-wide v8, v6

    :goto_4
    move-object v6, v0

    .line 168
    sget-object v0, Lcom/inmobi/media/cn;->a:Lkotlin/Lazy;

    new-instance v0, Lcom/inmobi/media/e8;

    invoke-direct {v0, v6}, Lcom/inmobi/media/e8;-><init>(Ljava/lang/Throwable;)V

    invoke-static {v0}, Lcom/inmobi/media/cn;->a(Lcom/inmobi/media/e8;)V

    .line 169
    new-instance v2, Lcom/inmobi/media/ab0;

    .line 170
    iget-object v3, v1, Lcom/inmobi/media/gc0;->a:Ljava/lang/String;

    const/4 v5, 0x0

    const/4 v7, 0x4

    const/16 v4, 0x9cd

    .line 171
    invoke-direct/range {v2 .. v7}, Lcom/inmobi/media/ab0;-><init>(Ljava/lang/String;SLjava/lang/String;Ljava/lang/Exception;I)V

    move-object v0, v2

    move-wide v3, v8

    goto :goto_6

    :catch_3
    move-exception v0

    move-object v1, p2

    move-wide v9, v6

    :goto_5
    move-object v7, v0

    .line 303
    invoke-virtual {v2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;->getContext()Lkotlin/coroutines/CoroutineContext;

    move-result-object v0

    .line 304
    invoke-static {v0}, Lkotlinx/coroutines/JobKt;->isActive(Lkotlin/coroutines/CoroutineContext;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 305
    new-instance v3, Lcom/inmobi/media/ab0;

    .line 306
    iget-object v4, v1, Lcom/inmobi/media/gc0;->a:Ljava/lang/String;

    const/4 v6, 0x0

    const/4 v8, 0x4

    const/16 v5, 0x9d5

    .line 307
    invoke-direct/range {v3 .. v8}, Lcom/inmobi/media/ab0;-><init>(Ljava/lang/String;SLjava/lang/String;Ljava/lang/Exception;I)V

    move-object v0, v3

    move-wide v3, v9

    .line 320
    :goto_6
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    sub-long/2addr v1, v3

    invoke-static {v0, v1, v2}, Lcom/inmobi/media/fd0;->a(Lcom/inmobi/media/cb0;J)V

    return-object v0

    .line 321
    :cond_4
    throw v7
.end method

.method public static a(Landroid/content/Context;Ljava/util/List;Ljava/util/List;Ljava/util/Set;Z)V
    .locals 4

    .line 1909
    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0xa

    invoke-static {p1, v1}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 1910
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 1911
    check-cast v2, Lkotlin/Pair;

    .line 1912
    invoke-virtual {v2}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/inmobi/media/gc0;

    .line 1913
    iget-object v3, v3, Lcom/inmobi/media/gc0;->a:Ljava/lang/String;

    .line 1914
    invoke-virtual {v2}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v3, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    .line 1982
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1984
    :cond_0
    new-instance p1, Ljava/util/ArrayList;

    invoke-static {p2, v1}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {p1, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 1985
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_1
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 1986
    check-cast v1, Lkotlin/Pair;

    .line 1987
    invoke-virtual {v1}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/inmobi/media/gc0;

    .line 1988
    iget-object v2, v2, Lcom/inmobi/media/gc0;->a:Ljava/lang/String;

    .line 1989
    invoke-virtual {v1}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v2, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    .line 2060
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 2061
    :cond_1
    invoke-static {v0, p1}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    .line 2064
    invoke-static {p1}, Lkotlin/collections/MapsKt;->toMap(Ljava/lang/Iterable;)Ljava/util/Map;

    move-result-object p1

    .line 2135
    invoke-interface {p3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_2
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_4

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    .line 2136
    invoke-interface {p1, p3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/inmobi/media/qb0;

    if-nez v0, :cond_2

    goto :goto_2

    :cond_2
    if-eqz p4, :cond_3

    .line 2139
    :try_start_0
    invoke-interface {v0, p0}, Lcom/inmobi/media/qb0;->b(Landroid/content/Context;)V

    goto :goto_2

    .line 2141
    :cond_3
    invoke-interface {v0, p0}, Lcom/inmobi/media/qb0;->a(Landroid/content/Context;)V
    :try_end_0
    .catch Ljava/util/concurrent/CancellationException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    .line 2146
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Push callback threw for \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v1, "\': "

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    goto :goto_2

    :catch_1
    move-exception p0

    .line 2147
    throw p0

    :cond_4
    return-void
.end method

.method public static a(Lcom/inmobi/media/cb0;J)V
    .locals 8

    .line 1878
    instance-of v0, p0, Lcom/inmobi/media/za0;

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x2

    const-string v4, "latency"

    const-string v5, "trigger"

    if-eqz v0, :cond_0

    .line 1879
    check-cast p0, Lcom/inmobi/media/za0;

    .line 1880
    iget-object p0, p0, Lcom/inmobi/media/za0;->a:Ljava/lang/String;

    .line 1881
    invoke-static {v5, p0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p0

    .line 1882
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-static {v4, p1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p1

    new-array p2, v3, [Lkotlin/Pair;

    aput-object p0, p2, v2

    aput-object p1, p2, v1

    .line 1883
    invoke-static {p2}, Lkotlin/collections/MapsKt;->hashMapOf([Lkotlin/Pair;)Ljava/util/HashMap;

    move-result-object p0

    goto :goto_0

    .line 1887
    :cond_0
    instance-of v0, p0, Lcom/inmobi/media/bb0;

    const/4 v6, 0x3

    const-string v7, "errorCode"

    if-eqz v0, :cond_1

    .line 1888
    check-cast p0, Lcom/inmobi/media/bb0;

    .line 1889
    iget-object p0, p0, Lcom/inmobi/media/bb0;->a:Ljava/lang/String;

    .line 1890
    invoke-static {v5, p0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p0

    const/16 v0, 0x9ca

    .line 1891
    invoke-static {v0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v0

    invoke-static {v7, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    .line 1892
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-static {v4, p1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p1

    new-array p2, v6, [Lkotlin/Pair;

    aput-object p0, p2, v2

    aput-object v0, p2, v1

    aput-object p1, p2, v3

    .line 1893
    invoke-static {p2}, Lkotlin/collections/MapsKt;->hashMapOf([Lkotlin/Pair;)Ljava/util/HashMap;

    move-result-object p0

    goto :goto_0

    .line 1898
    :cond_1
    instance-of v0, p0, Lcom/inmobi/media/ab0;

    if-eqz v0, :cond_2

    .line 1899
    check-cast p0, Lcom/inmobi/media/ab0;

    .line 1900
    iget-object v0, p0, Lcom/inmobi/media/ab0;->a:Ljava/lang/String;

    .line 1901
    invoke-static {v5, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    .line 1902
    iget-short p0, p0, Lcom/inmobi/media/ab0;->b:S

    .line 1903
    invoke-static {p0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object p0

    invoke-static {v7, p0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p0

    .line 1904
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-static {v4, p1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p1

    new-array p2, v6, [Lkotlin/Pair;

    aput-object v0, p2, v2

    aput-object p0, p2, v1

    aput-object p1, p2, v3

    .line 1905
    invoke-static {p2}, Lkotlin/collections/MapsKt;->hashMapOf([Lkotlin/Pair;)Ljava/util/HashMap;

    move-result-object p0

    .line 1906
    :goto_0
    const-string p1, "SynapseCollectorCompleted"

    invoke-static {p1, p0}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    return-void

    .line 1908
    :cond_2
    new-instance p0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p0
.end method


# virtual methods
.method public final a(Ljava/util/Set;Ljava/util/Set;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    instance-of v3, v2, Lcom/inmobi/media/ad0;

    if-eqz v3, :cond_0

    move-object v3, v2

    check-cast v3, Lcom/inmobi/media/ad0;

    iget v4, v3, Lcom/inmobi/media/ad0;->i:I

    const/high16 v5, -0x80000000

    and-int v6, v4, v5

    if-eqz v6, :cond_0

    sub-int/2addr v4, v5

    iput v4, v3, Lcom/inmobi/media/ad0;->i:I

    goto :goto_0

    :cond_0
    new-instance v3, Lcom/inmobi/media/ad0;

    invoke-direct {v3, v0, v2}, Lcom/inmobi/media/ad0;-><init>(Lcom/inmobi/media/fd0;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)V

    :goto_0
    iget-object v2, v3, Lcom/inmobi/media/ad0;->g:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    .line 322
    iget v5, v3, Lcom/inmobi/media/ad0;->i:I

    const-string v6, "errorCode"

    const/4 v7, 0x0

    const/4 v8, 0x2

    const/16 v9, 0xa

    const/4 v11, 0x1

    if-eqz v5, :cond_3

    if-eq v5, v11, :cond_2

    if-ne v5, v8, :cond_1

    iget-wide v4, v3, Lcom/inmobi/media/ad0;->f:J

    iget-wide v12, v3, Lcom/inmobi/media/ad0;->e:J

    iget-object v1, v3, Lcom/inmobi/media/ad0;->d:Lorg/json/JSONObject;

    iget-object v7, v3, Lcom/inmobi/media/ad0;->c:Ljava/util/List;

    iget-object v14, v3, Lcom/inmobi/media/ad0;->b:Ljava/util/List;

    iget-object v3, v3, Lcom/inmobi/media/ad0;->a:Ljava/util/List;

    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    const/16 v18, 0x0

    goto/16 :goto_a

    :cond_1
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_2
    iget-wide v12, v3, Lcom/inmobi/media/ad0;->e:J

    iget-object v1, v3, Lcom/inmobi/media/ad0;->b:Ljava/util/List;

    iget-object v5, v3, Lcom/inmobi/media/ad0;->a:Ljava/util/List;

    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_2

    :cond_3
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 327
    iget-object v2, v0, Lcom/inmobi/media/fd0;->d:Lcom/inmobi/media/pb0;

    iget-object v5, v0, Lcom/inmobi/media/fd0;->a:Landroid/content/Context;

    invoke-virtual {v2, v5, v1}, Lcom/inmobi/media/pb0;->c(Landroid/content/Context;Ljava/util/Set;)Ljava/util/ArrayList;

    move-result-object v2

    .line 328
    iget-object v5, v0, Lcom/inmobi/media/fd0;->d:Lcom/inmobi/media/pb0;

    iget-object v12, v0, Lcom/inmobi/media/fd0;->a:Landroid/content/Context;

    invoke-virtual {v5, v12, v1}, Lcom/inmobi/media/pb0;->a(Landroid/content/Context;Ljava/util/Set;)Ljava/util/List;

    move-result-object v1

    .line 329
    iget-object v5, v0, Lcom/inmobi/media/fd0;->d:Lcom/inmobi/media/pb0;

    .line 330
    iget-object v12, v0, Lcom/inmobi/media/fd0;->a:Landroid/content/Context;

    move-object/from16 v13, p2

    .line 331
    invoke-virtual {v5, v12, v13}, Lcom/inmobi/media/pb0;->b(Landroid/content/Context;Ljava/util/Set;)Ljava/util/ArrayList;

    move-result-object v5

    .line 337
    invoke-static {v1, v5}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v1

    .line 536
    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    .line 537
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    .line 538
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_4
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    .line 539
    move-object v14, v13

    check-cast v14, Lkotlin/Pair;

    .line 540
    invoke-virtual {v14}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/inmobi/media/gc0;

    .line 541
    iget-object v14, v14, Lcom/inmobi/media/gc0;->a:Ljava/lang/String;

    .line 542
    invoke-virtual {v5, v14}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_4

    .line 543
    invoke-virtual {v12, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 544
    :cond_5
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-virtual {v12}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_6

    .line 546
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    .line 549
    :cond_6
    iget-object v1, v0, Lcom/inmobi/media/fd0;->b:Lcom/inmobi/media/hm0;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 550
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    .line 551
    new-instance v1, Lcom/inmobi/media/dd0;

    invoke-direct {v1, v2, v12, v0, v7}, Lcom/inmobi/media/dd0;-><init>(Ljava/util/ArrayList;Ljava/util/ArrayList;Lcom/inmobi/media/fd0;Lkotlin/coroutines/Continuation;)V

    iput-object v2, v3, Lcom/inmobi/media/ad0;->a:Ljava/util/List;

    iput-object v12, v3, Lcom/inmobi/media/ad0;->b:Ljava/util/List;

    iput-wide v13, v3, Lcom/inmobi/media/ad0;->e:J

    iput v11, v3, Lcom/inmobi/media/ad0;->i:I

    invoke-static {v1, v3}, Lkotlinx/coroutines/SupervisorKt;->supervisorScope(Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v4, :cond_7

    goto/16 :goto_9

    :cond_7
    move-object v5, v2

    move-object v2, v1

    move-object v1, v12

    move-wide v12, v13

    .line 552
    :goto_2
    check-cast v2, Ljava/util/List;

    .line 772
    new-instance v14, Ljava/util/ArrayList;

    invoke-static {v5, v9}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v15

    invoke-direct {v14, v15}, Ljava/util/ArrayList;-><init>(I)V

    .line 773
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :goto_3
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_8

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    .line 774
    check-cast v16, Lkotlin/Pair;

    .line 775
    invoke-virtual/range {v16 .. v16}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v7, v16

    check-cast v7, Lcom/inmobi/media/gc0;

    .line 961
    invoke-virtual {v14, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v7, 0x0

    goto :goto_3

    .line 963
    :cond_8
    new-instance v7, Ljava/util/ArrayList;

    invoke-static {v1, v9}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v15

    invoke-direct {v7, v15}, Ljava/util/ArrayList;-><init>(I)V

    .line 964
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :goto_4
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_9

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    .line 965
    check-cast v16, Lkotlin/Pair;

    .line 966
    invoke-virtual/range {v16 .. v16}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v16

    const/16 v18, 0x0

    move-object/from16 v10, v16

    check-cast v10, Lcom/inmobi/media/gc0;

    .line 1156
    invoke-virtual {v7, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_9
    const/16 v18, 0x0

    .line 1157
    invoke-static {v14, v7}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v7

    .line 1349
    invoke-static {v7, v9}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v10

    invoke-static {v10}, Lkotlin/collections/MapsKt;->mapCapacity(I)I

    move-result v10

    const/16 v14, 0x10

    invoke-static {v10, v14}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v10

    .line 1350
    new-instance v14, Ljava/util/LinkedHashMap;

    invoke-direct {v14, v10}, Ljava/util/LinkedHashMap;-><init>(I)V

    .line 1351
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_5
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_a

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .line 1352
    move-object v15, v10

    check-cast v15, Lcom/inmobi/media/gc0;

    .line 1353
    iget-object v15, v15, Lcom/inmobi/media/gc0;->a:Ljava/lang/String;

    .line 1354
    invoke-interface {v14, v15, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_5

    .line 1357
    :cond_a
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_6
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_f

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/inmobi/media/cb0;

    .line 1358
    instance-of v15, v10, Lcom/inmobi/media/bb0;

    if-eqz v15, :cond_b

    .line 1359
    iget-object v15, v0, Lcom/inmobi/media/fd0;->d:Lcom/inmobi/media/pb0;

    iget-object v9, v0, Lcom/inmobi/media/fd0;->a:Landroid/content/Context;

    check-cast v10, Lcom/inmobi/media/bb0;

    .line 1360
    iget-object v10, v10, Lcom/inmobi/media/bb0;->a:Ljava/lang/String;

    .line 1361
    invoke-virtual {v15, v9, v10, v12, v13}, Lcom/inmobi/media/pb0;->a(Landroid/content/Context;Ljava/lang/String;J)V

    :goto_7
    const/16 v9, 0xa

    goto :goto_6

    .line 1362
    :cond_b
    instance-of v9, v10, Lcom/inmobi/media/ab0;

    if-eqz v9, :cond_d

    move-wide/from16 v16, v12

    .line 1363
    iget-object v12, v0, Lcom/inmobi/media/fd0;->d:Lcom/inmobi/media/pb0;

    .line 1364
    iget-object v13, v0, Lcom/inmobi/media/fd0;->a:Landroid/content/Context;

    .line 1365
    check-cast v10, Lcom/inmobi/media/ab0;

    .line 1366
    iget-object v9, v10, Lcom/inmobi/media/ab0;->a:Ljava/lang/String;

    .line 1367
    invoke-virtual {v14, v9}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/inmobi/media/gc0;

    if-eqz v10, :cond_c

    .line 1368
    iget-object v10, v10, Lcom/inmobi/media/gc0;->d:Lcom/inmobi/media/fb0;

    move-object v15, v14

    move-object v14, v9

    move-object v9, v15

    move-object v15, v10

    goto :goto_8

    :cond_c
    move-object v15, v14

    move-object v14, v9

    move-object v9, v15

    const/4 v15, 0x0

    .line 1369
    :goto_8
    invoke-virtual/range {v12 .. v17}, Lcom/inmobi/media/pb0;->a(Landroid/content/Context;Ljava/lang/String;Lcom/inmobi/media/fb0;J)V

    move-object v14, v9

    move-wide/from16 v12, v16

    goto :goto_7

    :cond_d
    move-object v9, v14

    .line 1375
    instance-of v10, v10, Lcom/inmobi/media/za0;

    if-eqz v10, :cond_e

    move-object v14, v9

    goto :goto_7

    .line 1376
    :cond_e
    new-instance v1, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v1}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v1

    .line 1390
    :cond_f
    invoke-static {v2}, Lcom/inmobi/media/mc0;->a(Ljava/util/List;)Lorg/json/JSONObject;

    move-result-object v7

    .line 1391
    invoke-virtual {v7}, Lorg/json/JSONObject;->length()I

    move-result v9

    if-nez v9, :cond_10

    const/16 v1, 0x9d2

    .line 1396
    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxShort(S)Ljava/lang/Short;

    move-result-object v1

    invoke-static {v6, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    new-array v2, v11, [Lkotlin/Pair;

    aput-object v1, v2, v18

    .line 1397
    invoke-static {v2}, Lkotlin/collections/MapsKt;->hashMapOf([Lkotlin/Pair;)Ljava/util/HashMap;

    move-result-object v1

    .line 1398
    const-string v2, "SynapsePushAborted"

    invoke-static {v2, v1}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    .line 1404
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    .line 1407
    :cond_10
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v9

    .line 1408
    iget-object v14, v0, Lcom/inmobi/media/fd0;->c:Lkotlin/jvm/functions/Function2;

    iput-object v5, v3, Lcom/inmobi/media/ad0;->a:Ljava/util/List;

    iput-object v1, v3, Lcom/inmobi/media/ad0;->b:Ljava/util/List;

    iput-object v2, v3, Lcom/inmobi/media/ad0;->c:Ljava/util/List;

    iput-object v7, v3, Lcom/inmobi/media/ad0;->d:Lorg/json/JSONObject;

    iput-wide v12, v3, Lcom/inmobi/media/ad0;->e:J

    iput-wide v9, v3, Lcom/inmobi/media/ad0;->f:J

    iput v8, v3, Lcom/inmobi/media/ad0;->i:I

    invoke-interface {v14, v7, v3}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v4, :cond_11

    :goto_9
    return-object v4

    :cond_11
    move-object v14, v1

    move-object v1, v7

    move-object v7, v2

    move-object v2, v3

    move-object v3, v5

    move-wide v4, v9

    .line 1409
    :goto_a
    check-cast v2, Lcom/inmobi/media/vc0;

    .line 1477
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v9

    sub-long/2addr v9, v4

    .line 1645
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 1654
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_12
    :goto_b
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_13

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    instance-of v15, v7, Lcom/inmobi/media/za0;

    if-eqz v15, :cond_12

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_b

    .line 1656
    :cond_13
    new-instance v5, Ljava/util/ArrayList;

    const/16 v7, 0xa

    invoke-static {v4, v7}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v7

    invoke-direct {v5, v7}, Ljava/util/ArrayList;-><init>(I)V

    .line 1657
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v7

    move/from16 v15, v18

    :goto_c
    if-ge v15, v7, :cond_14

    invoke-virtual {v4, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v16

    add-int/lit8 v15, v15, 0x1

    .line 1658
    move-object/from16 v8, v16

    check-cast v8, Lcom/inmobi/media/za0;

    .line 1659
    iget-object v8, v8, Lcom/inmobi/media/za0;->a:Ljava/lang/String;

    .line 1660
    invoke-virtual {v5, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v8, 0x2

    goto :goto_c

    .line 1661
    :cond_14
    invoke-static {v5}, Lkotlin/collections/CollectionsKt;->toSet(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v4

    .line 1664
    sget-object v5, Lcom/inmobi/media/uc0;->a:Lcom/inmobi/media/uc0;

    invoke-static {v2, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    const-string v7, "latency"

    if-eqz v5, :cond_16

    .line 1839
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_d
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_15

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 1840
    iget-object v6, v0, Lcom/inmobi/media/fd0;->d:Lcom/inmobi/media/pb0;

    iget-object v8, v0, Lcom/inmobi/media/fd0;->a:Landroid/content/Context;

    invoke-virtual {v6, v8, v5, v12, v13}, Lcom/inmobi/media/pb0;->b(Landroid/content/Context;Ljava/lang/String;J)V

    goto :goto_d

    .line 1842
    :cond_15
    iget-object v2, v0, Lcom/inmobi/media/fd0;->a:Landroid/content/Context;

    invoke-static {v2, v3, v14, v4, v11}, Lcom/inmobi/media/fd0;->a(Landroid/content/Context;Ljava/util/List;Ljava/util/List;Ljava/util/Set;Z)V

    .line 1843
    invoke-virtual {v1}, Lorg/json/JSONObject;->length()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Manifest-controlled push succeeded ("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " keys)."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1846
    invoke-static {v9, v10}, Lkotlin/coroutines/jvm/internal/Boxing;->boxLong(J)Ljava/lang/Long;

    move-result-object v1

    invoke-static {v7, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    new-array v2, v11, [Lkotlin/Pair;

    aput-object v1, v2, v18

    invoke-static {v2}, Lkotlin/collections/MapsKt;->hashMapOf([Lkotlin/Pair;)Ljava/util/HashMap;

    move-result-object v1

    .line 1847
    const-string v2, "SynapsePushSuccess"

    invoke-static {v2, v1}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    goto :goto_f

    .line 1852
    :cond_16
    instance-of v1, v2, Lcom/inmobi/media/tc0;

    if-eqz v1, :cond_18

    .line 1853
    iget-object v1, v0, Lcom/inmobi/media/fd0;->a:Landroid/content/Context;

    move/from16 v5, v18

    invoke-static {v1, v3, v14, v4, v5}, Lcom/inmobi/media/fd0;->a(Landroid/content/Context;Ljava/util/List;Ljava/util/List;Ljava/util/Set;Z)V

    .line 1854
    check-cast v2, Lcom/inmobi/media/tc0;

    .line 1855
    iget v1, v2, Lcom/inmobi/media/tc0;->a:I

    .line 1856
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Manifest-controlled push failed ["

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "]."

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1861
    iget v1, v2, Lcom/inmobi/media/tc0;->a:I

    const/16 v2, -0x8000

    if-gt v2, v1, :cond_17

    const v2, 0x8000

    if-ge v1, v2, :cond_17

    int-to-short v1, v1

    goto :goto_e

    :cond_17
    const/16 v1, 0x9d3

    .line 1862
    :goto_e
    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxShort(S)Ljava/lang/Short;

    move-result-object v1

    invoke-static {v6, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    .line 1863
    invoke-static {v9, v10}, Lkotlin/coroutines/jvm/internal/Boxing;->boxLong(J)Ljava/lang/Long;

    move-result-object v2

    invoke-static {v7, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/4 v3, 0x2

    new-array v3, v3, [Lkotlin/Pair;

    const/16 v18, 0x0

    aput-object v1, v3, v18

    aput-object v2, v3, v11

    .line 1864
    invoke-static {v3}, Lkotlin/collections/MapsKt;->hashMapOf([Lkotlin/Pair;)Ljava/util/HashMap;

    move-result-object v1

    .line 1865
    const-string v2, "SynapsePushFailure"

    invoke-static {v2, v1}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    .line 1874
    :goto_f
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    .line 1875
    :cond_18
    new-instance v1, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v1}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v1
.end method
