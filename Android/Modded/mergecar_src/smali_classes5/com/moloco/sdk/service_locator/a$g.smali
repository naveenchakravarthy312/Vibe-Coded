.class public final Lcom/moloco/sdk/service_locator/a$g;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moloco/sdk/service_locator/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "g"
.end annotation


# static fields
.field public static final a:Lcom/moloco/sdk/service_locator/a$g;

.field public static volatile b:Lcom/moloco/sdk/internal/a;

.field public static final c:Lkotlin/Lazy;

.field public static final d:Lkotlin/Lazy;

.field public static final e:Lkotlin/Lazy;

.field public static final f:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/moloco/sdk/service_locator/a$g;

    invoke-direct {v0}, Lcom/moloco/sdk/service_locator/a$g;-><init>()V

    sput-object v0, Lcom/moloco/sdk/service_locator/a$g;->a:Lcom/moloco/sdk/service_locator/a$g;

    .line 1
    new-instance v0, Lcom/moloco/sdk/service_locator/a$g$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/moloco/sdk/service_locator/a$g$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    sput-object v0, Lcom/moloco/sdk/service_locator/a$g;->c:Lkotlin/Lazy;

    .line 8
    new-instance v0, Lcom/moloco/sdk/service_locator/a$g$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/moloco/sdk/service_locator/a$g$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    sput-object v0, Lcom/moloco/sdk/service_locator/a$g;->d:Lkotlin/Lazy;

    .line 21
    new-instance v0, Lcom/moloco/sdk/service_locator/a$g$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/moloco/sdk/service_locator/a$g$$ExternalSyntheticLambda2;-><init>()V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    sput-object v0, Lcom/moloco/sdk/service_locator/a$g;->e:Lkotlin/Lazy;

    const/16 v0, 0x8

    sput v0, Lcom/moloco/sdk/service_locator/a$g;->f:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final d()Lcom/moloco/sdk/internal/services/init/e;
    .locals 10

    .line 1
    new-instance v0, Lcom/moloco/sdk/internal/services/init/e;

    .line 2
    sget-object v1, Lcom/moloco/sdk/service_locator/a$f;->a:Lcom/moloco/sdk/service_locator/a$f;

    move-object v2, v1

    invoke-virtual {v2}, Lcom/moloco/sdk/service_locator/a$f;->l()Lcom/moloco/sdk/internal/services/y;

    move-result-object v1

    .line 3
    invoke-virtual {v2}, Lcom/moloco/sdk/service_locator/a$f;->h()Lcom/moloco/sdk/internal/services/k;

    move-result-object v2

    .line 4
    sget-object v3, Lcom/moloco/sdk/service_locator/a$l;->a:Lcom/moloco/sdk/service_locator/a$l;

    invoke-virtual {v3}, Lcom/moloco/sdk/service_locator/a$l;->f()Lcom/moloco/sdk/internal/services/usertracker/f;

    move-result-object v3

    .line 8
    sget-object v4, Lcom/moloco/sdk/service_locator/a$j;->a:Lcom/moloco/sdk/service_locator/a$j;

    invoke-virtual {v4}, Lcom/moloco/sdk/service_locator/a$j;->a()Lio/ktor/client/HttpClient;

    move-result-object v8

    .line 9
    sget-object v4, Lcom/moloco/sdk/service_locator/a$i;->a:Lcom/moloco/sdk/service_locator/a$i;

    invoke-virtual {v4}, Lcom/moloco/sdk/service_locator/a$i;->d()Lcom/moloco/sdk/internal/services/d;

    move-result-object v9

    .line 10
    const-string v5, "https://sdkapi.dsp-api.moloco.com/v2/init"

    const-wide/16 v6, 0xbb8

    const-string v4, "4.13.0"

    invoke-direct/range {v0 .. v9}, Lcom/moloco/sdk/internal/services/init/e;-><init>(Lcom/moloco/sdk/internal/services/y;Lcom/moloco/sdk/internal/services/k;Lcom/moloco/sdk/internal/services/usertracker/f;Ljava/lang/String;Ljava/lang/String;JLio/ktor/client/HttpClient;Lcom/moloco/sdk/internal/services/d;)V

    return-object v0
.end method

