.class public final Lcom/inmobi/media/sp;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lcom/inmobi/media/c00;


# instance fields
.field public a:Lcom/inmobi/media/core/config/models/CrashConfig;

.field public b:Lcom/inmobi/media/lf;

.field public final c:Lcom/inmobi/media/en;

.field public final d:Lkotlin/jvm/functions/Function1;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/core/config/models/CrashConfig;)V
    .locals 1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/inmobi/media/sp;->a:Lcom/inmobi/media/core/config/models/CrashConfig;

    .line 6
    new-instance v0, Lcom/inmobi/media/en;

    invoke-direct {v0, p1}, Lcom/inmobi/media/en;-><init>(Lcom/inmobi/media/core/config/models/CrashConfig;)V

    iput-object v0, p0, Lcom/inmobi/media/sp;->c:Lcom/inmobi/media/en;

    .line 8
    new-instance p1, Lcom/inmobi/media/sp$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/inmobi/media/sp$$ExternalSyntheticLambda0;-><init>(Lcom/inmobi/media/sp;)V

    iput-object p1, p0, Lcom/inmobi/media/sp;->d:Lkotlin/jvm/functions/Function1;

    return-void
.end method

.method public static final a(Lcom/inmobi/media/sp;Lcom/inmobi/media/dn;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;
    .locals 13

    .line 19
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 20
    instance-of v0, p2, Lcom/inmobi/media/np;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lcom/inmobi/media/np;

    iget v1, v0, Lcom/inmobi/media/np;->d:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/inmobi/media/np;->d:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/inmobi/media/np;

    invoke-direct {v0, p0, p2}, Lcom/inmobi/media/np;-><init>(Lcom/inmobi/media/sp;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)V

    :goto_0
    iget-object p2, v0, Lcom/inmobi/media/np;->b:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 137
    iget v2, v0, Lcom/inmobi/media/np;->d:I

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x4

    const/4 v6, 0x1

    if-eqz v2, :cond_5

    if-eq v2, v6, :cond_4

    if-eq v2, v4, :cond_3

    if-eq v2, v3, :cond_2

    if-ne v2, v5, :cond_1

    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_7

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    iget-object p0, v0, Lcom/inmobi/media/np;->a:Lcom/inmobi/media/dn;

    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_3

    :cond_3
    iget-object p1, v0, Lcom/inmobi/media/np;->a:Lcom/inmobi/media/dn;

    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_2

    :cond_4
    iget-object p1, v0, Lcom/inmobi/media/np;->a:Lcom/inmobi/media/dn;

    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    :cond_5
    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 139
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    iget-object p2, p0, Lcom/inmobi/media/sp;->a:Lcom/inmobi/media/core/config/models/CrashConfig;

    invoke-virtual {p2}, Lcom/inmobi/media/core/config/models/CrashConfig;->getEventTTL()J

    move-result-wide v9

    const-wide/16 v11, 0x3e8

    mul-long/2addr v9, v11

    sub-long/2addr v7, v9

    .line 140
    sget-object p2, Lcom/inmobi/media/cn;->a:Lkotlin/Lazy;

    invoke-interface {p2}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/inmobi/media/an;

    .line 141
    iput-object p1, v0, Lcom/inmobi/media/np;->a:Lcom/inmobi/media/dn;

    iput v6, v0, Lcom/inmobi/media/np;->d:I

    invoke-virtual {p2, v7, v8, v0}, Lcom/inmobi/media/cf;->a(JLkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v1, :cond_6

    goto/16 :goto_6

    .line 142
    :cond_6
    :goto_1
    sget-object p2, Lcom/inmobi/media/cn;->a:Lkotlin/Lazy;

    invoke-interface {p2}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/inmobi/media/an;

    .line 143
    iput-object p1, v0, Lcom/inmobi/media/np;->a:Lcom/inmobi/media/dn;

    iput v4, v0, Lcom/inmobi/media/np;->d:I

    invoke-virtual {p2, v0}, Lcom/inmobi/media/cf;->a(Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v1, :cond_7

    goto/16 :goto_6

    :cond_7
    :goto_2
    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    add-int/2addr p2, v6

    .line 144
    iget-object p0, p0, Lcom/inmobi/media/sp;->a:Lcom/inmobi/media/core/config/models/CrashConfig;

    invoke-virtual {p0}, Lcom/inmobi/media/core/config/models/CrashConfig;->getMaxEventsToPersist()I

    move-result p0

    sub-int/2addr p2, p0

    if-lez p2, :cond_8

    .line 145
    sget-object p0, Lcom/inmobi/media/cn;->a:Lkotlin/Lazy;

    invoke-interface {p0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/inmobi/media/an;

    .line 146
    iput-object p1, v0, Lcom/inmobi/media/np;->a:Lcom/inmobi/media/dn;

    iput v3, v0, Lcom/inmobi/media/np;->d:I

    invoke-virtual {p0, p2, v0}, Lcom/inmobi/media/cf;->a(ILkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_8

    goto :goto_6

    :cond_8
    move-object p0, p1

    .line 147
    :goto_3
    sget-object p1, Lcom/inmobi/media/cn;->a:Lkotlin/Lazy;

    invoke-interface {p1}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/inmobi/media/an;

    const/4 p2, 0x0

    .line 148
    iput-object p2, v0, Lcom/inmobi/media/np;->a:Lcom/inmobi/media/dn;

    iput v5, v0, Lcom/inmobi/media/np;->d:I

    .line 149
    iget-object v2, p1, Lcom/inmobi/media/cf;->b:Lcom/inmobi/media/ul;

    iget-object p1, p1, Lcom/inmobi/media/cf;->a:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 150
    new-instance v3, Landroid/content/ContentValues;

    invoke-direct {v3}, Landroid/content/ContentValues;-><init>()V

    .line 151
    iget-object v4, p0, Lcom/inmobi/media/dn;->e:Ljava/lang/String;

    const-string v6, "eventId"

    invoke-virtual {v3, v6, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 152
    iget-object v4, p0, Lcom/inmobi/media/dn;->f:Ljava/lang/String;

    const-string v6, "componentType"

    invoke-virtual {v3, v6, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 153
    iget-object v4, p0, Lcom/inmobi/media/b7;->a:Ljava/lang/String;

    .line 154
    const-string v6, "eventType"

    invoke-virtual {v3, v6, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 155
    invoke-virtual {p0}, Lcom/inmobi/media/b7;->a()Ljava/lang/String;

    move-result-object v4

    const-string v6, "payload"

    invoke-virtual {v3, v6, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 156
    iget-wide v6, p0, Lcom/inmobi/media/b7;->c:J

    .line 157
    invoke-static {v6, v7}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p0

    const-string v4, "ts"

    invoke-virtual {v3, v4, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 158
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 159
    new-instance p0, Lcom/inmobi/media/rl;

    invoke-direct {p0, p1, v3, v5, p2}, Lcom/inmobi/media/rl;-><init>(Ljava/lang/String;Landroid/content/ContentValues;ILkotlin/coroutines/Continuation;)V

    .line 160
    new-instance p1, Lcom/inmobi/media/tl;

    invoke-direct {p1, v2, p0, p2}, Lcom/inmobi/media/tl;-><init>(Lcom/inmobi/media/ul;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)V

    invoke-virtual {v2, p1, v0}, Lcom/inmobi/media/ul;->a(Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    .line 161
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_9

    goto :goto_4

    :cond_9
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 162
    :goto_4
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_a

    goto :goto_5

    :cond_a
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    :goto_5
    if-ne p0, v1, :cond_b

    :goto_6
    return-object v1

    .line 163
    :cond_b
    :goto_7
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final a(Lcom/inmobi/media/sp;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;
    .locals 4

    .line 164
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 165
    instance-of v0, p1, Lcom/inmobi/media/qp;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lcom/inmobi/media/qp;

    iget v1, v0, Lcom/inmobi/media/qp;->c:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/inmobi/media/qp;->c:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/inmobi/media/qp;

    invoke-direct {v0, p0, p1}, Lcom/inmobi/media/qp;-><init>(Lcom/inmobi/media/sp;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)V

    :goto_0
    iget-object p1, v0, Lcom/inmobi/media/qp;->a:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 340
    iget v2, v0, Lcom/inmobi/media/qp;->c:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 341
    sget-object p1, Lcom/inmobi/media/cn;->a:Lkotlin/Lazy;

    invoke-interface {p1}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/inmobi/media/an;

    .line 342
    iput v3, v0, Lcom/inmobi/media/qp;->c:I

    invoke-virtual {p1, v0}, Lcom/inmobi/media/cf;->a(Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_3

    return-object v1

    :cond_3
    :goto_1
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    if-lez p1, :cond_4

    .line 343
    invoke-virtual {p0}, Lcom/inmobi/media/sp;->a()V

    .line 345
    :cond_4
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final a(Lcom/inmobi/media/sp;Lcom/inmobi/media/b8;)Lkotlin/Unit;
    .locals 4

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget v0, p1, Lcom/inmobi/media/b8;->a:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eq v0, v2, :cond_0

    const/4 v3, 0x2

    if-eq v0, v3, :cond_0

    packed-switch v0, :pswitch_data_0

    .line 2
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "unwanted event received - "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    goto :goto_0

    .line 3
    :pswitch_0
    iget-object v0, p1, Lcom/inmobi/media/b8;->c:Ljava/util/Map;

    if-eqz v0, :cond_3

    .line 4
    const-string v3, "data"

    invoke-interface {v0, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-ne v0, v2, :cond_3

    .line 5
    iget-object p1, p1, Lcom/inmobi/media/b8;->c:Ljava/util/Map;

    .line 6
    invoke-interface {p1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast p1, Lcom/inmobi/media/dn;

    .line 7
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    new-instance v0, Lcom/inmobi/media/rp;

    invoke-direct {v0, p0, p1, v1}, Lcom/inmobi/media/rp;-><init>(Lcom/inmobi/media/sp;Lcom/inmobi/media/dn;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0}, Lcom/inmobi/media/sg0;->a(Lkotlin/jvm/functions/Function1;)V

    goto :goto_0

    .line 9
    :cond_0
    iget-object p1, p0, Lcom/inmobi/media/sp;->b:Lcom/inmobi/media/lf;

    if-eqz p1, :cond_2

    .line 10
    iget-object v0, p1, Lcom/inmobi/media/lf;->e:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 11
    iget-object v0, p1, Lcom/inmobi/media/lf;->f:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 12
    iget-object v0, p1, Lcom/inmobi/media/lf;->i:Lkotlinx/coroutines/Job;

    if-eqz v0, :cond_1

    invoke-static {v0, v1, v2, v1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 13
    :cond_1
    iput-object v1, p1, Lcom/inmobi/media/lf;->i:Lkotlinx/coroutines/Job;

    .line 14
    iput-object v1, p1, Lcom/inmobi/media/lf;->h:Lcom/inmobi/media/bf;

    .line 15
    :cond_2
    iput-object v1, p0, Lcom/inmobi/media/sp;->b:Lcom/inmobi/media/lf;

    .line 16
    sget-object p1, Lcom/inmobi/media/k80;->g:Lkotlin/Lazy;

    invoke-interface {p1}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/inmobi/media/lt;

    .line 17
    iget-object p0, p0, Lcom/inmobi/media/sp;->d:Lkotlin/jvm/functions/Function1;

    const-string v0, "IncidentReporting"

    invoke-virtual {p1, v0, p0}, Lcom/inmobi/media/lt;->a(Ljava/lang/String;Lkotlin/jvm/functions/Function1;)V

    .line 18
    :cond_3
    :goto_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x96
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public final a(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 16

    const-string v0, "crash"

    .line 357
    sget-object v1, Lcom/inmobi/media/ud;->a:Lcom/inmobi/media/ud;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lcom/inmobi/media/ud;->n()I

    move-result v1

    move-object/from16 v2, p0

    .line 359
    iget-object v3, v2, Lcom/inmobi/media/sp;->a:Lcom/inmobi/media/core/config/models/CrashConfig;

    const/4 v4, 0x1

    if-eqz v1, :cond_1

    if-eq v1, v4, :cond_0

    .line 360
    invoke-virtual {v3}, Lcom/inmobi/media/core/config/models/CrashConfig;->getMobileConfig()Lcom/inmobi/media/gy$a;

    move-result-object v1

    invoke-virtual {v1}, Lcom/inmobi/media/gy$a;->a()I

    move-result v1

    goto :goto_0

    .line 361
    :cond_0
    invoke-virtual {v3}, Lcom/inmobi/media/core/config/models/CrashConfig;->getWifiConfig()Lcom/inmobi/media/gy$a;

    move-result-object v1

    invoke-virtual {v1}, Lcom/inmobi/media/gy$a;->a()I

    move-result v1

    goto :goto_0

    .line 362
    :cond_1
    invoke-virtual {v3}, Lcom/inmobi/media/core/config/models/CrashConfig;->getMobileConfig()Lcom/inmobi/media/gy$a;

    move-result-object v1

    invoke-virtual {v1}, Lcom/inmobi/media/gy$a;->a()I

    move-result v1

    .line 365
    :goto_0
    new-instance v3, Lcom/inmobi/media/mp;

    const/4 v5, 0x0

    invoke-direct {v3, v1, v5}, Lcom/inmobi/media/mp;-><init>(ILkotlin/coroutines/Continuation;)V

    invoke-static {v5, v3, v4, v5}, Lkotlinx/coroutines/BuildersKt;->runBlocking$default(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 368
    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_c

    .line 369
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 370
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_2

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/inmobi/media/dn;

    .line 371
    iget v7, v7, Lcom/inmobi/media/b7;->d:I

    .line 372
    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 373
    :cond_2
    :try_start_0
    new-instance v6, Ljava/util/HashMap;

    sget-object v7, Lcom/inmobi/media/ud;->a:Lcom/inmobi/media/ud;

    const/4 v8, 0x0

    invoke-virtual {v7, v8}, Lcom/inmobi/media/ud;->a(Z)Ljava/util/HashMap;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    .line 374
    const-string v7, "im-accid"

    .line 375
    sget-object v9, Lcom/inmobi/media/k80;->d:Ljava/lang/String;

    .line 376
    invoke-virtual {v6, v7, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 377
    const-string v7, "version"

    const-string v9, "2.0.0"

    invoke-virtual {v6, v7, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 378
    const-string v7, "component"

    invoke-virtual {v6, v7, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 379
    const-string v7, "mk-version"

    invoke-static {}, Lcom/inmobi/media/l80;->a()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v7, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 380
    sget-object v7, Lcom/inmobi/media/l5;->f:Ljava/util/HashMap;

    .line 381
    invoke-virtual {v6, v7}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    .line 382
    const-string v7, "tp"

    .line 383
    sget-object v9, Lcom/inmobi/media/l80;->b:Ljava/lang/String;

    .line 384
    invoke-virtual {v6, v7, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 385
    const-string v7, "tpVer"

    .line 386
    sget-object v9, Lcom/inmobi/media/l80;->a:Ljava/lang/String;

    if-nez v9, :cond_3

    .line 387
    const-string v9, ""

    :cond_3
    invoke-virtual {v6, v7, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 388
    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7, v6}, Lorg/json/JSONObject;-><init>(Ljava/util/Map;)V

    .line 389
    new-instance v6, Lorg/json/JSONArray;

    invoke-direct {v6}, Lorg/json/JSONArray;-><init>()V

    .line 390
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/inmobi/media/dn;

    .line 391
    new-instance v10, Lorg/json/JSONObject;

    invoke-direct {v10}, Lorg/json/JSONObject;-><init>()V

    .line 392
    const-string v11, "eventId"

    .line 393
    iget-object v12, v9, Lcom/inmobi/media/dn;->e:Ljava/lang/String;

    .line 394
    invoke-virtual {v10, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 395
    const-string v11, "eventType"

    .line 396
    iget-object v12, v9, Lcom/inmobi/media/b7;->a:Ljava/lang/String;

    .line 397
    invoke-virtual {v10, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 398
    invoke-virtual {v9}, Lcom/inmobi/media/b7;->a()Ljava/lang/String;

    move-result-object v11

    .line 438
    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v12

    sub-int/2addr v12, v4

    move v13, v8

    move v14, v13

    :goto_3
    if-gt v13, v12, :cond_9

    if-nez v14, :cond_4

    move v15, v13

    goto :goto_4

    :cond_4
    move v15, v12

    .line 443
    :goto_4
    invoke-virtual {v11, v15}, Ljava/lang/String;->charAt(I)C

    move-result v15

    const/16 v4, 0x20

    .line 444
    invoke-static {v15, v4}, Lkotlin/jvm/internal/Intrinsics;->compare(II)I

    move-result v4

    if-gtz v4, :cond_5

    const/4 v4, 0x1

    goto :goto_5

    :cond_5
    move v4, v8

    :goto_5
    if-nez v14, :cond_7

    if-nez v4, :cond_6

    const/4 v4, 0x1

    const/4 v14, 0x1

    goto :goto_3

    :cond_6
    add-int/lit8 v13, v13, 0x1

    goto :goto_6

    :cond_7
    if-nez v4, :cond_8

    goto :goto_7

    :cond_8
    add-int/lit8 v12, v12, -0x1

    :goto_6
    const/4 v4, 0x1

    goto :goto_3

    :cond_9
    :goto_7
    add-int/lit8 v12, v12, 0x1

    .line 504
    invoke-virtual {v11, v13, v12}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v4

    .line 505
    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    .line 506
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_a

    .line 507
    const-string v4, "crash_report"

    invoke-virtual {v9}, Lcom/inmobi/media/b7;->a()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v4, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 509
    :cond_a
    const-string v4, "ts"

    .line 510
    iget-wide v11, v9, Lcom/inmobi/media/b7;->c:J

    .line 511
    invoke-virtual {v10, v4, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 512
    invoke-virtual {v6, v10}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    const/4 v4, 0x1

    goto :goto_2

    .line 514
    :cond_b
    invoke-virtual {v7, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 515
    invoke-virtual {v7}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_8

    :catch_0
    move-object v0, v5

    :goto_8
    if-eqz v0, :cond_c

    .line 516
    new-instance v5, Lcom/inmobi/media/df;

    invoke-direct {v5, v0, v3}, Lcom/inmobi/media/df;-><init>(Ljava/lang/String;Ljava/util/ArrayList;)V

    :cond_c
    return-object v5
.end method

.method public final a()V
    .locals 8

    .line 346
    iget-object v0, p0, Lcom/inmobi/media/sp;->a:Lcom/inmobi/media/core/config/models/CrashConfig;

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/CrashConfig;->getEventConfig()Lcom/inmobi/media/bf;

    move-result-object v0

    .line 347
    iget-object v1, p0, Lcom/inmobi/media/sp;->a:Lcom/inmobi/media/core/config/models/CrashConfig;

    invoke-virtual {v1}, Lcom/inmobi/media/core/config/models/CrashConfig;->getUrl()Ljava/lang/String;

    move-result-object v1

    .line 348
    iput-object v1, v0, Lcom/inmobi/media/bf;->k:Ljava/lang/String;

    .line 349
    iget-object v1, p0, Lcom/inmobi/media/sp;->b:Lcom/inmobi/media/lf;

    if-eqz v1, :cond_0

    .line 350
    iput-object v0, v1, Lcom/inmobi/media/lf;->h:Lcom/inmobi/media/bf;

    move-object v5, p0

    goto :goto_0

    .line 351
    :cond_0
    new-instance v2, Lcom/inmobi/media/lf;

    .line 352
    sget-object v0, Lcom/inmobi/media/cn;->a:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lcom/inmobi/media/an;

    .line 353
    iget-object v0, p0, Lcom/inmobi/media/sp;->a:Lcom/inmobi/media/core/config/models/CrashConfig;

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/CrashConfig;->getEventConfig()Lcom/inmobi/media/bf;

    move-result-object v6

    .line 354
    const-string v3, "crash"

    const/4 v7, 0x0

    move-object v5, p0

    invoke-direct/range {v2 .. v7}, Lcom/inmobi/media/lf;-><init>(Ljava/lang/String;Lcom/inmobi/media/cf;Lcom/inmobi/media/c00;Lcom/inmobi/media/bf;Lcom/inmobi/media/ge0;)V

    .line 355
    iput-object v2, v5, Lcom/inmobi/media/sp;->b:Lcom/inmobi/media/lf;

    .line 356
    :goto_0
    iget-object v0, v5, Lcom/inmobi/media/sp;->b:Lcom/inmobi/media/lf;

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/inmobi/media/lf;->a(Z)V

    :cond_1
    return-void
.end method
