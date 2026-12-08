.class public final Lcom/moloco/sdk/internal/bidsession/c$e;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moloco/sdk/internal/bidsession/c;->a(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        0x0
    }
    l = {
        0x7a
    }
    m = "restore"
    n = {
        "this",
        "generation"
    }
    s = {
        "L$0",
        "I$0"
    }
.end annotation


# instance fields
.field public a:Ljava/lang/Object;

.field public b:I

.field public synthetic c:Ljava/lang/Object;

.field public final synthetic d:Lcom/moloco/sdk/internal/bidsession/c;

.field public e:I


# direct methods
.method public constructor <init>(Lcom/moloco/sdk/internal/bidsession/c;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/moloco/sdk/internal/bidsession/c;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/moloco/sdk/internal/bidsession/c$e;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/moloco/sdk/internal/bidsession/c$e;->d:Lcom/moloco/sdk/internal/bidsession/c;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lcom/moloco/sdk/internal/bidsession/c$e;->c:Ljava/lang/Object;

    iget p1, p0, Lcom/moloco/sdk/internal/bidsession/c$e;->e:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/moloco/sdk/internal/bidsession/c$e;->e:I

    iget-object p1, p0, Lcom/moloco/sdk/internal/bidsession/c$e;->d:Lcom/moloco/sdk/internal/bidsession/c;

    const/4 v0, 0x0

    invoke-static {p1, v0, p0}, Lcom/moloco/sdk/internal/bidsession/c;->a(Lcom/moloco/sdk/internal/bidsession/c;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
