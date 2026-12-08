.class public final Lcom/inmobi/media/sc0;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# static fields
.field public static final a:Lcom/inmobi/media/sc0;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/inmobi/media/sc0;

    invoke-direct {v0}, Lcom/inmobi/media/sc0;-><init>()V

    sput-object v0, Lcom/inmobi/media/sc0;->a:Lcom/inmobi/media/sc0;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Lorg/json/JSONObject;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 18

    move-object/from16 v0, p2

    instance-of v1, v0, Lcom/inmobi/media/rc0;

    if-eqz v1, :cond_0

    move-object v1, v0

    check-cast v1, Lcom/inmobi/media/rc0;

    iget v2, v1, Lcom/inmobi/media/rc0;->d:I

    const/high16 v3, -0x80000000

    and-int v4, v2, v3

    if-eqz v4, :cond_0

    sub-int/2addr v2, v3

    iput v2, v1, Lcom/inmobi/media/rc0;->d:I

    move-object/from16 v2, p0

    goto :goto_0

    :cond_0
    new-instance v1, Lcom/inmobi/media/rc0;

    move-object/from16 v2, p0

    invoke-direct {v1, v2, v0}, Lcom/inmobi/media/rc0;-><init>(Lcom/inmobi/media/sc0;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v0, v1, Lcom/inmobi/media/rc0;->b:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v3

    .line 1
    iget v4, v1, Lcom/inmobi/media/rc0;->d:I

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eqz v4, :cond_2

    if-ne v4, v6, :cond_1

    iget-boolean v1, v1, Lcom/inmobi/media/rc0;->a:Z

    :try_start_0
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/util/concurrent/CancellationException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3

    goto/16 :goto_1

    :catch_0
    move-exception v0

    goto/16 :goto_3

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 2
    sget-object v0, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-eqz v0, :cond_b

    .line 3
    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_3

    goto/16 :goto_4

    .line 12
    :cond_3
    invoke-static {}, Lcom/inmobi/media/ak;->d()Z

    move-result v4

    .line 13
    sget-object v7, Lcom/inmobi/media/r4;->a:Lcom/inmobi/media/r4;

    invoke-static {}, Lcom/inmobi/media/r4;->a()Lcom/inmobi/media/g4;

    move-result-object v7

    .line 14
    iget-boolean v7, v7, Lcom/inmobi/media/g4;->a:Z

    const/16 v8, 0x1772

    .line 15
    :try_start_1
    const-class v9, Lcom/inmobi/media/core/config/models/SignalsConfig;

    .line 16
    sget-object v10, Lcom/inmobi/media/ua;->a:Lcom/inmobi/media/eb;

    invoke-virtual {v10, v9}, Lcom/inmobi/media/eb;->a(Ljava/lang/Class;)Lcom/inmobi/media/core/config/models/Config;

    move-result-object v9

    .line 17
    check-cast v9, Lcom/inmobi/media/core/config/models/SignalsConfig;

    .line 18
    invoke-virtual {v9}, Lcom/inmobi/media/core/config/models/SignalsConfig;->getSynapse()Lcom/inmobi/media/core/config/models/SignalsConfig$SynapseConfig;

    move-result-object v9

    .line 19
    invoke-virtual {v9}, Lcom/inmobi/media/core/config/models/SignalsConfig$SynapseConfig;->isPushEnabled()Z

    move-result v10

    if-nez v10, :cond_4

    .line 21
    new-instance v0, Lcom/inmobi/media/tc0;

    invoke-direct {v0, v8}, Lcom/inmobi/media/tc0;-><init>(I)V

    return-object v0

    :cond_4
    move-object/from16 v10, p1

    .line 26
    invoke-static {v10, v0}, Lcom/inmobi/media/qc0;->a(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v10

    .line 27
    invoke-virtual {v10}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    .line 28
    invoke-virtual {v10}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v11, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v10, v11}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 29
    invoke-static {v0, v10}, Lcom/inmobi/media/hc0;->a(Ljava/lang/String;[B)[B

    move-result-object v10

    .line 31
    invoke-virtual {v9}, Lcom/inmobi/media/core/config/models/SignalsConfig$SynapseConfig;->getPushUrl()Ljava/lang/String;

    move-result-object v12

    .line 34
    new-instance v11, Lcom/inmobi/media/z70;

    .line 35
    invoke-virtual {v9}, Lcom/inmobi/media/core/config/models/SignalsConfig$SynapseConfig;->getMaxRetryCount()I

    move-result v13

    .line 36
    invoke-virtual {v9}, Lcom/inmobi/media/core/config/models/SignalsConfig$SynapseConfig;->getRetryInterval()I

    move-result v9

    sget-object v14, Lcom/inmobi/media/iy;->a:Lkotlin/ranges/IntRange;

    mul-int/lit16 v9, v9, 0x3e8

    int-to-long v14, v9

    .line 37
    invoke-direct {v11, v13, v14, v15, v5}, Lcom/inmobi/media/z70;-><init>(IJI)V

    .line 38
    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 39
    new-instance v13, Ljava/util/LinkedHashMap;

    invoke-direct {v13}, Ljava/util/LinkedHashMap;-><init>()V

    .line 40
    const-string v9, "X-IM-Bundle-Id"

    invoke-interface {v13, v9, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catch Ljava/util/concurrent/CancellationException; {:try_start_1 .. :try_end_1} :catch_5
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_4

    const-string v0, "true"

    if-eqz v4, :cond_5

    .line 42
    :try_start_2
    const-string v9, "rip"

    invoke-interface {v13, v9, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_5
    if-eqz v7, :cond_6

    .line 45
    const-string v7, "client-anon"

    invoke-interface {v13, v7, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_6
    move-object/from16 v16, v11

    .line 49
    new-instance v11, Lcom/inmobi/media/ay;

    .line 52
    new-instance v15, Lcom/inmobi/media/c8;

    invoke-direct {v15, v10}, Lcom/inmobi/media/c8;-><init>([B)V

    const/16 v17, 0x24

    const/4 v14, 0x0

    .line 53
    invoke-direct/range {v11 .. v17}, Lcom/inmobi/media/ay;-><init>(Ljava/lang/String;Ljava/util/Map;Lcom/inmobi/media/ze0;Lcom/inmobi/media/t70;Lcom/inmobi/media/z70;I)V
    :try_end_2
    .catch Ljava/util/concurrent/CancellationException; {:try_start_2 .. :try_end_2} :catch_5
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_4

    .line 54
    :try_start_3
    sget-object v0, Lcom/inmobi/media/wx;->c:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/inmobi/media/hm;

    .line 55
    iput-boolean v4, v1, Lcom/inmobi/media/rc0;->a:Z

    iput v6, v1, Lcom/inmobi/media/rc0;->d:I

    .line 56
    iget-object v0, v0, Lcom/inmobi/media/hm;->a:Lcom/inmobi/media/tb;

    .line 57
    invoke-virtual {v0, v11, v1}, Lcom/inmobi/media/tb;->a(Lcom/inmobi/media/cy;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v3, :cond_7

    return-object v3

    :cond_7
    move v1, v4

    .line 58
    :goto_1
    check-cast v0, Lcom/inmobi/media/dy;
    :try_end_3
    .catch Ljava/util/concurrent/CancellationException; {:try_start_3 .. :try_end_3} :catch_0
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    .line 69
    :try_start_4
    invoke-interface {v0}, Lcom/inmobi/media/dy;->a()I

    move-result v3
    :try_end_4
    .catch Ljava/util/concurrent/CancellationException; {:try_start_4 .. :try_end_4} :catch_2
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    .line 79
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "Synapse signals push status code: "

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    const/16 v4, 0xc8

    if-gt v4, v3, :cond_a

    const/16 v4, 0x12c

    if-ge v3, v4, :cond_a

    if-eqz v1, :cond_9

    .line 82
    invoke-interface {v0}, Lcom/inmobi/media/dy;->c()Lcom/inmobi/media/xx;

    move-result-object v0

    .line 83
    iget-object v0, v0, Lcom/inmobi/media/xx;->b:Ljava/util/Map;

    .line 84
    const-string v1, "cip"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-eqz v0, :cond_9

    invoke-static {v0, v5}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_9

    .line 85
    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_8

    goto :goto_2

    :cond_8
    const/4 v0, 0x0

    :goto_2
    if-eqz v0, :cond_9

    .line 86
    invoke-static {v0}, Lcom/inmobi/media/ak;->a(Ljava/lang/String;)V

    .line 88
    :cond_9
    sget-object v0, Lcom/inmobi/media/uc0;->a:Lcom/inmobi/media/uc0;

    return-object v0

    .line 91
    :cond_a
    new-instance v0, Lcom/inmobi/media/tc0;

    invoke-direct {v0, v3}, Lcom/inmobi/media/tc0;-><init>(I)V

    return-object v0

    .line 92
    :catch_1
    new-instance v0, Lcom/inmobi/media/tc0;

    const/16 v1, 0x1774

    invoke-direct {v0, v1}, Lcom/inmobi/media/tc0;-><init>(I)V

    return-object v0

    :catch_2
    move-exception v0

    .line 93
    throw v0

    .line 94
    :catch_3
    new-instance v0, Lcom/inmobi/media/tc0;

    const/16 v1, 0x1773

    invoke-direct {v0, v1}, Lcom/inmobi/media/tc0;-><init>(I)V

    return-object v0

    .line 95
    :goto_3
    throw v0

    .line 96
    :catch_4
    new-instance v0, Lcom/inmobi/media/tc0;

    invoke-direct {v0, v8}, Lcom/inmobi/media/tc0;-><init>(I)V

    return-object v0

    :catch_5
    move-exception v0

    .line 97
    throw v0

    .line 98
    :cond_b
    :goto_4
    new-instance v0, Lcom/inmobi/media/tc0;

    const/16 v1, 0x1771

    invoke-direct {v0, v1}, Lcom/inmobi/media/tc0;-><init>(I)V

    return-object v0
.end method
