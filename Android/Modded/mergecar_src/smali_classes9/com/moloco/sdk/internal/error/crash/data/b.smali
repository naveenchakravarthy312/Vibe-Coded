.class public final Lcom/moloco/sdk/internal/error/crash/data/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/moloco/sdk/internal/error/crash/data/a;


# static fields
.field public static final g:I = 0x8


# instance fields
.field public final e:Lcom/moloco/sdk/internal/error/crash/data/local/d;

.field public final f:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lcom/moloco/sdk/internal/error/crash/m;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Lcom/moloco/sdk/internal/error/crash/data/local/d;Lkotlin/jvm/functions/Function0;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/moloco/sdk/internal/error/crash/data/local/d;",
            "Lkotlin/jvm/functions/Function0<",
            "Lcom/moloco/sdk/internal/error/crash/m;",
            ">;)V"
        }
    .end annotation

    const-string v0, "localDataSource"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "tunables"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/moloco/sdk/internal/error/crash/data/b;->e:Lcom/moloco/sdk/internal/error/crash/data/local/d;

    .line 4
    iput-object p2, p0, Lcom/moloco/sdk/internal/error/crash/data/b;->f:Lkotlin/jvm/functions/Function0;

    return-void
.end method

.method public synthetic constructor <init>(Lcom/moloco/sdk/internal/error/crash/data/local/d;Lkotlin/jvm/functions/Function0;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    .line 5
    new-instance p2, Lcom/moloco/sdk/internal/error/crash/data/b$$ExternalSyntheticLambda0;

    invoke-direct {p2}, Lcom/moloco/sdk/internal/error/crash/data/b$$ExternalSyntheticLambda0;-><init>()V

    .line 6
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/moloco/sdk/internal/error/crash/data/b;-><init>(Lcom/moloco/sdk/internal/error/crash/data/local/d;Lkotlin/jvm/functions/Function0;)V

    return-void
.end method

.method public static final a()Lcom/moloco/sdk/internal/error/crash/m;
    .locals 1

    .line 1
    sget-object v0, Lcom/moloco/sdk/internal/error/crash/m;->h:Lcom/moloco/sdk/internal/error/crash/m$a;

    invoke-virtual {v0}, Lcom/moloco/sdk/internal/error/crash/m$a;->a()Lcom/moloco/sdk/internal/error/crash/m;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public a(Lcom/moloco/sdk/internal/error/crash/model/d;Ljava/lang/String;Ljava/lang/String;J)Ljava/lang/Long;
    .locals 10

    const-string v0, "report"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "crashAppVersion"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "reportingUrl"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    :try_start_0
    sget-object v0, Lcom/moloco/sdk/internal/error/crash/model/e;->a:Lcom/moloco/sdk/internal/error/crash/model/e;

    invoke-virtual {v0, p1}, Lcom/moloco/sdk/internal/error/crash/model/e;->a(Lcom/moloco/sdk/internal/error/crash/model/d;)Ljava/lang/String;

    move-result-object v3

    .line 3
    iget-object v0, p0, Lcom/moloco/sdk/internal/error/crash/data/b;->e:Lcom/moloco/sdk/internal/error/crash/data/local/d;

    invoke-interface {v0}, Lcom/moloco/sdk/internal/error/crash/data/local/d;->a()I

    move-result v0

    iget-object v1, p0, Lcom/moloco/sdk/internal/error/crash/data/b;->f:Lkotlin/jvm/functions/Function0;

    invoke-interface {v1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/moloco/sdk/internal/error/crash/m;

    invoke-virtual {v1}, Lcom/moloco/sdk/internal/error/crash/m;->m()I

    move-result v1

    sub-int/2addr v0, v1

    add-int/lit8 v0, v0, 0x1

    if-lez v0, :cond_0

    .line 5
    iget-object v1, p0, Lcom/moloco/sdk/internal/error/crash/data/b;->e:Lcom/moloco/sdk/internal/error/crash/data/local/d;

    invoke-interface {v1, v0}, Lcom/moloco/sdk/internal/error/crash/data/local/d;->a(I)V

    .line 7
    :cond_0
    iget-object v1, p0, Lcom/moloco/sdk/internal/error/crash/data/b;->e:Lcom/moloco/sdk/internal/error/crash/data/local/d;

    .line 8
    invoke-virtual {p1}, Lcom/moloco/sdk/internal/error/crash/model/d;->h()Ljava/lang/String;

    move-result-object v2

    .line 12
    invoke-virtual {p1}, Lcom/moloco/sdk/internal/error/crash/model/d;->z()J

    move-result-wide v4

    const/16 p1, 0x3e8

    int-to-long v6, p1

    mul-long/2addr v6, v4

    move-object v4, p2

    move-object v5, p3

    move-wide v8, p4

    .line 13
    invoke-interface/range {v1 .. v9}, Lcom/moloco/sdk/internal/error/crash/data/local/d;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJ)Ljava/lang/Long;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :catchall_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public a(JJLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JJ",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 14
    iget-object v0, p0, Lcom/moloco/sdk/internal/error/crash/data/b;->e:Lcom/moloco/sdk/internal/error/crash/data/local/d;

    move-wide v1, p1

    move-wide v3, p3

    move-object v5, p5

    invoke-interface/range {v0 .. v5}, Lcom/moloco/sdk/internal/error/crash/data/local/d;->a(JJLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p2

    if-ne p1, p2, :cond_0

    return-object p1

    :cond_0
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public c(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/moloco/sdk/internal/error/crash/data/b;->e:Lcom/moloco/sdk/internal/error/crash/data/local/d;

    invoke-interface {v0, p1, p2, p3}, Lcom/moloco/sdk/internal/error/crash/data/local/d;->c(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p2

    if-ne p1, p2, :cond_0

    return-object p1

    :cond_0
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public d(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/util/List<",
            "Lcom/moloco/sdk/internal/error/crash/model/k;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p3, Lcom/moloco/sdk/internal/error/crash/data/b$a;

    if-eqz v0, :cond_0

    move-object v0, p3

    check-cast v0, Lcom/moloco/sdk/internal/error/crash/data/b$a;

    iget v1, v0, Lcom/moloco/sdk/internal/error/crash/data/b$a;->d:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/moloco/sdk/internal/error/crash/data/b$a;->d:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/moloco/sdk/internal/error/crash/data/b$a;

    invoke-direct {v0, p0, p3}, Lcom/moloco/sdk/internal/error/crash/data/b$a;-><init>(Lcom/moloco/sdk/internal/error/crash/data/b;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p3, v0, Lcom/moloco/sdk/internal/error/crash/data/b$a;->b:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 1
    iget v2, v0, Lcom/moloco/sdk/internal/error/crash/data/b$a;->d:I

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v2, :cond_3

    if-eq v2, v4, :cond_2

    if-ne v2, v3, :cond_1

    invoke-static {p3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    return-object p3

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    iget-object p1, v0, Lcom/moloco/sdk/internal/error/crash/data/b$a;->a:Ljava/lang/Object;

    check-cast p1, Lcom/moloco/sdk/internal/error/crash/data/b;

    invoke-static {p3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    :cond_3
    invoke-static {p3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 2
    iget-object p3, p0, Lcom/moloco/sdk/internal/error/crash/data/b;->f:Lkotlin/jvm/functions/Function0;

    invoke-interface {p3}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/moloco/sdk/internal/error/crash/m;

    .line 3
    iget-object v2, p0, Lcom/moloco/sdk/internal/error/crash/data/b;->e:Lcom/moloco/sdk/internal/error/crash/data/local/d;

    .line 4
    invoke-virtual {p3}, Lcom/moloco/sdk/internal/error/crash/m;->o()J

    move-result-wide v5

    sub-long/2addr p1, v5

    .line 5
    invoke-virtual {p3}, Lcom/moloco/sdk/internal/error/crash/m;->k()I

    move-result p3

    .line 6
    iput-object p0, v0, Lcom/moloco/sdk/internal/error/crash/data/b$a;->a:Ljava/lang/Object;

    iput v4, v0, Lcom/moloco/sdk/internal/error/crash/data/b$a;->d:I

    invoke-interface {v2, p1, p2, p3, v0}, Lcom/moloco/sdk/internal/error/crash/data/local/d;->a(JILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_4

    goto :goto_2

    :cond_4
    move-object p1, p0

    .line 10
    :goto_1
    iget-object p1, p1, Lcom/moloco/sdk/internal/error/crash/data/b;->e:Lcom/moloco/sdk/internal/error/crash/data/local/d;

    const/4 p2, 0x0

    iput-object p2, v0, Lcom/moloco/sdk/internal/error/crash/data/b$a;->a:Ljava/lang/Object;

    iput v3, v0, Lcom/moloco/sdk/internal/error/crash/data/b$a;->d:I

    invoke-interface {p1, v0}, Lcom/moloco/sdk/internal/error/crash/data/local/d;->a(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_5

    :goto_2
    return-object v1

    :cond_5
    return-object p1
.end method

.method public e(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/moloco/sdk/internal/error/crash/data/b;->e:Lcom/moloco/sdk/internal/error/crash/data/local/d;

    invoke-interface {v0, p1, p2, p3}, Lcom/moloco/sdk/internal/error/crash/data/local/d;->a(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p2

    if-ne p1, p2, :cond_0

    return-object p1

    :cond_0
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public f(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/moloco/sdk/internal/error/crash/model/k;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/moloco/sdk/internal/error/crash/data/b;->e:Lcom/moloco/sdk/internal/error/crash/data/local/d;

    invoke-interface {v0, p1, p2, p3}, Lcom/moloco/sdk/internal/error/crash/data/local/d;->b(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
