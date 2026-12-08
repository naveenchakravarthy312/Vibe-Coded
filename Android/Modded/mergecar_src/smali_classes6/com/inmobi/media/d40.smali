.class public final Lcom/inmobi/media/d40;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# static fields
.field public static final a:Lcom/inmobi/media/d40;

.field public static final b:Lkotlinx/coroutines/CoroutineScope;

.field public static volatile c:Ljava/lang/String;

.field public static final d:Lkotlinx/coroutines/sync/Mutex;

.field public static e:Lcom/inmobi/media/b50;

.field public static final f:Lkotlinx/coroutines/sync/Mutex;

.field public static final g:Lkotlin/Lazy;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    new-instance v0, Lcom/inmobi/media/d40;

    invoke-direct {v0}, Lcom/inmobi/media/d40;-><init>()V

    sput-object v0, Lcom/inmobi/media/d40;->a:Lcom/inmobi/media/d40;

    .line 1
    new-instance v0, Lcom/inmobi/media/om;

    .line 2
    const-string v1, "PurchaseComponent"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/inmobi/media/om;-><init>(Ljava/lang/String;Z)V

    .line 3
    invoke-static {v0}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0}, Lkotlinx/coroutines/ExecutorsKt;->from(Ljava/util/concurrent/ExecutorService;)Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v3, 0x1

    invoke-static {v1, v3, v1}, Lkotlinx/coroutines/SupervisorKt;->SupervisorJob$default(Lkotlinx/coroutines/Job;ILjava/lang/Object;)Lkotlinx/coroutines/CompletableJob;

    move-result-object v4

    invoke-virtual {v0, v4}, Lkotlinx/coroutines/ExecutorCoroutineDispatcher;->plus(Lkotlin/coroutines/CoroutineContext;)Lkotlin/coroutines/CoroutineContext;

    move-result-object v0

    .line 4
    invoke-static {v0}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    sput-object v0, Lcom/inmobi/media/d40;->b:Lkotlinx/coroutines/CoroutineScope;

    .line 16
    invoke-static {v2, v3, v1}, Lkotlinx/coroutines/sync/MutexKt;->Mutex$default(ZILjava/lang/Object;)Lkotlinx/coroutines/sync/Mutex;

    move-result-object v0

    sput-object v0, Lcom/inmobi/media/d40;->d:Lkotlinx/coroutines/sync/Mutex;

    .line 28
    invoke-static {v2, v3, v1}, Lkotlinx/coroutines/sync/MutexKt;->Mutex$default(ZILjava/lang/Object;)Lkotlinx/coroutines/sync/Mutex;

    move-result-object v0

    sput-object v0, Lcom/inmobi/media/d40;->f:Lkotlinx/coroutines/sync/Mutex;

    .line 199
    new-instance v0, Lcom/inmobi/media/d40$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/inmobi/media/d40$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    sput-object v0, Lcom/inmobi/media/d40;->g:Lkotlin/Lazy;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a()V
    .locals 3

    .line 1
    sget-object v0, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 2
    sget-object v2, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    const-string v2, "purchase_store"

    invoke-static {v0, v2}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    if-eqz v0, :cond_1

    .line 3
    iget-object v0, v0, Lcom/inmobi/media/lp;->a:Landroid/content/SharedPreferences;

    const-string v2, "purchase_pref"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_1
    if-eqz v1, :cond_2

    .line 4
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Fetched data from preference: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 5
    sput-object v1, Lcom/inmobi/media/d40;->c:Ljava/lang/String;

    :cond_2
    return-void
.end method

