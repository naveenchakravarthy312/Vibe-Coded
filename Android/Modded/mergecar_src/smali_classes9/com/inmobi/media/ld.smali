.class public final Lcom/inmobi/media/ld;
.super Lcom/inmobi/media/i10;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# static fields
.field public static final synthetic e:I


# instance fields
.field public final d:Lcom/inmobi/media/ty;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/v10;)V
    .locals 3

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0, p1}, Lcom/inmobi/media/i10;-><init>(Lcom/inmobi/media/v10;)V

    .line 4
    new-instance v0, Lcom/inmobi/media/jd;

    invoke-direct {v0, p0}, Lcom/inmobi/media/jd;-><init>(Lcom/inmobi/media/ld;)V

    .line 29
    new-instance v1, Lcom/inmobi/media/ty;

    .line 30
    iget-object v2, p0, Lcom/inmobi/media/i10;->c:Lcom/inmobi/media/zy;

    .line 31
    invoke-direct {v1, p1, v0, v2}, Lcom/inmobi/media/ty;-><init>(Lcom/inmobi/media/v10;Lcom/inmobi/media/jd;Lcom/inmobi/media/zy;)V

    iput-object v1, p0, Lcom/inmobi/media/ld;->d:Lcom/inmobi/media/ty;

    return-void
.end method


# virtual methods
.method public final b(Lcom/inmobi/media/l00;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;
    .locals 18

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v0, p2

    const-string v3, "DeferredResolutionStrategy: Adding ping with ID "

    instance-of v4, v0, Lcom/inmobi/media/kd;

    if-eqz v4, :cond_0

    move-object v4, v0

    check-cast v4, Lcom/inmobi/media/kd;

    iget v5, v4, Lcom/inmobi/media/kd;->d:I

    const/high16 v6, -0x80000000

    and-int v7, v5, v6

    if-eqz v7, :cond_0

    sub-int/2addr v5, v6

    iput v5, v4, Lcom/inmobi/media/kd;->d:I

    goto :goto_0

    :cond_0
    new-instance v4, Lcom/inmobi/media/kd;

    invoke-direct {v4, v1, v0}, Lcom/inmobi/media/kd;-><init>(Lcom/inmobi/media/ld;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)V

    :goto_0
    iget-object v0, v4, Lcom/inmobi/media/kd;->b:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v5

    .line 1
    iget v6, v4, Lcom/inmobi/media/kd;->d:I

    const/4 v7, 0x0

    const-string v8, "Error while adding ping to database: "

    const/4 v9, 0x2

    const/4 v10, 0x1

    if-eqz v6, :cond_4

    if-eq v6, v10, :cond_2

    if-ne v6, v9, :cond_1

    iget-object v2, v4, Lcom/inmobi/media/kd;->a:Lcom/inmobi/media/l00;

    :try_start_0
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/Error; {:try_start_0 .. :try_end_0} :catch_1

    goto/16 :goto_5

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget-object v2, v4, Lcom/inmobi/media/kd;->a:Lcom/inmobi/media/l00;

    :try_start_1
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/Error; {:try_start_1 .. :try_end_1} :catch_1

    :cond_3
    move-object v14, v2

    goto :goto_1

    :cond_4
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 2
    :try_start_2
    iget-object v0, v2, Lcom/inmobi/media/l00;->b:Ljava/lang/String;

    .line 3
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " to the database"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 8
    iput-object v2, v4, Lcom/inmobi/media/kd;->a:Lcom/inmobi/media/l00;

    iput v10, v4, Lcom/inmobi/media/kd;->d:I

    invoke-virtual {v1, v2, v4}, Lcom/inmobi/media/i10;->a(Lcom/inmobi/media/l00;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/lang/Error; {:try_start_2 .. :try_end_2} :catch_1

    if-ne v0, v5, :cond_3

    goto :goto_3

    :goto_1
    :try_start_3
    check-cast v0, Lcom/inmobi/media/f10;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    if-eqz v0, :cond_8

    if-eq v0, v10, :cond_6

    if-ne v0, v9, :cond_5

    .line 22
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    .line 23
    :cond_5
    new-instance v0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v0

    .line 24
    :cond_6
    iget-object v0, v1, Lcom/inmobi/media/i10;->b:Ljava/util/concurrent/ConcurrentHashMap;

    .line 25
    iget-object v2, v14, Lcom/inmobi/media/l00;->h:Ljava/lang/String;

    .line 26
    invoke-virtual {v0, v2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/inmobi/media/e10;

    move-object/from16 v17, v0

    goto :goto_2

    :cond_7
    move-object/from16 v17, v7

    .line 29
    :goto_2
    const-string v12, "Database capacity exceeded for pings"

    .line 32
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v15

    const/4 v11, 0x0

    const/16 v13, 0x8c8

    .line 33
    invoke-static/range {v11 .. v17}, Lcom/inmobi/media/i10;->a(ILjava/lang/String;SLcom/inmobi/media/l00;JLcom/inmobi/media/e10;)V

    .line 41
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    .line 45
    :cond_8
    iget-object v0, v1, Lcom/inmobi/media/ld;->d:Lcom/inmobi/media/ty;

    iput-object v14, v4, Lcom/inmobi/media/kd;->a:Lcom/inmobi/media/l00;

    iput v9, v4, Lcom/inmobi/media/kd;->d:I

    invoke-virtual {v0, v4}, Lcom/inmobi/media/y00;->a(Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object v0
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catch Ljava/lang/Error; {:try_start_3 .. :try_end_3} :catch_1

    if-ne v0, v5, :cond_b

    :goto_3
    return-object v5

    :catch_0
    move-exception v0

    move-object v12, v14

    goto :goto_4

    :catch_1
    move-exception v0

    .line 58
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 59
    throw v0

    :catch_2
    move-exception v0

    move-object v12, v2

    .line 60
    :goto_4
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 61
    iget-object v2, v1, Lcom/inmobi/media/i10;->b:Ljava/util/concurrent/ConcurrentHashMap;

    .line 62
    iget-object v3, v12, Lcom/inmobi/media/l00;->h:Ljava/lang/String;

    .line 63
    invoke-virtual {v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/ref/WeakReference;

    if-eqz v2, :cond_9

    invoke-virtual {v2}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v7, v2

    check-cast v7, Lcom/inmobi/media/e10;

    :cond_9
    move-object v15, v7

    .line 66
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_a

    const-string v0, "Unknown error"

    :cond_a
    move-object v10, v0

    .line 69
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    const/16 v11, 0x8c4

    const/4 v9, 0x0

    .line 70
    invoke-static/range {v9 .. v15}, Lcom/inmobi/media/i10;->a(ILjava/lang/String;SLcom/inmobi/media/l00;JLcom/inmobi/media/e10;)V

    .line 82
    :cond_b
    :goto_5
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method
