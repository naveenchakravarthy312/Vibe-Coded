.class public final Lcom/inmobi/media/y20;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic a:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lkotlin/coroutines/Continuation;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/y20;->a:Landroid/content/Context;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method

.method public static final a(Ljava/lang/String;)Z
    .locals 4

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, 0x2

    const/4 v1, 0x0

    const-string v2, "auto_"

    const/4 v3, 0x0

    invoke-static {p0, v2, v3, v0, v1}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    .line 1
    new-instance p1, Lcom/inmobi/media/y20;

    iget-object v0, p0, Lcom/inmobi/media/y20;->a:Landroid/content/Context;

    invoke-direct {p1, v0, p2}, Lcom/inmobi/media/y20;-><init>(Landroid/content/Context;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 1
    new-instance p1, Lcom/inmobi/media/y20;

    iget-object v0, p0, Lcom/inmobi/media/y20;->a:Landroid/content/Context;

    invoke-direct {p1, v0, p2}, Lcom/inmobi/media/y20;-><init>(Landroid/content/Context;Lkotlin/coroutines/Continuation;)V

    .line 2
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/inmobi/media/y20;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    const-string v0, "Publisher signals could not be reset."

    const-string v1, "PubSignals"

    const-string v2, "prefDao"

    const-string v3, "saved_signals"

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    const/4 p1, 0x1

    .line 3
    :try_start_0
    sget-object v4, Lcom/inmobi/media/d30;->a:Lcom/inmobi/media/d30;

    iget-object v5, p0, Lcom/inmobi/media/y20;->a:Landroid/content/Context;

    .line 4
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    sget-object v4, Lcom/inmobi/media/d30;->d:Lcom/inmobi/media/g20;

    if-nez v4, :cond_0

    .line 6
    new-instance v4, Lcom/inmobi/media/g20;

    const-string v6, "pub_signals_store"

    invoke-direct {v4, v5, v6}, Lcom/inmobi/media/g20;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    sput-object v4, Lcom/inmobi/media/d30;->d:Lcom/inmobi/media/g20;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    :cond_0
    const/4 v4, 0x0

    .line 7
    :try_start_1
    sget-object v5, Lcom/inmobi/media/d30;->d:Lcom/inmobi/media/g20;

    if-nez v5, :cond_1

    .line 8
    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v5, v4

    .line 9
    :cond_1
    iget-object v5, v5, Lcom/inmobi/media/g20;->a:Lcom/inmobi/media/lp;

    .line 10
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 11
    iget-object v5, v5, Lcom/inmobi/media/lp;->a:Landroid/content/SharedPreferences;

    invoke-interface {v5, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_5

    .line 12
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 15
    invoke-virtual {v6}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v5}, Lkotlin/sequences/SequencesKt;->asSequence(Ljava/util/Iterator;)Lkotlin/sequences/Sequence;

    move-result-object v5

    new-instance v7, Lcom/inmobi/media/y20$$ExternalSyntheticLambda0;

    invoke-direct {v7}, Lcom/inmobi/media/y20$$ExternalSyntheticLambda0;-><init>()V

    .line 16
    invoke-static {v5, v7}, Lkotlin/sequences/SequencesKt;->filterNot(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v5

    .line 17
    invoke-static {v5}, Lkotlin/sequences/SequencesKt;->toList(Lkotlin/sequences/Sequence;)Ljava/util/List;

    move-result-object v5

    .line 578
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_2

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 579
    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    goto :goto_0

    .line 580
    :cond_2
    sget-object v5, Lcom/inmobi/media/d30;->d:Lcom/inmobi/media/g20;

    if-nez v5, :cond_3

    .line 581
    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v5, v4

    :cond_3
    invoke-virtual {v6}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 582
    iget-object v5, v5, Lcom/inmobi/media/g20;->a:Lcom/inmobi/media/lp;

    invoke-virtual {v5, v3, v6, p1}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;Ljava/lang/String;Z)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    :catch_0
    move-exception v5

    .line 583
    :try_start_2
    sget-object v6, Lcom/inmobi/media/d30;->d:Lcom/inmobi/media/g20;

    if-nez v6, :cond_4

    .line 584
    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_1

    :cond_4
    move-object v4, v6

    :goto_1
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 585
    iget-object v2, v4, Lcom/inmobi/media/g20;->a:Lcom/inmobi/media/lp;

    invoke-virtual {v2, v3}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;)Z

    .line 586
    sget-object v2, Lcom/inmobi/media/d30;->a:Lcom/inmobi/media/d30;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 587
    sget-object v2, Lcom/inmobi/media/d30;->e:Lcom/inmobi/media/x5;

    .line 588
    invoke-virtual {v2}, Lcom/inmobi/media/x5;->a()V

    .line 593
    invoke-static {p1, v1, v0}, Lcom/inmobi/media/vr;->a(BLjava/lang/String;Ljava/lang/String;)V

    .line 598
    sget-object v2, Lcom/inmobi/media/cn;->a:Lkotlin/Lazy;

    new-instance v2, Lcom/inmobi/media/e8;

    invoke-direct {v2, v5}, Lcom/inmobi/media/e8;-><init>(Ljava/lang/Throwable;)V

    invoke-static {v2}, Lcom/inmobi/media/cn;->a(Lcom/inmobi/media/e8;)V

    .line 602
    :cond_5
    :goto_2
    sget-object v2, Lcom/inmobi/media/d30;->a:Lcom/inmobi/media/d30;

    .line 603
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lcom/inmobi/media/d30;->b()V

    .line 604
    invoke-static {v2}, Lcom/inmobi/media/d30;->a(Lcom/inmobi/media/d30;)V

    .line 605
    sget-object v2, Lcom/inmobi/media/d30;->e:Lcom/inmobi/media/x5;

    .line 606
    iget-object v3, v2, Lcom/inmobi/media/x5;->a:Lkotlin/jvm/functions/Function0;

    .line 607
    invoke-interface {v3}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v2, Lcom/inmobi/media/x5;->c:Ljava/lang/Object;

    .line 608
    sget-object v2, Lcom/inmobi/media/d30;->f:Lcom/inmobi/media/x5;

    .line 609
    iget-object v3, v2, Lcom/inmobi/media/x5;->a:Lkotlin/jvm/functions/Function0;

    .line 610
    invoke-interface {v3}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v2, Lcom/inmobi/media/x5;->c:Ljava/lang/Object;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_3

    :catch_1
    move-exception v2

    .line 611
    invoke-static {p1, v1, v0}, Lcom/inmobi/media/vr;->a(BLjava/lang/String;Ljava/lang/String;)V

    .line 612
    sget-object p1, Lcom/inmobi/media/cn;->a:Lkotlin/Lazy;

    .line 613
    invoke-static {v2}, Lcom/inmobi/media/wl;->a(Ljava/lang/Exception;)V

    .line 938
    :goto_3
    sget-object p1, Lcom/inmobi/media/d30;->a:Lcom/inmobi/media/d30;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 939
    sget-object p1, Lcom/inmobi/media/d30;->e:Lcom/inmobi/media/x5;

    .line 940
    iget-object v0, p1, Lcom/inmobi/media/x5;->a:Lkotlin/jvm/functions/Function0;

    .line 941
    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p1, Lcom/inmobi/media/x5;->c:Ljava/lang/Object;

    .line 942
    sget-object p1, Lcom/inmobi/media/d30;->f:Lcom/inmobi/media/x5;

    .line 943
    iget-object v0, p1, Lcom/inmobi/media/x5;->a:Lkotlin/jvm/functions/Function0;

    .line 944
    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p1, Lcom/inmobi/media/x5;->c:Ljava/lang/Object;

    .line 945
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
