.class public final Lcom/inmobi/media/lm;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public a:I

.field public final synthetic b:Lkotlin/jvm/internal/Ref$ObjectRef;

.field public final synthetic c:Landroid/content/Context;

.field public final synthetic d:Z

.field public final synthetic e:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lkotlin/jvm/internal/Ref$ObjectRef;Landroid/content/Context;ZLjava/lang/String;Lkotlin/coroutines/Continuation;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/lm;->b:Lkotlin/jvm/internal/Ref$ObjectRef;

    iput-object p2, p0, Lcom/inmobi/media/lm;->c:Landroid/content/Context;

    iput-boolean p3, p0, Lcom/inmobi/media/lm;->d:Z

    iput-object p4, p0, Lcom/inmobi/media/lm;->e:Ljava/lang/String;

    const/4 p1, 0x1

    invoke-direct {p0, p1, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method

.method public static final a(Lkotlin/jvm/internal/Ref$ObjectRef;)V
    .locals 2

    .line 1
    sget-object v0, Lcom/inmobi/sdk/InMobiSdk;->INSTANCE:Lcom/inmobi/sdk/InMobiSdk;

    .line 2
    iget-object p0, p0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast p0, Lcom/inmobi/media/qn;

    .line 3
    const-string v1, "SDK could not be initialized; Required dependency could not be found. Please check out documentation and include the required dependency."

    invoke-static {v0, p0, v1}, Lcom/inmobi/sdk/InMobiSdk;->access$onInitCompleted(Lcom/inmobi/sdk/InMobiSdk;Lcom/inmobi/media/qn;Ljava/lang/String;)V

    return-void
.end method

.method public static final b(Lkotlin/jvm/internal/Ref$ObjectRef;)V
    .locals 2

    .line 1
    sget-object v0, Lcom/inmobi/sdk/InMobiSdk;->INSTANCE:Lcom/inmobi/sdk/InMobiSdk;

    .line 2
    iget-object p0, p0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast p0, Lcom/inmobi/media/qn;

    .line 3
    const-string v1, "SDK initialization with a different account ID is not allowed. To use a different account ID, please contact InMobi Customer Support."

    invoke-static {v0, p0, v1}, Lcom/inmobi/sdk/InMobiSdk;->access$onInitCompleted(Lcom/inmobi/sdk/InMobiSdk;Lcom/inmobi/media/qn;Ljava/lang/String;)V

    return-void
.end method

.method public static final c(Lkotlin/jvm/internal/Ref$ObjectRef;)V
    .locals 2

    .line 1
    sget-object v0, Lcom/inmobi/sdk/InMobiSdk;->INSTANCE:Lcom/inmobi/sdk/InMobiSdk;

    iget-object p0, p0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast p0, Lcom/inmobi/media/qn;

    const/4 v1, 0x0

    invoke-static {v0, p0, v1}, Lcom/inmobi/sdk/InMobiSdk;->access$onInitCompleted(Lcom/inmobi/sdk/InMobiSdk;Lcom/inmobi/media/qn;Ljava/lang/String;)V

    return-void
.end method

.method public static final d(Lkotlin/jvm/internal/Ref$ObjectRef;)V
    .locals 2

    .line 1
    sget-object v0, Lcom/inmobi/sdk/InMobiSdk;->INSTANCE:Lcom/inmobi/sdk/InMobiSdk;

    iget-object p0, p0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast p0, Lcom/inmobi/media/qn;

    const-string v1, "SDK could not be initialized; an unexpected error was encountered."

    invoke-static {v0, p0, v1}, Lcom/inmobi/sdk/InMobiSdk;->access$onInitCompleted(Lcom/inmobi/sdk/InMobiSdk;Lcom/inmobi/media/qn;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final create(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 6

    .line 1
    new-instance v0, Lcom/inmobi/media/lm;

    iget-object v1, p0, Lcom/inmobi/media/lm;->b:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v2, p0, Lcom/inmobi/media/lm;->c:Landroid/content/Context;

    iget-boolean v3, p0, Lcom/inmobi/media/lm;->d:Z

    iget-object v4, p0, Lcom/inmobi/media/lm;->e:Ljava/lang/String;

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lcom/inmobi/media/lm;-><init>(Lkotlin/jvm/internal/Ref$ObjectRef;Landroid/content/Context;ZLjava/lang/String;Lkotlin/coroutines/Continuation;)V

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlin/coroutines/Continuation;

    .line 1
    invoke-virtual {p0, p1}, Lcom/inmobi/media/lm;->create(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/inmobi/media/lm;

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, v0}, Lcom/inmobi/media/lm;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 19

    move-object/from16 v0, p0

    const-string v1, "InMobiSdk"

    const-string v2, "android.permission.ACCESS_FINE_LOCATION"

    const-string v3, "android.permission.ACCESS_COARSE_LOCATION"

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    .line 1
    iget v5, v0, Lcom/inmobi/media/lm;->a:I

    const-string v6, "im_accid"

    const-string v7, "coppa_store"

    const/4 v8, 0x3

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x2

    const/4 v12, 0x1

    if-eqz v5, :cond_2

    if-eq v5, v12, :cond_1

    if-ne v5, v11, :cond_0

    :try_start_0
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_5

    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    :try_start_1
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto/16 :goto_3

    :cond_2
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 3
    :try_start_2
    sget-object v5, Lcom/inmobi/media/ig0;->a:Lcom/inmobi/media/ig0;

    invoke-static {}, Lcom/inmobi/media/ig0;->b()Z

    move-result v13
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 13
    iget-object v14, v0, Lcom/inmobi/media/lm;->b:Lkotlin/jvm/internal/Ref$ObjectRef;

    if-nez v13, :cond_3

    .line 14
    :try_start_3
    new-instance v1, Lcom/inmobi/media/lm$$ExternalSyntheticLambda0;

    invoke-direct {v1, v14}, Lcom/inmobi/media/lm$$ExternalSyntheticLambda0;-><init>(Lkotlin/jvm/internal/Ref$ObjectRef;)V

    invoke-static {v1}, Lcom/inmobi/media/wd0;->a(Ljava/lang/Runnable;)V

    .line 15
    sput-object v10, Lcom/inmobi/media/k80;->d:Ljava/lang/String;

    .line 16
    sput-object v10, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    .line 17
    sput v8, Lcom/inmobi/media/k80;->k:I

    .line 18
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    .line 20
    :cond_3
    iget-object v13, v14, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v13, Lcom/inmobi/media/qn;

    .line 21
    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 22
    iget-byte v14, v13, Lcom/inmobi/media/qn;->c:B

    if-eq v14, v11, :cond_4

    .line 23
    sget-object v13, Lcom/inmobi/media/i;->a:Lcom/inmobi/media/i;

    goto :goto_2

    .line 24
    :cond_4
    sget-object v14, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-eqz v14, :cond_5

    .line 25
    sget-object v15, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v14, v7}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object v14

    .line 27
    iget-object v14, v14, Lcom/inmobi/media/lp;->a:Landroid/content/SharedPreferences;

    invoke-interface {v14, v6, v10}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    goto :goto_0

    :cond_5
    move-object v14, v10

    :goto_0
    if-nez v14, :cond_6

    .line 28
    sget-object v13, Lcom/inmobi/media/i;->a:Lcom/inmobi/media/i;

    goto :goto_2

    .line 29
    :cond_6
    iget-object v13, v13, Lcom/inmobi/media/qn;->b:Ljava/lang/String;

    if-eqz v13, :cond_16

    .line 30
    invoke-static {v14, v13}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_7

    sget-object v13, Lcom/inmobi/media/i;->a:Lcom/inmobi/media/i;

    goto :goto_2

    .line 31
    :cond_7
    sget-object v13, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-eqz v13, :cond_8

    .line 32
    sget-object v14, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    const-string v14, "sdk_pre_init_config"

    invoke-static {v13, v14}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object v13

    .line 33
    const-string v14, "account_id_reset_enabled"

    .line 34
    iget-object v13, v13, Lcom/inmobi/media/lp;->a:Landroid/content/SharedPreferences;

    invoke-interface {v13, v14, v9}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v13

    goto :goto_1

    :cond_8
    move v13, v9

    :goto_1
    if-eqz v13, :cond_9

    .line 35
    sget-object v13, Lcom/inmobi/media/i;->c:Lcom/inmobi/media/i;

    goto :goto_2

    .line 37
    :cond_9
    sget-object v13, Lcom/inmobi/media/i;->b:Lcom/inmobi/media/i;

    .line 38
    :goto_2
    sget-object v14, Lcom/inmobi/media/i;->b:Lcom/inmobi/media/i;

    if-ne v13, v14, :cond_a

    .line 39
    invoke-static {}, Lcom/inmobi/sdk/InMobiSdk;->access$getTAG$p()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 40
    iget-object v1, v0, Lcom/inmobi/media/lm;->b:Lkotlin/jvm/internal/Ref$ObjectRef;

    new-instance v2, Lcom/inmobi/media/lm$$ExternalSyntheticLambda1;

    invoke-direct {v2, v1}, Lcom/inmobi/media/lm$$ExternalSyntheticLambda1;-><init>(Lkotlin/jvm/internal/Ref$ObjectRef;)V

    invoke-static {v2}, Lcom/inmobi/media/wd0;->a(Ljava/lang/Runnable;)V

    .line 41
    sput-object v10, Lcom/inmobi/media/k80;->d:Ljava/lang/String;

    .line 42
    sput-object v10, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    .line 43
    sput v8, Lcom/inmobi/media/k80;->k:I

    .line 44
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    .line 46
    :cond_a
    sget-object v14, Lcom/inmobi/media/i;->c:Lcom/inmobi/media/i;

    if-ne v13, v14, :cond_b

    .line 47
    iget-object v13, v0, Lcom/inmobi/media/lm;->c:Landroid/content/Context;

    iput v12, v0, Lcom/inmobi/media/lm;->a:I

    invoke-virtual {v5, v13, v0}, Lcom/inmobi/media/ig0;->b(Landroid/content/Context;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v4, :cond_b

    goto :goto_4

    .line 49
    :cond_b
    :goto_3
    sget-object v5, Lcom/inmobi/media/ig0;->a:Lcom/inmobi/media/ig0;

    iget-object v13, v0, Lcom/inmobi/media/lm;->c:Landroid/content/Context;

    invoke-static {v13}, Lcom/inmobi/media/ig0;->a(Landroid/content/Context;)V

    .line 50
    iget-boolean v13, v0, Lcom/inmobi/media/lm;->d:Z

    if-eqz v13, :cond_c

    .line 51
    sget-object v13, Lcom/inmobi/media/k80;->a:Lkotlin/text/Regex;

    iget-object v13, v0, Lcom/inmobi/media/lm;->e:Ljava/lang/String;

    .line 52
    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 451
    sget-object v14, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-eqz v14, :cond_c

    .line 452
    sget-object v15, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v14, v7}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object v7

    .line 454
    invoke-virtual {v7, v6, v13, v9}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 455
    :cond_c
    sget-object v6, Lcom/inmobi/media/vl;->a:Lkotlin/Lazy;

    invoke-interface {v6}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/inmobi/media/kl;

    .line 456
    sget-object v6, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-eqz v6, :cond_d

    .line 457
    new-instance v7, Ljava/io/File;

    invoke-virtual {v6}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v6

    const-string v13, "im_cached_content"

    invoke-direct {v7, v6, v13}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 458
    invoke-virtual {v7}, Ljava/io/File;->mkdir()Z

    move-result v6

    if-nez v6, :cond_d

    invoke-virtual {v7}, Ljava/io/File;->isDirectory()Z

    .line 459
    :cond_d
    iget-object v6, v0, Lcom/inmobi/media/lm;->c:Landroid/content/Context;

    iput v11, v0, Lcom/inmobi/media/lm;->a:I

    invoke-virtual {v5, v6, v0}, Lcom/inmobi/media/ig0;->a(Landroid/content/Context;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v4, :cond_e

    :goto_4
    return-object v4

    .line 461
    :cond_e
    :goto_5
    sget-byte v4, Lcom/inmobi/media/n80;->f:B

    .line 463
    iget-object v5, v0, Lcom/inmobi/media/lm;->b:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v6, v5, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v6, Lcom/inmobi/media/qn;

    .line 464
    iget-byte v6, v6, Lcom/inmobi/media/qn;->c:B

    int-to-byte v4, v4

    if-ne v6, v12, :cond_f

    if-ne v4, v12, :cond_f

    move v4, v11

    goto :goto_6

    :cond_f
    if-ne v6, v11, :cond_10

    if-ne v4, v11, :cond_10

    move v4, v8

    goto :goto_6

    :cond_10
    if-ne v6, v12, :cond_11

    move v4, v12

    goto :goto_6

    :cond_11
    move v4, v9

    .line 465
    :goto_6
    sput v11, Lcom/inmobi/media/k80;->k:I

    .line 466
    new-instance v6, Lcom/inmobi/media/lm$$ExternalSyntheticLambda2;

    invoke-direct {v6, v5}, Lcom/inmobi/media/lm$$ExternalSyntheticLambda2;-><init>(Lkotlin/jvm/internal/Ref$ObjectRef;)V

    invoke-static {v6}, Lcom/inmobi/media/wd0;->a(Ljava/lang/Runnable;)V

    .line 469
    sget-object v5, Lcom/inmobi/media/d30;->a:Lcom/inmobi/media/d30;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 470
    sget-object v13, Lcom/inmobi/media/nm;->f:Lkotlinx/coroutines/CoroutineScope;

    .line 471
    new-instance v5, Lcom/inmobi/media/u20;

    invoke-direct {v5, v10}, Lcom/inmobi/media/u20;-><init>(Lkotlin/coroutines/Continuation;)V

    const/16 v17, 0x3

    const/16 v18, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    move-object/from16 v16, v5

    invoke-static/range {v13 .. v18}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 472
    sget-object v5, Lcom/inmobi/media/d30;->j:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v5, v12}, Ljava/util/concurrent/atomic/AtomicBoolean;->getAndSet(Z)Z

    move-result v5

    if-eqz v5, :cond_12

    goto :goto_7

    .line 475
    :cond_12
    new-instance v5, Lcom/inmobi/media/c30;

    invoke-direct {v5, v10}, Lcom/inmobi/media/c30;-><init>(Lkotlin/coroutines/Continuation;)V

    const/16 v17, 0x3

    const/16 v18, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    move-object/from16 v16, v5

    invoke-static/range {v13 .. v18}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 476
    :goto_7
    const-string v5, "SdkInitialized"

    .line 477
    sget-object v6, Lcom/inmobi/media/un;->a:Lcom/inmobi/media/un;

    .line 478
    iget-object v6, v0, Lcom/inmobi/media/lm;->b:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v6, v6, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v6, Lcom/inmobi/media/qn;

    .line 479
    iget-wide v6, v6, Lcom/inmobi/media/qn;->f:J

    int-to-short v4, v4

    .line 480
    invoke-static {v6, v7, v4}, Lcom/inmobi/media/un;->a(JS)Ljava/util/LinkedHashMap;

    move-result-object v4

    .line 481
    invoke-static {v5, v4}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    .line 482
    new-array v4, v11, [Ljava/lang/String;

    aput-object v3, v4, v9

    aput-object v2, v4, v12

    .line 484
    new-instance v5, Ljava/lang/StringBuilder;

    .line 486
    const-string v6, "Permissions granted to SDK are :\nandroid.permission.INTERNET\nandroid.permission.ACCESS_NETWORK_STATE"

    .line 487
    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    :goto_8
    if-ge v9, v11, :cond_14

    .line 566
    aget-object v6, v4, v9

    .line 567
    sget-object v7, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    .line 568
    invoke-static {v7, v6}, Lcom/inmobi/media/d00;->a(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_13

    .line 569
    const-string v7, "\n"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_13
    add-int/lit8 v9, v9, 0x1

    goto :goto_8

    .line 572
    :cond_14
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v11, v1, v4}, Lcom/inmobi/media/vr;->a(BLjava/lang/String;Ljava/lang/String;)V

    .line 573
    iget-object v4, v0, Lcom/inmobi/media/lm;->c:Landroid/content/Context;

    .line 574
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 594
    invoke-static {v4, v3}, Lcom/inmobi/media/d00;->a(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_15

    .line 601
    invoke-static {v4, v2}, Lcom/inmobi/media/d00;->a(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_15

    .line 610
    const-string v2, "Please grant the location permissions (ACCESS_COARSE_LOCATION or ACCESS_FINE_LOCATION, or both) for better ad targeting."

    .line 611
    invoke-static {v12, v1, v2}, Lcom/inmobi/media/vr;->a(BLjava/lang/String;Ljava/lang/String;)V

    .line 612
    :cond_15
    sget-object v1, Lcom/inmobi/media/ch;->b:Lcom/inmobi/unifiedId/InMobiUserDataModel;

    .line 613
    invoke-static {v1}, Lcom/inmobi/unifiedId/InMobiUnifiedIdService;->push(Lcom/inmobi/unifiedId/InMobiUserDataModel;)V

    goto :goto_9

    .line 614
    :cond_16
    const-string v1, "Account ID must be resolved before account policy evaluation."

    .line 615
    new-instance v2, Ljava/lang/IllegalArgumentException;

    invoke-direct {v2, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    .line 616
    :catch_0
    sput-object v10, Lcom/inmobi/media/k80;->d:Ljava/lang/String;

    .line 617
    sput-object v10, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    .line 618
    sput v8, Lcom/inmobi/media/k80;->k:I

    .line 619
    iget-object v1, v0, Lcom/inmobi/media/lm;->b:Lkotlin/jvm/internal/Ref$ObjectRef;

    new-instance v2, Lcom/inmobi/media/lm$$ExternalSyntheticLambda3;

    invoke-direct {v2, v1}, Lcom/inmobi/media/lm$$ExternalSyntheticLambda3;-><init>(Lkotlin/jvm/internal/Ref$ObjectRef;)V

    invoke-static {v2}, Lcom/inmobi/media/wd0;->a(Ljava/lang/Runnable;)V

    .line 623
    :goto_9
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1
.end method