.method public static final e()Lcom/moloco/sdk/internal/services/init/l;
    .locals 6

    .line 1
    new-instance v0, Lcom/moloco/sdk/internal/services/init/l;

    sget-object v1, Lcom/moloco/sdk/service_locator/a$g;->a:Lcom/moloco/sdk/service_locator/a$g;

    invoke-virtual {v1}, Lcom/moloco/sdk/service_locator/a$g;->a()Lcom/moloco/sdk/internal/services/init/d;

    move-result-object v1

    sget-object v2, Lcom/moloco/sdk/internal/services/init/g;->a:Lcom/moloco/sdk/internal/services/init/g$a;

    sget-object v3, Lcom/moloco/sdk/service_locator/a;->a:Lcom/moloco/sdk/service_locator/a;

    invoke-virtual {v3}, Lcom/moloco/sdk/service_locator/a;->a()Landroid/content/Context;

    move-result-object v3

    const-string v4, "moloco_sdk_init_cache"

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v4, "getSharedPreferences(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Lcom/moloco/sdk/internal/services/init/g$a;->a(Landroid/content/SharedPreferences;)Lcom/moloco/sdk/internal/services/init/g;

    move-result-object v2

    invoke-static {}, Lcom/moloco/sdk/internal/scheduling/b;->a()Lcom/moloco/sdk/internal/scheduling/DispatcherProvider;

    move-result-object v3

    invoke-interface {v3}, Lcom/moloco/sdk/internal/scheduling/DispatcherProvider;->getIo()Lkotlin/coroutines/CoroutineContext;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    invoke-static {v4, v5, v4}, Lkotlinx/coroutines/SupervisorKt;->SupervisorJob$default(Lkotlinx/coroutines/Job;ILjava/lang/Object;)Lkotlinx/coroutines/CompletableJob;

    move-result-object v4

    invoke-interface {v3, v4}, Lkotlin/coroutines/CoroutineContext;->plus(Lkotlin/coroutines/CoroutineContext;)Lkotlin/coroutines/CoroutineContext;

    move-result-object v3

    invoke-static {v3}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    invoke-direct {v0, v1, v2, v3}, Lcom/moloco/sdk/internal/services/init/l;-><init>(Lcom/moloco/sdk/internal/services/init/d;Lcom/moloco/sdk/internal/services/init/g;Lkotlinx/coroutines/CoroutineScope;)V

    return-object v0
.end method

.method public static final f()Lcom/moloco/sdk/internal/services/init/o;
    .locals 3

    .line 1
    new-instance v0, Lcom/moloco/sdk/internal/services/init/o;

    .line 3
    invoke-static {}, Lcom/moloco/sdk/xenoss/sdkdevkit/android/persistenttransport/c;->a()Lcom/moloco/sdk/xenoss/sdkdevkit/android/persistenttransport/a;

    move-result-object v1

    .line 4
    const-string v2, "https://sdkopmetrics-us.dsp-api.moloco.com/v1/tracking/init"

    invoke-direct {v0, v2, v1}, Lcom/moloco/sdk/internal/services/init/o;-><init>(Ljava/lang/String;Lcom/moloco/sdk/xenoss/sdkdevkit/android/persistenttransport/d;)V

    return-object v0
.end method


# virtual methods
.method public final a(Lcom/moloco/sdk/Init$SDKInitResponse;)Lcom/moloco/sdk/internal/a;
    .locals 3

    const-string v0, "initResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    sget-object v0, Lcom/moloco/sdk/service_locator/a$g;->b:Lcom/moloco/sdk/internal/a;

    if-nez v0, :cond_1

    monitor-enter p0

    .line 2
    :try_start_0
    sget-object v0, Lcom/moloco/sdk/service_locator/a$g;->b:Lcom/moloco/sdk/internal/a;

    if-nez v0, :cond_0

    .line 3
    new-instance v0, Lcom/moloco/sdk/internal/b;

    sget-object v1, Lcom/moloco/sdk/service_locator/a$l;->a:Lcom/moloco/sdk/service_locator/a$l;

    invoke-virtual {v1}, Lcom/moloco/sdk/service_locator/a$l;->b()Lcom/moloco/sdk/xenoss/sdkdevkit/android/core/services/a;

    move-result-object v1

    sget-object v2, Lcom/moloco/sdk/service_locator/a$i;->a:Lcom/moloco/sdk/service_locator/a$i;

    invoke-virtual {v2}, Lcom/moloco/sdk/service_locator/a$i;->e()Lcom/moloco/sdk/internal/services/s;

    move-result-object v2

    invoke-direct {v0, p1, v1, v2}, Lcom/moloco/sdk/internal/b;-><init>(Lcom/moloco/sdk/Init$SDKInitResponse;Lcom/moloco/sdk/xenoss/sdkdevkit/android/core/services/a;Lcom/moloco/sdk/internal/services/s;)V

    .line 4
    sput-object v0, Lcom/moloco/sdk/service_locator/a$g;->b:Lcom/moloco/sdk/internal/a;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 5
    :cond_0
    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1

    :cond_1
    return-object v0
.end method

.method public final a()Lcom/moloco/sdk/internal/services/init/d;
    .locals 1

    .line 6
    sget-object v0, Lcom/moloco/sdk/service_locator/a$g;->d:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/moloco/sdk/internal/services/init/d;

    return-object v0
.end method

.method public final b()Lcom/moloco/sdk/internal/services/init/k;
    .locals 1

    .line 1
    sget-object v0, Lcom/moloco/sdk/service_locator/a$g;->e:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/moloco/sdk/internal/services/init/k;

    return-object v0
.end method

.method public final c()Lcom/moloco/sdk/internal/services/init/n;
    .locals 1

    .line 1
    sget-object v0, Lcom/moloco/sdk/service_locator/a$g;->c:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/moloco/sdk/internal/services/init/n;

    return-object v0
.end method
