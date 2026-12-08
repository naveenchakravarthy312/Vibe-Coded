.class public abstract Lcom/inmobi/media/gj0;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# direct methods
.method public static final a(Lcom/inmobi/media/zg0;DILcom/inmobi/media/core/config/models/AdConfig$VastVideoConfig;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;
    .locals 4

    .line 1
    instance-of v0, p5, Lcom/inmobi/media/bj0;

    if-eqz v0, :cond_0

    move-object v0, p5

    check-cast v0, Lcom/inmobi/media/bj0;

    iget v1, v0, Lcom/inmobi/media/bj0;->e:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/inmobi/media/bj0;->e:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/inmobi/media/bj0;

    invoke-direct {v0, p5}, Lcom/inmobi/media/bj0;-><init>(Lkotlin/coroutines/jvm/internal/ContinuationImpl;)V

    :goto_0
    iget-object p5, v0, Lcom/inmobi/media/bj0;->d:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 83
    iget v2, v0, Lcom/inmobi/media/bj0;->e:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget p3, v0, Lcom/inmobi/media/bj0;->c:I

    iget-object p4, v0, Lcom/inmobi/media/bj0;->b:Lcom/inmobi/media/core/config/models/AdConfig$VastVideoConfig;

    iget-object p0, v0, Lcom/inmobi/media/bj0;->a:Lcom/inmobi/media/zg0;

    invoke-static {p5}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p5}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 89
    invoke-virtual {p4}, Lcom/inmobi/media/core/config/models/AdConfig$VastVideoConfig;->getMediaSelectionLogic()I

    move-result p5

    const/4 v2, 0x3

    if-ne p5, v2, :cond_3

    .line 90
    iget p0, p0, Lcom/inmobi/media/zg0;->c:I

    int-to-double p0, p0

    .line 91
    invoke-static {p0, p1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxDouble(D)Ljava/lang/Double;

    move-result-object p0

    return-object p0

    .line 94
    :cond_3
    iput-object p0, v0, Lcom/inmobi/media/bj0;->a:Lcom/inmobi/media/zg0;

    iput-object p4, v0, Lcom/inmobi/media/bj0;->b:Lcom/inmobi/media/core/config/models/AdConfig$VastVideoConfig;

    iput p3, v0, Lcom/inmobi/media/bj0;->c:I

    iput v3, v0, Lcom/inmobi/media/bj0;->e:I

    invoke-static {p0, p1, p2, p4, v0}, Lcom/inmobi/media/gj0;->a(Lcom/inmobi/media/zg0;DLcom/inmobi/media/core/config/models/AdConfig$VastVideoConfig;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p5

    if-ne p5, v1, :cond_4

    return-object v1

    :cond_4
    :goto_1
    check-cast p5, Ljava/lang/Number;

    invoke-virtual {p5}, Ljava/lang/Number;->doubleValue()D

    move-result-wide p1

    const-wide v0, 0x7fefffffffffffffL    # Double.MAX_VALUE

    cmpg-double p5, p1, v0

    if-nez p5, :cond_5

    .line 97
    invoke-static {v0, v1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxDouble(D)Ljava/lang/Double;

    move-result-object p0

    return-object p0

    .line 98
    :cond_5
    iget p0, p0, Lcom/inmobi/media/zg0;->a:I

    int-to-long v0, p0

    int-to-long v2, p3

    sub-long/2addr v0, v2

    .line 99
    invoke-static {v0, v1}, Ljava/lang/Math;->abs(J)J

    move-result-wide v0

    long-to-double v0, v0

    .line 101
    invoke-virtual {p4}, Lcom/inmobi/media/core/config/models/AdConfig$VastVideoConfig;->getMediaSelectionLogic()I

    move-result p0

    const/4 p3, 0x2

    if-ne p0, p3, :cond_6

    .line 103
    invoke-static {p1, p2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxDouble(D)Ljava/lang/Double;

    move-result-object p0

    return-object p0

    :cond_6
    const-wide/high16 p3, 0x417e000000000000L    # 3.145728E7

    div-double/2addr p1, p3

    .line 106
    invoke-static {p1, p2}, Ljava/lang/Math;->exp(D)D

    move-result-wide p0

    mul-double/2addr p0, v0

    .line 107
    invoke-static {p0, p1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxDouble(D)Ljava/lang/Double;

    move-result-object p0

    return-object p0
.end method

.method public static final a(Lcom/inmobi/media/zg0;DLcom/inmobi/media/core/config/models/AdConfig$VastVideoConfig;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;
    .locals 14

    move-object/from16 v0, p3

    move-object/from16 v1, p4

    instance-of v2, v1, Lcom/inmobi/media/cj0;

    if-eqz v2, :cond_0

    move-object v2, v1

    check-cast v2, Lcom/inmobi/media/cj0;

    iget v3, v2, Lcom/inmobi/media/cj0;->c:I

    const/high16 v4, -0x80000000

    and-int v5, v3, v4

    if-eqz v5, :cond_0

    sub-int/2addr v3, v4

    iput v3, v2, Lcom/inmobi/media/cj0;->c:I

    goto :goto_0

    :cond_0
    new-instance v2, Lcom/inmobi/media/cj0;

    invoke-direct {v2, v1}, Lcom/inmobi/media/cj0;-><init>(Lkotlin/coroutines/jvm/internal/ContinuationImpl;)V

    :goto_0
    iget-object v1, v2, Lcom/inmobi/media/cj0;->b:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v3

    .line 108
    iget v4, v2, Lcom/inmobi/media/cj0;->c:I

    const-wide v5, 0x7fefffffffffffffL    # Double.MAX_VALUE

    const/4 v7, 0x1

    const-wide/16 v8, 0x0

    if-eqz v4, :cond_2

    if-ne v4, v7, :cond_1

    iget-object p0, v2, Lcom/inmobi/media/cj0;->a:Lcom/inmobi/media/core/config/models/AdConfig$VastVideoConfig;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 109
    iget v1, p0, Lcom/inmobi/media/zg0;->c:I

    int-to-double v10, v1

    const-wide v12, 0x405f400000000000L    # 125.0

    mul-double/2addr v10, v12

    mul-double/2addr v10, p1

    cmpg-double v1, v10, v8

    if-gtz v1, :cond_3

    .line 110
    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig$VastVideoConfig;->getBitRate()Lcom/inmobi/media/core/config/models/AdConfig$BitRateConfig;

    move-result-object v4

    invoke-virtual {v4}, Lcom/inmobi/media/core/config/models/AdConfig$BitRateConfig;->getFetchFromHead()Z

    move-result v4

    if-nez v4, :cond_3

    .line 111
    invoke-static {v5, v6}, Lkotlin/coroutines/jvm/internal/Boxing;->boxDouble(D)Ljava/lang/Double;

    move-result-object p0

    return-object p0

    :cond_3
    if-gtz v1, :cond_5

    .line 115
    iput-object v0, v2, Lcom/inmobi/media/cj0;->a:Lcom/inmobi/media/core/config/models/AdConfig$VastVideoConfig;

    iput v7, v2, Lcom/inmobi/media/cj0;->c:I

    invoke-static {p0, v0, v2}, Lcom/inmobi/media/gj0;->a(Lcom/inmobi/media/zg0;Lcom/inmobi/media/core/config/models/AdConfig$VastVideoConfig;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v3, :cond_4

    return-object v3

    :cond_4
    move-object p0, v0

    :goto_1
    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v10

    goto :goto_2

    :cond_5
    move-object p0, v0

    :goto_2
    cmpg-double v0, v10, v8

    if-lez v0, :cond_7

    .line 118
    invoke-virtual {p0}, Lcom/inmobi/media/core/config/models/AdConfig$VastVideoConfig;->getVastMaxAssetSize()J

    move-result-wide v0

    long-to-double v0, v0

    cmpl-double p0, v10, v0

    if-lez p0, :cond_6

    goto :goto_3

    :cond_6
    move-wide v5, v10

    .line 121
    :cond_7
    :goto_3
    invoke-static {v5, v6}, Lkotlin/coroutines/jvm/internal/Boxing;->boxDouble(D)Ljava/lang/Double;

    move-result-object p0

    return-object p0
.end method

.method public static final a(Lcom/inmobi/media/zg0;Lcom/inmobi/media/core/config/models/AdConfig$VastVideoConfig;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;
    .locals 11

    instance-of v0, p2, Lcom/inmobi/media/dj0;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lcom/inmobi/media/dj0;

    iget v1, v0, Lcom/inmobi/media/dj0;->b:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/inmobi/media/dj0;->b:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/inmobi/media/dj0;

    invoke-direct {v0, p2}, Lcom/inmobi/media/dj0;-><init>(Lkotlin/coroutines/jvm/internal/ContinuationImpl;)V

    :goto_0
    iget-object p2, v0, Lcom/inmobi/media/dj0;->a:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 122
    iget v2, v0, Lcom/inmobi/media/dj0;->b:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    :try_start_0
    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 126
    new-instance p2, Lcom/inmobi/media/zx;

    .line 127
    iget-object p0, p0, Lcom/inmobi/media/zg0;->b:Ljava/lang/String;

    .line 128
    new-instance v4, Lcom/inmobi/media/ze0;

    .line 129
    invoke-virtual {p1}, Lcom/inmobi/media/core/config/models/AdConfig$VastVideoConfig;->getBitRate()Lcom/inmobi/media/core/config/models/AdConfig$BitRateConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/inmobi/media/core/config/models/AdConfig$BitRateConfig;->getHeaderTimeout()J

    move-result-wide v5

    .line 130
    invoke-virtual {p1}, Lcom/inmobi/media/core/config/models/AdConfig$VastVideoConfig;->getBitRate()Lcom/inmobi/media/core/config/models/AdConfig$BitRateConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/inmobi/media/core/config/models/AdConfig$BitRateConfig;->getHeaderTimeout()J

    move-result-wide v7

    .line 131
    invoke-virtual {p1}, Lcom/inmobi/media/core/config/models/AdConfig$VastVideoConfig;->getBitRate()Lcom/inmobi/media/core/config/models/AdConfig$BitRateConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/inmobi/media/core/config/models/AdConfig$BitRateConfig;->getHeaderTimeout()J

    move-result-wide v9

    .line 132
    invoke-direct/range {v4 .. v10}, Lcom/inmobi/media/ze0;-><init>(JJJ)V

    .line 133
    invoke-direct {p2, p0, v4}, Lcom/inmobi/media/zx;-><init>(Ljava/lang/String;Lcom/inmobi/media/ze0;)V

    .line 134
    :try_start_1
    sget-object p0, Lcom/inmobi/media/wx;->c:Lkotlin/Lazy;

    invoke-interface {p0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/inmobi/media/hm;

    .line 135
    iput v3, v0, Lcom/inmobi/media/dj0;->b:I

    .line 136
    iget-object p0, p0, Lcom/inmobi/media/hm;->a:Lcom/inmobi/media/tb;

    .line 137
    invoke-virtual {p0, p2, v0}, Lcom/inmobi/media/tb;->a(Lcom/inmobi/media/cy;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v1, :cond_3

    return-object v1

    .line 138
    :cond_3
    :goto_1
    check-cast p2, Lcom/inmobi/media/dy;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    :catch_0
    const/4 p2, 0x0

    :goto_2
    if-eqz p2, :cond_5

    .line 143
    invoke-interface {p2}, Lcom/inmobi/media/dy;->a()I

    move-result p0

    const/16 p1, 0xc8

    if-eq p0, p1, :cond_4

    goto :goto_3

    .line 147
    :cond_4
    invoke-interface {p2}, Lcom/inmobi/media/dy;->c()Lcom/inmobi/media/xx;

    move-result-object p0

    .line 148
    iget p0, p0, Lcom/inmobi/media/xx;->c:I

    int-to-double p0, p0

    .line 149
    invoke-static {p0, p1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxDouble(D)Ljava/lang/Double;

    move-result-object p0

    return-object p0

    :cond_5
    :goto_3
    const-wide p0, 0x7fefffffffffffffL    # Double.MAX_VALUE

    .line 150
    invoke-static {p0, p1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxDouble(D)Ljava/lang/Double;

    move-result-object p0

    return-object p0
.end method
