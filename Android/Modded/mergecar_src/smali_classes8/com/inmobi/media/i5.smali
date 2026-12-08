.class public final Lcom/inmobi/media/i5;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic a:Lcom/inmobi/media/j5;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/j5;Lkotlin/coroutines/Continuation;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/i5;->a:Lcom/inmobi/media/j5;

    const/4 p1, 0x1

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    .line 1
    new-instance v0, Lcom/inmobi/media/i5;

    iget-object v1, p0, Lcom/inmobi/media/i5;->a:Lcom/inmobi/media/j5;

    invoke-direct {v0, v1, p1}, Lcom/inmobi/media/i5;-><init>(Lcom/inmobi/media/j5;Lkotlin/coroutines/Continuation;)V

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    check-cast p1, Lkotlin/coroutines/Continuation;

    .line 1
    new-instance v0, Lcom/inmobi/media/i5;

    iget-object v1, p0, Lcom/inmobi/media/i5;->a:Lcom/inmobi/media/j5;

    invoke-direct {v0, v1, p1}, Lcom/inmobi/media/i5;-><init>(Lcom/inmobi/media/j5;Lkotlin/coroutines/Continuation;)V

    .line 2
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, p1}, Lcom/inmobi/media/i5;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 21

    move-object/from16 v1, p0

    const-string v2, "exitReasonTimestamp"

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 4
    :try_start_0
    iget-object v0, v1, Lcom/inmobi/media/i5;->a:Lcom/inmobi/media/j5;

    .line 5
    iget-object v3, v0, Lcom/inmobi/media/j5;->f:Landroid/app/ActivityManager;

    .line 6
    iget-object v0, v0, Lcom/inmobi/media/j5;->b:Landroid/content/Context;

    .line 7
    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const/16 v4, 0xa

    const/4 v5, 0x0

    invoke-virtual {v3, v0, v5, v4}, Landroid/app/ActivityManager;->getHistoricalProcessExitReasons(Ljava/lang/String;II)Ljava/util/List;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    iget-object v3, v1, Lcom/inmobi/media/i5;->a:Lcom/inmobi/media/j5;

    .line 9
    iget-object v3, v3, Lcom/inmobi/media/j5;->g:Lcom/inmobi/media/lp;

    .line 10
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 11
    iget-object v3, v3, Lcom/inmobi/media/lp;->a:Landroid/content/SharedPreferences;

    const-wide/16 v6, 0x0

    invoke-interface {v3, v2, v6, v7}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v3

    .line 12
    iget-object v6, v1, Lcom/inmobi/media/i5;->a:Lcom/inmobi/media/j5;

    .line 67
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    move-wide v8, v3

    :cond_0
    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Landroid/app/ApplicationExitInfo;

    .line 68
    invoke-virtual {v10}, Landroid/app/ApplicationExitInfo;->getTimestamp()J

    move-result-wide v11
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    cmp-long v0, v11, v3

    if-lez v0, :cond_0

    const/4 v11, 0x0

    .line 70
    :try_start_1
    new-instance v0, Lcom/inmobi/media/k5;

    .line 71
    invoke-virtual {v10}, Landroid/app/ApplicationExitInfo;->getReason()I

    move-result v12

    .line 72
    invoke-virtual {v10}, Landroid/app/ApplicationExitInfo;->getDescription()Ljava/lang/String;

    move-result-object v13

    .line 73
    invoke-virtual {v10}, Landroid/app/ApplicationExitInfo;->getTraceInputStream()Ljava/io/InputStream;

    move-result-object v14

    if-eqz v14, :cond_1

    invoke-static {v14}, Lokio/Okio;->source(Ljava/io/InputStream;)Lokio/Source;

    move-result-object v14

    if-eqz v14, :cond_1

    invoke-static {v14}, Lokio/Okio;->buffer(Lokio/Source;)Lokio/BufferedSource;

    move-result-object v14

    goto :goto_1

    :cond_1
    move-object v14, v11

    .line 74
    :goto_1
    iget v15, v6, Lcom/inmobi/media/j5;->d:I

    .line 75
    invoke-static {v14, v15}, Lcom/inmobi/media/ba;->a(Lokio/BufferedSource;I)Ljava/lang/String;

    move-result-object v14

    .line 76
    invoke-direct {v0, v13, v12, v14}, Lcom/inmobi/media/k5;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    .line 77
    :try_start_2
    iget-object v12, v6, Lcom/inmobi/media/j5;->e:Ljava/lang/String;

    .line 78
    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v12

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "Unexpected error processing exit info: "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 79
    new-instance v12, Lcom/inmobi/media/k5;

    .line 80
    invoke-virtual {v10}, Landroid/app/ApplicationExitInfo;->getReason()I

    move-result v13

    .line 81
    invoke-virtual {v10}, Landroid/app/ApplicationExitInfo;->getDescription()Ljava/lang/String;

    move-result-object v14

    .line 82
    invoke-static {v0}, Lkotlin/ExceptionsKt;->stackTraceToString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    .line 83
    invoke-direct {v12, v14, v13, v0}, Lcom/inmobi/media/k5;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    move-object v0, v12

    .line 84
    :goto_2
    iget-wide v12, v6, Lcom/inmobi/media/j5;->c:J

    .line 85
    new-instance v14, Lcom/inmobi/media/h5;

    invoke-direct {v14, v6, v0, v11}, Lcom/inmobi/media/h5;-><init>(Lcom/inmobi/media/j5;Lcom/inmobi/media/k5;Lkotlin/coroutines/Continuation;)V

    .line 86
    sget-object v15, Lcom/inmobi/media/sg0;->a:Lkotlinx/coroutines/CoroutineScope;

    new-instance v0, Lcom/inmobi/media/pg0;

    invoke-direct {v0, v12, v13, v11, v14}, Lcom/inmobi/media/pg0;-><init>(JLkotlin/coroutines/Continuation;Lkotlin/jvm/functions/Function1;)V

    const/16 v19, 0x3

    const/16 v20, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    move-object/from16 v18, v0

    invoke-static/range {v15 .. v20}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 87
    invoke-virtual {v10}, Landroid/app/ApplicationExitInfo;->getTimestamp()J

    move-result-wide v11

    cmp-long v0, v11, v8

    if-lez v0, :cond_0

    .line 88
    invoke-virtual {v10}, Landroid/app/ApplicationExitInfo;->getTimestamp()J

    move-result-wide v8

    goto/16 :goto_0

    .line 92
    :cond_2
    iget-object v0, v1, Lcom/inmobi/media/i5;->a:Lcom/inmobi/media/j5;

    .line 93
    iget-object v0, v0, Lcom/inmobi/media/j5;->g:Lcom/inmobi/media/lp;

    .line 95
    invoke-virtual {v0, v2, v8, v9, v5}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;JZ)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_3

    :catch_1
    move-exception v0

    .line 96
    iget-object v2, v1, Lcom/inmobi/media/i5;->a:Lcom/inmobi/media/j5;

    .line 97
    iget-object v2, v2, Lcom/inmobi/media/j5;->e:Ljava/lang/String;

    .line 98
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Error fetching historical exit reasons: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 100
    :goto_3
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method
