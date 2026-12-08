.class public abstract Lcom/inmobi/media/ef0;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# direct methods
.method public static a(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;
    .locals 12

    .line 506
    const-string v0, "getToken"

    const-string v1, "AB"

    invoke-static {v0, v1}, Lcom/inmobi/media/d60;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/inmobi/media/bm;

    move-result-object v0

    .line 507
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 508
    invoke-static {v1, p0}, Lcom/inmobi/media/b4;->a(Ljava/lang/String;Ljava/util/Map;)Lcom/inmobi/media/z3;

    move-result-object p0

    .line 509
    iget-object p0, p0, Lcom/inmobi/media/z3;->a:Ljava/util/Map;

    if-eqz p0, :cond_1

    .line 510
    const-string v1, "tp"

    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 511
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 512
    sput-object v1, Lcom/inmobi/media/l80;->b:Ljava/lang/String;

    .line 513
    :cond_0
    const-string v1, "tp-v"

    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 514
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 515
    sput-object v1, Lcom/inmobi/media/l80;->a:Ljava/lang/String;

    .line 516
    :cond_1
    invoke-static {}, Lcom/inmobi/media/ef0;->a()V

    .line 517
    invoke-static {}, Lcom/inmobi/media/k80;->c()Z

    move-result v1

    const-string v4, "com.inmobi.media.ef0"

    const/4 v5, 0x0

    if-nez v1, :cond_3

    if-eqz v0, :cond_2

    .line 518
    const-string p0, "InMobi SDK is not initialised. Cannot fetch a token."

    invoke-virtual {v0, v4, p0}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    const/16 p0, 0x5a

    .line 519
    invoke-static {p0, v2, v3, v0}, Lcom/inmobi/media/ef0;->a(IJLcom/inmobi/media/bm;)V

    return-object v5

    .line 520
    :cond_3
    sget-object v1, Lcom/inmobi/media/ua;->a:Lcom/inmobi/media/eb;

    const-class v6, Lcom/inmobi/media/core/config/models/RootConfig;

    invoke-virtual {v1, v6}, Lcom/inmobi/media/eb;->a(Ljava/lang/Class;)Lcom/inmobi/media/core/config/models/Config;

    move-result-object v6

    .line 521
    check-cast v6, Lcom/inmobi/media/core/config/models/RootConfig;

    .line 522
    invoke-virtual {v6}, Lcom/inmobi/media/core/config/models/RootConfig;->isMonetizationDisabled()Z

    move-result v6

    if-eqz v6, :cond_5

    const/16 p0, 0x7dc

    .line 523
    invoke-static {p0, v2, v3, v0}, Lcom/inmobi/media/ef0;->a(IJLcom/inmobi/media/bm;)V

    if-eqz v0, :cond_4

    .line 528
    const-string p0, "Monetization disabled. cannot provide token"

    invoke-virtual {v0, v4, p0}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    return-object v5

    .line 529
    :cond_5
    const-class v6, Lcom/inmobi/media/core/config/models/AdConfig;

    invoke-virtual {v1, v6}, Lcom/inmobi/media/eb;->a(Ljava/lang/Class;)Lcom/inmobi/media/core/config/models/Config;

    move-result-object v1

    .line 530
    check-cast v1, Lcom/inmobi/media/core/config/models/AdConfig;

    .line 531
    new-instance v6, Lcom/inmobi/media/df0;

    .line 532
    new-instance v7, Lcom/inmobi/media/kf0;

    invoke-virtual {v1}, Lcom/inmobi/media/core/config/models/Config;->getIncludeIdParams()Lcom/inmobi/media/gn;

    move-result-object v1

    invoke-direct {v7, v1}, Lcom/inmobi/media/kf0;-><init>(Lcom/inmobi/media/gn;)V

    .line 533
    new-instance v1, Lcom/inmobi/media/ff0;

    invoke-direct {v1, p1, p0}, Lcom/inmobi/media/ff0;-><init>(Ljava/lang/String;Ljava/util/Map;)V

    .line 534
    invoke-direct {v6, v7, v1}, Lcom/inmobi/media/df0;-><init>(Lcom/inmobi/media/kf0;Lcom/inmobi/media/ff0;)V

    .line 535
    sget-object p0, Lcom/inmobi/media/r4;->a:Lcom/inmobi/media/r4;

    invoke-static {}, Lcom/inmobi/media/r4;->a()Lcom/inmobi/media/g4;

    move-result-object p0

    .line 537
    invoke-virtual {v6, p0}, Lcom/inmobi/media/df0;->b(Lcom/inmobi/media/g4;)Lcom/inmobi/media/ah;

    move-result-object p1

    .line 538
    iget-object p1, p1, Lcom/inmobi/media/ah;->b:Ljava/util/Map;

    .line 539
    invoke-static {p1}, Lkotlin/collections/MapsKt;->toMutableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p1

    .line 540
    invoke-virtual {p0, p1}, Lcom/inmobi/media/g4;->a(Ljava/util/Map;)V

    .line 541
    invoke-static {}, Lcom/inmobi/media/yg;->a()Z

    move-result p0

    if-eqz p0, :cond_8

    .line 542
    invoke-static {v2, v3, v0}, Lcom/inmobi/media/ef0;->a(JLcom/inmobi/media/bm;)V

    .line 543
    sget-object p0, Lcom/inmobi/media/lb0;->a:Lcom/inmobi/media/lb0;

    sget-object p0, Lcom/inmobi/media/oc0;->d:Lcom/inmobi/media/oc0;

    .line 544
    sget-object v1, Lcom/inmobi/media/lb0;->h:Lkotlin/Lazy;

    invoke-interface {v1}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/inmobi/media/core/config/models/SignalsConfig;

    .line 545
    invoke-virtual {v1}, Lcom/inmobi/media/core/config/models/SignalsConfig;->getSynapse()Lcom/inmobi/media/core/config/models/SignalsConfig$SynapseConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/inmobi/media/core/config/models/SignalsConfig$SynapseConfig;->isEnabled()Z

    move-result v1

    if-nez v1, :cond_6

    goto :goto_0

    .line 546
    :cond_6
    sget-object v1, Lcom/inmobi/media/lb0;->g:Lkotlin/Lazy;

    invoke-interface {v1}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/inmobi/media/pd0;

    .line 547
    iget-object v6, v1, Lcom/inmobi/media/pd0;->a:Lkotlinx/coroutines/CoroutineScope;

    new-instance v9, Lcom/inmobi/media/ld0;

    invoke-direct {v9, v1, p0, v5}, Lcom/inmobi/media/ld0;-><init>(Lcom/inmobi/media/pd0;Lcom/inmobi/media/oc0;Lkotlin/coroutines/Continuation;)V

    const/4 v10, 0x3

    const/4 v11, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v6 .. v11}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :goto_0
    if-eqz v0, :cond_7

    .line 548
    const-string p0, "get signals success"

    invoke-virtual {v0, v4, p0}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 549
    :cond_7
    new-instance p0, Lokio/Buffer;

    invoke-direct {p0}, Lokio/Buffer;-><init>()V

    invoke-static {p1}, Lcom/inmobi/media/ba;->a(Ljava/util/Map;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lokio/Buffer;->writeUtf8(Ljava/lang/String;)Lokio/Buffer;

    move-result-object p0

    .line 550
    invoke-virtual {p0}, Lokio/Buffer;->readByteArray()[B

    move-result-object p0

    const/16 p1, 0x8

    invoke-static {p0, p1}, Landroid/util/Base64;->encode([BI)[B

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p1, Ljava/lang/String;

    sget-object v0, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p1, p0, v0}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object p1

    :cond_8
    if-eqz v0, :cond_9

    .line 552
    const-string p0, "get Signals failed - GDPR Compliance"

    invoke-virtual {v0, v4, p0}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_9
    const/16 p0, 0x85d    # 3.0E-42f

    .line 553
    invoke-static {p0, v2, v3, v0}, Lcom/inmobi/media/ef0;->a(IJLcom/inmobi/media/bm;)V

    return-object v5
.end method

.method public static a()V
    .locals 2

    .line 347
    new-instance v0, Lcom/inmobi/media/ef0$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/inmobi/media/ef0$$ExternalSyntheticLambda1;-><init>()V

    sget-object v1, Lcom/inmobi/media/k80;->a:Lkotlin/text/Regex;

    .line 505
    sget-object v1, Lcom/inmobi/media/k80;->i:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v1, v0}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public static a(IJLcom/inmobi/media/bm;)V
    .locals 2

    if-eqz p3, :cond_0

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "submitAdGetSignalsFailed - errorCode - "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", startTime - "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2
    const-string v1, "com.inmobi.media.ef0"

    invoke-virtual {p3, v1, v0}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 6
    :cond_0
    new-instance v0, Lcom/inmobi/media/ef0$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1, p2, p0}, Lcom/inmobi/media/ef0$$ExternalSyntheticLambda0;-><init>(JI)V

    sget-object p0, Lcom/inmobi/media/k80;->a:Lkotlin/text/Regex;

    .line 164
    sget-object p0, Lcom/inmobi/media/k80;->i:Ljava/util/concurrent/ExecutorService;

    invoke-interface {p0, v0}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    if-eqz p3, :cond_1

    .line 165
    invoke-virtual {p3}, Lcom/inmobi/media/bm;->a()V

    :cond_1
    return-void
.end method

.method public static final a(J)V
    .locals 3

    .line 338
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sub-long/2addr v0, p0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    const-string p1, "latency"

    invoke-static {p1, p0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p0

    .line 339
    invoke-static {}, Lcom/inmobi/media/ud;->o()Ljava/lang/String;

    move-result-object p1

    const-string v0, "networkType"

    invoke-static {v0, p1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p1

    .line 340
    const-string v0, "plType"

    const-string v1, "AB"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v1, 0x3

    new-array v1, v1, [Lkotlin/Pair;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    const/4 p0, 0x1

    aput-object p1, v1, p0

    const/4 p0, 0x2

    aput-object v0, v1, p0

    .line 341
    invoke-static {v1}, Lkotlin/collections/MapsKt;->hashMapOf([Lkotlin/Pair;)Ljava/util/HashMap;

    move-result-object p0

    .line 346
    const-string p1, "AdGetSignalsSucceeded"

    invoke-static {p1, p0}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public static final a(JI)V
    .locals 3

    .line 166
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sub-long/2addr v0, p0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    const-string p1, "latency"

    invoke-static {p1, p0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p0

    .line 167
    invoke-static {}, Lcom/inmobi/media/ud;->o()Ljava/lang/String;

    move-result-object p1

    const-string v0, "networkType"

    invoke-static {v0, p1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p1

    .line 168
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const-string v0, "errorCode"

    invoke-static {v0, p2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p2

    .line 169
    const-string v0, "plType"

    const-string v1, "AB"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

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

    .line 170
    invoke-static {v1}, Lkotlin/collections/MapsKt;->hashMapOf([Lkotlin/Pair;)Ljava/util/HashMap;

    move-result-object p0

    .line 176
    const-string p1, "AdGetSignalsFailed"

    invoke-static {p1, p0}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public static a(JLcom/inmobi/media/bm;)V
    .locals 2

    if-eqz p2, :cond_0

    .line 177
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "submitAdGetSignalsSucceeded - startTime - "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.inmobi.media.ef0"

    invoke-virtual {p2, v1, v0}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 178
    :cond_0
    new-instance v0, Lcom/inmobi/media/ef0$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p1}, Lcom/inmobi/media/ef0$$ExternalSyntheticLambda2;-><init>(J)V

    sget-object p0, Lcom/inmobi/media/k80;->a:Lkotlin/text/Regex;

    .line 336
    sget-object p0, Lcom/inmobi/media/k80;->i:Ljava/util/concurrent/ExecutorService;

    invoke-interface {p0, v0}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    if-eqz p2, :cond_1

    .line 337
    invoke-virtual {p2}, Lcom/inmobi/media/bm;->a()V

    :cond_1
    return-void
.end method

.method public static final b()V
    .locals 4

    .line 1
    invoke-static {}, Lcom/inmobi/media/ud;->o()Ljava/lang/String;

    move-result-object v0

    const-string v1, "networkType"

    invoke-static {v1, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    .line 2
    const-string v1, "plType"

    const-string v2, "AB"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v2, 0x2

    new-array v2, v2, [Lkotlin/Pair;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const/4 v0, 0x1

    aput-object v1, v2, v0

    .line 3
    invoke-static {v2}, Lkotlin/collections/MapsKt;->hashMapOf([Lkotlin/Pair;)Ljava/util/HashMap;

    move-result-object v0

    .line 8
    const-string v1, "AdGetSignalsCalled"

    invoke-static {v1, v0}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method
