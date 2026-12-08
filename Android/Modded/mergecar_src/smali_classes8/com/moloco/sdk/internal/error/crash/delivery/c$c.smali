.class public final Lcom/moloco/sdk/internal/error/crash/delivery/c$c;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moloco/sdk/internal/error/crash/delivery/c;->a(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.moloco.sdk.internal.error.crash.delivery.CrashReportDeliveryImpl"
    f = "CrashReportDelivery.kt"
    i = {
        0x0
    }
    l = {
        0x40
    }
    m = "enqueueAllPending"
    n = {
        "this"
    }
    s = {
        "L$0"
    }
.end annotation


# instance fields
.field public a:Ljava/lang/Object;

.field public synthetic b:Ljava/lang/Object;

.field public final synthetic c:Lcom/moloco/sdk/internal/error/crash/delivery/c;

.field public d:I


# direct methods
.method public constructor <init>(Lcom/moloco/sdk/internal/error/crash/delivery/c;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/moloco/sdk/internal/error/crash/delivery/c;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/moloco/sdk/internal/error/crash/delivery/c$c;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/moloco/sdk/internal/error/crash/delivery/c$c;->c:Lcom/moloco/sdk/internal/error/crash/delivery/c;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lcom/moloco/sdk/internal/error/crash/delivery/c$c;->b:Ljava/lang/Object;

    iget p1, p0, Lcom/moloco/sdk/internal/error/crash/delivery/c$c;->d:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/moloco/sdk/internal/error/crash/delivery/c$c;->d:I

    iget-object p1, p0, Lcom/moloco/sdk/internal/error/crash/delivery/c$c;->c:Lcom/moloco/sdk/internal/error/crash/delivery/c;

    invoke-virtual {p1, p0}, Lcom/moloco/sdk/internal/error/crash/delivery/c;->a(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
