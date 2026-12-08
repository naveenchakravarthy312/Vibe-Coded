.class public final Lcom/moloco/sdk/internal/publisher/d$d;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moloco/sdk/internal/publisher/d;->a(Ljava/lang/String;JLcom/moloco/sdk/internal/publisher/z;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Lkotlinx/coroutines/CoroutineScope;",
        "Lkotlin/coroutines/Continuation<",
        "-",
        "Lkotlin/Unit;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nAdLoad.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AdLoad.kt\ncom/moloco/sdk/internal/publisher/AdLoadImpl$startLoadJob$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,321:1\n1#2:322\n*E\n"
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.moloco.sdk.internal.publisher.AdLoadImpl$startLoadJob$1"
    f = "AdLoad.kt"
    i = {}
    l = {
        0xc3
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field public a:Ljava/lang/Object;

.field public b:J

.field public c:I

.field public synthetic d:Ljava/lang/Object;

.field public final synthetic e:Lcom/moloco/sdk/internal/publisher/d;

.field public final synthetic f:Ljava/lang/String;

.field public final synthetic g:Lcom/moloco/sdk/internal/publisher/z;

.field public final synthetic h:J


# direct methods
.method public constructor <init>(Lcom/moloco/sdk/internal/publisher/d;Ljava/lang/String;Lcom/moloco/sdk/internal/publisher/z;JLkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/moloco/sdk/internal/publisher/d;",
            "Ljava/lang/String;",
            "Lcom/moloco/sdk/internal/publisher/z;",
            "J",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/moloco/sdk/internal/publisher/d$d;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/moloco/sdk/internal/publisher/d$d;->e:Lcom/moloco/sdk/internal/publisher/d;

    iput-object p2, p0, Lcom/moloco/sdk/internal/publisher/d$d;->f:Ljava/lang/String;

    iput-object p3, p0, Lcom/moloco/sdk/internal/publisher/d$d;->g:Lcom/moloco/sdk/internal/publisher/z;

    iput-wide p4, p0, Lcom/moloco/sdk/internal/publisher/d$d;->h:J

    const/4 p1, 0x2

    invoke-direct {p0, p1, p6}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final a(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/moloco/sdk/internal/publisher/d$d;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/moloco/sdk/internal/publisher/d$d;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/moloco/sdk/internal/publisher/d$d;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Lkotlin/coroutines/Continuation<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/moloco/sdk/internal/publisher/d$d;

    iget-object v1, p0, Lcom/moloco/sdk/internal/publisher/d$d;->e:Lcom/moloco/sdk/internal/publisher/d;

    iget-object v2, p0, Lcom/moloco/sdk/internal/publisher/d$d;->f:Ljava/lang/String;

    iget-object v3, p0, Lcom/moloco/sdk/internal/publisher/d$d;->g:Lcom/moloco/sdk/internal/publisher/z;

    iget-wide v4, p0, Lcom/moloco/sdk/internal/publisher/d$d;->h:J

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/moloco/sdk/internal/publisher/d$d;-><init>(Lcom/moloco/sdk/internal/publisher/d;Ljava/lang/String;Lcom/moloco/sdk/internal/publisher/z;JLkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/moloco/sdk/internal/publisher/d$d;->d:Ljava/lang/Object;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/moloco/sdk/internal/publisher/d$d;->a(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 21

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 1
    iget v2, v0, Lcom/moloco/sdk/internal/publisher/d$d;->c:I

    const-string v3, "missing_fields"

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v2, :cond_1

    if-ne v2, v4, :cond_0

    iget-wide v1, v0, Lcom/moloco/sdk/internal/publisher/d$d;->b:J

    iget-object v6, v0, Lcom/moloco/sdk/internal/publisher/d$d;->a:Ljava/lang/Object;

    check-cast v6, Lcom/moloco/sdk/internal/publisher/z;

    iget-object v7, v0, Lcom/moloco/sdk/internal/publisher/d$d;->d:Ljava/lang/Object;

    check-cast v7, Lcom/moloco/sdk/internal/publisher/d;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-wide v9, v1

    move-object/from16 v2, p1

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    iget-object v2, v0, Lcom/moloco/sdk/internal/publisher/d$d;->d:Ljava/lang/Object;

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    .line 2
    iget-object v6, v0, Lcom/moloco/sdk/internal/publisher/d$d;->e:Lcom/moloco/sdk/internal/publisher/d;

    const/4 v7, 0x0

    invoke-static {v6, v7}, Lcom/moloco/sdk/internal/publisher/d;->a(Lcom/moloco/sdk/internal/publisher/d;Z)V

    .line 5
    iget-object v6, v0, Lcom/moloco/sdk/internal/publisher/d$d;->e:Lcom/moloco/sdk/internal/publisher/d;

    invoke-static {v6}, Lcom/moloco/sdk/internal/publisher/d;->e(Lcom/moloco/sdk/internal/publisher/d;)Ljava/lang/String;

    move-result-object v6

    iget-object v7, v0, Lcom/moloco/sdk/internal/publisher/d$d;->f:Ljava/lang/String;

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2

    .line 6
    iget-object v6, v0, Lcom/moloco/sdk/internal/publisher/d$d;->e:Lcom/moloco/sdk/internal/publisher/d;

    iget-object v7, v0, Lcom/moloco/sdk/internal/publisher/d$d;->f:Ljava/lang/String;

    invoke-static {v6, v7}, Lcom/moloco/sdk/internal/publisher/d;->a(Lcom/moloco/sdk/internal/publisher/d;Ljava/lang/String;)V

    .line 7
    iget-object v6, v0, Lcom/moloco/sdk/internal/publisher/d$d;->e:Lcom/moloco/sdk/internal/publisher/d;

    invoke-static {v6, v5}, Lcom/moloco/sdk/internal/publisher/d;->b(Lcom/moloco/sdk/internal/publisher/d;Lcom/moloco/sdk/internal/ortb/model/g;)V

    .line 10
    :cond_2
    iget-object v6, v0, Lcom/moloco/sdk/internal/publisher/d$d;->e:Lcom/moloco/sdk/internal/publisher/d;

    invoke-static {v6}, Lcom/moloco/sdk/internal/publisher/d;->d(Lcom/moloco/sdk/internal/publisher/d;)Lcom/moloco/sdk/internal/ortb/model/g;

    move-result-object v6

    if-nez v6, :cond_10

    iget-object v7, v0, Lcom/moloco/sdk/internal/publisher/d$d;->e:Lcom/moloco/sdk/internal/publisher/d;

    iget-object v6, v0, Lcom/moloco/sdk/internal/publisher/d$d;->f:Ljava/lang/String;

    iget-object v8, v0, Lcom/moloco/sdk/internal/publisher/d$d;->g:Lcom/moloco/sdk/internal/publisher/z;

    iget-wide v9, v0, Lcom/moloco/sdk/internal/publisher/d$d;->h:J

    .line 12
    invoke-static {v2}, Lkotlinx/coroutines/CoroutineScopeKt;->ensureActive(Lkotlinx/coroutines/CoroutineScope;)V

    .line 14
    invoke-static {v7}, Lcom/moloco/sdk/internal/publisher/d;->i(Lcom/moloco/sdk/internal/publisher/d;)Lcom/moloco/sdk/internal/ortb/b;

    move-result-object v2

    iput-object v7, v0, Lcom/moloco/sdk/internal/publisher/d$d;->d:Ljava/lang/Object;

    iput-object v8, v0, Lcom/moloco/sdk/internal/publisher/d$d;->a:Ljava/lang/Object;

    iput-wide v9, v0, Lcom/moloco/sdk/internal/publisher/d$d;->b:J

    iput v4, v0, Lcom/moloco/sdk/internal/publisher/d$d;->c:I

    invoke-interface {v2, v6, v0}, Lcom/moloco/sdk/internal/ortb/b;->a(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_3

    return-object v1

    :cond_3
    move-object v6, v8

    .line 15
    :goto_0
    check-cast v2, Lcom/moloco/sdk/internal/x;

    .line 29
    instance-of v1, v2, Lcom/moloco/sdk/internal/x$b;

    if-eqz v1, :cond_5

    .line 30
    check-cast v2, Lcom/moloco/sdk/internal/x$b;

    invoke-virtual {v2}, Lcom/moloco/sdk/internal/x$b;->a()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/moloco/sdk/internal/ortb/model/g;

    .line 31
    invoke-static {v7, v1}, Lcom/moloco/sdk/internal/publisher/d;->b(Lcom/moloco/sdk/internal/publisher/d;Lcom/moloco/sdk/internal/ortb/model/g;)V

    .line 35
    invoke-static {v7}, Lcom/moloco/sdk/internal/publisher/d;->c(Lcom/moloco/sdk/internal/publisher/d;)Ljava/lang/String;

    move-result-object v2

    const/4 v8, 0x6

    invoke-static {v2, v5, v5, v8, v5}, Lcom/moloco/sdk/publisher/MolocoAdKt;->createAdInfo$default(Ljava/lang/String;Ljava/lang/Float;Ljava/lang/String;ILjava/lang/Object;)Lcom/moloco/sdk/publisher/MolocoAd;

    move-result-object v2

    invoke-static {v7}, Lcom/moloco/sdk/internal/publisher/d;->d(Lcom/moloco/sdk/internal/publisher/d;)Lcom/moloco/sdk/internal/ortb/model/g;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/moloco/sdk/internal/publisher/d;->a(Lcom/moloco/sdk/internal/publisher/d;Lcom/moloco/sdk/internal/ortb/model/g;)Lcom/moloco/sdk/internal/ortb/model/e;

    move-result-object v7

    if-eqz v7, :cond_4

    invoke-virtual {v7}, Lcom/moloco/sdk/internal/ortb/model/e;->i()Lcom/moloco/sdk/internal/ortb/model/f;

    move-result-object v7

    if-eqz v7, :cond_4

    invoke-virtual {v7}, Lcom/moloco/sdk/internal/ortb/model/f;->i()Lcom/moloco/sdk/internal/ortb/model/D;

    move-result-object v7

    goto :goto_1

    :cond_4
    move-object v7, v5

    :goto_1
    invoke-interface {v6, v2, v9, v10, v7}, Lcom/moloco/sdk/internal/publisher/z;->a(Lcom/moloco/sdk/publisher/MolocoAd;JLcom/moloco/sdk/internal/ortb/model/D;)V

    move-object v6, v1

    goto/16 :goto_9

    .line 39
    :cond_5
    instance-of v1, v2, Lcom/moloco/sdk/internal/x$a;

    if-eqz v1, :cond_f

    .line 40
    check-cast v2, Lcom/moloco/sdk/internal/x$a;

    invoke-virtual {v2}, Lcom/moloco/sdk/internal/x$a;->a()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/moloco/sdk/internal/ortb/a;

    invoke-static {v7, v1}, Lcom/moloco/sdk/internal/publisher/d;->a(Lcom/moloco/sdk/internal/publisher/d;Lcom/moloco/sdk/internal/ortb/a;)Lcom/moloco/sdk/internal/o;

    move-result-object v1

    .line 41
    invoke-virtual {v2}, Lcom/moloco/sdk/internal/x$a;->a()Ljava/lang/Object;

    move-result-object v4

    instance-of v8, v4, Lcom/moloco/sdk/internal/ortb/a$a;

    if-eqz v8, :cond_6

    check-cast v4, Lcom/moloco/sdk/internal/ortb/a$a;

    goto :goto_2

    :cond_6
    move-object v4, v5

    :goto_2
    if-eqz v4, :cond_7

    invoke-virtual {v4}, Lcom/moloco/sdk/internal/ortb/a$a;->b()Ljava/lang/Exception;

    move-result-object v4

    move-object v11, v4

    goto :goto_3

    :cond_7
    move-object v11, v5

    .line 42
    :goto_3
    invoke-virtual {v2}, Lcom/moloco/sdk/internal/x$a;->a()Ljava/lang/Object;

    move-result-object v2

    instance-of v4, v2, Lcom/moloco/sdk/internal/ortb/a$b;

    if-eqz v4, :cond_8

    check-cast v2, Lcom/moloco/sdk/internal/ortb/a$b;

    goto :goto_4

    :cond_8
    move-object v2, v5

    :goto_4
    if-eqz v2, :cond_9

    invoke-virtual {v2}, Lcom/moloco/sdk/internal/ortb/a$b;->b()Ljava/util/List;

    move-result-object v2

    goto :goto_5

    :cond_9
    move-object v2, v5

    :goto_5
    if-eqz v2, :cond_b

    .line 43
    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_a

    move-object v12, v2

    goto :goto_6

    :cond_a
    move-object v12, v5

    :goto_6
    if-eqz v12, :cond_b

    const/16 v19, 0x3c

    const/16 v20, 0x0

    const-string v13, ","

    const-string v14, " missingFields="

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    invoke-static/range {v12 .. v20}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_c

    .line 44
    :cond_b
    const-string v4, ""

    .line 45
    :cond_c
    sget-object v8, Lcom/moloco/sdk/internal/MolocoLogger;->INSTANCE:Lcom/moloco/sdk/internal/MolocoLogger;

    .line 47
    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "startLoadJob failed to parse BID json string. subType="

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    const/16 v13, 0x8

    const/4 v14, 0x0

    .line 48
    const-string v9, "AdLoad"

    const/4 v12, 0x0

    invoke-static/range {v8 .. v14}, Lcom/moloco/sdk/internal/MolocoLogger;->error$default(Lcom/moloco/sdk/internal/MolocoLogger;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;ZILjava/lang/Object;)V

    if-eqz v2, :cond_e

    .line 53
    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_d

    move-object v8, v2

    goto :goto_7

    :cond_d
    move-object v8, v5

    :goto_7
    if-eqz v8, :cond_e

    const/16 v15, 0x3e

    const/16 v16, 0x0

    .line 54
    const-string v9, ","

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-static/range {v8 .. v16}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_e

    .line 55
    invoke-static {v3, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    invoke-static {v2}, Lkotlin/collections/MapsKt;->mapOf(Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v2

    if-eqz v2, :cond_e

    goto :goto_8

    .line 56
    :cond_e
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v2

    .line 58
    :goto_8
    invoke-static {v7}, Lcom/moloco/sdk/internal/publisher/d;->c(Lcom/moloco/sdk/internal/publisher/d;)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lcom/moloco/sdk/publisher/MolocoAdError$ErrorType;->AD_BID_PARSE_ERROR:Lcom/moloco/sdk/publisher/MolocoAdError$ErrorType;

    invoke-static {v3, v4, v1, v2}, Lcom/moloco/sdk/internal/u;->a(Ljava/lang/String;Lcom/moloco/sdk/publisher/MolocoAdError$ErrorType;Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/errors/c;Ljava/util/Map;)Lcom/moloco/sdk/internal/t;

    move-result-object v1

    .line 59
    invoke-interface {v6, v1, v5}, Lcom/moloco/sdk/internal/publisher/z;->a(Lcom/moloco/sdk/internal/t;Lcom/moloco/sdk/internal/ortb/model/D;)V

    .line 63
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    .line 64
    :cond_f
    new-instance v1, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v1}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v1

    :cond_10
    :goto_9
    if-eqz v6, :cond_11

    .line 99
    iget-object v1, v0, Lcom/moloco/sdk/internal/publisher/d$d;->e:Lcom/moloco/sdk/internal/publisher/d;

    invoke-static {v1, v6}, Lcom/moloco/sdk/internal/publisher/d;->a(Lcom/moloco/sdk/internal/publisher/d;Lcom/moloco/sdk/internal/ortb/model/g;)Lcom/moloco/sdk/internal/ortb/model/e;

    move-result-object v1

    goto :goto_a

    :cond_11
    move-object v1, v5

    :goto_a
    if-nez v1, :cond_13

    .line 100
    iget-object v1, v0, Lcom/moloco/sdk/internal/publisher/d$d;->g:Lcom/moloco/sdk/internal/publisher/z;

    iget-object v2, v0, Lcom/moloco/sdk/internal/publisher/d$d;->e:Lcom/moloco/sdk/internal/publisher/d;

    .line 101
    invoke-static {v2}, Lcom/moloco/sdk/internal/publisher/d;->c(Lcom/moloco/sdk/internal/publisher/d;)Ljava/lang/String;

    move-result-object v6

    sget-object v7, Lcom/moloco/sdk/publisher/MolocoAdError$ErrorType;->AD_BID_PARSE_ERROR:Lcom/moloco/sdk/publisher/MolocoAdError$ErrorType;

    sget-object v8, Lcom/moloco/sdk/internal/o;->e:Lcom/moloco/sdk/internal/o;

    const/16 v10, 0x8

    const/4 v11, 0x0

    const/4 v9, 0x0

    invoke-static/range {v6 .. v11}, Lcom/moloco/sdk/internal/u;->a(Ljava/lang/String;Lcom/moloco/sdk/publisher/MolocoAdError$ErrorType;Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/errors/c;Ljava/util/Map;ILjava/lang/Object;)Lcom/moloco/sdk/internal/t;

    move-result-object v3

    invoke-static {v2}, Lcom/moloco/sdk/internal/publisher/d;->d(Lcom/moloco/sdk/internal/publisher/d;)Lcom/moloco/sdk/internal/ortb/model/g;

    move-result-object v4

    invoke-static {v2, v4}, Lcom/moloco/sdk/internal/publisher/d;->a(Lcom/moloco/sdk/internal/publisher/d;Lcom/moloco/sdk/internal/ortb/model/g;)Lcom/moloco/sdk/internal/ortb/model/e;

    move-result-object v2

    if-eqz v2, :cond_12

    invoke-virtual {v2}, Lcom/moloco/sdk/internal/ortb/model/e;->i()Lcom/moloco/sdk/internal/ortb/model/f;

    move-result-object v2

    if-eqz v2, :cond_12

    invoke-virtual {v2}, Lcom/moloco/sdk/internal/ortb/model/f;->i()Lcom/moloco/sdk/internal/ortb/model/D;

    move-result-object v5

    :cond_12
    invoke-interface {v1, v3, v5}, Lcom/moloco/sdk/internal/publisher/z;->a(Lcom/moloco/sdk/internal/t;Lcom/moloco/sdk/internal/ortb/model/D;)V

    .line 102
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    .line 105
    :cond_13
    iget-object v2, v0, Lcom/moloco/sdk/internal/publisher/d$d;->e:Lcom/moloco/sdk/internal/publisher/d;

    invoke-static {v2}, Lcom/moloco/sdk/internal/publisher/d;->b(Lcom/moloco/sdk/internal/publisher/d;)Lcom/moloco/sdk/publisher/AdFormatType;

    move-result-object v2

    iget-object v6, v0, Lcom/moloco/sdk/internal/publisher/d$d;->e:Lcom/moloco/sdk/internal/publisher/d;

    invoke-static {v6}, Lcom/moloco/sdk/internal/publisher/d;->c(Lcom/moloco/sdk/internal/publisher/d;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v1, v6}, Lcom/moloco/sdk/internal/publisher/e;->a(Lcom/moloco/sdk/publisher/AdFormatType;Lcom/moloco/sdk/internal/ortb/model/e;Ljava/lang/String;)Lcom/moloco/sdk/internal/t;

    move-result-object v2

    if-eqz v2, :cond_15

    .line 107
    sget-object v1, Lcom/moloco/sdk/internal/MolocoLogger;->INSTANCE:Lcom/moloco/sdk/internal/MolocoLogger;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Adaptive banner bid response missing required dimension fields: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lcom/moloco/sdk/internal/t;->d()Ljava/util/Map;

    move-result-object v7

    invoke-interface {v7, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v6, "AdLoad"

    invoke-virtual {v1, v6, v3, v5, v4}, Lcom/moloco/sdk/internal/MolocoLogger;->error(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;Z)V

    .line 108
    iget-object v1, v0, Lcom/moloco/sdk/internal/publisher/d$d;->g:Lcom/moloco/sdk/internal/publisher/z;

    iget-object v3, v0, Lcom/moloco/sdk/internal/publisher/d$d;->e:Lcom/moloco/sdk/internal/publisher/d;

    invoke-static {v3}, Lcom/moloco/sdk/internal/publisher/d;->d(Lcom/moloco/sdk/internal/publisher/d;)Lcom/moloco/sdk/internal/ortb/model/g;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/moloco/sdk/internal/publisher/d;->a(Lcom/moloco/sdk/internal/publisher/d;Lcom/moloco/sdk/internal/ortb/model/g;)Lcom/moloco/sdk/internal/ortb/model/e;

    move-result-object v3

    if-eqz v3, :cond_14

    invoke-virtual {v3}, Lcom/moloco/sdk/internal/ortb/model/e;->i()Lcom/moloco/sdk/internal/ortb/model/f;

    move-result-object v3

    if-eqz v3, :cond_14

    invoke-virtual {v3}, Lcom/moloco/sdk/internal/ortb/model/f;->i()Lcom/moloco/sdk/internal/ortb/model/D;

    move-result-object v5

    :cond_14
    invoke-interface {v1, v2, v5}, Lcom/moloco/sdk/internal/publisher/z;->a(Lcom/moloco/sdk/internal/t;Lcom/moloco/sdk/internal/ortb/model/D;)V

    .line 109
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    .line 114
    :cond_15
    iget-object v2, v0, Lcom/moloco/sdk/internal/publisher/d$d;->e:Lcom/moloco/sdk/internal/publisher/d;

    invoke-static {v2}, Lcom/moloco/sdk/internal/publisher/d;->j(Lcom/moloco/sdk/internal/publisher/d;)Lkotlin/jvm/functions/Function1;

    move-result-object v2

    invoke-interface {v2, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/b;

    .line 115
    iget-object v3, v0, Lcom/moloco/sdk/internal/publisher/d$d;->e:Lcom/moloco/sdk/internal/publisher/d;

    invoke-static {v3}, Lcom/moloco/sdk/internal/publisher/d;->l(Lcom/moloco/sdk/internal/publisher/d;)Lkotlin/jvm/functions/Function1;

    move-result-object v3

    iget-wide v4, v0, Lcom/moloco/sdk/internal/publisher/d$d;->h:J

    invoke-static {v4, v5}, Lkotlin/coroutines/jvm/internal/Boxing;->boxLong(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v3, v4}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lkotlin/time/Duration;

    invoke-virtual {v3}, Lkotlin/time/Duration;->unbox-impl()J

    move-result-wide v3

    .line 116
    new-instance v5, Lcom/moloco/sdk/internal/publisher/d$d$a;

    iget-object v6, v0, Lcom/moloco/sdk/internal/publisher/d$d;->e:Lcom/moloco/sdk/internal/publisher/d;

    iget-object v7, v0, Lcom/moloco/sdk/internal/publisher/d$d;->g:Lcom/moloco/sdk/internal/publisher/z;

    invoke-direct {v5, v6, v7, v1}, Lcom/moloco/sdk/internal/publisher/d$d$a;-><init>(Lcom/moloco/sdk/internal/publisher/d;Lcom/moloco/sdk/internal/publisher/z;Lcom/moloco/sdk/internal/ortb/model/e;)V

    .line 117
    invoke-interface {v2, v3, v4, v5}, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/b;->a(JLcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/b$a;)V

    .line 149
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1
.end method
