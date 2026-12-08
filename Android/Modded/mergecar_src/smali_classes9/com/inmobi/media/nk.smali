.class public final Lcom/inmobi/media/nk;
.super Lcom/inmobi/media/i10;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final d:Lcom/inmobi/media/oh;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/v10;)V
    .locals 3

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0, p1}, Lcom/inmobi/media/i10;-><init>(Lcom/inmobi/media/v10;)V

    .line 5
    new-instance v0, Lcom/inmobi/media/oh;

    .line 7
    new-instance v1, Lcom/inmobi/media/mk;

    invoke-direct {v1, p0}, Lcom/inmobi/media/mk;-><init>(Lcom/inmobi/media/nk;)V

    .line 8
    iget-object v2, p0, Lcom/inmobi/media/i10;->c:Lcom/inmobi/media/zy;

    .line 9
    invoke-direct {v0, p1, v1, v2}, Lcom/inmobi/media/oh;-><init>(Lcom/inmobi/media/v10;Lcom/inmobi/media/mk;Lcom/inmobi/media/zy;)V

    iput-object v0, p0, Lcom/inmobi/media/nk;->d:Lcom/inmobi/media/oh;

    return-void
.end method


# virtual methods
.method public final a(Lcom/inmobi/media/s00;Lcom/inmobi/media/f10;Lcom/inmobi/media/e10;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;
    .locals 7

    instance-of v0, p4, Lcom/inmobi/media/lk;

    if-eqz v0, :cond_0

    move-object v0, p4

    check-cast v0, Lcom/inmobi/media/lk;

    iget v1, v0, Lcom/inmobi/media/lk;->c:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/inmobi/media/lk;->c:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/inmobi/media/lk;

    invoke-direct {v0, p0, p4}, Lcom/inmobi/media/lk;-><init>(Lcom/inmobi/media/nk;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)V

    :goto_0
    iget-object p4, v0, Lcom/inmobi/media/lk;->a:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 1
    iget v2, v0, Lcom/inmobi/media/lk;->c:I

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-eqz v2, :cond_4

    if-eq v2, v5, :cond_3

    if-eq v2, v4, :cond_2

    if-ne v2, v3, :cond_1

    invoke-static {p4}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_6

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    invoke-static {p4}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_4

    :cond_3
    invoke-static {p4}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_3

    :cond_4
    invoke-static {p4}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 6
    sget-object p4, Lcom/inmobi/media/f10;->c:Lcom/inmobi/media/f10;

    if-ne p2, p4, :cond_5

    .line 7
    invoke-static {p1, p3}, Lcom/inmobi/media/i10;->a(Lcom/inmobi/media/s00;Lcom/inmobi/media/e10;)V

    .line 8
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 10
    :cond_5
    invoke-static {p1}, Lcom/inmobi/media/z00;->a(Lcom/inmobi/media/s00;)Z

    move-result p2

    .line 11
    iget-object p4, p1, Lcom/inmobi/media/s00;->a:Lcom/inmobi/media/l00;

    if-eqz p2, :cond_9

    .line 12
    iget-object p2, p4, Lcom/inmobi/media/l00;->b:Ljava/lang/String;

    .line 13
    new-instance p4, Ljava/lang/StringBuilder;

    const-string v2, "Ping resolved successfully: "

    invoke-direct {p4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 14
    iput v5, v0, Lcom/inmobi/media/lk;->c:I

    .line 15
    invoke-static {p1, p3}, Lcom/inmobi/media/i10;->b(Lcom/inmobi/media/s00;Lcom/inmobi/media/e10;)V

    .line 16
    iget-object p2, p0, Lcom/inmobi/media/i10;->a:Lcom/inmobi/media/v10;

    .line 17
    iget-object p1, p1, Lcom/inmobi/media/s00;->a:Lcom/inmobi/media/l00;

    .line 18
    iget-object p2, p2, Lcom/inmobi/media/v10;->a:Lcom/inmobi/media/ul;

    .line 19
    iget-object p1, p1, Lcom/inmobi/media/l00;->b:Ljava/lang/String;

    .line 20
    new-array p3, v5, [Ljava/lang/String;

    const/4 p4, 0x0

    aput-object p1, p3, p4

    const-string p1, "pings"

    const-string p4, "id=?"

    invoke-virtual {p2, p1, p4, p3, v0}, Lcom/inmobi/media/ul;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p2

    if-ne p1, p2, :cond_6

    goto :goto_1

    :cond_6
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 21
    :goto_1
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p2

    if-ne p1, p2, :cond_7

    goto :goto_2

    :cond_7
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    :goto_2
    if-ne p1, v1, :cond_8

    goto :goto_5

    .line 22
    :cond_8
    :goto_3
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 23
    :cond_9
    iget-object p2, p4, Lcom/inmobi/media/l00;->b:Ljava/lang/String;

    .line 24
    iget p4, p1, Lcom/inmobi/media/s00;->b:I

    .line 25
    iget-object v2, p1, Lcom/inmobi/media/s00;->c:Ljava/lang/String;

    .line 26
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Ping resolution failed: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v5, ", Status Code: "

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p4, ", Error: "

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 28
    iput v4, v0, Lcom/inmobi/media/lk;->c:I

    invoke-virtual {p0, p1, p3, v0}, Lcom/inmobi/media/i10;->a(Lcom/inmobi/media/s00;Lcom/inmobi/media/e10;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_a

    goto :goto_5

    .line 29
    :cond_a
    :goto_4
    iget-object p1, p0, Lcom/inmobi/media/nk;->d:Lcom/inmobi/media/oh;

    iput v3, v0, Lcom/inmobi/media/lk;->c:I

    invoke-virtual {p1, v0}, Lcom/inmobi/media/y00;->a(Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_b

    :goto_5
    return-object v1

    .line 30
    :cond_b
    :goto_6
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final b(Lcom/inmobi/media/l00;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;
    .locals 13

    instance-of v0, p2, Lcom/inmobi/media/jk;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lcom/inmobi/media/jk;

    iget v1, v0, Lcom/inmobi/media/jk;->d:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/inmobi/media/jk;->d:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/inmobi/media/jk;

    invoke-direct {v0, p0, p2}, Lcom/inmobi/media/jk;-><init>(Lcom/inmobi/media/nk;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)V

    :goto_0
    iget-object p2, v0, Lcom/inmobi/media/jk;->b:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 1
    iget v2, v0, Lcom/inmobi/media/jk;->d:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p1, v0, Lcom/inmobi/media/jk;->a:Lcom/inmobi/media/l00;

    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 2
    iget-object p2, p0, Lcom/inmobi/media/i10;->c:Lcom/inmobi/media/zy;

    .line 3
    iput-object p1, v0, Lcom/inmobi/media/jk;->a:Lcom/inmobi/media/l00;

    iput v3, v0, Lcom/inmobi/media/jk;->d:I

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    new-instance v2, Ljava/util/HashMap;

    .line 5
    iget-object v3, p1, Lcom/inmobi/media/l00;->c:Ljava/util/Map;

    .line 6
    invoke-direct {v2, v3}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    .line 7
    invoke-static {}, Lcom/inmobi/media/k80;->b()Ljava/lang/String;

    move-result-object v3

    const-string v4, "User-Agent"

    invoke-virtual {v2, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    new-instance v5, Lcom/inmobi/media/yx;

    .line 10
    iget-object v6, p1, Lcom/inmobi/media/l00;->a:Ljava/lang/String;

    .line 11
    invoke-static {v2}, Lcom/inmobi/media/h50;->a(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v7

    .line 12
    iget-boolean v11, p1, Lcom/inmobi/media/l00;->d:Z

    const/4 v10, 0x0

    const/16 v12, 0x1c

    const/4 v8, 0x0

    const/4 v9, 0x0

    .line 13
    invoke-direct/range {v5 .. v12}, Lcom/inmobi/media/yx;-><init>(Ljava/lang/String;Ljava/util/Map;Lcom/inmobi/media/ze0;Ljava/util/Map;Lcom/inmobi/media/z70;ZI)V

    .line 18
    iget-object p2, p2, Lcom/inmobi/media/zy;->a:Lcom/inmobi/media/hm;

    .line 19
    iget-object p2, p2, Lcom/inmobi/media/hm;->a:Lcom/inmobi/media/tb;

    .line 20
    invoke-virtual {p2, v5, v0}, Lcom/inmobi/media/tb;->a(Lcom/inmobi/media/cy;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v1, :cond_3

    return-object v1

    .line 21
    :cond_3
    :goto_1
    check-cast p2, Lcom/inmobi/media/dy;

    .line 23
    new-instance v0, Lcom/inmobi/media/s00;

    .line 25
    invoke-interface {p2}, Lcom/inmobi/media/dy;->a()I

    move-result v1

    .line 26
    invoke-interface {p2}, Lcom/inmobi/media/dy;->e()Ljava/lang/String;

    move-result-object p2

    .line 27
    invoke-direct {v0, p1, v1, p2}, Lcom/inmobi/media/s00;-><init>(Lcom/inmobi/media/l00;ILjava/lang/String;)V

    return-object v0
.end method

.method public final c(Lcom/inmobi/media/l00;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;
    .locals 22

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v0, p2

    const-string v3, "Resolving ping: "

    instance-of v4, v0, Lcom/inmobi/media/kk;

    if-eqz v4, :cond_0

    move-object v4, v0

    check-cast v4, Lcom/inmobi/media/kk;

    iget v5, v4, Lcom/inmobi/media/kk;->f:I

    const/high16 v6, -0x80000000

    and-int v7, v5, v6

    if-eqz v7, :cond_0

    sub-int/2addr v5, v6

    iput v5, v4, Lcom/inmobi/media/kk;->f:I

    goto :goto_0

    :cond_0
    new-instance v4, Lcom/inmobi/media/kk;

    invoke-direct {v4, v1, v0}, Lcom/inmobi/media/kk;-><init>(Lcom/inmobi/media/nk;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)V

    :goto_0
    iget-object v0, v4, Lcom/inmobi/media/kk;->d:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v5

    .line 1
    iget v6, v4, Lcom/inmobi/media/kk;->f:I

    const-string v7, "Error resolving ping: "

    const/4 v8, 0x5

    const/4 v9, 0x4

    const/4 v10, 0x3

    const/4 v11, 0x2

    const/4 v12, 0x1

    const/4 v13, 0x0

    if-eqz v6, :cond_6

    if-eq v6, v12, :cond_5

    if-eq v6, v11, :cond_4

    if-eq v6, v10, :cond_3

    if-eq v6, v9, :cond_2

    if-ne v6, v8, :cond_1

    goto :goto_1

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    :goto_1
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_e

    :cond_3
    iget-object v2, v4, Lcom/inmobi/media/kk;->b:Ljava/lang/Object;

    check-cast v2, Lcom/inmobi/media/f10;

    iget-object v3, v4, Lcom/inmobi/media/kk;->a:Lcom/inmobi/media/l00;

    :try_start_0
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Error; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_e

    :catch_0
    move-exception v0

    goto/16 :goto_8

    :catch_1
    move-exception v0

    goto/16 :goto_b

    :cond_4
    iget-object v2, v4, Lcom/inmobi/media/kk;->c:Lcom/inmobi/media/e10;

    iget-object v3, v4, Lcom/inmobi/media/kk;->b:Ljava/lang/Object;

    check-cast v3, Lcom/inmobi/media/f10;

    iget-object v6, v4, Lcom/inmobi/media/kk;->a:Lcom/inmobi/media/l00;

    :try_start_1
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/lang/Error; {:try_start_1 .. :try_end_1} :catch_2

    move-object/from16 v21, v6

    move-object v6, v3

    move-object/from16 v3, v21

    goto/16 :goto_6

    :catch_2
    move-exception v0

    move-object v2, v3

    move-object v3, v6

    goto/16 :goto_8

    :catch_3
    move-exception v0

    move-object v2, v3

    move-object v3, v6

    goto/16 :goto_b

    :cond_5
    iget-object v2, v4, Lcom/inmobi/media/kk;->b:Ljava/lang/Object;

    check-cast v2, Lcom/inmobi/media/e10;

    iget-object v3, v4, Lcom/inmobi/media/kk;->a:Lcom/inmobi/media/l00;

    :try_start_2
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_5
    .catch Ljava/lang/Error; {:try_start_2 .. :try_end_2} :catch_4

    move-object/from16 v20, v2

    move-object/from16 v17, v3

    goto :goto_3

    :catch_4
    move-exception v0

    goto/16 :goto_7

    :catch_5
    move-exception v0

    goto/16 :goto_a

    :cond_6
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 2
    :try_start_3
    iget-object v0, v2, Lcom/inmobi/media/l00;->b:Ljava/lang/String;

    .line 3
    iget-object v6, v2, Lcom/inmobi/media/l00;->h:Ljava/lang/String;

    .line 4
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " for ownerId: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 5
    iget-object v0, v1, Lcom/inmobi/media/i10;->b:Ljava/util/concurrent/ConcurrentHashMap;

    .line 6
    iget-object v3, v2, Lcom/inmobi/media/l00;->h:Ljava/lang/String;

    .line 7
    invoke-virtual {v0, v3}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/inmobi/media/e10;

    goto :goto_2

    :cond_7
    move-object v0, v13

    .line 11
    :goto_2
    const-string v3, "in_progress"

    .line 12
    iput-object v3, v2, Lcom/inmobi/media/l00;->l:Ljava/lang/String;

    .line 13
    iput-object v2, v4, Lcom/inmobi/media/kk;->a:Lcom/inmobi/media/l00;

    iput-object v0, v4, Lcom/inmobi/media/kk;->b:Ljava/lang/Object;

    iput v12, v4, Lcom/inmobi/media/kk;->f:I

    invoke-virtual {v1, v2, v4}, Lcom/inmobi/media/i10;->a(Lcom/inmobi/media/l00;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object v3
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_d
    .catch Ljava/lang/Error; {:try_start_3 .. :try_end_3} :catch_c

    if-ne v3, v5, :cond_8

    goto/16 :goto_d

    :cond_8
    move-object/from16 v20, v0

    move-object/from16 v17, v2

    move-object v0, v3

    .line 14
    :goto_3
    :try_start_4
    move-object v2, v0

    check-cast v2, Lcom/inmobi/media/f10;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_b
    .catch Ljava/lang/Error; {:try_start_4 .. :try_end_4} :catch_a

    if-nez v2, :cond_9

    const/4 v0, -0x1

    goto :goto_4

    .line 24
    :cond_9
    :try_start_5
    sget-object v0, Lcom/inmobi/media/ik;->a:[I

    invoke-virtual {v2}, Ljava/lang/Enum;->ordinal()I

    move-result v3

    aget v0, v0, v3

    :goto_4
    if-eq v0, v12, :cond_c

    if-eq v0, v11, :cond_b

    if-ne v0, v10, :cond_a

    goto :goto_5

    :cond_a
    new-instance v0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v0

    .line 29
    :cond_b
    const-string v15, "Database capacity exceeded for pings"

    .line 32
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v18

    const/4 v14, 0x0

    const/16 v16, 0x8c8

    .line 33
    invoke-static/range {v14 .. v20}, Lcom/inmobi/media/i10;->a(ILjava/lang/String;SLcom/inmobi/media/l00;JLcom/inmobi/media/e10;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_9
    .catch Ljava/lang/Error; {:try_start_5 .. :try_end_5} :catch_8

    move-object/from16 v3, v17

    .line 41
    :try_start_6
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    :cond_c
    :goto_5
    move-object/from16 v3, v17

    move-object/from16 v0, v20

    .line 46
    iput-object v3, v4, Lcom/inmobi/media/kk;->a:Lcom/inmobi/media/l00;

    iput-object v2, v4, Lcom/inmobi/media/kk;->b:Ljava/lang/Object;

    iput-object v0, v4, Lcom/inmobi/media/kk;->c:Lcom/inmobi/media/e10;

    iput v11, v4, Lcom/inmobi/media/kk;->f:I

    invoke-virtual {v1, v3, v4}, Lcom/inmobi/media/nk;->b(Lcom/inmobi/media/l00;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object v6
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1
    .catch Ljava/lang/Error; {:try_start_6 .. :try_end_6} :catch_0

    if-ne v6, v5, :cond_d

    goto/16 :goto_d

    :cond_d
    move-object/from16 v21, v2

    move-object v2, v0

    move-object v0, v6

    move-object/from16 v6, v21

    .line 47
    :goto_6
    :try_start_7
    check-cast v0, Lcom/inmobi/media/s00;

    .line 74
    iput-object v3, v4, Lcom/inmobi/media/kk;->a:Lcom/inmobi/media/l00;

    iput-object v6, v4, Lcom/inmobi/media/kk;->b:Ljava/lang/Object;

    iput-object v13, v4, Lcom/inmobi/media/kk;->c:Lcom/inmobi/media/e10;

    iput v10, v4, Lcom/inmobi/media/kk;->f:I

    invoke-virtual {v1, v0, v6, v2, v4}, Lcom/inmobi/media/nk;->a(Lcom/inmobi/media/s00;Lcom/inmobi/media/f10;Lcom/inmobi/media/e10;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object v0
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_7
    .catch Ljava/lang/Error; {:try_start_7 .. :try_end_7} :catch_6

    if-ne v0, v5, :cond_10

    goto/16 :goto_d

    :catch_6
    move-exception v0

    move-object v2, v6

    goto :goto_8

    :catch_7
    move-exception v0

    move-object v2, v6

    goto/16 :goto_b

    :catch_8
    move-exception v0

    move-object/from16 v3, v17

    goto :goto_8

    :catch_9
    move-exception v0

    move-object/from16 v3, v17

    goto :goto_b

    :catch_a
    move-exception v0

    move-object/from16 v3, v17

    goto :goto_7

    :catch_b
    move-exception v0

    move-object/from16 v3, v17

    goto :goto_a

    :catch_c
    move-exception v0

    move-object v3, v2

    :goto_7
    move-object v2, v13

    .line 92
    :goto_8
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v6

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 93
    iget-object v6, v1, Lcom/inmobi/media/i10;->b:Ljava/util/concurrent/ConcurrentHashMap;

    .line 94
    iget-object v7, v3, Lcom/inmobi/media/l00;->h:Ljava/lang/String;

    .line 95
    invoke-virtual {v6, v7}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/ref/WeakReference;

    if-eqz v6, :cond_e

    invoke-virtual {v6}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/inmobi/media/e10;

    move-object/from16 v20, v6

    goto :goto_9

    :cond_e
    move-object/from16 v20, v13

    .line 98
    :goto_9
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v15

    .line 101
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v18

    const/4 v14, 0x0

    const/16 v16, 0x8cb

    move-object/from16 v17, v3

    .line 102
    invoke-static/range {v14 .. v20}, Lcom/inmobi/media/i10;->a(ILjava/lang/String;SLcom/inmobi/media/l00;JLcom/inmobi/media/e10;)V

    .line 110
    sget-object v0, Lcom/inmobi/media/f10;->c:Lcom/inmobi/media/f10;

    if-eq v2, v0, :cond_10

    .line 111
    iget-object v0, v1, Lcom/inmobi/media/nk;->d:Lcom/inmobi/media/oh;

    iput-object v13, v4, Lcom/inmobi/media/kk;->a:Lcom/inmobi/media/l00;

    iput-object v13, v4, Lcom/inmobi/media/kk;->b:Ljava/lang/Object;

    iput-object v13, v4, Lcom/inmobi/media/kk;->c:Lcom/inmobi/media/e10;

    iput v8, v4, Lcom/inmobi/media/kk;->f:I

    invoke-virtual {v0, v4}, Lcom/inmobi/media/y00;->a(Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v5, :cond_10

    goto :goto_d

    :catch_d
    move-exception v0

    move-object v3, v2

    :goto_a
    move-object v2, v13

    .line 112
    :goto_b
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v6

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 113
    iget-object v6, v1, Lcom/inmobi/media/i10;->b:Ljava/util/concurrent/ConcurrentHashMap;

    .line 114
    iget-object v7, v3, Lcom/inmobi/media/l00;->h:Ljava/lang/String;

    .line 115
    invoke-virtual {v6, v7}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/ref/WeakReference;

    if-eqz v6, :cond_f

    invoke-virtual {v6}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/inmobi/media/e10;

    move-object/from16 v20, v6

    goto :goto_c

    :cond_f
    move-object/from16 v20, v13

    .line 118
    :goto_c
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v15

    .line 121
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v18

    const/4 v14, 0x0

    const/16 v16, 0x8ca

    move-object/from16 v17, v3

    .line 122
    invoke-static/range {v14 .. v20}, Lcom/inmobi/media/i10;->a(ILjava/lang/String;SLcom/inmobi/media/l00;JLcom/inmobi/media/e10;)V

    .line 130
    sget-object v0, Lcom/inmobi/media/f10;->c:Lcom/inmobi/media/f10;

    if-eq v2, v0, :cond_10

    .line 131
    iget-object v0, v1, Lcom/inmobi/media/nk;->d:Lcom/inmobi/media/oh;

    iput-object v13, v4, Lcom/inmobi/media/kk;->a:Lcom/inmobi/media/l00;

    iput-object v13, v4, Lcom/inmobi/media/kk;->b:Ljava/lang/Object;

    iput-object v13, v4, Lcom/inmobi/media/kk;->c:Lcom/inmobi/media/e10;

    iput v9, v4, Lcom/inmobi/media/kk;->f:I

    invoke-virtual {v0, v4}, Lcom/inmobi/media/y00;->a(Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v5, :cond_10

    :goto_d
    return-object v5

    .line 149
    :cond_10
    :goto_e
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method