.method public static a(Landroid/content/Context;)Z
    .locals 3

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1097
    sget-object v0, Lcom/inmobi/media/ud;->a:Lcom/inmobi/media/ud;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lcom/inmobi/media/ud;->x()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 1098
    :cond_0
    sget-object v0, Lcom/inmobi/media/d40;->g:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_2

    .line 1099
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 1100
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const/16 v2, 0x80

    .line 1101
    invoke-virtual {v0, p0, v2}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1105
    iget-object p0, p0, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    if-eqz p0, :cond_1

    const-string v0, "com.google.android.play.billingclient.version"

    invoke-virtual {p0, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    :cond_1
    const/4 p0, 0x0

    .line 1106
    :goto_0
    new-instance v0, Lcom/inmobi/media/r40;

    invoke-direct {v0, p0}, Lcom/inmobi/media/r40;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/inmobi/media/y40;->a(Lcom/inmobi/media/x40;)V

    return v1

    .line 1110
    :cond_2
    invoke-static {p0}, Lcom/inmobi/media/d40;->b(Landroid/content/Context;)Z

    move-result p0

    if-nez p0, :cond_3

    return v1

    :cond_3
    const/4 p0, 0x1

    return p0
.end method

.method public static b()Ljava/util/LinkedHashMap;
    .locals 6

    .line 1
    invoke-static {}, Lcom/inmobi/media/d40;->c()Lcom/inmobi/media/core/config/models/SignalsConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/SignalsConfig;->getPurchases()Lcom/inmobi/media/core/config/models/SignalsConfig$Purchases;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/SignalsConfig$Purchases;->getInapp()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 2
    sput-object v1, Lcom/inmobi/media/d40;->c:Ljava/lang/String;

    return-object v1

    .line 5
    :cond_0
    sget-object v0, Lcom/inmobi/media/q40;->a:Ljava/util/Set;

    sget-object v0, Lcom/inmobi/media/d40;->c:Ljava/lang/String;

    invoke-static {v0}, Lcom/inmobi/media/q40;->a(Ljava/lang/String;)Lcom/inmobi/media/p40;

    move-result-object v0

    if-nez v0, :cond_1

    .line 6
    invoke-static {}, Lcom/inmobi/media/d40;->e()Lcom/inmobi/media/p40;

    move-result-object v0

    if-nez v0, :cond_1

    return-object v1

    .line 10
    :cond_1
    invoke-static {}, Lcom/inmobi/media/d40;->c()Lcom/inmobi/media/core/config/models/SignalsConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/inmobi/media/core/config/models/SignalsConfig;->getPurchases()Lcom/inmobi/media/core/config/models/SignalsConfig$Purchases;

    move-result-object v2

    .line 11
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 34
    new-instance v3, Lcom/inmobi/media/l40;

    .line 35
    invoke-virtual {v2}, Lcom/inmobi/media/core/config/models/SignalsConfig$Purchases;->getEnableProductData()Z

    move-result v4

    .line 36
    invoke-virtual {v2}, Lcom/inmobi/media/core/config/models/SignalsConfig$Purchases;->getMaxEntries()I

    move-result v5

    .line 37
    invoke-virtual {v2}, Lcom/inmobi/media/core/config/models/SignalsConfig$Purchases;->getSignals()Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {v2}, Lcom/inmobi/media/m40;->a(Lorg/json/JSONObject;)Ljava/util/Map;

    move-result-object v2

    .line 38
    invoke-direct {v3, v4, v5, v2}, Lcom/inmobi/media/l40;-><init>(ZILjava/util/Map;)V

    .line 39
    invoke-static {v0, v3}, Lcom/inmobi/media/q40;->a(Lcom/inmobi/media/p40;Lcom/inmobi/media/l40;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_2

    return-object v1

    .line 43
    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Returning NIP map: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 44
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    .line 45
    const-string v2, "u-nip"

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v1
.end method

.method public static b(Landroid/content/Context;)Z
    .locals 2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 46
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 47
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const/16 v1, 0x80

    .line 48
    invoke-virtual {v0, p0, v1}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 52
    iget-object p0, p0, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    if-eqz p0, :cond_0

    const-string v0, "com.google.android.play.billingclient.version"

    invoke-virtual {p0, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 53
    :goto_0
    invoke-static {}, Lcom/inmobi/media/d40;->c()Lcom/inmobi/media/core/config/models/SignalsConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/SignalsConfig;->getPurchases()Lcom/inmobi/media/core/config/models/SignalsConfig$Purchases;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/SignalsConfig$Purchases;->getVersionList()Ljava/util/List;

    move-result-object v0

    invoke-static {v0, p0}, Lkotlin/collections/CollectionsKt;->contains(Ljava/lang/Iterable;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 54
    new-instance v1, Lcom/inmobi/media/w40;

    invoke-direct {v1, p0, p0}, Lcom/inmobi/media/w40;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v1}, Lcom/inmobi/media/y40;->a(Lcom/inmobi/media/x40;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    return v0

    :catch_0
    move-exception p0

    .line 55
    sget-object v0, Lcom/inmobi/media/cn;->a:Lkotlin/Lazy;

    new-instance v0, Lcom/inmobi/media/e8;

    invoke-direct {v0, p0}, Lcom/inmobi/media/e8;-><init>(Ljava/lang/Throwable;)V

    invoke-static {v0}, Lcom/inmobi/media/cn;->a(Lcom/inmobi/media/e8;)V

    .line 56
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Failed to fetch Billing Client version from meta data: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    const/4 p0, 0x0

    return p0
.end method

.method public static c()Lcom/inmobi/media/core/config/models/SignalsConfig;
    .locals 2

    .line 1
    sget-object v0, Lcom/inmobi/media/ua;->a:Lcom/inmobi/media/eb;

    const-class v1, Lcom/inmobi/media/core/config/models/SignalsConfig;

    invoke-virtual {v0, v1}, Lcom/inmobi/media/eb;->a(Ljava/lang/Class;)Lcom/inmobi/media/core/config/models/Config;

    move-result-object v0

    .line 2
    check-cast v0, Lcom/inmobi/media/core/config/models/SignalsConfig;

    return-object v0
.end method

.method public static final d()Z
    .locals 4

    const/4 v0, 0x0

    .line 1
    :try_start_0
    const-string v1, "com.android.billingclient.api.BillingClient"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v0, 0x1

    goto :goto_0

    :catch_0
    move-exception v1

    .line 7
    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Caught an unhandled exception: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    goto :goto_0

    :catch_1
    move-exception v1

    .line 8
    invoke-virtual {v1}, Ljava/lang/ClassNotFoundException;->getMessage()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Class Not Found: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 14
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Billing client Dependency available:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    return v0
.end method

.method public static e()Lcom/inmobi/media/p40;
    .locals 3

    .line 1
    sget-object v0, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 2
    sget-object v2, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    const-string v2, "purchase_store"

    invoke-static {v0, v2}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    if-eqz v0, :cond_1

    .line 3
    iget-object v0, v0, Lcom/inmobi/media/lp;->a:Landroid/content/SharedPreferences;

    const-string v2, "purchase_pref"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_1
    move-object v0, v1

    :goto_1
    if-nez v0, :cond_2

    return-object v1

    .line 4
    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Fetched data from preference: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 5
    sput-object v0, Lcom/inmobi/media/d40;->c:Ljava/lang/String;

    .line 6
    invoke-static {v0}, Lcom/inmobi/media/q40;->a(Ljava/lang/String;)Lcom/inmobi/media/p40;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final a(Landroid/content/Context;Lcom/inmobi/media/l40;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;
    .locals 8

    const-string v0, "Failed to fetch In App Purchases count: "

    const-string v1, "Fetched NIP from Purchase Tracker: "

    instance-of v2, p3, Lcom/inmobi/media/c40;

    if-eqz v2, :cond_0

    move-object v2, p3

    check-cast v2, Lcom/inmobi/media/c40;

    iget v3, v2, Lcom/inmobi/media/c40;->e:I

    const/high16 v4, -0x80000000

    and-int v5, v3, v4

    if-eqz v5, :cond_0

    sub-int/2addr v3, v4

    iput v3, v2, Lcom/inmobi/media/c40;->e:I

    goto :goto_0

    :cond_0
    new-instance v2, Lcom/inmobi/media/c40;

    invoke-direct {v2, p0, p3}, Lcom/inmobi/media/c40;-><init>(Lcom/inmobi/media/d40;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)V

    :goto_0
    iget-object p3, v2, Lcom/inmobi/media/c40;->c:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v3

    .line 6
    iget v4, v2, Lcom/inmobi/media/c40;->e:I

    const/4 v5, 0x2

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eqz v4, :cond_3

    if-eq v4, v6, :cond_2

    if-ne v4, v5, :cond_1

    iget-object p1, v2, Lcom/inmobi/media/c40;->b:Lkotlinx/coroutines/sync/Mutex;

    iget-object p2, v2, Lcom/inmobi/media/c40;->a:Ljava/lang/String;

    :try_start_0
    invoke-static {p3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    goto/16 :goto_4

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    :try_start_1
    invoke-static {p3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :cond_3
    invoke-static {p3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 9
    :try_start_2
    new-instance p3, Lcom/inmobi/media/b50;

    invoke-direct {p3}, Lcom/inmobi/media/b50;-><init>()V

    sput-object p3, Lcom/inmobi/media/d40;->e:Lcom/inmobi/media/b50;

    .line 10
    iput v6, v2, Lcom/inmobi/media/c40;->e:I

    invoke-virtual {p3, p1, p2, v2}, Lcom/inmobi/media/b50;->a(Landroid/content/Context;Lcom/inmobi/media/l40;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p3

    if-ne p3, v3, :cond_4

    goto :goto_3

    :cond_4
    :goto_1
    check-cast p3, Lcom/inmobi/media/p40;

    if-nez p3, :cond_6

    .line 13
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 14
    sget-object p2, Lcom/inmobi/media/d40;->e:Lcom/inmobi/media/b50;

    if-eqz p2, :cond_5

    .line 15
    iget-object p2, p2, Lcom/inmobi/media/b50;->a:Lcom/inmobi/media/w30;

    if-eqz p2, :cond_5

    .line 16
    iget-object p2, p2, Lcom/inmobi/media/w30;->a:Lcom/android/billingclient/api/BillingClient;

    if-eqz p2, :cond_5

    invoke-virtual {p2}, Lcom/android/billingclient/api/BillingClient;->endConnection()V

    .line 17
    :cond_5
    sput-object v7, Lcom/inmobi/media/d40;->e:Lcom/inmobi/media/b50;

    return-object p1

    .line 18
    :cond_6
    :try_start_3
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 19
    sget-object p1, Lcom/inmobi/media/q40;->a:Ljava/util/Set;

    .line 20
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    .line 21
    invoke-static {p1, p3}, Lcom/inmobi/media/q40;->a(Lorg/json/JSONObject;Lcom/inmobi/media/p40;)Lorg/json/JSONObject;

    move-result-object p1

    .line 22
    iget-object p2, p3, Lcom/inmobi/media/p40;->c:Ljava/util/List;

    .line 23
    invoke-static {p1, p2}, Lcom/inmobi/media/q40;->a(Lorg/json/JSONObject;Ljava/util/List;)Lorg/json/JSONObject;

    move-result-object p1

    .line 24
    invoke-virtual {p1}, Lorg/json/JSONObject;->length()I

    move-result p2

    if-nez p2, :cond_7

    move-object p2, v7

    goto :goto_2

    .line 27
    :cond_7
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    move-object p2, p1

    :goto_2
    if-eqz p2, :cond_b

    .line 28
    sget-object p1, Lcom/inmobi/media/d40;->d:Lkotlinx/coroutines/sync/Mutex;

    .line 250
    iput-object p2, v2, Lcom/inmobi/media/c40;->a:Ljava/lang/String;

    iput-object p1, v2, Lcom/inmobi/media/c40;->b:Lkotlinx/coroutines/sync/Mutex;

    iput v5, v2, Lcom/inmobi/media/c40;->e:I

    invoke-interface {p1, v7, v2}, Lkotlinx/coroutines/sync/Mutex;->lock(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-ne p3, v3, :cond_8

    :goto_3
    return-object v3

    .line 251
    :cond_8
    :goto_4
    :try_start_4
    sput-object p2, Lcom/inmobi/media/d40;->c:Ljava/lang/String;

    .line 252
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 253
    sget-object p3, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-eqz p3, :cond_9

    .line 254
    sget-object v1, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    const-string v1, "purchase_store"

    invoke-static {p3, v1}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object p3

    goto :goto_5

    :cond_9
    move-object p3, v7

    :goto_5
    if-eqz p3, :cond_a

    .line 255
    const-string v1, "purchase_pref"

    sget-object v2, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    const/4 v2, 0x0

    .line 256
    invoke-virtual {p3, v1, p2, v2}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 257
    :cond_a
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 480
    :try_start_5
    invoke-interface {p1, v7}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    goto :goto_6

    :catchall_0
    move-exception p2

    invoke-interface {p1, v7}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    throw p2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 481
    :cond_b
    :goto_6
    sget-object p1, Lcom/inmobi/media/d40;->e:Lcom/inmobi/media/b50;

    if-eqz p1, :cond_c

    .line 482
    iget-object p1, p1, Lcom/inmobi/media/b50;->a:Lcom/inmobi/media/w30;

    if-eqz p1, :cond_c

    .line 483
    iget-object p1, p1, Lcom/inmobi/media/w30;->a:Lcom/android/billingclient/api/BillingClient;

    if-eqz p1, :cond_c

    goto :goto_7

    :catchall_1
    move-exception p1

    .line 485
    :try_start_6
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object p1

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 486
    sget-object p1, Lcom/inmobi/media/d40;->e:Lcom/inmobi/media/b50;

    if-eqz p1, :cond_c

    .line 487
    iget-object p1, p1, Lcom/inmobi/media/b50;->a:Lcom/inmobi/media/w30;

    if-eqz p1, :cond_c

    .line 488
    iget-object p1, p1, Lcom/inmobi/media/w30;->a:Lcom/android/billingclient/api/BillingClient;

    if-eqz p1, :cond_c

    .line 483
    :goto_7
    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingClient;->endConnection()V

    .line 484
    :cond_c
    sput-object v7, Lcom/inmobi/media/d40;->e:Lcom/inmobi/media/b50;

    .line 489
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    :catchall_2
    move-exception p1

    .line 490
    sget-object p2, Lcom/inmobi/media/d40;->e:Lcom/inmobi/media/b50;

    if-eqz p2, :cond_d

    .line 491
    iget-object p2, p2, Lcom/inmobi/media/b50;->a:Lcom/inmobi/media/w30;

    if-eqz p2, :cond_d

    .line 492
    iget-object p2, p2, Lcom/inmobi/media/w30;->a:Lcom/android/billingclient/api/BillingClient;

    if-eqz p2, :cond_d

    invoke-virtual {p2}, Lcom/android/billingclient/api/BillingClient;->endConnection()V

    .line 493
    :cond_d
    sput-object v7, Lcom/inmobi/media/d40;->e:Lcom/inmobi/media/b50;

    .line 494
    throw p1
.end method

.method public final a(Landroid/content/Context;Lorg/json/JSONObject;ILkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;
    .locals 17

    move-object/from16 v0, p4

    instance-of v1, v0, Lcom/inmobi/media/a40;

    if-eqz v1, :cond_0

    move-object v1, v0

    check-cast v1, Lcom/inmobi/media/a40;

    iget v2, v1, Lcom/inmobi/media/a40;->h:I

    const/high16 v3, -0x80000000

    and-int v4, v2, v3

    if-eqz v4, :cond_0

    sub-int/2addr v2, v3

    iput v2, v1, Lcom/inmobi/media/a40;->h:I

    move-object/from16 v2, p0

    goto :goto_0

    :cond_0
    new-instance v1, Lcom/inmobi/media/a40;

    move-object/from16 v2, p0

    invoke-direct {v1, v2, v0}, Lcom/inmobi/media/a40;-><init>(Lcom/inmobi/media/d40;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)V

    :goto_0
    iget-object v0, v1, Lcom/inmobi/media/a40;->f:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v3

    .line 495
    iget v4, v1, Lcom/inmobi/media/a40;->h:I

    const/4 v5, 0x2

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eqz v4, :cond_3

    if-eq v4, v6, :cond_2

    if-ne v4, v5, :cond_1

    iget-object v3, v1, Lcom/inmobi/media/a40;->b:Ljava/lang/Object;

    check-cast v3, Lkotlinx/coroutines/sync/Mutex;

    iget-object v1, v1, Lcom/inmobi/media/a40;->a:Ljava/lang/Object;

    check-cast v1, Lcom/inmobi/media/b50;

    :try_start_0
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto/16 :goto_5

    :catchall_0
    move-exception v0

    goto/16 :goto_6

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget v4, v1, Lcom/inmobi/media/a40;->e:I

    iget-object v6, v1, Lcom/inmobi/media/a40;->d:Lkotlinx/coroutines/sync/Mutex;

    iget-object v8, v1, Lcom/inmobi/media/a40;->c:Lcom/inmobi/media/b50;

    iget-object v9, v1, Lcom/inmobi/media/a40;->b:Ljava/lang/Object;

    check-cast v9, Ljava/util/Map;

    iget-object v10, v1, Lcom/inmobi/media/a40;->a:Ljava/lang/Object;

    check-cast v10, Landroid/content/Context;

    :try_start_1
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    move v11, v4

    move-object v14, v10

    :goto_1
    move-object v13, v8

    move-object v12, v9

    goto/16 :goto_3

    :catch_0
    move-exception v0

    goto/16 :goto_8

    :cond_3
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 496
    invoke-static {}, Lcom/inmobi/media/d40;->c()Lcom/inmobi/media/core/config/models/SignalsConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/SignalsConfig;->getPurchases()Lcom/inmobi/media/core/config/models/SignalsConfig$Purchases;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/SignalsConfig$Purchases;->getInapp()Z

    move-result v0

    if-nez v0, :cond_4

    return-object v7

    .line 497
    :cond_4
    invoke-static/range {p1 .. p1}, Lcom/inmobi/media/d40;->a(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_5

    return-object v7

    .line 500
    :cond_5
    invoke-static/range {p2 .. p2}, Lcom/inmobi/media/m40;->a(Lorg/json/JSONObject;)Ljava/util/Map;

    move-result-object v0

    .line 501
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_6

    return-object v7

    .line 505
    :cond_6
    sget-object v4, Lcom/inmobi/media/r4;->a:Lcom/inmobi/media/r4;

    invoke-static {}, Lcom/inmobi/media/r4;->a()Lcom/inmobi/media/g4;

    move-result-object v4

    .line 678
    new-instance v9, Ljava/util/LinkedHashMap;

    invoke-direct {v9}, Ljava/util/LinkedHashMap;-><init>()V

    .line 679
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_7
    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/Map$Entry;

    .line 680
    invoke-interface {v8}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    .line 681
    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 690
    iget-object v11, v4, Lcom/inmobi/media/g4;->c:Ljava/util/Set;

    invoke-interface {v11, v10}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_7

    .line 691
    invoke-interface {v8}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v10

    invoke-interface {v8}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v8

    invoke-interface {v9, v10, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    .line 692
    :cond_8
    invoke-interface {v9}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    return-object v7

    .line 696
    :cond_9
    new-instance v8, Lcom/inmobi/media/b50;

    invoke-direct {v8}, Lcom/inmobi/media/b50;-><init>()V

    .line 698
    :try_start_2
    sget-object v0, Lcom/inmobi/media/d40;->f:Lkotlinx/coroutines/sync/Mutex;

    move-object/from16 v4, p1

    .line 875
    iput-object v4, v1, Lcom/inmobi/media/a40;->a:Ljava/lang/Object;

    iput-object v9, v1, Lcom/inmobi/media/a40;->b:Ljava/lang/Object;

    iput-object v8, v1, Lcom/inmobi/media/a40;->c:Lcom/inmobi/media/b50;

    iput-object v0, v1, Lcom/inmobi/media/a40;->d:Lkotlinx/coroutines/sync/Mutex;

    move/from16 v10, p3

    iput v10, v1, Lcom/inmobi/media/a40;->e:I

    iput v6, v1, Lcom/inmobi/media/a40;->h:I

    invoke-interface {v0, v7, v1}, Lkotlinx/coroutines/sync/Mutex;->lock(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v6
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    if-ne v6, v3, :cond_a

    goto :goto_4

    :cond_a
    move-object v6, v0

    move-object v14, v4

    move v11, v10

    goto/16 :goto_1

    .line 876
    :goto_3
    :try_start_3
    sget-object v0, Lkotlin/time/Duration;->Companion:Lkotlin/time/Duration$Companion;

    .line 877
    invoke-static {}, Lcom/inmobi/media/d40;->c()Lcom/inmobi/media/core/config/models/SignalsConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/SignalsConfig;->getPurchases()Lcom/inmobi/media/core/config/models/SignalsConfig$Purchases;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/SignalsConfig$Purchases;->getFetchTimeout()I

    move-result v0

    int-to-long v8, v0

    const-wide/16 v15, 0x3e8

    mul-long/2addr v8, v15

    .line 878
    sget-object v0, Lkotlin/time/DurationUnit;->MILLISECONDS:Lkotlin/time/DurationUnit;

    invoke-static {v8, v9, v0}, Lkotlin/time/DurationKt;->toDuration(JLkotlin/time/DurationUnit;)J

    move-result-wide v8

    new-instance v10, Lcom/inmobi/media/b40;

    const/4 v15, 0x0

    invoke-direct/range {v10 .. v15}, Lcom/inmobi/media/b40;-><init>(ILjava/util/Map;Lcom/inmobi/media/b50;Landroid/content/Context;Lkotlin/coroutines/Continuation;)V

    iput-object v13, v1, Lcom/inmobi/media/a40;->a:Ljava/lang/Object;

    iput-object v6, v1, Lcom/inmobi/media/a40;->b:Ljava/lang/Object;

    iput-object v7, v1, Lcom/inmobi/media/a40;->c:Lcom/inmobi/media/b50;

    iput-object v7, v1, Lcom/inmobi/media/a40;->d:Lkotlinx/coroutines/sync/Mutex;

    iput v5, v1, Lcom/inmobi/media/a40;->h:I

    invoke-static {v8, v9, v10, v1}, Lkotlinx/coroutines/TimeoutKt;->withTimeoutOrNull-KLykuaI(JLkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-ne v0, v3, :cond_b

    :goto_4
    return-object v3

    :cond_b
    move-object v3, v6

    move-object v1, v13

    .line 879
    :goto_5
    :try_start_4
    check-cast v0, Lorg/json/JSONObject;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 1086
    :try_start_5
    invoke-interface {v3, v7}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 1087
    iget-object v1, v1, Lcom/inmobi/media/b50;->a:Lcom/inmobi/media/w30;

    if-eqz v1, :cond_c

    .line 1088
    iget-object v1, v1, Lcom/inmobi/media/w30;->a:Lcom/android/billingclient/api/BillingClient;

    if-eqz v1, :cond_c

    invoke-virtual {v1}, Lcom/android/billingclient/api/BillingClient;->endConnection()V

    :cond_c
    return-object v0

    :catchall_1
    move-exception v0

    move-object v8, v1

    goto :goto_9

    :catch_1
    move-exception v0

    move-object v8, v1

    goto :goto_8

    :goto_6
    move-object v13, v1

    move-object v6, v3

    goto :goto_7

    :catchall_2
    move-exception v0

    .line 1089
    :goto_7
    :try_start_6
    invoke-interface {v6, v7}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    throw v0
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_2
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    :catchall_3
    move-exception v0

    move-object v8, v13

    goto :goto_9

    :catch_2
    move-exception v0

    move-object v8, v13

    goto :goto_8

    :catchall_4
    move-exception v0

    goto :goto_9

    .line 1090
    :goto_8
    :try_start_7
    sget-object v1, Lcom/inmobi/media/cn;->a:Lkotlin/Lazy;

    new-instance v1, Lcom/inmobi/media/e8;

    invoke-direct {v1, v0}, Lcom/inmobi/media/e8;-><init>(Ljava/lang/Throwable;)V

    invoke-static {v1}, Lcom/inmobi/media/cn;->a(Lcom/inmobi/media/e8;)V

    .line 1091
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Failed to get purchase data for Synapse: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    .line 1092
    iget-object v0, v8, Lcom/inmobi/media/b50;->a:Lcom/inmobi/media/w30;

    if-eqz v0, :cond_d

    .line 1093
    iget-object v0, v0, Lcom/inmobi/media/w30;->a:Lcom/android/billingclient/api/BillingClient;

    if-eqz v0, :cond_d

    invoke-virtual {v0}, Lcom/android/billingclient/api/BillingClient;->endConnection()V

    :cond_d
    return-object v7

    .line 1094
    :goto_9
    iget-object v1, v8, Lcom/inmobi/media/b50;->a:Lcom/inmobi/media/w30;

    if-eqz v1, :cond_e

    .line 1095
    iget-object v1, v1, Lcom/inmobi/media/w30;->a:Lcom/android/billingclient/api/BillingClient;

    if-eqz v1, :cond_e

    invoke-virtual {v1}, Lcom/android/billingclient/api/BillingClient;->endConnection()V

    .line 1096
    :cond_e
    throw v0
.end method

.method public final a(Ljava/util/Set;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;
    .locals 10

    instance-of v0, p2, Lcom/inmobi/media/x30;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lcom/inmobi/media/x30;

    iget v1, v0, Lcom/inmobi/media/x30;->e:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/inmobi/media/x30;->e:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/inmobi/media/x30;

    invoke-direct {v0, p0, p2}, Lcom/inmobi/media/x30;-><init>(Lcom/inmobi/media/d40;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)V

    :goto_0
    iget-object p2, v0, Lcom/inmobi/media/x30;->c:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 1111
    iget v2, v0, Lcom/inmobi/media/x30;->e:I

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p1, v0, Lcom/inmobi/media/x30;->b:Lkotlinx/coroutines/sync/Mutex;

    iget-object v0, v0, Lcom/inmobi/media/x30;->a:Ljava/util/Set;

    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object p2, p1

    move-object p1, v0

    goto :goto_1

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 1112
    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_3

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 1113
    :cond_3
    sget-object p2, Lcom/inmobi/media/d40;->d:Lkotlinx/coroutines/sync/Mutex;

    .line 1172
    iput-object p1, v0, Lcom/inmobi/media/x30;->a:Ljava/util/Set;

    iput-object p2, v0, Lcom/inmobi/media/x30;->b:Lkotlinx/coroutines/sync/Mutex;

    iput v3, v0, Lcom/inmobi/media/x30;->e:I

    invoke-interface {p2, v4, v0}, Lkotlinx/coroutines/sync/Mutex;->lock(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v1, :cond_4

    return-object v1

    .line 1173
    :cond_4
    :goto_1
    :try_start_0
    sget-object v0, Lcom/inmobi/media/d40;->c:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v1, "purchase_store"

    const-string v2, "purchase_pref"

    if-nez v0, :cond_7

    .line 1174
    :try_start_1
    sget-object v0, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-eqz v0, :cond_5

    .line 1175
    sget-object v3, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v0, v1}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object v0

    goto :goto_2

    :cond_5
    move-object v0, v4

    :goto_2
    if-eqz v0, :cond_6

    .line 1177
    iget-object v0, v0, Lcom/inmobi/media/lp;->a:Landroid/content/SharedPreferences;

    invoke-interface {v0, v2, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_3

    :cond_6
    move-object v0, v4

    :goto_3
    if-nez v0, :cond_7

    goto/16 :goto_a

    .line 1178
    :cond_7
    invoke-static {v0}, Lcom/inmobi/media/q40;->a(Ljava/lang/String;)Lcom/inmobi/media/p40;

    move-result-object v0

    if-nez v0, :cond_8

    goto/16 :goto_a

    .line 1179
    :cond_8
    iget-object v3, v0, Lcom/inmobi/media/p40;->c:Ljava/util/List;

    .line 1180
    new-instance v5, Ljava/util/ArrayList;

    const/16 v6, 0xa

    invoke-static {v3, v6}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v6

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    .line 1181
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_4
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_b

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 1182
    check-cast v6, Lcom/inmobi/media/e40;

    .line 1183
    iget-object v6, v6, Lcom/inmobi/media/e40;->a:Ljava/util/Map;

    .line 1184
    new-instance v7, Ljava/util/LinkedHashMap;

    invoke-direct {v7}, Ljava/util/LinkedHashMap;-><init>()V

    .line 1185
    invoke-interface {v6}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_9
    :goto_5
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_a

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/Map$Entry;

    .line 1186
    invoke-interface {v8}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 1187
    invoke-interface {p1, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_9

    .line 1251
    invoke-interface {v8}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v9

    invoke-interface {v8}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v7, v9, v8}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_5

    .line 1252
    :cond_a
    new-instance v6, Lcom/inmobi/media/e40;

    invoke-direct {v6, v7}, Lcom/inmobi/media/e40;-><init>(Ljava/util/Map;)V

    .line 1312
    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 1321
    :cond_b
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 1322
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v6, 0x0

    move v7, v6

    :cond_c
    :goto_6
    if-ge v7, v3, :cond_d

    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    add-int/lit8 v7, v7, 0x1

    move-object v9, v8

    check-cast v9, Lcom/inmobi/media/e40;

    .line 1323
    iget-object v9, v9, Lcom/inmobi/media/e40;->a:Ljava/util/Map;

    .line 1324
    invoke-interface {v9}, Ljava/util/Map;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_c

    .line 1393
    invoke-virtual {p1, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_6

    .line 1394
    :cond_d
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v3

    .line 1395
    iget-object v5, v0, Lcom/inmobi/media/p40;->c:Ljava/util/List;

    .line 1396
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ne v3, v5, :cond_10

    .line 1397
    iget-object v3, v0, Lcom/inmobi/media/p40;->c:Ljava/util/List;

    .line 1398
    invoke-static {p1, v3}, Lkotlin/collections/CollectionsKt;->zip(Ljava/lang/Iterable;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v3

    .line 1467
    instance-of v5, v3, Ljava/util/Collection;

    if-eqz v5, :cond_e

    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_e

    goto/16 :goto_a

    .line 1468
    :cond_e
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_f
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_17

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlin/Pair;

    invoke-virtual {v5}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/inmobi/media/e40;

    invoke-virtual {v5}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/inmobi/media/e40;

    .line 1469
    iget-object v7, v7, Lcom/inmobi/media/e40;->a:Ljava/util/Map;

    iget-object v5, v5, Lcom/inmobi/media/e40;->a:Ljava/util/Map;

    .line 1470
    invoke-static {v7, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_f

    .line 1471
    :cond_10
    iget v3, v0, Lcom/inmobi/media/p40;->a:I

    iget v0, v0, Lcom/inmobi/media/p40;->b:I

    .line 1472
    sget-object v5, Lcom/inmobi/media/q40;->a:Ljava/util/Set;

    .line 1473
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    if-lez v3, :cond_11

    .line 1474
    const-string v7, "p"

    invoke-virtual {v5, v7, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    :cond_11
    if-lez v0, :cond_12

    .line 1477
    const-string v3, "s"

    invoke-virtual {v5, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1478
    :cond_12
    invoke-static {v5, p1}, Lcom/inmobi/media/q40;->a(Lorg/json/JSONObject;Ljava/util/List;)Lorg/json/JSONObject;

    move-result-object p1

    .line 1479
    invoke-virtual {p1}, Lorg/json/JSONObject;->length()I

    move-result v0

    if-nez v0, :cond_13

    move-object p1, v4

    goto :goto_7

    .line 1482
    :cond_13
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_7
    if-nez p1, :cond_15

    .line 1483
    sput-object v4, Lcom/inmobi/media/d40;->c:Ljava/lang/String;

    .line 1484
    const-string p1, ""

    .line 1485
    sget-object v0, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-eqz v0, :cond_14

    .line 1486
    sget-object v3, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v0, v1}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object v0

    goto :goto_8

    :cond_14
    move-object v0, v4

    :goto_8
    if-eqz v0, :cond_17

    .line 1487
    sget-object v1, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1488
    invoke-virtual {v0, v2, p1, v6}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;Ljava/lang/String;Z)V

    goto :goto_a

    .line 1489
    :cond_15
    sput-object p1, Lcom/inmobi/media/d40;->c:Ljava/lang/String;

    .line 1490
    sget-object v0, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-eqz v0, :cond_16

    .line 1491
    sget-object v3, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v0, v1}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object v0

    goto :goto_9

    :cond_16
    move-object v0, v4

    :goto_9
    if-eqz v0, :cond_17

    .line 1492
    sget-object v1, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1493
    invoke-virtual {v0, v2, p1, v6}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 1494
    :cond_17
    :goto_a
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1553
    invoke-interface {p2, v4}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    return-object p1

    :catchall_0
    move-exception p1

    invoke-interface {p2, v4}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    throw p1
.end method
