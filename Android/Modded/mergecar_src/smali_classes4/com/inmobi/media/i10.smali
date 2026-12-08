.class public abstract Lcom/inmobi/media/i10;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final a:Lcom/inmobi/media/v10;

.field public final b:Ljava/util/concurrent/ConcurrentHashMap;

.field public final c:Lcom/inmobi/media/zy;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/v10;)V
    .locals 1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/inmobi/media/i10;->a:Lcom/inmobi/media/v10;

    .line 10
    new-instance p1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {p1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object p1, p0, Lcom/inmobi/media/i10;->b:Ljava/util/concurrent/ConcurrentHashMap;

    .line 15
    new-instance p1, Lcom/inmobi/media/zy;

    invoke-static {}, Lcom/inmobi/media/i10;->b()Lcom/inmobi/media/core/config/models/AdConfig$PingsV2Config;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/inmobi/media/zy;-><init>(Lcom/inmobi/media/core/config/models/AdConfig$PingsV2Config;)V

    iput-object p1, p0, Lcom/inmobi/media/i10;->c:Lcom/inmobi/media/zy;

    return-void
.end method

.method public static a(ILjava/lang/String;SLcom/inmobi/media/l00;JLcom/inmobi/media/e10;)V
    .locals 9

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-object v0, p3, Lcom/inmobi/media/l00;->a:Ljava/lang/String;

    .line 2
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Ping resolution failed: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", Status Code: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", Error: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 3
    iget v0, p3, Lcom/inmobi/media/l00;->g:I

    .line 4
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Listener: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", Retry Count: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", Timestamp: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p4, p5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    if-eqz p6, :cond_0

    .line 5
    iget v5, p3, Lcom/inmobi/media/l00;->g:I

    .line 6
    move-object v1, p6

    check-cast v1, Lcom/inmobi/media/d10;

    move v3, p0

    move-object v4, p1

    move v8, p2

    move-object v2, p3

    move-wide v6, p4

    invoke-virtual/range {v1 .. v8}, Lcom/inmobi/media/d10;->a(Lcom/inmobi/media/l00;ILjava/lang/String;IJS)V

    return-void

    :cond_0
    move v8, p2

    move-object v2, p3

    .line 14
    invoke-static {v2, v8}, Lcom/inmobi/media/i10;->a(Lcom/inmobi/media/l00;S)V

    return-void
.end method

.method public static a(Lcom/inmobi/media/l00;)V
    .locals 6

    .line 32
    iget-object v0, p0, Lcom/inmobi/media/l00;->k:Lcom/inmobi/media/f70;

    if-eqz v0, :cond_0

    .line 33
    new-instance v1, Lcom/inmobi/media/l70;

    invoke-direct {v1, v0}, Lcom/inmobi/media/l70;-><init>(Lcom/inmobi/media/f70;)V

    .line 34
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 35
    iget-wide v4, p0, Lcom/inmobi/media/l00;->i:J

    sub-long/2addr v2, v4

    .line 36
    iget-object v0, p0, Lcom/inmobi/media/l00;->e:Ljava/lang/String;

    .line 37
    iget p0, p0, Lcom/inmobi/media/l00;->g:I

    .line 38
    invoke-virtual {v1, p0, v2, v3, v0}, Lcom/inmobi/media/l70;->a(IJLjava/lang/String;)V

    return-void

    .line 44
    :cond_0
    sget-object v0, Lcom/inmobi/media/j10;->a:Lcom/inmobi/media/g80;

    .line 45
    iget-object v0, p0, Lcom/inmobi/media/l00;->e:Ljava/lang/String;

    .line 46
    iget v1, p0, Lcom/inmobi/media/l00;->g:I

    .line 47
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "_"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "trigger"

    invoke-static {v1, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    .line 48
    iget p0, p0, Lcom/inmobi/media/l00;->g:I

    .line 49
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const-string v1, "retryCount"

    invoke-static {v1, p0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p0

    const/4 v1, 0x2

    new-array v1, v1, [Lkotlin/Pair;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const/4 v0, 0x1

    aput-object p0, v1, v0

    .line 50
    invoke-static {v1}, Lkotlin/collections/MapsKt;->mutableMapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object p0

    .line 51
    const-string v0, "PingSuccess"

    invoke-static {v0, p0}, Lcom/inmobi/media/j10;->a(Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public static a(Lcom/inmobi/media/l00;S)V
    .locals 2

    .line 15
    iget-object v0, p0, Lcom/inmobi/media/l00;->k:Lcom/inmobi/media/f70;

    if-eqz v0, :cond_0

    .line 16
    new-instance v1, Lcom/inmobi/media/l70;

    invoke-direct {v1, v0}, Lcom/inmobi/media/l70;-><init>(Lcom/inmobi/media/f70;)V

    .line 17
    iget-object v0, p0, Lcom/inmobi/media/l00;->e:Ljava/lang/String;

    .line 18
    iget p0, p0, Lcom/inmobi/media/l00;->g:I

    .line 19
    invoke-virtual {v1, p0, v0, p1}, Lcom/inmobi/media/l70;->a(ILjava/lang/String;S)V

    return-void

    .line 25
    :cond_0
    sget-object v0, Lcom/inmobi/media/j10;->a:Lcom/inmobi/media/g80;

    .line 26
    iget-object v0, p0, Lcom/inmobi/media/l00;->e:Ljava/lang/String;

    .line 27
    iget p0, p0, Lcom/inmobi/media/l00;->g:I

    .line 28
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "trigger"

    invoke-static {v0, p0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p0

    .line 29
    invoke-static {p1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object p1

    const-string v0, "errorCode"

    invoke-static {v0, p1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p1

    const/4 v0, 0x2

    new-array v0, v0, [Lkotlin/Pair;

    const/4 v1, 0x0

    aput-object p0, v0, v1

    const/4 p0, 0x1

    aput-object p1, v0, p0

    .line 30
    invoke-static {v0}, Lkotlin/collections/MapsKt;->mutableMapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object p0

    .line 31
    const-string p1, "PingFailed"

    invoke-static {p1, p0}, Lcom/inmobi/media/j10;->a(Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public static a(Lcom/inmobi/media/s00;Lcom/inmobi/media/e10;)V
    .locals 8

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 84
    invoke-static {p0}, Lcom/inmobi/media/z00;->a(Lcom/inmobi/media/s00;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 85
    invoke-static {p0, p1}, Lcom/inmobi/media/i10;->b(Lcom/inmobi/media/s00;Lcom/inmobi/media/e10;)V

    return-void

    .line 86
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/s00;->a:Lcom/inmobi/media/l00;

    .line 87
    iget-object v0, v0, Lcom/inmobi/media/l00;->a:Ljava/lang/String;

    .line 88
    iget v1, p0, Lcom/inmobi/media/s00;->b:I

    .line 89
    iget-object v2, p0, Lcom/inmobi/media/s00;->c:Ljava/lang/String;

    .line 90
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Ping failed without persistence: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", Status Code: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", Error: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 91
    iget v1, p0, Lcom/inmobi/media/s00;->b:I

    .line 92
    sget-object v0, Lcom/inmobi/media/ze;->b:Lcom/inmobi/media/xe;

    const/16 v0, 0xb2

    if-ne v1, v0, :cond_1

    .line 93
    const-string v2, "Redirect URL is malformed"

    goto :goto_0

    .line 94
    :cond_1
    iget-object v2, p0, Lcom/inmobi/media/s00;->c:Ljava/lang/String;

    :goto_0
    if-ne v1, v0, :cond_2

    const/16 v0, 0x8d2

    goto :goto_1

    :cond_2
    int-to-short v0, v1

    :goto_1
    move v3, v0

    .line 95
    iget-object v4, p0, Lcom/inmobi/media/s00;->a:Lcom/inmobi/media/l00;

    .line 96
    iget-wide v5, p0, Lcom/inmobi/media/s00;->d:J

    move-object v7, p1

    .line 97
    invoke-static/range {v1 .. v7}, Lcom/inmobi/media/i10;->a(ILjava/lang/String;SLcom/inmobi/media/l00;JLcom/inmobi/media/e10;)V

    return-void
.end method

.method public static b()Lcom/inmobi/media/core/config/models/AdConfig$PingsV2Config;
    .locals 2

    .line 1
    sget-object v0, Lcom/inmobi/media/ua;->a:Lcom/inmobi/media/eb;

    const-class v1, Lcom/inmobi/media/core/config/models/AdConfig;

    invoke-virtual {v0, v1}, Lcom/inmobi/media/eb;->a(Ljava/lang/Class;)Lcom/inmobi/media/core/config/models/Config;

    move-result-object v0

    .line 2
    check-cast v0, Lcom/inmobi/media/core/config/models/AdConfig;

    .line 3
    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig;->getPingsV2Config()Lcom/inmobi/media/core/config/models/AdConfig$PingsV2Config;

    move-result-object v0

    return-object v0
.end method

.method public static b(Lcom/inmobi/media/s00;Lcom/inmobi/media/e10;)V
    .locals 6

    .line 4
    iget-object v0, p0, Lcom/inmobi/media/s00;->a:Lcom/inmobi/media/l00;

    .line 5
    iget-object v0, v0, Lcom/inmobi/media/l00;->a:Ljava/lang/String;

    .line 6
    iget v1, p0, Lcom/inmobi/media/s00;->b:I

    .line 7
    iget-wide v2, p0, Lcom/inmobi/media/s00;->d:J

    .line 8
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Ping resolved successfully: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ", Status Code: "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", Timestamp: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", Listener: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 9
    iget-object v0, p0, Lcom/inmobi/media/s00;->a:Lcom/inmobi/media/l00;

    if-eqz p1, :cond_0

    .line 10
    iget v1, p0, Lcom/inmobi/media/s00;->b:I

    .line 11
    iget-wide v2, p0, Lcom/inmobi/media/s00;->d:J

    .line 12
    check-cast p1, Lcom/inmobi/media/d10;

    invoke-virtual {p1, v0, v1, v2, v3}, Lcom/inmobi/media/d10;->a(Lcom/inmobi/media/l00;IJ)V

    return-void

    .line 17
    :cond_0
    invoke-static {v0}, Lcom/inmobi/media/i10;->a(Lcom/inmobi/media/l00;)V

    return-void
.end method


# virtual methods
.method public final a(Lcom/inmobi/media/l00;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;
    .locals 4

    instance-of v0, p2, Lcom/inmobi/media/h10;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lcom/inmobi/media/h10;

    iget v1, v0, Lcom/inmobi/media/h10;->c:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/inmobi/media/h10;->c:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/inmobi/media/h10;

    invoke-direct {v0, p0, p2}, Lcom/inmobi/media/h10;-><init>(Lcom/inmobi/media/i10;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)V

    :goto_0
    iget-object p2, v0, Lcom/inmobi/media/h10;->a:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 52
    iget v2, v0, Lcom/inmobi/media/h10;->c:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 53
    iget-object p2, p0, Lcom/inmobi/media/i10;->a:Lcom/inmobi/media/v10;

    invoke-static {}, Lcom/inmobi/media/i10;->b()Lcom/inmobi/media/core/config/models/AdConfig$PingsV2Config;

    move-result-object v2

    invoke-virtual {v2}, Lcom/inmobi/media/core/config/models/AdConfig$PingsV2Config;->getMaxEntries()I

    move-result v2

    iput v3, v0, Lcom/inmobi/media/h10;->c:I

    invoke-virtual {p2, p1, v2, v0}, Lcom/inmobi/media/v10;->b(Lcom/inmobi/media/l00;ILkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v1, :cond_3

    return-object v1

    .line 54
    :cond_3
    :goto_1
    check-cast p2, Lcom/inmobi/media/bo;

    .line 56
    instance-of p1, p2, Lcom/inmobi/media/yn;

    if-eqz p1, :cond_4

    sget-object p1, Lcom/inmobi/media/f10;->a:Lcom/inmobi/media/f10;

    return-object p1

    .line 57
    :cond_4
    instance-of p1, p2, Lcom/inmobi/media/zn;

    if-eqz p1, :cond_6

    .line 58
    check-cast p2, Lcom/inmobi/media/zn;

    .line 59
    iget-object p1, p2, Lcom/inmobi/media/zn;->a:Lcom/inmobi/media/l00;

    .line 60
    iget-object p1, p1, Lcom/inmobi/media/l00;->e:Ljava/lang/String;

    .line 61
    const-string v0, "high"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    const/16 p1, 0x8d3

    goto :goto_2

    :cond_5
    const/16 p1, 0x8d4

    .line 62
    :goto_2
    iget-object p2, p2, Lcom/inmobi/media/zn;->b:Lcom/inmobi/media/l00;

    int-to-short p1, p1

    .line 63
    invoke-static {p2, p1}, Lcom/inmobi/media/i10;->a(Lcom/inmobi/media/l00;S)V

    .line 64
    sget-object p1, Lcom/inmobi/media/f10;->a:Lcom/inmobi/media/f10;

    return-object p1

    .line 66
    :cond_6
    instance-of p1, p2, Lcom/inmobi/media/xn;

    if-eqz p1, :cond_7

    .line 67
    check-cast p2, Lcom/inmobi/media/xn;

    .line 68
    iget-object p1, p2, Lcom/inmobi/media/xn;->a:Lcom/inmobi/media/l00;

    const/16 p2, 0x943

    .line 69
    invoke-static {p1, p2}, Lcom/inmobi/media/i10;->a(Lcom/inmobi/media/l00;S)V

    .line 70
    sget-object p1, Lcom/inmobi/media/f10;->c:Lcom/inmobi/media/f10;

    return-object p1

    .line 72
    :cond_7
    instance-of p1, p2, Lcom/inmobi/media/ao;

    if-eqz p1, :cond_8

    .line 73
    sget-object p1, Lcom/inmobi/media/j10;->a:Lcom/inmobi/media/g80;

    .line 75
    new-instance p1, Ljava/util/LinkedHashMap;

    invoke-direct {p1}, Ljava/util/LinkedHashMap;-><init>()V

    .line 76
    const-string p2, "PingDBMaxLimitReached"

    invoke-static {p2, p1}, Lcom/inmobi/media/j10;->a(Ljava/lang/String;Ljava/util/Map;)V

    .line 77
    sget-object p1, Lcom/inmobi/media/f10;->b:Lcom/inmobi/media/f10;

    return-object p1

    .line 78
    :cond_8
    new-instance p1, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p1}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p1
.end method

.method public final a(Lcom/inmobi/media/s00;Lcom/inmobi/media/e10;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;
    .locals 29

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    instance-of v4, v3, Lcom/inmobi/media/g10;

    if-eqz v4, :cond_0

    move-object v4, v3

    check-cast v4, Lcom/inmobi/media/g10;

    iget v5, v4, Lcom/inmobi/media/g10;->f:I

    const/high16 v6, -0x80000000

    and-int v7, v5, v6

    if-eqz v7, :cond_0

    sub-int/2addr v5, v6

    iput v5, v4, Lcom/inmobi/media/g10;->f:I

    goto :goto_0

    :cond_0
    new-instance v4, Lcom/inmobi/media/g10;

    invoke-direct {v4, v0, v3}, Lcom/inmobi/media/g10;-><init>(Lcom/inmobi/media/i10;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)V

    :goto_0
    move-object v10, v4

    iget-object v3, v10, Lcom/inmobi/media/g10;->d:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    .line 98
    iget v5, v10, Lcom/inmobi/media/g10;->f:I

    const/4 v6, 0x3

    const/4 v7, 0x2

    const/4 v8, 0x1

    if-eqz v5, :cond_4

    if-eq v5, v8, :cond_3

    if-eq v5, v7, :cond_2

    if-ne v5, v6, :cond_1

    iget-object v1, v10, Lcom/inmobi/media/g10;->c:Lcom/inmobi/media/l00;

    iget-object v2, v10, Lcom/inmobi/media/g10;->b:Lcom/inmobi/media/e10;

    iget-object v4, v10, Lcom/inmobi/media/g10;->a:Lcom/inmobi/media/s00;

    invoke-static {v3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v5, v1

    move-object v1, v4

    :goto_1
    move-object v8, v2

    goto/16 :goto_b

    :cond_1
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_2
    iget-object v1, v10, Lcom/inmobi/media/g10;->c:Lcom/inmobi/media/l00;

    iget-object v2, v10, Lcom/inmobi/media/g10;->b:Lcom/inmobi/media/e10;

    iget-object v4, v10, Lcom/inmobi/media/g10;->a:Lcom/inmobi/media/s00;

    invoke-static {v3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v5, v1

    move-object v1, v4

    :goto_2
    move-object v8, v2

    goto/16 :goto_7

    :cond_3
    iget-object v1, v10, Lcom/inmobi/media/g10;->b:Lcom/inmobi/media/e10;

    iget-object v2, v10, Lcom/inmobi/media/g10;->a:Lcom/inmobi/media/s00;

    invoke-static {v3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v8, v1

    move-object v1, v2

    goto :goto_4

    :cond_4
    invoke-static {v3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 99
    iget-object v3, v1, Lcom/inmobi/media/s00;->a:Lcom/inmobi/media/l00;

    .line 100
    iget-object v3, v3, Lcom/inmobi/media/l00;->a:Ljava/lang/String;

    .line 101
    iget v5, v1, Lcom/inmobi/media/s00;->b:I

    .line 102
    iget-object v9, v1, Lcom/inmobi/media/s00;->c:Ljava/lang/String;

    .line 103
    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "Ping failed: "

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v11, ", Status Code: "

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, ", Error: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 104
    iget v3, v1, Lcom/inmobi/media/s00;->b:I

    .line 105
    sget-object v5, Lcom/inmobi/media/ze;->b:Lcom/inmobi/media/xe;

    .line 106
    iget-object v12, v1, Lcom/inmobi/media/s00;->a:Lcom/inmobi/media/l00;

    const/16 v5, 0xb2

    const-string v9, "id=?"

    const-string v11, "pings"

    const/4 v13, 0x0

    if-ne v3, v5, :cond_7

    .line 107
    iget-object v3, v12, Lcom/inmobi/media/l00;->a:Ljava/lang/String;

    .line 108
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Removing ping due to malformed redirect: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 109
    iget-object v3, v0, Lcom/inmobi/media/i10;->a:Lcom/inmobi/media/v10;

    .line 110
    iget-object v5, v1, Lcom/inmobi/media/s00;->a:Lcom/inmobi/media/l00;

    .line 111
    iput-object v1, v10, Lcom/inmobi/media/g10;->a:Lcom/inmobi/media/s00;

    iput-object v2, v10, Lcom/inmobi/media/g10;->b:Lcom/inmobi/media/e10;

    iput v8, v10, Lcom/inmobi/media/g10;->f:I

    .line 112
    iget-object v3, v3, Lcom/inmobi/media/v10;->a:Lcom/inmobi/media/ul;

    .line 113
    iget-object v5, v5, Lcom/inmobi/media/l00;->b:Ljava/lang/String;

    .line 114
    new-array v6, v8, [Ljava/lang/String;

    aput-object v5, v6, v13

    invoke-virtual {v3, v11, v9, v6, v10}, Lcom/inmobi/media/ul;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v5

    if-ne v3, v5, :cond_5

    goto :goto_3

    :cond_5
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    :goto_3
    if-ne v3, v4, :cond_6

    goto/16 :goto_a

    :cond_6
    move-object v8, v2

    .line 115
    :goto_4
    iget v2, v1, Lcom/inmobi/media/s00;->b:I

    .line 116
    iget-object v5, v1, Lcom/inmobi/media/s00;->a:Lcom/inmobi/media/l00;

    .line 117
    iget-wide v6, v1, Lcom/inmobi/media/s00;->d:J

    .line 118
    const-string v3, "Redirect URL is malformed"

    const/16 v4, 0x8d2

    invoke-static/range {v2 .. v8}, Lcom/inmobi/media/i10;->a(ILjava/lang/String;SLcom/inmobi/media/l00;JLcom/inmobi/media/e10;)V

    .line 126
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    .line 127
    :cond_7
    iget v3, v12, Lcom/inmobi/media/l00;->g:I

    add-int/2addr v3, v8

    .line 128
    iget-object v5, v12, Lcom/inmobi/media/l00;->e:Ljava/lang/String;

    .line 129
    const-string v14, "high"

    invoke-static {v5, v14}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_8

    .line 130
    invoke-static {}, Lcom/inmobi/media/i10;->b()Lcom/inmobi/media/core/config/models/AdConfig$PingsV2Config;

    move-result-object v5

    invoke-virtual {v5}, Lcom/inmobi/media/core/config/models/AdConfig$PingsV2Config;->getRetryConfig()Lcom/inmobi/media/core/config/models/AdConfig$PingsV2Config$PingRetryConfig;

    move-result-object v5

    invoke-virtual {v5}, Lcom/inmobi/media/core/config/models/AdConfig$PingsV2Config$PingRetryConfig;->getHigh()Lcom/inmobi/media/core/config/models/AdConfig$PingsV2Config$PingRetryConfig$PriorityRetryConfig;

    move-result-object v5

    invoke-virtual {v5}, Lcom/inmobi/media/core/config/models/AdConfig$PingsV2Config$PingRetryConfig$PriorityRetryConfig;->getMaxRetries()I

    move-result v5

    goto :goto_5

    .line 132
    :cond_8
    invoke-static {}, Lcom/inmobi/media/i10;->b()Lcom/inmobi/media/core/config/models/AdConfig$PingsV2Config;

    move-result-object v5

    invoke-virtual {v5}, Lcom/inmobi/media/core/config/models/AdConfig$PingsV2Config;->getRetryConfig()Lcom/inmobi/media/core/config/models/AdConfig$PingsV2Config$PingRetryConfig;

    move-result-object v5

    invoke-virtual {v5}, Lcom/inmobi/media/core/config/models/AdConfig$PingsV2Config$PingRetryConfig;->getNormal()Lcom/inmobi/media/core/config/models/AdConfig$PingsV2Config$PingRetryConfig$PriorityRetryConfig;

    move-result-object v5

    invoke-virtual {v5}, Lcom/inmobi/media/core/config/models/AdConfig$PingsV2Config$PingRetryConfig$PriorityRetryConfig;->getMaxRetries()I

    move-result v5

    :goto_5
    if-le v3, v5, :cond_b

    .line 135
    iget-object v3, v0, Lcom/inmobi/media/i10;->a:Lcom/inmobi/media/v10;

    iput-object v1, v10, Lcom/inmobi/media/g10;->a:Lcom/inmobi/media/s00;

    iput-object v2, v10, Lcom/inmobi/media/g10;->b:Lcom/inmobi/media/e10;

    iput-object v12, v10, Lcom/inmobi/media/g10;->c:Lcom/inmobi/media/l00;

    iput v7, v10, Lcom/inmobi/media/g10;->f:I

    .line 136
    iget-object v3, v3, Lcom/inmobi/media/v10;->a:Lcom/inmobi/media/ul;

    .line 137
    iget-object v5, v12, Lcom/inmobi/media/l00;->b:Ljava/lang/String;

    .line 138
    new-array v6, v8, [Ljava/lang/String;

    aput-object v5, v6, v13

    invoke-virtual {v3, v11, v9, v6, v10}, Lcom/inmobi/media/ul;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v5

    if-ne v3, v5, :cond_9

    goto :goto_6

    :cond_9
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    :goto_6
    if-ne v3, v4, :cond_a

    goto/16 :goto_a

    :cond_a
    move-object v5, v12

    goto/16 :goto_2

    .line 139
    :goto_7
    iget v2, v1, Lcom/inmobi/media/s00;->b:I

    .line 140
    iget-object v3, v1, Lcom/inmobi/media/s00;->c:Ljava/lang/String;

    int-to-short v4, v2

    .line 141
    iget-wide v6, v1, Lcom/inmobi/media/s00;->d:J

    .line 142
    invoke-static/range {v2 .. v8}, Lcom/inmobi/media/i10;->a(ILjava/lang/String;SLcom/inmobi/media/l00;JLcom/inmobi/media/e10;)V

    .line 150
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    .line 151
    :cond_b
    iget-object v5, v12, Lcom/inmobi/media/l00;->e:Ljava/lang/String;

    .line 152
    invoke-static {v5, v14}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_c

    .line 153
    invoke-static {}, Lcom/inmobi/media/i10;->b()Lcom/inmobi/media/core/config/models/AdConfig$PingsV2Config;

    move-result-object v5

    invoke-virtual {v5}, Lcom/inmobi/media/core/config/models/AdConfig$PingsV2Config;->getRetryConfig()Lcom/inmobi/media/core/config/models/AdConfig$PingsV2Config$PingRetryConfig;

    move-result-object v5

    invoke-virtual {v5}, Lcom/inmobi/media/core/config/models/AdConfig$PingsV2Config$PingRetryConfig;->getHigh()Lcom/inmobi/media/core/config/models/AdConfig$PingsV2Config$PingRetryConfig$PriorityRetryConfig;

    move-result-object v5

    invoke-virtual {v5}, Lcom/inmobi/media/core/config/models/AdConfig$PingsV2Config$PingRetryConfig$PriorityRetryConfig;->getRetryInterval()J

    move-result-wide v14

    .line 154
    invoke-static {}, Lcom/inmobi/media/i10;->b()Lcom/inmobi/media/core/config/models/AdConfig$PingsV2Config;

    move-result-object v5

    invoke-virtual {v5}, Lcom/inmobi/media/core/config/models/AdConfig$PingsV2Config;->getRetryConfig()Lcom/inmobi/media/core/config/models/AdConfig$PingsV2Config$PingRetryConfig;

    move-result-object v5

    invoke-virtual {v5}, Lcom/inmobi/media/core/config/models/AdConfig$PingsV2Config$PingRetryConfig;->getHigh()Lcom/inmobi/media/core/config/models/AdConfig$PingsV2Config$PingRetryConfig$PriorityRetryConfig;

    move-result-object v5

    invoke-virtual {v5}, Lcom/inmobi/media/core/config/models/AdConfig$PingsV2Config$PingRetryConfig$PriorityRetryConfig;->getFactor()D

    move-result-wide v16

    .line 155
    new-instance v5, Lkotlin/Pair;

    invoke-static {v14, v15}, Lkotlin/coroutines/jvm/internal/Boxing;->boxLong(J)Ljava/lang/Long;

    move-result-object v7

    invoke-static/range {v16 .. v17}, Lkotlin/coroutines/jvm/internal/Boxing;->boxDouble(D)Ljava/lang/Double;

    move-result-object v9

    invoke-direct {v5, v7, v9}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_8

    .line 159
    :cond_c
    invoke-static {}, Lcom/inmobi/media/i10;->b()Lcom/inmobi/media/core/config/models/AdConfig$PingsV2Config;

    move-result-object v5

    invoke-virtual {v5}, Lcom/inmobi/media/core/config/models/AdConfig$PingsV2Config;->getRetryConfig()Lcom/inmobi/media/core/config/models/AdConfig$PingsV2Config$PingRetryConfig;

    move-result-object v5

    invoke-virtual {v5}, Lcom/inmobi/media/core/config/models/AdConfig$PingsV2Config$PingRetryConfig;->getNormal()Lcom/inmobi/media/core/config/models/AdConfig$PingsV2Config$PingRetryConfig$PriorityRetryConfig;

    move-result-object v5

    invoke-virtual {v5}, Lcom/inmobi/media/core/config/models/AdConfig$PingsV2Config$PingRetryConfig$PriorityRetryConfig;->getRetryInterval()J

    move-result-wide v14

    .line 160
    invoke-static {}, Lcom/inmobi/media/i10;->b()Lcom/inmobi/media/core/config/models/AdConfig$PingsV2Config;

    move-result-object v5

    invoke-virtual {v5}, Lcom/inmobi/media/core/config/models/AdConfig$PingsV2Config;->getRetryConfig()Lcom/inmobi/media/core/config/models/AdConfig$PingsV2Config$PingRetryConfig;

    move-result-object v5

    invoke-virtual {v5}, Lcom/inmobi/media/core/config/models/AdConfig$PingsV2Config$PingRetryConfig;->getNormal()Lcom/inmobi/media/core/config/models/AdConfig$PingsV2Config$PingRetryConfig$PriorityRetryConfig;

    move-result-object v5

    invoke-virtual {v5}, Lcom/inmobi/media/core/config/models/AdConfig$PingsV2Config$PingRetryConfig$PriorityRetryConfig;->getFactor()D

    move-result-wide v16

    .line 161
    new-instance v5, Lkotlin/Pair;

    invoke-static {v14, v15}, Lkotlin/coroutines/jvm/internal/Boxing;->boxLong(J)Ljava/lang/Long;

    move-result-object v7

    invoke-static/range {v16 .. v17}, Lkotlin/coroutines/jvm/internal/Boxing;->boxDouble(D)Ljava/lang/Double;

    move-result-object v9

    invoke-direct {v5, v7, v9}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 162
    :goto_8
    invoke-virtual {v5}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->longValue()J

    move-result-wide v14

    invoke-virtual {v5}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v8

    .line 176
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v16

    long-to-double v14, v14

    move v5, v13

    move-wide/from16 v18, v14

    int-to-double v13, v3

    invoke-static {v8, v9, v13, v14}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v7

    mul-double v7, v7, v18

    const-wide v13, 0x408f400000000000L    # 1000.0

    mul-double/2addr v7, v13

    double-to-long v7, v7

    add-long v16, v16, v7

    .line 178
    invoke-static/range {v16 .. v17}, Lkotlin/coroutines/jvm/internal/Boxing;->boxLong(J)Ljava/lang/Long;

    move-result-object v25

    .line 179
    iget-object v15, v12, Lcom/inmobi/media/l00;->a:Ljava/lang/String;

    iget-object v7, v12, Lcom/inmobi/media/l00;->b:Ljava/lang/String;

    iget-object v8, v12, Lcom/inmobi/media/l00;->c:Ljava/util/Map;

    iget-boolean v9, v12, Lcom/inmobi/media/l00;->d:Z

    iget-object v11, v12, Lcom/inmobi/media/l00;->e:Ljava/lang/String;

    iget-boolean v13, v12, Lcom/inmobi/media/l00;->f:Z

    iget-object v14, v12, Lcom/inmobi/media/l00;->h:Ljava/lang/String;

    move/from16 v28, v5

    iget-wide v5, v12, Lcom/inmobi/media/l00;->i:J

    move/from16 v21, v3

    iget-object v3, v12, Lcom/inmobi/media/l00;->k:Lcom/inmobi/media/f70;

    move-object/from16 v26, v3

    iget-object v3, v12, Lcom/inmobi/media/l00;->l:Ljava/lang/String;

    .line 180
    invoke-virtual {v15}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-object/from16 v22, v14

    new-instance v14, Lcom/inmobi/media/l00;

    move-object/from16 v27, v3

    move-wide/from16 v23, v5

    move-object/from16 v16, v7

    move-object/from16 v17, v8

    move/from16 v18, v9

    move-object/from16 v19, v11

    move/from16 v20, v13

    invoke-direct/range {v14 .. v27}, Lcom/inmobi/media/l00;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;ZLjava/lang/String;ZILjava/lang/String;JLjava/lang/Long;Lcom/inmobi/media/f70;Ljava/lang/String;)V

    .line 181
    const-string v3, "failed"

    iput-object v3, v14, Lcom/inmobi/media/l00;->l:Ljava/lang/String;

    .line 182
    iget-object v3, v0, Lcom/inmobi/media/i10;->a:Lcom/inmobi/media/v10;

    iput-object v1, v10, Lcom/inmobi/media/g10;->a:Lcom/inmobi/media/s00;

    iput-object v2, v10, Lcom/inmobi/media/g10;->b:Lcom/inmobi/media/e10;

    iput-object v12, v10, Lcom/inmobi/media/g10;->c:Lcom/inmobi/media/l00;

    const/4 v5, 0x3

    iput v5, v10, Lcom/inmobi/media/g10;->f:I

    .line 183
    iget-object v5, v3, Lcom/inmobi/media/v10;->a:Lcom/inmobi/media/ul;

    .line 185
    invoke-static {v14}, Lcom/inmobi/media/w10;->a(Lcom/inmobi/media/l00;)Landroid/content/ContentValues;

    move-result-object v7

    const/4 v3, 0x1

    .line 187
    new-array v9, v3, [Ljava/lang/String;

    aput-object v16, v9, v28

    .line 188
    const-string v8, "id=?"

    const/16 v11, 0x10

    const-string v6, "pings"

    invoke-static/range {v5 .. v11}, Lcom/inmobi/media/ul;->a(Lcom/inmobi/media/ul;Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;Lkotlin/coroutines/jvm/internal/ContinuationImpl;I)Ljava/lang/Object;

    move-result-object v3

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v5

    if-ne v3, v5, :cond_d

    goto :goto_9

    :cond_d
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    :goto_9
    if-ne v3, v4, :cond_e

    :goto_a
    return-object v4

    :cond_e
    move-object v5, v12

    goto/16 :goto_1

    .line 189
    :goto_b
    iget v2, v1, Lcom/inmobi/media/s00;->b:I

    .line 190
    iget-object v3, v1, Lcom/inmobi/media/s00;->c:Ljava/lang/String;

    int-to-short v4, v2

    .line 191
    iget-wide v6, v1, Lcom/inmobi/media/s00;->d:J

    .line 192
    invoke-static/range {v2 .. v8}, Lcom/inmobi/media/i10;->a(ILjava/lang/String;SLcom/inmobi/media/l00;JLcom/inmobi/media/e10;)V

    .line 200
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1
.end method

.method public final a()V
    .locals 2

    .line 79
    iget-object v0, p0, Lcom/inmobi/media/i10;->b:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 80
    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 81
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v1, Ljava/util/Map$Entry;

    .line 82
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_0

    .line 83
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    :cond_1
    return-void
.end method
