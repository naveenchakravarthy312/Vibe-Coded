.class public final Lcom/moloco/sdk/internal/bidsession/c$f;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moloco/sdk/internal/bidsession/c;->a(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.moloco.sdk.internal.bidsession.BidSessionRepository"
    f = "BidSessionRepository.kt"
    i = {
        0x0,
        0x1
    }
    l = {
        0x6b,
        0x6d
    }
    m = "touchWithFallback"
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

.field public final synthetic c:Lcom/moloco/sdk/internal/bidsession/c;

.field public d:I


# direct methods
.method public constructor <init>(Lcom/moloco/sdk/internal/bidsession/c;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/moloco/sdk/internal/bidsession/c;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/moloco/sdk/internal/bidsession/c$f;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/moloco/sdk/internal/bidsession/c$f;->c:Lcom/moloco/sdk/internal/bidsession/c;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lcom/moloco/sdk/internal/bidsession/c$f;->b:Ljava/lang/Object;

    iget p1, p0, Lcom/moloco/sdk/internal/bidsession/c$f;->d:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/moloco/sdk/internal/bidsession/c$f;->d:I

    iget-object p1, p0, Lcom/moloco/sdk/internal/bidsession/c$f;->c:Lcom/moloco/sdk/internal/bidsession/c;

    invoke-virtual {p1, p0}, Lcom/moloco/sdk/internal/bidsession/c;->a(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
