.class public final Lcom/inmobi/media/bt;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public a:I

.field public final synthetic b:Lcom/inmobi/media/ct;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/ct;Lkotlin/coroutines/Continuation;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/bt;->b:Lcom/inmobi/media/ct;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    .line 1
    new-instance p1, Lcom/inmobi/media/bt;

    iget-object v0, p0, Lcom/inmobi/media/bt;->b:Lcom/inmobi/media/ct;

    invoke-direct {p1, v0, p2}, Lcom/inmobi/media/bt;-><init>(Lcom/inmobi/media/ct;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 1
    new-instance p1, Lcom/inmobi/media/bt;

    iget-object v0, p0, Lcom/inmobi/media/bt;->b:Lcom/inmobi/media/ct;

    invoke-direct {p1, v0, p2}, Lcom/inmobi/media/bt;-><init>(Lcom/inmobi/media/ct;Lkotlin/coroutines/Continuation;)V

    .line 2
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/inmobi/media/bt;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 17

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 1
    iget v2, v0, Lcom/inmobi/media/bt;->a:I

    const-wide/16 v3, 0x3e8

    const-string v5, "last_ts"

    const-string v6, "mraid_js_store"

    const/4 v7, 0x1

    const/4 v8, 0x0

    if-eqz v2, :cond_1

    if-ne v2, v7, :cond_0

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p1

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 2
    iget-object v2, v0, Lcom/inmobi/media/bt;->b:Lcom/inmobi/media/ct;

    new-instance v9, Lcom/inmobi/media/yx;

    .line 3
    iget-object v10, v2, Lcom/inmobi/media/ct;->a:Ljava/lang/String;

    .line 4
    new-instance v14, Lcom/inmobi/media/z70;

    .line 5
    iget v11, v2, Lcom/inmobi/media/ct;->b:I

    .line 6
    iget v12, v2, Lcom/inmobi/media/ct;->c:I

    .line 7
    sget-object v13, Lcom/inmobi/media/iy;->a:Lkotlin/ranges/IntRange;

    mul-int/lit16 v12, v12, 0x3e8

    int-to-long v12, v12

    .line 8
    invoke-direct {v14, v11, v12, v13, v8}, Lcom/inmobi/media/z70;-><init>(IJI)V

    const/4 v15, 0x0

    const/16 v16, 0x2e

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    .line 9
    invoke-direct/range {v9 .. v16}, Lcom/inmobi/media/yx;-><init>(Ljava/lang/String;Ljava/util/Map;Lcom/inmobi/media/ze0;Ljava/util/Map;Lcom/inmobi/media/z70;ZI)V

    .line 10
    iput-object v9, v2, Lcom/inmobi/media/ct;->g:Lcom/inmobi/media/yx;

    .line 11
    iget-object v2, v0, Lcom/inmobi/media/bt;->b:Lcom/inmobi/media/ct;

    .line 12
    iget-object v9, v2, Lcom/inmobi/media/ct;->g:Lcom/inmobi/media/yx;

    .line 13
    sget-object v10, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-eqz v10, :cond_6

    .line 14
    sget-object v11, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v10, v6}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object v10

    .line 15
    iget-object v10, v10, Lcom/inmobi/media/lp;->a:Landroid/content/SharedPreferences;

    const-wide/16 v11, 0x0

    invoke-interface {v10, v5, v11, v12}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v10

    .line 16
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    div-long/2addr v12, v3

    sub-long/2addr v12, v10

    .line 17
    iget-wide v10, v2, Lcom/inmobi/media/ct;->d:J

    cmp-long v2, v12, v10

    if-lez v2, :cond_6

    if-nez v9, :cond_2

    goto :goto_2

    .line 18
    :cond_2
    sget-object v2, Lcom/inmobi/media/wx;->c:Lkotlin/Lazy;

    invoke-interface {v2}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/inmobi/media/hm;

    .line 19
    iput v7, v0, Lcom/inmobi/media/bt;->a:I

    .line 20
    iget-object v2, v2, Lcom/inmobi/media/hm;->a:Lcom/inmobi/media/tb;

    .line 21
    invoke-virtual {v2, v9, v0}, Lcom/inmobi/media/tb;->a(Lcom/inmobi/media/cy;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_3

    return-object v1

    .line 22
    :cond_3
    :goto_0
    check-cast v2, Lcom/inmobi/media/dy;

    .line 23
    sget-object v1, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    .line 24
    invoke-static {v2}, Lcom/inmobi/media/qg0;->a(Lcom/inmobi/media/dy;)Z

    move-result v7

    if-nez v7, :cond_4

    .line 25
    iget-object v1, v0, Lcom/inmobi/media/bt;->b:Lcom/inmobi/media/ct;

    .line 26
    iget-object v2, v1, Lcom/inmobi/media/ct;->e:Lcom/inmobi/media/am;

    if-eqz v2, :cond_5

    .line 27
    iget-object v1, v1, Lcom/inmobi/media/ct;->f:Ljava/lang/String;

    .line 28
    check-cast v2, Lcom/inmobi/media/bm;

    const-string v3, "Getting MRAID Js from server failed."

    invoke-virtual {v2, v1, v3}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_4
    if-eqz v1, :cond_5

    .line 29
    sget-object v7, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v1, v6}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object v1

    .line 30
    sget-object v6, Lcom/inmobi/media/iy;->a:Lkotlin/ranges/IntRange;

    .line 31
    invoke-interface {v2}, Lcom/inmobi/media/dy;->d()Lokio/ByteString;

    move-result-object v2

    sget-object v6, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v2, v6}, Lokio/ByteString;->string(Ljava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v2

    .line 32
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 33
    const-string v6, "mraid_js_string"

    invoke-virtual {v1, v6, v2, v8}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 34
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    div-long/2addr v6, v3

    .line 35
    invoke-virtual {v1, v5, v6, v7, v8}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;JZ)V

    .line 36
    :cond_5
    :goto_1
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    .line 37
    :cond_6
    :goto_2
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1
.end method
