.class public abstract Lcom/inmobi/media/y00;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final a:Lcom/inmobi/media/v10;

.field public final b:Lcom/inmobi/media/q00;

.field public final c:Lcom/inmobi/media/zy;

.field public volatile d:Lcom/inmobi/media/r00;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/v10;Lcom/inmobi/media/q00;Lcom/inmobi/media/zy;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/inmobi/media/y00;->a:Lcom/inmobi/media/v10;

    .line 3
    iput-object p2, p0, Lcom/inmobi/media/y00;->b:Lcom/inmobi/media/q00;

    .line 4
    iput-object p3, p0, Lcom/inmobi/media/y00;->c:Lcom/inmobi/media/zy;

    .line 8
    sget-object p1, Lcom/inmobi/media/r00;->a:Lcom/inmobi/media/r00;

    iput-object p1, p0, Lcom/inmobi/media/y00;->d:Lcom/inmobi/media/r00;

    return-void
.end method

.method public static a()Lcom/inmobi/media/core/config/models/AdConfig$PingsV2Config;
    .locals 2

    .line 11
    sget-object v0, Lcom/inmobi/media/ua;->a:Lcom/inmobi/media/eb;

    const-class v1, Lcom/inmobi/media/core/config/models/AdConfig;

    invoke-virtual {v0, v1}, Lcom/inmobi/media/eb;->a(Ljava/lang/Class;)Lcom/inmobi/media/core/config/models/Config;

    move-result-object v0

    .line 12
    check-cast v0, Lcom/inmobi/media/core/config/models/AdConfig;

    .line 13
    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig;->getPingsV2Config()Lcom/inmobi/media/core/config/models/AdConfig$PingsV2Config;

    move-result-object v0

    return-object v0
.end method

.method public static a(Lcom/inmobi/media/l00;Lcom/inmobi/media/dy;)Lcom/inmobi/media/s00;
    .locals 6

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/l00;->a:Ljava/lang/String;

    .line 2
    invoke-interface {p1}, Lcom/inmobi/media/dy;->a()I

    move-result v1

    invoke-interface {p1}, Lcom/inmobi/media/dy;->e()Ljava/lang/String;

    move-result-object v2

    .line 3
    iget v3, p0, Lcom/inmobi/media/l00;->g:I

    .line 4
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Ping executed: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ", Status Code: "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", Error: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", Retry Count: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 6
    new-instance v0, Lcom/inmobi/media/s00;

    .line 8
    invoke-interface {p1}, Lcom/inmobi/media/dy;->a()I

    move-result v1

    .line 9
    invoke-interface {p1}, Lcom/inmobi/media/dy;->e()Ljava/lang/String;

    move-result-object p1

    .line 10
    invoke-direct {v0, p0, v1, p1}, Lcom/inmobi/media/s00;-><init>(Lcom/inmobi/media/l00;ILjava/lang/String;)V

    return-object v0
.end method

