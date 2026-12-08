.class public abstract Lcom/inmobi/media/xf;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final a:Lcom/inmobi/media/st;

.field public final b:Lcom/inmobi/media/k3;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/st;Lcom/inmobi/media/k3;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/inmobi/media/xf;->a:Lcom/inmobi/media/st;

    .line 3
    iput-object p2, p0, Lcom/inmobi/media/xf;->b:Lcom/inmobi/media/k3;

    return-void
.end method


# virtual methods
.method public final a(Ljava/util/List;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    instance-of v2, v1, Lcom/inmobi/media/wf;

    if-eqz v2, :cond_0

    move-object v2, v1

    check-cast v2, Lcom/inmobi/media/wf;

    iget v3, v2, Lcom/inmobi/media/wf;->e:I

    const/high16 v4, -0x80000000

    and-int v5, v3, v4

    if-eqz v5, :cond_0

    sub-int/2addr v3, v4

    iput v3, v2, Lcom/inmobi/media/wf;->e:I

    goto :goto_0

    :cond_0
    new-instance v2, Lcom/inmobi/media/wf;

    invoke-direct {v2, v0, v1}, Lcom/inmobi/media/wf;-><init>(Lcom/inmobi/media/xf;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)V

    :goto_0
    iget-object v1, v2, Lcom/inmobi/media/wf;->c:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v3

    .line 1
    iget v4, v2, Lcom/inmobi/media/wf;->e:I

    const-string v5, ""

    const/4 v6, 0x0

    const-string v7, "ExperienceLoader"

    const/4 v8, 0x1

    if-eqz v4, :cond_2

    if-ne v4, v8, :cond_1

    iget-object v3, v2, Lcom/inmobi/media/wf;->b:Lcom/inmobi/media/ads/network/common/model/OmSdkInfo;

    iget-object v2, v2, Lcom/inmobi/media/wf;->a:Ljava/util/List;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v11, v2

    goto/16 :goto_4

    :cond_1
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_2
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 2
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    .line 7
    iget-object v4, v0, Lcom/inmobi/media/xf;->a:Lcom/inmobi/media/st;

    if-eqz v1, :cond_4

    .line 8
    iget-object v1, v4, Lcom/inmobi/media/st;->a:Lcom/inmobi/media/e0;

    .line 9
    iget-object v1, v1, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 10
    iget-object v1, v1, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    if-eqz v1, :cond_3

    .line 11
    const-string v2, "OMID trackers are empty"

    invoke-virtual {v1, v7, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 12
    :cond_3
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    .line 13
    :cond_4
    iget-object v1, v4, Lcom/inmobi/media/st;->a:Lcom/inmobi/media/e0;

    .line 14
    iget-object v1, v1, Lcom/inmobi/media/e0;->b:Lcom/inmobi/media/n0;

    .line 15
    iget-object v1, v1, Lcom/inmobi/media/n0;->d:Lcom/inmobi/media/ads/network/common/model/MetaInfo;

    const/4 v4, 0x0

    if-eqz v1, :cond_5

    .line 16
    invoke-virtual {v1}, Lcom/inmobi/media/ads/network/common/model/MetaInfo;->getOmsdkInfo()Lcom/inmobi/media/ads/network/common/model/OmSdkInfo;

    move-result-object v1

    goto :goto_1

    :cond_5
    move-object v1, v4

    :goto_1
    if-eqz v1, :cond_6

    .line 17
    invoke-virtual {v1}, Lcom/inmobi/media/ads/network/common/model/OmSdkInfo;->getOmidEnabled()Z

    move-result v9

    if-ne v9, v8, :cond_6

    move v9, v8

    goto :goto_2

    :cond_6
    move v9, v6

    .line 18
    :goto_2
    iget-object v10, v0, Lcom/inmobi/media/xf;->a:Lcom/inmobi/media/st;

    .line 19
    iget-object v10, v10, Lcom/inmobi/media/st;->a:Lcom/inmobi/media/e0;

    .line 20
    iget-object v10, v10, Lcom/inmobi/media/e0;->b:Lcom/inmobi/media/n0;

    .line 21
    iget-object v10, v10, Lcom/inmobi/media/n0;->a:Lcom/inmobi/media/v3;

    .line 22
    iget-object v10, v10, Lcom/inmobi/media/v3;->b:Lcom/inmobi/media/core/config/models/AdConfig;

    .line 23
    invoke-virtual {v10}, Lcom/inmobi/media/core/config/models/AdConfig;->getViewability()Lcom/inmobi/media/core/config/models/AdConfig$ViewabilityConfig;

    move-result-object v10

    invoke-virtual {v10}, Lcom/inmobi/media/core/config/models/AdConfig$ViewabilityConfig;->getOmidConfig()Lcom/inmobi/media/core/config/models/AdConfig$OmidConfig;

    move-result-object v10

    invoke-virtual {v10}, Lcom/inmobi/media/core/config/models/AdConfig$OmidConfig;->getOmidEnabled()Z

    move-result v10

    if-eqz v9, :cond_f

    if-nez v10, :cond_7

    goto/16 :goto_9

    .line 30
    :cond_7
    sget-object v9, Lcom/inmobi/media/gz;->a:Lcom/inmobi/media/gz;

    move-object/from16 v9, p1

    iput-object v9, v2, Lcom/inmobi/media/wf;->a:Ljava/util/List;

    iput-object v1, v2, Lcom/inmobi/media/wf;->b:Lcom/inmobi/media/ads/network/common/model/OmSdkInfo;

    iput v8, v2, Lcom/inmobi/media/wf;->e:I

    .line 31
    sget-object v10, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-nez v10, :cond_8

    move-object v2, v5

    goto :goto_3

    .line 33
    :cond_8
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v11

    new-instance v12, Lcom/inmobi/media/ez;

    invoke-direct {v12, v10, v4}, Lcom/inmobi/media/ez;-><init>(Landroid/content/Context;Lkotlin/coroutines/Continuation;)V

    invoke-static {v11, v12, v2}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    :goto_3
    if-ne v2, v3, :cond_9

    return-object v3

    :cond_9
    move-object v3, v1

    move-object v1, v2

    move-object v11, v9

    .line 34
    :goto_4
    move-object v10, v1

    check-cast v10, Ljava/lang/String;

    .line 50
    iget-object v1, v0, Lcom/inmobi/media/xf;->a:Lcom/inmobi/media/st;

    .line 51
    iget-object v1, v1, Lcom/inmobi/media/st;->a:Lcom/inmobi/media/e0;

    .line 52
    iget-object v2, v1, Lcom/inmobi/media/e0;->b:Lcom/inmobi/media/n0;

    .line 53
    iget-object v2, v2, Lcom/inmobi/media/n0;->a:Lcom/inmobi/media/v3;

    .line 54
    iget-object v2, v2, Lcom/inmobi/media/v3;->a:Lcom/inmobi/media/t20;

    .line 55
    iget-object v13, v2, Lcom/inmobi/media/t20;->f:Ljava/lang/String;

    .line 56
    iget-object v1, v1, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 57
    iget-object v1, v1, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    if-eqz v1, :cond_a

    .line 58
    const-string v2, "OM-SDK Session Initialize Called"

    invoke-virtual {v1, v7, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 59
    :cond_a
    iget-object v9, v0, Lcom/inmobi/media/xf;->b:Lcom/inmobi/media/k3;

    if-eqz v3, :cond_b

    .line 62
    invoke-virtual {v3}, Lcom/inmobi/media/ads/network/common/model/OmSdkInfo;->getMacros()Ljava/util/HashMap;

    move-result-object v1

    if-eqz v1, :cond_b

    goto :goto_5

    :cond_b
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v1

    :goto_5
    move-object v12, v1

    if-eqz v3, :cond_d

    .line 64
    invoke-virtual {v3}, Lcom/inmobi/media/ads/network/common/model/OmSdkInfo;->getCustomReferenceData()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_c

    goto :goto_6

    :cond_c
    move-object v14, v1

    goto :goto_7

    :cond_d
    :goto_6
    move-object v14, v5

    :goto_7
    if-eqz v3, :cond_e

    .line 65
    invoke-virtual {v3}, Lcom/inmobi/media/ads/network/common/model/OmSdkInfo;->getIsolateVerificationScripts()Z

    move-result v1

    if-ne v1, v8, :cond_e

    move v15, v8

    goto :goto_8

    :cond_e
    move v15, v6

    .line 66
    :goto_8
    invoke-virtual/range {v9 .. v15}, Lcom/inmobi/media/k3;->a(Ljava/lang/String;Ljava/util/List;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 74
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    .line 75
    :cond_f
    :goto_9
    iget-object v1, v0, Lcom/inmobi/media/xf;->a:Lcom/inmobi/media/st;

    .line 76
    iget-object v1, v1, Lcom/inmobi/media/st;->a:Lcom/inmobi/media/e0;

    .line 77
    iget-object v1, v1, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 78
    iget-object v1, v1, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    if-eqz v1, :cond_10

    .line 79
    const-string v2, "OMID is not enabled"

    invoke-virtual {v1, v7, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 80
    :cond_10
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1
.end method

.method public abstract a(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end method
