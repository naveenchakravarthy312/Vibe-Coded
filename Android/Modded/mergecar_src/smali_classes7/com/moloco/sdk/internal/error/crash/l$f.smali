.class public final Lcom/moloco/sdk/internal/error/crash/l$f;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moloco/sdk/internal/error/crash/l;->a(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.moloco.sdk.internal.error.crash.CrashReportingServiceImpl"
    f = "CrashReportingService.kt"
    i = {
        0x0,
        0x1
    }
    l = {
        0xdf,
        0xe1
    }
    m = "scanPendingReports"
    n = {
        "this",
        "this"
    }
    s = {
        "L$0",
        "L$0"
    }
.end annotation


# instance fields
.field public a:Ljava/lang/Object;

.field public synthetic b:Ljava/lang/Object;

.field public final synthetic c:Lcom/moloco/sdk/internal/error/crash/l;

.field public d:I


# direct methods
.method public constructor <init>(Lcom/moloco/sdk/internal/error/crash/l;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/moloco/sdk/internal/error/crash/l;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/moloco/sdk/internal/error/crash/l$f;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/moloco/sdk/internal/error/crash/l$f;->c:Lcom/moloco/sdk/internal/error/crash/l;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lcom/moloco/sdk/internal/error/crash/l$f;->b:Ljava/lang/Object;

    iget p1, p0, Lcom/moloco/sdk/internal/error/crash/l$f;->d:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/moloco/sdk/internal/error/crash/l$f;->d:I

    iget-object p1, p0, Lcom/moloco/sdk/internal/error/crash/l$f;->c:Lcom/moloco/sdk/internal/error/crash/l;

    invoke-static {p1, p0}, Lcom/moloco/sdk/internal/error/crash/l;->a(Lcom/moloco/sdk/internal/error/crash/l;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
