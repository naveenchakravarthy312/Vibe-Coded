.class public final Lcom/moloco/sdk/internal/error/crash/data/local/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/moloco/sdk/internal/error/crash/data/local/d;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/moloco/sdk/internal/error/crash/data/local/e$a;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nCrashReportLocalDataSource.kt\nKotlin\n*S Kotlin\n*F\n+ 1 CrashReportLocalDataSource.kt\ncom/moloco/sdk/internal/error/crash/data/local/CrashReportLocalDataSourceImpl\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,95:1\n1#2:96\n1563#3:97\n1634#3,3:98\n*S KotlinDebug\n*F\n+ 1 CrashReportLocalDataSource.kt\ncom/moloco/sdk/internal/error/crash/data/local/CrashReportLocalDataSourceImpl\n*L\n68#1:97\n68#1:98,3\n*E\n"
.end annotation


# static fields
.field public static final b:Lcom/moloco/sdk/internal/error/crash/data/local/e$a;

.field public static final c:I

.field public static final d:J = -0x1L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field


# instance fields
.field public final a:Lcom/moloco/sdk/internal/error/crash/data/local/a;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/moloco/sdk/internal/error/crash/data/local/e$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/moloco/sdk/internal/error/crash/data/local/e$a;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/moloco/sdk/internal/error/crash/data/local/e;->b:Lcom/moloco/sdk/internal/error/crash/data/local/e$a;

    const/16 v0, 0x8

    sput v0, Lcom/moloco/sdk/internal/error/crash/data/local/e;->c:I

    return-void
.end method

.method public constructor <init>(Lcom/moloco/sdk/internal/error/crash/data/local/a;)V
    .locals 1

    const-string v0, "dao"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/moloco/sdk/internal/error/crash/data/local/e;->a:Lcom/moloco/sdk/internal/error/crash/data/local/a;

    return-void
.end method


# virtual methods
.method public a()I
    .locals 1

    .line 13
    iget-object v0, p0, Lcom/moloco/sdk/internal/error/crash/data/local/e;->a:Lcom/moloco/sdk/internal/error/crash/data/local/a;

    invoke-interface {v0}, Lcom/moloco/sdk/internal/error/crash/data/local/a;->a()I

    move-result v0

    return v0
.end method

