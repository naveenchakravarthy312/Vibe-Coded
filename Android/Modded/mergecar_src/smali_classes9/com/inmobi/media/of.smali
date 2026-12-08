.class public abstract Lcom/inmobi/media/of;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# static fields
.field public static final a:Lkotlin/Lazy;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lcom/inmobi/media/of$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/inmobi/media/of$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    sput-object v0, Lcom/inmobi/media/of;->a:Lkotlin/Lazy;

    return-void
.end method

.method public static final a()Lkotlinx/coroutines/CoroutineScope;
    .locals 3

    .line 1
    new-instance v0, Lcom/inmobi/media/om;

    .line 2
    const-string v1, "of"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/inmobi/media/om;-><init>(Ljava/lang/String;Z)V

    .line 3
    invoke-static {v0}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0}, Lkotlinx/coroutines/ExecutorsKt;->from(Ljava/util/concurrent/ExecutorService;)Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    move-result-object v0

    invoke-static {v0}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    return-object v0
.end method

.method public static a(Lcom/inmobi/media/df;Ljava/lang/String;IIJLcom/inmobi/media/kf0;Lcom/inmobi/media/lf;Z)V
    .locals 15

    move-object/from16 v6, p1

    move/from16 v7, p2

    move/from16 v4, p3

    .line 4
    invoke-static {}, Lcom/inmobi/media/hy;->a()Lcom/inmobi/media/ze;

    move-result-object v0

    if-nez v0, :cond_4

    .line 5
    sget-object v0, Lcom/inmobi/media/k80;->e:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_2

    :cond_0
    if-eqz v6, :cond_3

    .line 6
    new-instance v0, Lcom/inmobi/media/mf;

    .line 7
    iget-object v1, p0, Lcom/inmobi/media/df;->b:Ljava/lang/String;

    sub-int v2, v7, v4

    .line 8
    invoke-direct {v0, v6, v1, v2}, Lcom/inmobi/media/mf;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    .line 12
    invoke-virtual {v0}, Lcom/inmobi/media/jm;->a()Lcom/inmobi/media/ay;

    move-result-object v3

    if-eqz p8, :cond_1

    if-eq v4, v7, :cond_2

    int-to-double v0, v2

    const-wide/high16 v8, 0x4000000000000000L    # 2.0

    .line 16
    invoke-static {v8, v9, v0, v1}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    double-to-long v0, v0

    mul-long v0, v0, p4

    goto :goto_0

    :cond_1
    if-eq v4, v7, :cond_2

    move-wide/from16 v1, p4

    goto :goto_1

    :cond_2
    const-wide/16 v0, 0x0

    :goto_0
    move-wide v1, v0

    .line 17
    :goto_1
    sget-object v0, Lcom/inmobi/media/of;->a:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    move-object v14, v0

    check-cast v14, Lkotlinx/coroutines/CoroutineScope;

    .line 18
    new-instance v0, Lcom/inmobi/media/nf;

    const/4 v13, 0x0

    move-object v5, p0

    move-wide/from16 v8, p4

    move-object/from16 v10, p6

    move-object/from16 v11, p7

    move/from16 v12, p8

    invoke-direct/range {v0 .. v13}, Lcom/inmobi/media/nf;-><init>(JLcom/inmobi/media/ay;ILcom/inmobi/media/df;Ljava/lang/String;IJLcom/inmobi/media/kf0;Lcom/inmobi/media/lf;ZLkotlin/coroutines/Continuation;)V

    const/4 p0, 0x3

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move/from16 p4, p0

    move-object/from16 p3, v0

    move-object/from16 p5, v1

    move-object/from16 p1, v2

    move-object/from16 p2, v3

    move-object p0, v14

    invoke-static/range {p0 .. p5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_3
    return-void

    :cond_4
    :goto_2
    move-object/from16 v11, p7

    .line 19
    new-instance v0, Lcom/inmobi/media/gf;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, v11, v2}, Lcom/inmobi/media/gf;-><init>(Lcom/inmobi/media/df;ZLcom/inmobi/media/lf;Lkotlin/coroutines/Continuation;)V

    const/4 v3, 0x1

    invoke-static {v2, v0, v3, v2}, Lkotlinx/coroutines/BuildersKt;->runBlocking$default(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Ljava/lang/Object;

    .line 24
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v11, v3, v4}, Lcom/inmobi/media/lf;->a(J)V

    .line 25
    iget-object v0, v11, Lcom/inmobi/media/lf;->d:Lcom/inmobi/media/e60;

    if-eqz v0, :cond_5

    .line 26
    iget-object p0, p0, Lcom/inmobi/media/df;->a:Ljava/util/ArrayList;

    .line 27
    sget-object v0, Lcom/inmobi/media/le0;->c:Ljava/lang/Integer;

    if-eqz v0, :cond_5

    .line 28
    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    .line 29
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_5

    .line 30
    sput-object v2, Lcom/inmobi/media/le0;->c:Ljava/lang/Integer;

    .line 31
    :cond_5
    iget-object p0, v11, Lcom/inmobi/media/lf;->e:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method