.method public static final a(Lkotlin/collections/ArrayDeque;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;
    .locals 4

    instance-of v0, p2, Lcom/inmobi/media/x00;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lcom/inmobi/media/x00;

    iget v1, v0, Lcom/inmobi/media/x00;->c:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/inmobi/media/x00;->c:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/inmobi/media/x00;

    invoke-direct {v0, p2}, Lcom/inmobi/media/x00;-><init>(Lkotlin/coroutines/jvm/internal/ContinuationImpl;)V

    :goto_0
    iget-object p2, v0, Lcom/inmobi/media/x00;->b:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 51
    iget v2, v0, Lcom/inmobi/media/x00;->c:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p0, v0, Lcom/inmobi/media/x00;->a:Lkotlin/collections/ArrayDeque;

    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 52
    invoke-virtual {p0}, Lkotlin/collections/ArrayDeque;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_3

    invoke-virtual {p0}, Lkotlin/collections/ArrayDeque;->removeFirst()Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 53
    :cond_3
    iput-object p0, v0, Lcom/inmobi/media/x00;->a:Lkotlin/collections/ArrayDeque;

    iput v3, v0, Lcom/inmobi/media/x00;->c:I

    invoke-interface {p1, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v1, :cond_4

    return-object v1

    .line 54
    :cond_4
    :goto_1
    check-cast p2, Ljava/util/List;

    .line 57
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_5

    const/4 p0, 0x0

    return-object p0

    .line 58
    :cond_5
    invoke-virtual {p0, p2}, Lkotlin/collections/ArrayDeque;->addAll(Ljava/util/Collection;)Z

    .line 59
    invoke-virtual {p0}, Lkotlin/collections/ArrayDeque;->removeFirst()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final a(Lcom/inmobi/media/l00;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;
    .locals 4

    instance-of v0, p2, Lcom/inmobi/media/t00;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lcom/inmobi/media/t00;

    iget v1, v0, Lcom/inmobi/media/t00;->d:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/inmobi/media/t00;->d:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/inmobi/media/t00;

    invoke-direct {v0, p0, p2}, Lcom/inmobi/media/t00;-><init>(Lcom/inmobi/media/y00;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)V

    :goto_0
    iget-object p2, v0, Lcom/inmobi/media/t00;->b:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 60
    iget v2, v0, Lcom/inmobi/media/t00;->d:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p1, v0, Lcom/inmobi/media/t00;->a:Lcom/inmobi/media/l00;

    :try_start_0
    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 62
    :try_start_1
    iput-object p1, v0, Lcom/inmobi/media/t00;->a:Lcom/inmobi/media/l00;

    iput v3, v0, Lcom/inmobi/media/t00;->d:I

    invoke-virtual {p0, p1, v0}, Lcom/inmobi/media/y00;->b(Lcom/inmobi/media/l00;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v1, :cond_3

    return-object v1

    :cond_3
    :goto_1
    check-cast p2, Lcom/inmobi/media/s00;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-object p2

    :catchall_0
    move-exception p2

    .line 63
    iget-object v0, p1, Lcom/inmobi/media/l00;->b:Ljava/lang/String;

    .line 64
    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Ping execution threw for "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ": "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 65
    sget-object v0, Lcom/inmobi/media/cn;->a:Lkotlin/Lazy;

    new-instance v0, Lcom/inmobi/media/e8;

    invoke-direct {v0, p2}, Lcom/inmobi/media/e8;-><init>(Ljava/lang/Throwable;)V

    invoke-static {v0}, Lcom/inmobi/media/cn;->a(Lcom/inmobi/media/e8;)V

    .line 66
    new-instance v0, Lcom/inmobi/media/s00;

    .line 68
    sget-object v1, Lcom/inmobi/media/ye;->a:[Lcom/inmobi/media/ye;

    .line 69
    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_4

    .line 70
    const-string p2, "Ping exception occurred"

    :cond_4
    const/16 v1, -0x6b

    .line 71
    invoke-direct {v0, p1, v1, p2}, Lcom/inmobi/media/s00;-><init>(Lcom/inmobi/media/l00;ILjava/lang/String;)V

    return-object v0
.end method

.method public final a(Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;
    .locals 6

    .line 72
    iget-object v0, p0, Lcom/inmobi/media/y00;->d:Lcom/inmobi/media/r00;

    invoke-virtual {p0}, Lcom/inmobi/media/y00;->b()Z

    move-result v1

    .line 73
    iget-object v2, p0, Lcom/inmobi/media/y00;->d:Lcom/inmobi/media/r00;

    sget-object v3, Lcom/inmobi/media/r00;->a:Lcom/inmobi/media/r00;

    if-ne v2, v3, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 74
    :goto_0
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Received a new ping, checking state - "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 76
    invoke-static {}, Lcom/inmobi/media/y00;->a()Lcom/inmobi/media/core/config/models/AdConfig$PingsV2Config;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig$PingsV2Config;->getEnabled()Z

    move-result v0

    if-nez v0, :cond_1

    .line 78
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 79
    :cond_1
    iget-object v0, p0, Lcom/inmobi/media/y00;->d:Lcom/inmobi/media/r00;

    if-ne v0, v3, :cond_3

    .line 80
    sget-object v0, Lcom/inmobi/media/r00;->b:Lcom/inmobi/media/r00;

    iput-object v0, p0, Lcom/inmobi/media/y00;->d:Lcom/inmobi/media/r00;

    .line 81
    invoke-virtual {p0, p1}, Lcom/inmobi/media/y00;->c(Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    if-ne p1, v0, :cond_2

    return-object p1

    :cond_2
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 84
    :cond_3
    invoke-virtual {p0, p1}, Lcom/inmobi/media/y00;->b(Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    if-ne p1, v0, :cond_4

    return-object p1

    :cond_4
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final a(Lkotlinx/coroutines/CoroutineScope;ILkotlin/jvm/functions/Function1;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;
    .locals 26

    move-object/from16 v0, p0

    move-object/from16 v1, p4

    instance-of v2, v1, Lcom/inmobi/media/v00;

    if-eqz v2, :cond_0

    move-object v2, v1

    check-cast v2, Lcom/inmobi/media/v00;

    iget v3, v2, Lcom/inmobi/media/v00;->h:I

    const/high16 v4, -0x80000000

    and-int v5, v3, v4

    if-eqz v5, :cond_0

    sub-int/2addr v3, v4

    iput v3, v2, Lcom/inmobi/media/v00;->h:I

    goto :goto_0

    :cond_0
    new-instance v2, Lcom/inmobi/media/v00;

    invoke-direct {v2, v0, v1}, Lcom/inmobi/media/v00;-><init>(Lcom/inmobi/media/y00;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)V

    :goto_0
    iget-object v1, v2, Lcom/inmobi/media/v00;->f:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v3

    .line 14
    iget v4, v2, Lcom/inmobi/media/v00;->h:I

    const/4 v5, 0x0

    const/4 v6, 0x3

    const/4 v7, 0x0

    const/4 v8, 0x2

    const/4 v9, 0x1

    if-eqz v4, :cond_5

    if-eq v4, v9, :cond_4

    if-eq v4, v8, :cond_3

    if-ne v4, v6, :cond_2

    iget-object v4, v2, Lcom/inmobi/media/v00;->e:Lcom/inmobi/media/l00;

    iget-object v10, v2, Lcom/inmobi/media/v00;->d:Lkotlin/collections/ArrayDeque;

    iget-object v11, v2, Lcom/inmobi/media/v00;->c:Lkotlinx/coroutines/sync/Semaphore;

    iget-object v12, v2, Lcom/inmobi/media/v00;->b:Lkotlin/jvm/functions/Function1;

    iget-object v13, v2, Lcom/inmobi/media/v00;->a:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v19, v2

    :cond_1
    move-object v2, v12

    move-object/from16 v20, v13

    goto/16 :goto_6

    :cond_2
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3
    iget-object v4, v2, Lcom/inmobi/media/v00;->e:Lcom/inmobi/media/l00;

    iget-object v10, v2, Lcom/inmobi/media/v00;->d:Lkotlin/collections/ArrayDeque;

    iget-object v11, v2, Lcom/inmobi/media/v00;->c:Lkotlinx/coroutines/sync/Semaphore;

    iget-object v12, v2, Lcom/inmobi/media/v00;->b:Lkotlin/jvm/functions/Function1;

    iget-object v13, v2, Lcom/inmobi/media/v00;->a:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_3

    :cond_4
    iget-object v4, v2, Lcom/inmobi/media/v00;->d:Lkotlin/collections/ArrayDeque;

    iget-object v10, v2, Lcom/inmobi/media/v00;->c:Lkotlinx/coroutines/sync/Semaphore;

    iget-object v11, v2, Lcom/inmobi/media/v00;->b:Lkotlin/jvm/functions/Function1;

    iget-object v12, v2, Lcom/inmobi/media/v00;->a:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v13, v12

    move-object v12, v11

    goto :goto_2

    :cond_5
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move/from16 v1, p2

    .line 19
    invoke-static {v1, v5, v8, v7}, Lkotlinx/coroutines/sync/SemaphoreKt;->Semaphore$default(IIILjava/lang/Object;)Lkotlinx/coroutines/sync/Semaphore;

    move-result-object v1

    .line 20
    new-instance v4, Lkotlin/collections/ArrayDeque;

    invoke-direct {v4}, Lkotlin/collections/ArrayDeque;-><init>()V

    move-object v11, v1

    move-object v10, v4

    move-object/from16 v1, p1

    move-object v4, v2

    move-object/from16 v2, p3

    .line 30
    :goto_1
    invoke-virtual {v0}, Lcom/inmobi/media/y00;->b()Z

    move-result v12

    if-eqz v12, :cond_a

    .line 31
    iput-object v1, v4, Lcom/inmobi/media/v00;->a:Lkotlinx/coroutines/CoroutineScope;

    iput-object v2, v4, Lcom/inmobi/media/v00;->b:Lkotlin/jvm/functions/Function1;

    iput-object v11, v4, Lcom/inmobi/media/v00;->c:Lkotlinx/coroutines/sync/Semaphore;

    iput-object v10, v4, Lcom/inmobi/media/v00;->d:Lkotlin/collections/ArrayDeque;

    iput-object v7, v4, Lcom/inmobi/media/v00;->e:Lcom/inmobi/media/l00;

    iput v9, v4, Lcom/inmobi/media/v00;->h:I

    invoke-static {v10, v2, v4}, Lcom/inmobi/media/y00;->a(Lkotlin/collections/ArrayDeque;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object v12

    if-ne v12, v3, :cond_6

    goto :goto_5

    :cond_6
    move-object v13, v1

    move-object v1, v12

    move-object v12, v2

    move-object v2, v4

    move-object v4, v10

    move-object v10, v11

    :goto_2
    check-cast v1, Lcom/inmobi/media/l00;

    if-nez v1, :cond_7

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    .line 32
    :cond_7
    iput-object v13, v2, Lcom/inmobi/media/v00;->a:Lkotlinx/coroutines/CoroutineScope;

    iput-object v12, v2, Lcom/inmobi/media/v00;->b:Lkotlin/jvm/functions/Function1;

    iput-object v10, v2, Lcom/inmobi/media/v00;->c:Lkotlinx/coroutines/sync/Semaphore;

    iput-object v4, v2, Lcom/inmobi/media/v00;->d:Lkotlin/collections/ArrayDeque;

    iput-object v1, v2, Lcom/inmobi/media/v00;->e:Lcom/inmobi/media/l00;

    iput v8, v2, Lcom/inmobi/media/v00;->h:I

    invoke-interface {v10, v2}, Lkotlinx/coroutines/sync/Semaphore;->acquire(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v11

    if-ne v11, v3, :cond_8

    goto :goto_5

    :cond_8
    move-object v11, v10

    move-object v10, v4

    move-object v4, v1

    .line 33
    :goto_3
    iget-object v1, v0, Lcom/inmobi/media/y00;->a:Lcom/inmobi/media/v10;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 34
    const-string v14, "in_progress"

    iput-object v14, v4, Lcom/inmobi/media/l00;->l:Ljava/lang/String;

    .line 35
    iput-object v13, v2, Lcom/inmobi/media/v00;->a:Lkotlinx/coroutines/CoroutineScope;

    iput-object v12, v2, Lcom/inmobi/media/v00;->b:Lkotlin/jvm/functions/Function1;

    iput-object v11, v2, Lcom/inmobi/media/v00;->c:Lkotlinx/coroutines/sync/Semaphore;

    iput-object v10, v2, Lcom/inmobi/media/v00;->d:Lkotlin/collections/ArrayDeque;

    iput-object v4, v2, Lcom/inmobi/media/v00;->e:Lcom/inmobi/media/l00;

    iput v6, v2, Lcom/inmobi/media/v00;->h:I

    .line 36
    iget-object v14, v1, Lcom/inmobi/media/v10;->a:Lcom/inmobi/media/ul;

    .line 38
    invoke-static {v4}, Lcom/inmobi/media/w10;->a(Lcom/inmobi/media/l00;)Landroid/content/ContentValues;

    move-result-object v16

    .line 39
    iget-object v1, v4, Lcom/inmobi/media/l00;->b:Ljava/lang/String;

    .line 40
    new-array v15, v9, [Ljava/lang/String;

    aput-object v1, v15, v5

    .line 41
    const-string v17, "id=?"

    const/16 v20, 0x10

    move-object/from16 v18, v15

    const-string v15, "pings"

    move-object/from16 v19, v2

    invoke-static/range {v14 .. v20}, Lcom/inmobi/media/ul;->a(Lcom/inmobi/media/ul;Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;Lkotlin/coroutines/jvm/internal/ContinuationImpl;I)Ljava/lang/Object;

    move-result-object v1

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v2

    if-ne v1, v2, :cond_9

    goto :goto_4

    :cond_9
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    :goto_4
    if-ne v1, v3, :cond_1

    :goto_5
    return-object v3

    .line 42
    :goto_6
    new-instance v1, Lcom/inmobi/media/w00;

    invoke-direct {v1, v0, v4, v11, v7}, Lcom/inmobi/media/w00;-><init>(Lcom/inmobi/media/y00;Lcom/inmobi/media/l00;Lkotlinx/coroutines/sync/Semaphore;Lkotlin/coroutines/Continuation;)V

    const/16 v24, 0x3

    const/16 v25, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    move-object/from16 v23, v1

    invoke-static/range {v20 .. v25}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-object/from16 v4, v19

    move-object/from16 v1, v20

    goto/16 :goto_1

    .line 50
    :cond_a
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1
.end method

.method public final b(Lcom/inmobi/media/l00;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;
    .locals 13

    instance-of v0, p2, Lcom/inmobi/media/u00;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lcom/inmobi/media/u00;

    iget v1, v0, Lcom/inmobi/media/u00;->d:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/inmobi/media/u00;->d:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/inmobi/media/u00;

    invoke-direct {v0, p0, p2}, Lcom/inmobi/media/u00;-><init>(Lcom/inmobi/media/y00;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)V

    :goto_0
    iget-object p2, v0, Lcom/inmobi/media/u00;->b:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 2
    iget v2, v0, Lcom/inmobi/media/u00;->d:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p1, v0, Lcom/inmobi/media/u00;->a:Lcom/inmobi/media/l00;

    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 5
    invoke-virtual {p0}, Lcom/inmobi/media/y00;->b()Z

    move-result p2

    if-nez p2, :cond_3

    .line 7
    new-instance p2, Lcom/inmobi/media/s00;

    .line 9
    sget-object v0, Lcom/inmobi/media/ye;->a:[Lcom/inmobi/media/ye;

    const/16 v0, -0x64

    .line 10
    const-string v1, "Ping V2 is disabled from SDK config"

    invoke-direct {p2, p1, v0, v1}, Lcom/inmobi/media/s00;-><init>(Lcom/inmobi/media/l00;ILjava/lang/String;)V

    return-object p2

    .line 16
    :cond_3
    iget-object p2, p0, Lcom/inmobi/media/y00;->c:Lcom/inmobi/media/zy;

    iput-object p1, v0, Lcom/inmobi/media/u00;->a:Lcom/inmobi/media/l00;

    iput v3, v0, Lcom/inmobi/media/u00;->d:I

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 17
    new-instance v2, Ljava/util/HashMap;

    .line 18
    iget-object v3, p1, Lcom/inmobi/media/l00;->c:Ljava/util/Map;

    .line 19
    invoke-direct {v2, v3}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    .line 20
    invoke-static {}, Lcom/inmobi/media/k80;->b()Ljava/lang/String;

    move-result-object v3

    const-string v4, "User-Agent"

    invoke-virtual {v2, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 22
    new-instance v5, Lcom/inmobi/media/yx;

    .line 23
    iget-object v6, p1, Lcom/inmobi/media/l00;->a:Ljava/lang/String;

    .line 24
    invoke-static {v2}, Lcom/inmobi/media/h50;->a(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v7

    .line 25
    iget-boolean v11, p1, Lcom/inmobi/media/l00;->d:Z

    const/4 v10, 0x0

    const/16 v12, 0x1c

    const/4 v8, 0x0

    const/4 v9, 0x0

    .line 26
    invoke-direct/range {v5 .. v12}, Lcom/inmobi/media/yx;-><init>(Ljava/lang/String;Ljava/util/Map;Lcom/inmobi/media/ze0;Ljava/util/Map;Lcom/inmobi/media/z70;ZI)V

    .line 31
    iget-object p2, p2, Lcom/inmobi/media/zy;->a:Lcom/inmobi/media/hm;

    .line 32
    iget-object p2, p2, Lcom/inmobi/media/hm;->a:Lcom/inmobi/media/tb;

    .line 33
    invoke-virtual {p2, v5, v0}, Lcom/inmobi/media/tb;->a(Lcom/inmobi/media/cy;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v1, :cond_4

    return-object v1

    .line 34
    :cond_4
    :goto_1
    check-cast p2, Lcom/inmobi/media/dy;

    .line 46
    invoke-static {p1, p2}, Lcom/inmobi/media/y00;->a(Lcom/inmobi/media/l00;Lcom/inmobi/media/dy;)Lcom/inmobi/media/s00;

    move-result-object p1

    return-object p1
.end method

.method public abstract b(Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;
.end method

.method public final b()Z
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/y00;->d:Lcom/inmobi/media/r00;

    sget-object v1, Lcom/inmobi/media/r00;->b:Lcom/inmobi/media/r00;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public abstract c(Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;
.end method

.method public final d(Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;
    .locals 3

    .line 1
    sget-object v0, Lcom/inmobi/media/r00;->a:Lcom/inmobi/media/r00;

    .line 2
    iget-object v1, p0, Lcom/inmobi/media/y00;->d:Lcom/inmobi/media/r00;

    sget-object v2, Lcom/inmobi/media/r00;->b:Lcom/inmobi/media/r00;

    if-ne v1, v2, :cond_1

    .line 3
    iput-object v0, p0, Lcom/inmobi/media/y00;->d:Lcom/inmobi/media/r00;

    .line 4
    invoke-virtual {p0, p1}, Lcom/inmobi/media/y00;->e(Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    if-ne p1, v0, :cond_0

    return-object p1

    :cond_0
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 5
    :cond_1
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public abstract e(Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;
.end method