.method public final a(Lcom/moloco/sdk/internal/error/crash/data/local/c;)Lcom/moloco/sdk/internal/error/crash/model/k;
    .locals 14

    .line 82
    new-instance v0, Lcom/moloco/sdk/internal/error/crash/model/k;

    .line 83
    invoke-virtual {p1}, Lcom/moloco/sdk/internal/error/crash/data/local/c;->f()J

    move-result-wide v1

    .line 84
    invoke-virtual {p1}, Lcom/moloco/sdk/internal/error/crash/data/local/c;->e()Ljava/lang/String;

    move-result-object v3

    .line 85
    invoke-virtual {p1}, Lcom/moloco/sdk/internal/error/crash/data/local/c;->h()Ljava/lang/String;

    move-result-object v4

    .line 86
    invoke-virtual {p1}, Lcom/moloco/sdk/internal/error/crash/data/local/c;->b()Ljava/lang/String;

    move-result-object v5

    .line 87
    invoke-virtual {p1}, Lcom/moloco/sdk/internal/error/crash/data/local/c;->i()Ljava/lang/String;

    move-result-object v6

    .line 88
    invoke-virtual {p1}, Lcom/moloco/sdk/internal/error/crash/data/local/c;->c()J

    move-result-wide v7

    .line 89
    invoke-virtual {p1}, Lcom/moloco/sdk/internal/error/crash/data/local/c;->a()I

    move-result v9

    .line 90
    invoke-virtual {p1}, Lcom/moloco/sdk/internal/error/crash/data/local/c;->g()J

    move-result-wide v10

    .line 91
    invoke-virtual {p1}, Lcom/moloco/sdk/internal/error/crash/data/local/c;->d()J

    move-result-wide v12

    .line 92
    invoke-direct/range {v0 .. v13}, Lcom/moloco/sdk/internal/error/crash/model/k;-><init>(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JIJJ)V

    return-object v0
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJ)Ljava/lang/Long;
    .locals 17

    const-string v0, "eventId"

    move-object/from16 v4, p1

    invoke-static {v4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "reportJson"

    move-object/from16 v5, p2

    invoke-static {v5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "crashAppVersion"

    move-object/from16 v6, p3

    invoke-static {v6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "reportingUrl"

    move-object/from16 v7, p4

    invoke-static {v7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v0, p0

    .line 1
    iget-object v1, v0, Lcom/moloco/sdk/internal/error/crash/data/local/e;->a:Lcom/moloco/sdk/internal/error/crash/data/local/a;

    move-object v2, v1

    .line 2
    new-instance v1, Lcom/moloco/sdk/internal/error/crash/data/local/c;

    const/16 v15, 0xc1

    const/16 v16, 0x0

    move-object v8, v2

    const-wide/16 v2, 0x0

    const/4 v10, 0x0

    const-wide/16 v11, 0x0

    move-wide/from16 v13, p7

    move-object v0, v8

    move-wide/from16 v8, p5

    invoke-direct/range {v1 .. v16}, Lcom/moloco/sdk/internal/error/crash/data/local/c;-><init>(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JIJJILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 3
    invoke-interface {v0, v1}, Lcom/moloco/sdk/internal/error/crash/data/local/a;->a(Lcom/moloco/sdk/internal/error/crash/data/local/c;)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    .line 12
    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    const-wide/16 v3, -0x1

    cmp-long v1, v1, v3

    if-eqz v1, :cond_0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public a(JILkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JI",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/Integer;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 81
    iget-object v0, p0, Lcom/moloco/sdk/internal/error/crash/data/local/e;->a:Lcom/moloco/sdk/internal/error/crash/data/local/a;

    invoke-interface {v0, p1, p2, p3, p4}, Lcom/moloco/sdk/internal/error/crash/data/local/a;->a(JILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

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

    .line 80
    iget-object v0, p0, Lcom/moloco/sdk/internal/error/crash/data/local/e;->a:Lcom/moloco/sdk/internal/error/crash/data/local/a;

    move-wide v1, p1

    move-wide v3, p3

    move-object v5, p5

    invoke-interface/range {v0 .. v5}, Lcom/moloco/sdk/internal/error/crash/data/local/a;->a(JJLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p2

    if-ne p1, p2, :cond_0

    return-object p1

    :cond_0
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public a(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;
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

    .line 79
    iget-object v0, p0, Lcom/moloco/sdk/internal/error/crash/data/local/e;->a:Lcom/moloco/sdk/internal/error/crash/data/local/a;

    invoke-interface {v0, p1, p2, p3}, Lcom/moloco/sdk/internal/error/crash/data/local/a;->a(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p2

    if-ne p1, p2, :cond_0

    return-object p1

    :cond_0
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public a(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/util/List<",
            "Lcom/moloco/sdk/internal/error/crash/model/k;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p1, Lcom/moloco/sdk/internal/error/crash/data/local/e$b;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lcom/moloco/sdk/internal/error/crash/data/local/e$b;

    iget v1, v0, Lcom/moloco/sdk/internal/error/crash/data/local/e$b;->d:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/moloco/sdk/internal/error/crash/data/local/e$b;->d:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/moloco/sdk/internal/error/crash/data/local/e$b;

    invoke-direct {v0, p0, p1}, Lcom/moloco/sdk/internal/error/crash/data/local/e$b;-><init>(Lcom/moloco/sdk/internal/error/crash/data/local/e;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p1, v0, Lcom/moloco/sdk/internal/error/crash/data/local/e$b;->b:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 15
    iget v2, v0, Lcom/moloco/sdk/internal/error/crash/data/local/e$b;->d:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object v0, v0, Lcom/moloco/sdk/internal/error/crash/data/local/e$b;->a:Ljava/lang/Object;

    check-cast v0, Lcom/moloco/sdk/internal/error/crash/data/local/e;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/moloco/sdk/internal/error/crash/data/local/e;->a:Lcom/moloco/sdk/internal/error/crash/data/local/a;

    iput-object p0, v0, Lcom/moloco/sdk/internal/error/crash/data/local/e$b;->a:Ljava/lang/Object;

    iput v3, v0, Lcom/moloco/sdk/internal/error/crash/data/local/e$b;->d:I

    invoke-interface {p1, v0}, Lcom/moloco/sdk/internal/error/crash/data/local/a;->a(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_3

    return-object v1

    :cond_3
    move-object v0, p0

    :goto_1
    check-cast p1, Ljava/lang/Iterable;

    .line 44
    new-instance v1, Ljava/util/ArrayList;

    const/16 v2, 0xa

    invoke-static {p1, v2}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 45
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 46
    check-cast v2, Lcom/moloco/sdk/internal/error/crash/data/local/c;

    .line 47
    invoke-virtual {v0, v2}, Lcom/moloco/sdk/internal/error/crash/data/local/e;->a(Lcom/moloco/sdk/internal/error/crash/data/local/c;)Lcom/moloco/sdk/internal/error/crash/model/k;

    move-result-object v2

    .line 78
    invoke-interface {v1, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_4
    return-object v1
.end method

.method public a(I)V
    .locals 1

    .line 14
    iget-object v0, p0, Lcom/moloco/sdk/internal/error/crash/data/local/e;->a:Lcom/moloco/sdk/internal/error/crash/data/local/a;

    invoke-interface {v0, p1}, Lcom/moloco/sdk/internal/error/crash/data/local/a;->a(I)V

    return-void
.end method

.method public b(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 4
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

    instance-of v0, p3, Lcom/moloco/sdk/internal/error/crash/data/local/e$c;

    if-eqz v0, :cond_0

    move-object v0, p3

    check-cast v0, Lcom/moloco/sdk/internal/error/crash/data/local/e$c;

    iget v1, v0, Lcom/moloco/sdk/internal/error/crash/data/local/e$c;->d:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/moloco/sdk/internal/error/crash/data/local/e$c;->d:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/moloco/sdk/internal/error/crash/data/local/e$c;

    invoke-direct {v0, p0, p3}, Lcom/moloco/sdk/internal/error/crash/data/local/e$c;-><init>(Lcom/moloco/sdk/internal/error/crash/data/local/e;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p3, v0, Lcom/moloco/sdk/internal/error/crash/data/local/e$c;->b:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 1
    iget v2, v0, Lcom/moloco/sdk/internal/error/crash/data/local/e$c;->d:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p1, v0, Lcom/moloco/sdk/internal/error/crash/data/local/e$c;->a:Ljava/lang/Object;

    check-cast p1, Lcom/moloco/sdk/internal/error/crash/data/local/e;

    invoke-static {p3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    invoke-static {p3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    iget-object p3, p0, Lcom/moloco/sdk/internal/error/crash/data/local/e;->a:Lcom/moloco/sdk/internal/error/crash/data/local/a;

    iput-object p0, v0, Lcom/moloco/sdk/internal/error/crash/data/local/e$c;->a:Ljava/lang/Object;

    iput v3, v0, Lcom/moloco/sdk/internal/error/crash/data/local/e$c;->d:I

    invoke-interface {p3, p1, p2, v0}, Lcom/moloco/sdk/internal/error/crash/data/local/a;->b(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p3

    if-ne p3, v1, :cond_3

    return-object v1

    :cond_3
    move-object p1, p0

    :goto_1
    check-cast p3, Lcom/moloco/sdk/internal/error/crash/data/local/c;

    if-eqz p3, :cond_4

    invoke-virtual {p1, p3}, Lcom/moloco/sdk/internal/error/crash/data/local/e;->a(Lcom/moloco/sdk/internal/error/crash/data/local/c;)Lcom/moloco/sdk/internal/error/crash/model/k;

    move-result-object p1

    return-object p1

    :cond_4
    const/4 p1, 0x0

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
    iget-object v0, p0, Lcom/moloco/sdk/internal/error/crash/data/local/e;->a:Lcom/moloco/sdk/internal/error/crash/data/local/a;

    invoke-interface {v0, p1, p2, p3}, Lcom/moloco/sdk/internal/error/crash/data/local/a;->c(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p2

    if-ne p1, p2, :cond_0

    return-object p1

    :cond_0
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
