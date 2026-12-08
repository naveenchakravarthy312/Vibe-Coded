.class public final Lcom/inmobi/media/n50;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# instance fields
.field public final synthetic a:Lcom/inmobi/media/p50;

.field public final synthetic b:Lkotlinx/coroutines/flow/FlowCollector;

.field public final synthetic c:Lkotlin/jvm/internal/Ref$ObjectRef;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/p50;Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/jvm/internal/Ref$ObjectRef;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/n50;->a:Lcom/inmobi/media/p50;

    iput-object p2, p0, Lcom/inmobi/media/n50;->b:Lkotlinx/coroutines/flow/FlowCollector;

    iput-object p3, p0, Lcom/inmobi/media/n50;->c:Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Lcom/inmobi/media/lb;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 12

    instance-of v0, p2, Lcom/inmobi/media/m50;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lcom/inmobi/media/m50;

    iget v1, v0, Lcom/inmobi/media/m50;->d:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/inmobi/media/m50;->d:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/inmobi/media/m50;

    invoke-direct {v0, p0, p2}, Lcom/inmobi/media/m50;-><init>(Lcom/inmobi/media/n50;Lkotlin/coroutines/Continuation;)V

    :goto_0
    move-object v6, v0

    iget-object p2, v6, Lcom/inmobi/media/m50;->b:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 1
    iget v1, v6, Lcom/inmobi/media/m50;->d:I

    const/4 v8, 0x0

    const/4 v9, 0x2

    const/4 v2, 0x1

    if-eqz v1, :cond_3

    if-eq v1, v2, :cond_2

    if-ne v1, v9, :cond_1

    iget-object p1, v6, Lcom/inmobi/media/m50;->a:Lcom/inmobi/media/lb;

    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_8

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    iget-object p1, v6, Lcom/inmobi/media/m50;->a:Lcom/inmobi/media/lb;

    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_5

    :cond_3
    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 3
    instance-of p2, p1, Lcom/inmobi/media/mb;

    if-eqz p2, :cond_10

    .line 4
    iget-object p2, p0, Lcom/inmobi/media/n50;->a:Lcom/inmobi/media/p50;

    move-object v1, p1

    check-cast v1, Lcom/inmobi/media/mb;

    iput-object p1, v6, Lcom/inmobi/media/m50;->a:Lcom/inmobi/media/lb;

    iput v2, v6, Lcom/inmobi/media/m50;->d:I

    .line 5
    iget v3, v1, Lcom/inmobi/media/mb;->a:I

    const/16 v4, 0xc8

    const-string v5, "update_ts"

    if-ne v3, v4, :cond_7

    .line 6
    iget-object p2, p2, Lcom/inmobi/media/p50;->a:Lcom/inmobi/media/wa;

    .line 7
    iget-object v1, v1, Lcom/inmobi/media/mb;->b:Lcom/inmobi/media/core/config/models/Config;

    .line 8
    iget-object p2, p2, Lcom/inmobi/media/wa;->a:Lcom/inmobi/media/ul;

    .line 9
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 18
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    .line 19
    invoke-virtual {v1}, Lcom/inmobi/media/core/config/models/Config;->toJson()Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "config_value"

    invoke-virtual {v2, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 20
    invoke-virtual {v1}, Lcom/inmobi/media/core/config/models/Config;->getType()Ljava/lang/String;

    move-result-object v3

    const-string v4, "config_type"

    invoke-virtual {v2, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 21
    invoke-virtual {v1}, Lcom/inmobi/media/core/config/models/Config;->getLastUpdateTimeStamp()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v2, v5, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 22
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 23
    new-instance v1, Lcom/inmobi/media/rl;

    const-string v3, "config_db"

    const/4 v4, 0x5

    const/4 v5, 0x0

    invoke-direct {v1, v3, v2, v4, v5}, Lcom/inmobi/media/rl;-><init>(Ljava/lang/String;Landroid/content/ContentValues;ILkotlin/coroutines/Continuation;)V

    .line 24
    new-instance v2, Lcom/inmobi/media/tl;

    invoke-direct {v2, p2, v1, v5}, Lcom/inmobi/media/tl;-><init>(Lcom/inmobi/media/ul;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)V

    invoke-virtual {p2, v2, v6}, Lcom/inmobi/media/ul;->a(Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p2

    .line 25
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    if-ne p2, v1, :cond_4

    goto :goto_1

    :cond_4
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 26
    :goto_1
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    if-ne p2, v1, :cond_5

    goto :goto_2

    :cond_5
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 27
    :goto_2
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    if-ne p2, v1, :cond_6

    goto :goto_4

    :cond_6
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_4

    :cond_7
    const/16 v4, 0x130

    if-ne v3, v4, :cond_a

    .line 29
    iget-object p2, p2, Lcom/inmobi/media/p50;->a:Lcom/inmobi/media/wa;

    .line 30
    iget-object v3, v1, Lcom/inmobi/media/mb;->b:Lcom/inmobi/media/core/config/models/Config;

    .line 31
    invoke-virtual {v3}, Lcom/inmobi/media/core/config/models/Config;->getType()Ljava/lang/String;

    move-result-object v3

    .line 32
    iget-object v1, v1, Lcom/inmobi/media/mb;->b:Lcom/inmobi/media/core/config/models/Config;

    .line 33
    invoke-virtual {v1}, Lcom/inmobi/media/core/config/models/Config;->getLastUpdateTimeStamp()J

    move-result-wide v10

    .line 34
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-object v1, v3

    .line 35
    new-instance v3, Landroid/content/ContentValues;

    invoke-direct {v3}, Landroid/content/ContentValues;-><init>()V

    .line 36
    invoke-static {v10, v11}, Lkotlin/coroutines/jvm/internal/Boxing;->boxLong(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v3, v5, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 39
    iget-object p2, p2, Lcom/inmobi/media/wa;->a:Lcom/inmobi/media/ul;

    .line 43
    new-array v5, v2, [Ljava/lang/String;

    aput-object v1, v5, v8

    .line 44
    const-string v4, "config_type=?"

    const/16 v7, 0x10

    const-string v2, "config_db"

    move-object v1, p2

    invoke-static/range {v1 .. v7}, Lcom/inmobi/media/ul;->a(Lcom/inmobi/media/ul;Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;Lkotlin/coroutines/jvm/internal/ContinuationImpl;I)Ljava/lang/Object;

    move-result-object p2

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    if-ne p2, v1, :cond_8

    goto :goto_3

    :cond_8
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 45
    :goto_3
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    if-ne p2, v1, :cond_9

    goto :goto_4

    :cond_9
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_4

    .line 50
    :cond_a
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    :goto_4
    if-ne p2, v0, :cond_b

    goto :goto_7

    .line 51
    :cond_b
    :goto_5
    move-object p2, p1

    check-cast p2, Lcom/inmobi/media/mb;

    .line 52
    iget-object v1, p2, Lcom/inmobi/media/mb;->b:Lcom/inmobi/media/core/config/models/Config;

    .line 53
    sget-object v2, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-nez v2, :cond_c

    goto :goto_6

    .line 54
    :cond_c
    instance-of v3, v1, Lcom/inmobi/media/core/config/models/RootConfig;

    if-eqz v3, :cond_e

    .line 55
    check-cast v1, Lcom/inmobi/media/core/config/models/RootConfig;

    invoke-virtual {v1}, Lcom/inmobi/media/core/config/models/RootConfig;->getPreInit()Lcom/inmobi/media/core/config/models/RootConfig$PreInit;

    move-result-object v3

    .line 56
    invoke-static {v3}, Lcom/inmobi/media/to;->a(Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v4

    if-nez v4, :cond_d

    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    .line 57
    :cond_d
    sget-object v5, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    const-string v5, "sdk_pre_init_config"

    invoke-static {v2, v5}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object v2

    .line 58
    invoke-virtual {v3}, Lcom/inmobi/media/core/config/models/RootConfig$PreInit;->isEnabled()Z

    move-result v3

    const-string v5, "enabled"

    invoke-static {v2, v5, v3}, Lcom/inmobi/media/lp;->a(Lcom/inmobi/media/lp;Ljava/lang/String;Z)V

    .line 59
    invoke-virtual {v1}, Lcom/inmobi/media/core/config/models/RootConfig;->isAccountIdResetEnabled()Z

    move-result v1

    const-string v3, "account_id_reset_enabled"

    invoke-static {v2, v3, v1}, Lcom/inmobi/media/lp;->a(Lcom/inmobi/media/lp;Ljava/lang/String;Z)V

    .line 60
    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    .line 61
    const-string v3, "pre_init_config"

    invoke-virtual {v2, v3, v1, v8}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 62
    :cond_e
    :goto_6
    iget-object v1, p0, Lcom/inmobi/media/n50;->b:Lkotlinx/coroutines/flow/FlowCollector;

    .line 63
    iget-object p2, p2, Lcom/inmobi/media/mb;->b:Lcom/inmobi/media/core/config/models/Config;

    .line 64
    iput-object p1, v6, Lcom/inmobi/media/m50;->a:Lcom/inmobi/media/lb;

    iput v9, v6, Lcom/inmobi/media/m50;->d:I

    invoke-interface {v1, p2, v6}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v0, :cond_f

    :goto_7
    return-object v0

    .line 66
    :cond_f
    :goto_8
    check-cast p1, Lcom/inmobi/media/mb;

    .line 67
    iget-object p1, p1, Lcom/inmobi/media/mb;->b:Lcom/inmobi/media/core/config/models/Config;

    .line 68
    instance-of p1, p1, Lcom/inmobi/media/core/config/models/RootConfig;

    if-eqz p1, :cond_11

    .line 69
    iget-object p1, p0, Lcom/inmobi/media/n50;->c:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object p2, p0, Lcom/inmobi/media/n50;->a:Lcom/inmobi/media/p50;

    invoke-static {p2}, Lcom/inmobi/media/p50;->a(Lcom/inmobi/media/p50;)Ljava/util/ArrayList;

    move-result-object p2

    iput-object p2, p1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    goto :goto_9

    .line 73
    :cond_10
    instance-of p1, p1, Lcom/inmobi/media/xa;

    if-eqz p1, :cond_12

    .line 77
    :cond_11
    :goto_9
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 78
    :cond_12
    new-instance p1, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p1}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p1
.end method

.method public final bridge synthetic emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lcom/inmobi/media/lb;

    invoke-virtual {p0, p1, p2}, Lcom/inmobi/media/n50;->a(Lcom/inmobi/media/lb;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
