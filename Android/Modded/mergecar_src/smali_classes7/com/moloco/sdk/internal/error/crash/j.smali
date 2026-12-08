.class public final Lcom/moloco/sdk/internal/error/crash/j;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nCrashReportingScopes.kt\nKotlin\n*S Kotlin\n*F\n+ 1 CrashReportingScopes.kt\ncom/moloco/sdk/internal/error/crash/CrashReportingScopes\n+ 2 CoroutineExceptionHandler.kt\nkotlinx/coroutines/CoroutineExceptionHandlerKt\n*L\n1#1,35:1\n47#2,4:36\n*S KotlinDebug\n*F\n+ 1 CrashReportingScopes.kt\ncom/moloco/sdk/internal/error/crash/CrashReportingScopes\n*L\n24#1:36,4\n*E\n"
.end annotation


# static fields
.field public static final a:Lcom/moloco/sdk/internal/error/crash/j;

.field public static final b:Ljava/lang/String; = "CrashReportingScopes"

.field public static final c:Lkotlinx/coroutines/CoroutineExceptionHandler;

.field public static final d:Lkotlinx/coroutines/CoroutineScope;

.field public static final e:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/moloco/sdk/internal/error/crash/j;

    invoke-direct {v0}, Lcom/moloco/sdk/internal/error/crash/j;-><init>()V

    sput-object v0, Lcom/moloco/sdk/internal/error/crash/j;->a:Lcom/moloco/sdk/internal/error/crash/j;

    .line 1
    sget-object v0, Lkotlinx/coroutines/CoroutineExceptionHandler;->Key:Lkotlinx/coroutines/CoroutineExceptionHandler$Key;

    new-instance v1, Lcom/moloco/sdk/internal/error/crash/j$a;

    invoke-direct {v1, v0}, Lcom/moloco/sdk/internal/error/crash/j$a;-><init>(Lkotlinx/coroutines/CoroutineExceptionHandler$Key;)V

    .line 2
    sput-object v1, Lcom/moloco/sdk/internal/error/crash/j;->c:Lkotlinx/coroutines/CoroutineExceptionHandler;

    const/4 v0, 0x0

    const/4 v2, 0x1

    .line 11
    invoke-static {v0, v2, v0}, Lkotlinx/coroutines/SupervisorKt;->SupervisorJob$default(Lkotlinx/coroutines/Job;ILjava/lang/Object;)Lkotlinx/coroutines/CompletableJob;

    move-result-object v0

    invoke-static {}, Lcom/moloco/sdk/internal/scheduling/b;->a()Lcom/moloco/sdk/internal/scheduling/DispatcherProvider;

    move-result-object v2

    invoke-interface {v2}, Lcom/moloco/sdk/internal/scheduling/DispatcherProvider;->getIo()Lkotlin/coroutines/CoroutineContext;

    move-result-object v2

    invoke-interface {v0, v2}, Lkotlinx/coroutines/CompletableJob;->plus(Lkotlin/coroutines/CoroutineContext;)Lkotlin/coroutines/CoroutineContext;

    move-result-object v0

    invoke-interface {v0, v1}, Lkotlin/coroutines/CoroutineContext;->plus(Lkotlin/coroutines/CoroutineContext;)Lkotlin/coroutines/CoroutineContext;

    move-result-object v0

    invoke-static {v0}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    sput-object v0, Lcom/moloco/sdk/internal/error/crash/j;->d:Lkotlinx/coroutines/CoroutineScope;

    const/16 v0, 0x8

    sput v0, Lcom/moloco/sdk/internal/error/crash/j;->e:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()Lkotlinx/coroutines/CoroutineScope;
    .locals 1

    .line 1
    sget-object v0, Lcom/moloco/sdk/internal/error/crash/j;->d:Lkotlinx/coroutines/CoroutineScope;

    return-object v0
.end method
