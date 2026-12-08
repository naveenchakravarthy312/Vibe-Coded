.class public final Lcom/moloco/sdk/internal/error/crash/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/moloco/sdk/internal/error/crash/a;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/moloco/sdk/internal/error/crash/b$a;
    }
.end annotation


# static fields
.field public static final d:Lcom/moloco/sdk/internal/error/crash/b$a;

.field public static final e:I

.field public static final f:Ljava/lang/String; = "CrashDetectorService"
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field


# instance fields
.field public final a:Lcom/moloco/sdk/internal/error/crash/c;

.field public final b:Lcom/moloco/sdk/internal/error/crash/i;

.field public c:Ljava/lang/Thread$UncaughtExceptionHandler;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/moloco/sdk/internal/error/crash/b$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/moloco/sdk/internal/error/crash/b$a;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/moloco/sdk/internal/error/crash/b;->d:Lcom/moloco/sdk/internal/error/crash/b$a;

    const/16 v0, 0x8

    sput v0, Lcom/moloco/sdk/internal/error/crash/b;->e:I

    return-void
.end method

.method public constructor <init>(Lcom/moloco/sdk/internal/error/crash/c;Lcom/moloco/sdk/internal/error/crash/i;)V
    .locals 1

    const-string v0, "crashHandler"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "metrics"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/moloco/sdk/internal/error/crash/b;->a:Lcom/moloco/sdk/internal/error/crash/c;

    .line 3
    iput-object p2, p0, Lcom/moloco/sdk/internal/error/crash/b;->b:Lcom/moloco/sdk/internal/error/crash/i;

    return-void
.end method

.method public synthetic constructor <init>(Lcom/moloco/sdk/internal/error/crash/c;Lcom/moloco/sdk/internal/error/crash/i;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    .line 4
    new-instance p2, Lcom/moloco/sdk/internal/error/crash/i;

    sget-object p3, Lcom/moloco/sdk/acm/recorder/MetricsRecorder;->Companion:Lcom/moloco/sdk/acm/recorder/MetricsRecorder$Companion;

    invoke-virtual {p3}, Lcom/moloco/sdk/acm/recorder/MetricsRecorder$Companion;->withNoMediation()Lcom/moloco/sdk/acm/recorder/MetricsRecorder;

    move-result-object p3

    invoke-direct {p2, p3}, Lcom/moloco/sdk/internal/error/crash/i;-><init>(Lcom/moloco/sdk/acm/recorder/MetricsRecorder;)V

    .line 5
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/moloco/sdk/internal/error/crash/b;-><init>(Lcom/moloco/sdk/internal/error/crash/c;Lcom/moloco/sdk/internal/error/crash/i;)V

    return-void
.end method

.method public static final synthetic a(Lcom/moloco/sdk/internal/error/crash/b;)Lcom/moloco/sdk/internal/error/crash/c;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/moloco/sdk/internal/error/crash/b;->a:Lcom/moloco/sdk/internal/error/crash/c;

    return-object p0
.end method

.method public static final synthetic a(Lcom/moloco/sdk/internal/error/crash/b;Ljava/lang/Thread$UncaughtExceptionHandler;)V
    .locals 0

    .line 2
    iput-object p1, p0, Lcom/moloco/sdk/internal/error/crash/b;->c:Ljava/lang/Thread$UncaughtExceptionHandler;

    return-void
.end method

.method public static final synthetic b(Lcom/moloco/sdk/internal/error/crash/b;)Lcom/moloco/sdk/internal/error/crash/i;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/moloco/sdk/internal/error/crash/b;->b:Lcom/moloco/sdk/internal/error/crash/i;

    return-object p0
.end method

.method public static final synthetic c(Lcom/moloco/sdk/internal/error/crash/b;)Ljava/lang/Thread$UncaughtExceptionHandler;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/moloco/sdk/internal/error/crash/b;->c:Ljava/lang/Thread$UncaughtExceptionHandler;

    return-object p0
.end method


# virtual methods
.method public a(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 3
    invoke-static {}, Lcom/moloco/sdk/internal/scheduling/b;->a()Lcom/moloco/sdk/internal/scheduling/DispatcherProvider;

    move-result-object v0

    invoke-interface {v0}, Lcom/moloco/sdk/internal/scheduling/DispatcherProvider;->getMain()Lkotlin/coroutines/CoroutineContext;

    move-result-object v0

    new-instance v1, Lcom/moloco/sdk/internal/error/crash/b$b;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/moloco/sdk/internal/error/crash/b$b;-><init>(Lcom/moloco/sdk/internal/error/crash/b;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v1, p1}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    if-ne p1, v0, :cond_0

    return-object p1

    :cond_0
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
