.class public final Lcom/moloco/sdk/internal/bidresponsecapture/c;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nBidResponseCaptureScope.kt\nKotlin\n*S Kotlin\n*F\n+ 1 BidResponseCaptureScope.kt\ncom/moloco/sdk/internal/bidresponsecapture/BidResponseCaptureScope\n+ 2 CoroutineExceptionHandler.kt\nkotlinx/coroutines/CoroutineExceptionHandlerKt\n*L\n1#1,25:1\n47#2,4:26\n*S KotlinDebug\n*F\n+ 1 BidResponseCaptureScope.kt\ncom/moloco/sdk/internal/bidresponsecapture/BidResponseCaptureScope\n*L\n16#1:26,4\n*E\n"
.end annotation


# static fields
.field public static final a:Lcom/moloco/sdk/internal/bidresponsecapture/c;

.field public static final b:Ljava/lang/String; = "BidResponseCaptureScope"

.field public static final c:Lkotlinx/coroutines/CoroutineExceptionHandler;

.field public static final d:Lkotlinx/coroutines/CoroutineScope;

.field public static final e:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/moloco/sdk/internal/bidresponsecapture/c;

    invoke-direct {v0}, Lcom/moloco/sdk/internal/bidresponsecapture/c;-><init>()V

    sput-object v0, Lcom/moloco/sdk/internal/bidresponsecapture/c;->a:Lcom/moloco/sdk/internal/bidresponsecapture/c;

    .line 1
    sget-object v0, Lkotlinx/coroutines/CoroutineExceptionHandler;->Key:Lkotlinx/coroutines/CoroutineExceptionHandler$Key;

    new-instance v1, Lcom/moloco/sdk/internal/bidresponsecapture/c$a;

    invoke-direct {v1, v0}, Lcom/moloco/sdk/internal/bidresponsecapture/c$a;-><init>(Lkotlinx/coroutines/CoroutineExceptionHandler$Key;)V

    .line 2
    sput-object v1, Lcom/moloco/sdk/internal/bidresponsecapture/c;->c:Lkotlinx/coroutines/CoroutineExceptionHandler;

    const/4 v0, 0x0

    const/4 v2, 0x1

    .line 9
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

    sput-object v0, Lcom/moloco/sdk/internal/bidresponsecapture/c;->d:Lkotlinx/coroutines/CoroutineScope;

    const/16 v0, 0x8

    sput v0, Lcom/moloco/sdk/internal/bidresponsecapture/c;->e:I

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
    sget-object v0, Lcom/moloco/sdk/internal/bidresponsecapture/c;->d:Lkotlinx/coroutines/CoroutineScope;

    return-object v0
.end method
