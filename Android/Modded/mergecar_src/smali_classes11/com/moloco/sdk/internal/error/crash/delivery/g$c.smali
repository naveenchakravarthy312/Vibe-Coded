.class public final Lcom/moloco/sdk/internal/error/crash/delivery/g$c;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moloco/sdk/internal/error/crash/delivery/g;->a(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.moloco.sdk.internal.error.crash.delivery.SendPendingCrashReportsUseCaseImpl"
    f = "SendPendingCrashReportsUseCase.kt"
    i = {
        0x0,
        0x0,
        0x1,
        0x2,
        0x2,
        0x2,
        0x4
    }
    l = {
        0x51,
        0x55,
        0x68,
        0x6a,
        0x72,
        0x76,
        0x7c
    }
    m = "deliver"
    n = {
        "this",
        "now",
        "reason",
        "this",
        "row",
        "now",
        "notBefore"
    }
    s = {
        "L$0",
        "J$0",
        "L$0",
        "L$0",
        "L$1",
        "J$0",
        "J$0"
    }
.end annotation


# instance fields
.field public a:Ljava/lang/Object;

.field public b:Ljava/lang/Object;

.field public c:J

.field public synthetic d:Ljava/lang/Object;

.field public final synthetic e:Lcom/moloco/sdk/internal/error/crash/delivery/g;

.field public f:I


# direct methods
.method public constructor <init>(Lcom/moloco/sdk/internal/error/crash/delivery/g;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/moloco/sdk/internal/error/crash/delivery/g;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/moloco/sdk/internal/error/crash/delivery/g$c;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/moloco/sdk/internal/error/crash/delivery/g$c;->e:Lcom/moloco/sdk/internal/error/crash/delivery/g;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iput-object p1, p0, Lcom/moloco/sdk/internal/error/crash/delivery/g$c;->d:Ljava/lang/Object;

    iget p1, p0, Lcom/moloco/sdk/internal/error/crash/delivery/g$c;->f:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/moloco/sdk/internal/error/crash/delivery/g$c;->f:I

    iget-object p1, p0, Lcom/moloco/sdk/internal/error/crash/delivery/g$c;->e:Lcom/moloco/sdk/internal/error/crash/delivery/g;

    const-wide/16 v0, 0x0

    invoke-static {p1, v0, v1, p0}, Lcom/moloco/sdk/internal/error/crash/delivery/g;->a(Lcom/moloco/sdk/internal/error/crash/delivery/g;JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
