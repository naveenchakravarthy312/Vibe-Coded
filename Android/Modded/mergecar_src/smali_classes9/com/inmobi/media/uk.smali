.class public final Lcom/inmobi/media/uk;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lcom/inmobi/media/ic0;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Landroid/content/Context;Lcom/inmobi/media/rb0;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 16

    move-object/from16 v0, p3

    instance-of v1, v0, Lcom/inmobi/media/tk;

    if-eqz v1, :cond_0

    move-object v1, v0

    check-cast v1, Lcom/inmobi/media/tk;

    iget v2, v1, Lcom/inmobi/media/tk;->c:I

    const/high16 v3, -0x80000000

    and-int v4, v2, v3

    if-eqz v4, :cond_0

    sub-int/2addr v2, v3

    iput v2, v1, Lcom/inmobi/media/tk;->c:I

    move-object/from16 v2, p0

    goto :goto_0

    :cond_0
    new-instance v1, Lcom/inmobi/media/tk;

    check-cast v0, Lkotlin/coroutines/jvm/internal/ContinuationImpl;

    move-object/from16 v2, p0

    invoke-direct {v1, v2, v0}, Lcom/inmobi/media/tk;-><init>(Lcom/inmobi/media/uk;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)V

    :goto_0
    iget-object v0, v1, Lcom/inmobi/media/tk;->a:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v3

    .line 3
    iget v4, v1, Lcom/inmobi/media/tk;->c:I

    const/4 v5, 0x1

    const-string v6, "iap"

    if-eqz v4, :cond_2

    if-ne v4, v5, :cond_1

    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_3

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 7
    sget-object v0, Lcom/inmobi/media/d40;->a:Lcom/inmobi/media/d40;

    .line 8
    invoke-static {}, Lcom/inmobi/media/d40;->c()Lcom/inmobi/media/core/config/models/SignalsConfig;

    move-result-object v4

    invoke-virtual {v4}, Lcom/inmobi/media/core/config/models/SignalsConfig;->getPurchases()Lcom/inmobi/media/core/config/models/SignalsConfig$Purchases;

    move-result-object v4

    invoke-virtual {v4}, Lcom/inmobi/media/core/config/models/SignalsConfig$Purchases;->getInapp()Z

    move-result v4

    if-nez v4, :cond_3

    .line 9
    new-instance v0, Lcom/inmobi/media/bb0;

    invoke-direct {v0, v6}, Lcom/inmobi/media/bb0;-><init>(Ljava/lang/String;)V

    return-object v0

    :cond_3
    move-object/from16 v4, p2

    .line 10
    iget-object v4, v4, Lcom/inmobi/media/rb0;->b:Lcom/inmobi/media/lc0;

    .line 11
    instance-of v7, v4, Lcom/inmobi/media/kc0;

    const/4 v8, 0x0

    if-eqz v7, :cond_4

    check-cast v4, Lcom/inmobi/media/kc0;

    goto :goto_1

    :cond_4
    move-object v4, v8

    :goto_1
    if-eqz v4, :cond_5

    .line 12
    iget-object v8, v4, Lcom/inmobi/media/kc0;->a:Lorg/json/JSONObject;

    :cond_5
    if-nez v8, :cond_6

    .line 13
    new-instance v9, Lcom/inmobi/media/ab0;

    const/4 v13, 0x0

    const/16 v14, 0x8

    const-string v10, "iap"

    const/16 v11, 0x9cc

    const-string v12, "IAP manifest params are null."

    invoke-direct/range {v9 .. v14}, Lcom/inmobi/media/ab0;-><init>(Ljava/lang/String;SLjava/lang/String;Ljava/lang/Exception;I)V

    return-object v9

    .line 20
    :cond_6
    const-string v4, "maxEntries"

    invoke-virtual {v8, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v7

    const v9, 0x7fffffff

    if-eqz v7, :cond_7

    invoke-virtual {v8, v4, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v9

    .line 21
    :cond_7
    const-string v4, "signals"

    invoke-virtual {v8, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    if-nez v4, :cond_8

    goto :goto_2

    :cond_8
    move-object v8, v4

    .line 23
    :goto_2
    invoke-virtual {v8}, Lorg/json/JSONObject;->length()I

    move-result v4

    if-nez v4, :cond_9

    .line 25
    new-instance v10, Lcom/inmobi/media/ab0;

    const/4 v14, 0x0

    const/16 v15, 0x8

    const-string v11, "iap"

    const/16 v12, 0x9cc

    const-string v13, "IAP manifest signals JSON is empty."

    invoke-direct/range {v10 .. v15}, Lcom/inmobi/media/ab0;-><init>(Ljava/lang/String;SLjava/lang/String;Ljava/lang/Exception;I)V

    return-object v10

    .line 32
    :cond_9
    iput v5, v1, Lcom/inmobi/media/tk;->c:I

    move-object/from16 v4, p1

    invoke-virtual {v0, v4, v8, v9, v1}, Lcom/inmobi/media/d40;->a(Landroid/content/Context;Lorg/json/JSONObject;ILkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v3, :cond_a

    return-object v3

    .line 33
    :cond_a
    :goto_3
    check-cast v0, Lorg/json/JSONObject;

    if-eqz v0, :cond_c

    .line 65
    invoke-virtual {v0}, Lorg/json/JSONObject;->length()I

    move-result v1

    if-nez v1, :cond_b

    goto :goto_4

    .line 71
    :cond_b
    new-instance v1, Lcom/inmobi/media/za0;

    .line 73
    new-instance v3, Lcom/inmobi/media/xa0;

    invoke-direct {v3, v0}, Lcom/inmobi/media/xa0;-><init>(Lorg/json/JSONObject;)V

    .line 74
    invoke-direct {v1, v6, v3}, Lcom/inmobi/media/za0;-><init>(Ljava/lang/String;Lcom/inmobi/media/ya0;)V

    return-object v1

    .line 75
    :cond_c
    :goto_4
    new-instance v0, Lcom/inmobi/media/bb0;

    invoke-direct {v0, v6}, Lcom/inmobi/media/bb0;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public final a()Ljava/lang/String;
    .locals 1

    .line 2
    const-string v0, "iap"

    return-object v0
.end method

.method public final a(Landroid/content/Context;)V
    .locals 0

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void
.end method

.method public final b(Landroid/content/Context;)V
    .locals 0

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void
.end method
