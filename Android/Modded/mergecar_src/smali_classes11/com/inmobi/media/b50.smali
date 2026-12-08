.class public final Lcom/inmobi/media/b50;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public a:Lcom/inmobi/media/w30;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final a(Lcom/inmobi/media/b50;Lcom/inmobi/media/i40;Ljava/util/List;Lkotlin/jvm/functions/Function1;)Lkotlin/Unit;
    .locals 1

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 119
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "createSnapshot: entries="

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 120
    invoke-virtual {p1, p2, p3}, Lcom/inmobi/media/i40;->a(Ljava/util/List;Lkotlin/jvm/functions/Function1;)V

    .line 121
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final a(Lcom/inmobi/media/b50;Lkotlin/jvm/internal/Ref$IntRef;Ljava/util/List;Ljava/util/concurrent/atomic/AtomicInteger;Lcom/inmobi/media/o40;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/functions/Function1;Lcom/inmobi/media/i40;Ljava/util/List;)Lkotlin/Unit;
    .locals 6

    invoke-virtual {p8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 25
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "queryPurchases: inapp="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 26
    invoke-interface {p8}, Ljava/util/List;->size()I

    move-result v0

    iput v0, p1, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    .line 66
    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0xa

    invoke-static {p8, v1}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 67
    invoke-interface {p8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p8

    :goto_0
    invoke-interface {p8}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 68
    check-cast v1, Lcom/android/billingclient/api/Purchase;

    .line 69
    new-instance v2, Lcom/inmobi/media/t80;

    const-string v3, "inapp"

    invoke-direct {v2, v1, v3}, Lcom/inmobi/media/t80;-><init>(Lcom/android/billingclient/api/Purchase;Ljava/lang/String;)V

    .line 110
    invoke-interface {v0, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 111
    :cond_0
    invoke-interface {p2, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 112
    invoke-virtual {p3}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result p3

    const/4 p8, 0x2

    if-ne p3, p8, :cond_1

    .line 113
    iget v1, p1, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    iget v2, p5, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    new-instance v5, Lcom/inmobi/media/b50$$ExternalSyntheticLambda1;

    invoke-direct {v5, p0, p7}, Lcom/inmobi/media/b50$$ExternalSyntheticLambda1;-><init>(Lcom/inmobi/media/b50;Lcom/inmobi/media/i40;)V

    move-object v3, p2

    move-object v0, p4

    move-object v4, p6

    invoke-virtual/range {v0 .. v5}, Lcom/inmobi/media/o40;->a(IILjava/util/List;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;)V

    .line 118
    :cond_1
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static a(Lcom/inmobi/media/x40;Lkotlinx/coroutines/CancellableContinuationImpl;Lcom/inmobi/media/p40;)V
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "PurchaseTracker.callback: telemetryType="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", snapshot="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    if-eqz p0, :cond_0

    .line 2
    invoke-static {p0}, Lcom/inmobi/media/y40;->a(Lcom/inmobi/media/x40;)V

    .line 3
    :cond_0
    sget-object p0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p1, p0}, Lkotlinx/coroutines/CancellableContinuationImpl;->resumeWith(Ljava/lang/Object;)V

    return-void
.end method

.method public static final b(Lcom/inmobi/media/b50;Lcom/inmobi/media/i40;Ljava/util/List;Lkotlin/jvm/functions/Function1;)Lkotlin/Unit;
    .locals 1

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 79
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "createSnapshot: entries="

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 80
    invoke-virtual {p1, p2, p3}, Lcom/inmobi/media/i40;->a(Ljava/util/List;Lkotlin/jvm/functions/Function1;)V

    .line 81
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final b(Lcom/inmobi/media/b50;Lkotlin/jvm/internal/Ref$IntRef;Ljava/util/List;Ljava/util/concurrent/atomic/AtomicInteger;Lcom/inmobi/media/o40;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/functions/Function1;Lcom/inmobi/media/i40;Ljava/util/List;)Lkotlin/Unit;
    .locals 6

    invoke-virtual {p8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "queryPurchases: subs="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 2
    invoke-interface {p8}, Ljava/util/List;->size()I

    move-result v0

    iput v0, p1, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    .line 34
    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0xa

    invoke-static {p8, v1}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 35
    invoke-interface {p8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p8

    :goto_0
    invoke-interface {p8}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 36
    check-cast v1, Lcom/android/billingclient/api/Purchase;

    .line 37
    new-instance v2, Lcom/inmobi/media/t80;

    const-string v3, "subs"

    invoke-direct {v2, v1, v3}, Lcom/inmobi/media/t80;-><init>(Lcom/android/billingclient/api/Purchase;Ljava/lang/String;)V

    .line 70
    invoke-interface {v0, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 71
    :cond_0
    invoke-interface {p2, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 72
    invoke-virtual {p3}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result p3

    const/4 p8, 0x2

    if-ne p3, p8, :cond_1

    .line 73
    iget v1, p5, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    iget v2, p1, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    new-instance v5, Lcom/inmobi/media/b50$$ExternalSyntheticLambda0;

    invoke-direct {v5, p0, p7}, Lcom/inmobi/media/b50$$ExternalSyntheticLambda0;-><init>(Lcom/inmobi/media/b50;Lcom/inmobi/media/i40;)V

    move-object v3, p2

    move-object v0, p4

    move-object v4, p6

    invoke-virtual/range {v0 .. v5}, Lcom/inmobi/media/o40;->a(IILjava/util/List;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;)V

    .line 78
    :cond_1
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method


# virtual methods
.method public final a(Landroid/content/Context;Lcom/inmobi/media/l40;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;
    .locals 16

    move-object/from16 v0, p1

    const-string v1, "Billing client instantiated successfully with version: "

    const-string v2, "fetchPurchaseData: selection="

    .line 122
    new-instance v6, Lkotlinx/coroutines/CancellableContinuationImpl;

    invoke-static/range {p3 .. p3}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->intercepted(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v3

    const/4 v4, 0x1

    invoke-direct {v6, v3, v4}, Lkotlinx/coroutines/CancellableContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;I)V

    .line 128
    invoke-virtual {v6}, Lkotlinx/coroutines/CancellableContinuationImpl;->initCancellability()V

    const/4 v9, 0x0

    .line 129
    :try_start_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v8, p2

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 130
    new-instance v2, Lcom/inmobi/media/w30;

    invoke-direct {v2, v0}, Lcom/inmobi/media/w30;-><init>(Landroid/content/Context;)V

    move-object/from16 v4, p0

    .line 131
    iput-object v2, v4, Lcom/inmobi/media/b50;->a:Lcom/inmobi/media/w30;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    .line 132
    :try_start_1
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    .line 133
    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    const/16 v7, 0x80

    .line 134
    invoke-virtual {v3, v5, v7}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 138
    iget-object v3, v3, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    if-eqz v3, :cond_0

    const-string v5, "com.google.android.play.billingclient.version"

    invoke-virtual {v3, v5}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    move-object v5, v3

    goto :goto_0

    :catch_0
    :cond_0
    move-object v5, v9

    :goto_0
    if-nez v5, :cond_1

    .line 139
    :try_start_2
    new-instance v0, Lcom/inmobi/media/t40;

    const/16 v1, 0x8bc

    invoke-direct {v0, v1, v9}, Lcom/inmobi/media/t40;-><init>(SLjava/lang/String;)V

    .line 140
    invoke-static {v0, v6, v9}, Lcom/inmobi/media/b50;->a(Lcom/inmobi/media/x40;Lkotlinx/coroutines/CancellableContinuationImpl;Lcom/inmobi/media/p40;)V

    goto :goto_2

    .line 141
    :cond_1
    invoke-virtual {v2, v5}, Lcom/inmobi/media/w30;->a(Ljava/lang/String;)Lkotlin/jvm/functions/Function1;

    move-result-object v3

    .line 142
    invoke-interface {v3, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Lcom/android/billingclient/api/BillingClient;

    if-nez v7, :cond_2

    .line 143
    new-instance v0, Lcom/inmobi/media/t40;

    const/16 v1, 0x8b9

    invoke-direct {v0, v1, v5}, Lcom/inmobi/media/t40;-><init>(SLjava/lang/String;)V

    .line 144
    invoke-static {v0, v6, v9}, Lcom/inmobi/media/b50;->a(Lcom/inmobi/media/x40;Lkotlinx/coroutines/CancellableContinuationImpl;Lcom/inmobi/media/p40;)V

    goto :goto_2

    .line 145
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 146
    new-instance v3, Lcom/inmobi/media/a50;

    invoke-direct/range {v3 .. v8}, Lcom/inmobi/media/a50;-><init>(Lcom/inmobi/media/b50;Ljava/lang/String;Lkotlinx/coroutines/CancellableContinuationImpl;Lcom/android/billingclient/api/BillingClient;Lcom/inmobi/media/l40;)V

    .line 147
    iget-object v0, v2, Lcom/inmobi/media/w30;->a:Lcom/android/billingclient/api/BillingClient;

    if-nez v0, :cond_3

    .line 148
    sget-object v10, Lcom/inmobi/media/d40;->b:Lkotlinx/coroutines/CoroutineScope;

    .line 149
    new-instance v13, Lcom/inmobi/media/p30;

    invoke-direct {v13, v3, v9}, Lcom/inmobi/media/p30;-><init>(Lcom/inmobi/media/a50;Lkotlin/coroutines/Continuation;)V

    const/4 v14, 0x3

    const/4 v15, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-static/range {v10 .. v15}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    goto :goto_2

    .line 155
    :cond_3
    new-instance v1, Lcom/inmobi/media/s30;

    invoke-direct {v1, v3}, Lcom/inmobi/media/s30;-><init>(Lcom/inmobi/media/a50;)V

    invoke-virtual {v0, v1}, Lcom/android/billingclient/api/BillingClient;->startConnection(Lcom/android/billingclient/api/BillingClientStateListener;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_2

    :catch_1
    move-exception v0

    goto :goto_1

    :catch_2
    move-exception v0

    move-object v5, v9

    .line 156
    :goto_1
    sget-object v1, Lcom/inmobi/media/cn;->a:Lkotlin/Lazy;

    new-instance v1, Lcom/inmobi/media/e8;

    invoke-direct {v1, v0}, Lcom/inmobi/media/e8;-><init>(Ljava/lang/Throwable;)V

    invoke-static {v1}, Lcom/inmobi/media/cn;->a(Lcom/inmobi/media/e8;)V

    .line 157
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Caught an unhandled exception: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 159
    new-instance v0, Lcom/inmobi/media/t40;

    const/16 v1, 0x8bd

    invoke-direct {v0, v1, v5}, Lcom/inmobi/media/t40;-><init>(SLjava/lang/String;)V

    .line 160
    invoke-static {v0, v6, v9}, Lcom/inmobi/media/b50;->a(Lcom/inmobi/media/x40;Lkotlinx/coroutines/CancellableContinuationImpl;Lcom/inmobi/media/p40;)V

    .line 161
    :goto_2
    invoke-virtual {v6}, Lkotlinx/coroutines/CancellableContinuationImpl;->getResult()Ljava/lang/Object;

    move-result-object v0

    .line 162
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    if-ne v0, v1, :cond_4

    invoke-static/range {p3 .. p3}, Lkotlin/coroutines/jvm/internal/DebugProbesKt;->probeCoroutineSuspended(Lkotlin/coroutines/Continuation;)V

    :cond_4
    return-object v0
.end method

.method public final a(Lcom/android/billingclient/api/BillingClient;Lcom/inmobi/media/l40;Ljava/lang/String;Lcom/inmobi/media/z40;)V
    .locals 9

    .line 4
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 5
    new-instance v4, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v0, 0x0

    invoke-direct {v4, v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    .line 6
    new-instance v2, Lkotlin/jvm/internal/Ref$IntRef;

    invoke-direct {v2}, Lkotlin/jvm/internal/Ref$IntRef;-><init>()V

    .line 7
    new-instance v6, Lkotlin/jvm/internal/Ref$IntRef;

    invoke-direct {v6}, Lkotlin/jvm/internal/Ref$IntRef;-><init>()V

    .line 8
    new-instance v8, Lcom/inmobi/media/i40;

    invoke-direct {v8, p1, p3}, Lcom/inmobi/media/i40;-><init>(Lcom/android/billingclient/api/BillingClient;Ljava/lang/String;)V

    .line 9
    new-instance v5, Lcom/inmobi/media/o40;

    invoke-direct {v5, p2, p3}, Lcom/inmobi/media/o40;-><init>(Lcom/inmobi/media/l40;Ljava/lang/String;)V

    .line 11
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "trackPurchase: selection="

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 12
    new-instance v0, Lcom/inmobi/media/b50$$ExternalSyntheticLambda2;

    move-object v1, p0

    move-object v7, p4

    invoke-direct/range {v0 .. v8}, Lcom/inmobi/media/b50$$ExternalSyntheticLambda2;-><init>(Lcom/inmobi/media/b50;Lkotlin/jvm/internal/Ref$IntRef;Ljava/util/List;Ljava/util/concurrent/atomic/AtomicInteger;Lcom/inmobi/media/o40;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/functions/Function1;Lcom/inmobi/media/i40;)V

    const-string p1, "inapp"

    invoke-virtual {v8, p1, v0}, Lcom/inmobi/media/i40;->a(Ljava/lang/String;Lkotlin/jvm/functions/Function1;)V

    .line 24
    new-instance v0, Lcom/inmobi/media/b50$$ExternalSyntheticLambda3;

    move-object v1, v6

    move-object v6, v2

    move-object v2, v1

    move-object v1, p0

    invoke-direct/range {v0 .. v8}, Lcom/inmobi/media/b50$$ExternalSyntheticLambda3;-><init>(Lcom/inmobi/media/b50;Lkotlin/jvm/internal/Ref$IntRef;Ljava/util/List;Ljava/util/concurrent/atomic/AtomicInteger;Lcom/inmobi/media/o40;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/functions/Function1;Lcom/inmobi/media/i40;)V

    const-string p1, "subs"

    invoke-virtual {v8, p1, v0}, Lcom/inmobi/media/i40;->a(Ljava/lang/String;Lkotlin/jvm/functions/Function1;)V

    return-void
.end method
