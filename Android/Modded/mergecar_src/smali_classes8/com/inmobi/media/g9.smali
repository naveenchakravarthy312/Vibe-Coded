.class public final Lcom/inmobi/media/g9;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Lcom/inmobi/media/n8;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;
    .locals 17

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    instance-of v2, v1, Lcom/inmobi/media/f9;

    if-eqz v2, :cond_0

    move-object v2, v1

    check-cast v2, Lcom/inmobi/media/f9;

    iget v3, v2, Lcom/inmobi/media/f9;->d:I

    const/high16 v4, -0x80000000

    and-int v5, v3, v4

    if-eqz v5, :cond_0

    sub-int/2addr v3, v4

    iput v3, v2, Lcom/inmobi/media/f9;->d:I

    move-object/from16 v3, p0

    goto :goto_0

    :cond_0
    new-instance v2, Lcom/inmobi/media/f9;

    move-object/from16 v3, p0

    invoke-direct {v2, v3, v1}, Lcom/inmobi/media/f9;-><init>(Lcom/inmobi/media/g9;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)V

    :goto_0
    iget-object v1, v2, Lcom/inmobi/media/f9;->b:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    .line 1
    iget v5, v2, Lcom/inmobi/media/f9;->d:I

    const/4 v6, 0x1

    if-eqz v5, :cond_2

    if-ne v5, v6, :cond_1

    iget-object v0, v2, Lcom/inmobi/media/f9;->a:Lcom/inmobi/media/n8;

    :try_start_0
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/util/concurrent/CancellationException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 2
    sget-object v1, Lcom/inmobi/media/s9;->a:Lcom/inmobi/media/s9;

    .line 3
    iget v1, v0, Lcom/inmobi/media/n8;->a:I

    .line 4
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v7, "ping - "

    invoke-direct {v5, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 6
    sget-object v1, Lcom/inmobi/media/s9;->a:Lcom/inmobi/media/s9;

    invoke-static {v0}, Lcom/inmobi/media/s9;->a(Lcom/inmobi/media/n8;)Ljava/util/HashMap;

    move-result-object v9

    .line 7
    new-instance v10, Lcom/inmobi/media/ze0;

    .line 8
    invoke-static {}, Lcom/inmobi/media/s9;->c()Lcom/inmobi/media/core/config/models/AdConfig$ImaiConfig;

    move-result-object v1

    .line 9
    invoke-virtual {v1}, Lcom/inmobi/media/core/config/models/AdConfig$ImaiConfig;->getPingTimeout()I

    move-result v1

    mul-int/lit16 v1, v1, 0x3e8

    int-to-long v11, v1

    .line 10
    invoke-static {}, Lcom/inmobi/media/s9;->c()Lcom/inmobi/media/core/config/models/AdConfig$ImaiConfig;

    move-result-object v1

    .line 11
    invoke-virtual {v1}, Lcom/inmobi/media/core/config/models/AdConfig$ImaiConfig;->getPingTimeout()I

    move-result v1

    mul-int/lit16 v1, v1, 0x3e8

    int-to-long v13, v1

    .line 12
    invoke-static {}, Lcom/inmobi/media/s9;->c()Lcom/inmobi/media/core/config/models/AdConfig$ImaiConfig;

    move-result-object v1

    .line 13
    invoke-virtual {v1}, Lcom/inmobi/media/core/config/models/AdConfig$ImaiConfig;->getPingTimeout()I

    move-result v1

    mul-int/lit16 v1, v1, 0x3e8

    int-to-long v7, v1

    move-wide v15, v7

    .line 14
    invoke-direct/range {v10 .. v16}, Lcom/inmobi/media/ze0;-><init>(JJJ)V

    .line 15
    iget-object v8, v0, Lcom/inmobi/media/n8;->b:Ljava/lang/String;

    .line 16
    iget-object v11, v0, Lcom/inmobi/media/n8;->c:Ljava/util/Map;

    .line 17
    iget-boolean v13, v0, Lcom/inmobi/media/n8;->d:Z

    .line 18
    new-instance v7, Lcom/inmobi/media/yx;

    const/4 v12, 0x0

    const/16 v14, 0x10

    invoke-direct/range {v7 .. v14}, Lcom/inmobi/media/yx;-><init>(Ljava/lang/String;Ljava/util/Map;Lcom/inmobi/media/ze0;Ljava/util/Map;Lcom/inmobi/media/z70;ZI)V

    .line 19
    :try_start_1
    sget-object v1, Lcom/inmobi/media/wx;->f:Lkotlin/Lazy;

    invoke-interface {v1}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/inmobi/media/hm;

    .line 20
    iput-object v0, v2, Lcom/inmobi/media/f9;->a:Lcom/inmobi/media/n8;

    iput v6, v2, Lcom/inmobi/media/f9;->d:I

    .line 21
    iget-object v1, v1, Lcom/inmobi/media/hm;->a:Lcom/inmobi/media/tb;

    .line 22
    invoke-virtual {v1, v7, v2}, Lcom/inmobi/media/tb;->a(Lcom/inmobi/media/cy;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v4, :cond_3

    return-object v4

    .line 23
    :cond_3
    :goto_1
    check-cast v1, Lcom/inmobi/media/dy;

    .line 41
    sget-object v2, Lcom/inmobi/media/s9;->a:Lcom/inmobi/media/s9;

    .line 42
    invoke-static {v1}, Lcom/inmobi/media/qg0;->a(Lcom/inmobi/media/dy;)Z

    move-result v2

    const/4 v4, 0x0

    if-nez v2, :cond_7

    .line 43
    invoke-interface {v1}, Lcom/inmobi/media/dy;->a()I

    move-result v1

    const/16 v2, 0xc8

    if-gt v2, v1, :cond_4

    const/16 v2, 0x12c

    if-ge v1, v2, :cond_4

    return-object v4

    .line 44
    :cond_4
    iget-boolean v0, v0, Lcom/inmobi/media/n8;->d:Z

    if-nez v0, :cond_6

    .line 45
    sget-object v0, Lcom/inmobi/media/ze;->b:Lcom/inmobi/media/xe;

    const/16 v0, 0x12f

    if-eq v0, v1, :cond_5

    const/16 v0, 0x12e

    if-ne v0, v1, :cond_6

    :cond_5
    return-object v4

    .line 53
    :cond_6
    sget-object v0, Lcom/inmobi/media/ze;->b:Lcom/inmobi/media/xe;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1}, Lcom/inmobi/media/xe;->a(I)Lcom/inmobi/media/ze;

    move-result-object v0
    :try_end_1
    .catch Ljava/util/concurrent/CancellationException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-object v0

    :cond_7
    return-object v4

    :catch_0
    move-exception v0

    .line 63
    sget-object v1, Lcom/inmobi/media/s9;->a:Lcom/inmobi/media/s9;

    .line 64
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "SDK encountered unexpected error in executing ping over HTTP; "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 66
    sget-object v0, Lcom/inmobi/media/ze;->d:Lcom/inmobi/media/ze;

    return-object v0

    .line 67
    :catch_1
    sget-object v0, Lcom/inmobi/media/s9;->a:Lcom/inmobi/media/s9;

    .line 68
    sget-object v0, Lcom/inmobi/media/ze;->n:Lcom/inmobi/media/ze;

    return-object v0
.end method
