.class public abstract Lcom/inmobi/media/h;
.super Lcom/inmobi/media/r90;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lcom/inmobi/media/s3;
.implements Lcom/inmobi/media/go;
.implements Lcom/inmobi/media/g;


# direct methods
.method public constructor <init>(Lkotlinx/coroutines/CoroutineScope;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0, p1}, Lcom/inmobi/media/r90;-><init>(Lkotlinx/coroutines/CoroutineScope;)V

    return-void
.end method


# virtual methods
.method public final a(Lcom/inmobi/ads/InMobiAdRequestStatus;S)V
    .locals 4

    .line 5
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onLoadFailure() called with errorCode: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", status: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 6
    move-object v0, p0

    check-cast v0, Lcom/inmobi/media/ot;

    .line 7
    iget-object v0, v0, Lcom/inmobi/media/ot;->c:Lcom/inmobi/media/o90;

    .line 8
    instance-of v1, v0, Lcom/inmobi/media/rq;

    if-eqz v1, :cond_0

    check-cast v0, Lcom/inmobi/media/rq;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_2

    .line 9
    iget-object v1, v0, Lcom/inmobi/media/f0;->a:Lcom/inmobi/media/e0;

    .line 10
    iget-object v1, v1, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 11
    iget-object v1, v1, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    if-eqz v1, :cond_1

    .line 12
    const-string v2, "AUM-LoadingState"

    const-string v3, "onLoadFailure"

    invoke-virtual {v1, v2, v3}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 13
    :cond_1
    invoke-virtual {v0, p1, p2}, Lcom/inmobi/media/rq;->a(Lcom/inmobi/ads/InMobiAdRequestStatus;S)V

    :cond_2
    return-void
.end method

.method public final a(Ljava/util/Map;)V
    .locals 11

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 14
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onAdClicked() called with params: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 15
    move-object v0, p0

    check-cast v0, Lcom/inmobi/media/ot;

    .line 16
    iget-object v0, v0, Lcom/inmobi/media/ot;->c:Lcom/inmobi/media/o90;

    .line 17
    instance-of v1, v0, Lcom/inmobi/media/q70;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    check-cast v0, Lcom/inmobi/media/q70;

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    if-eqz v0, :cond_2

    .line 18
    iget-object v1, v0, Lcom/inmobi/media/f0;->a:Lcom/inmobi/media/e0;

    .line 19
    iget-object v1, v1, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 20
    iget-object v1, v1, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    if-eqz v1, :cond_1

    .line 21
    const-string v3, "AUM-RenderedState"

    const-string v4, "onAdClicked"

    invoke-virtual {v1, v3, v4}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 22
    :cond_1
    sget-object v5, Lcom/inmobi/media/nm;->g:Lkotlinx/coroutines/CoroutineScope;

    .line 23
    new-instance v8, Lcom/inmobi/media/n70;

    invoke-direct {v8, v0, p1, v2}, Lcom/inmobi/media/n70;-><init>(Lcom/inmobi/media/q70;Ljava/util/Map;Lkotlin/coroutines/Continuation;)V

    const/4 v9, 0x3

    const/4 v10, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v5 .. v10}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_2
    return-void
.end method

.method public final a([B)V
    .locals 3

    if-eqz p1, :cond_0

    .line 1
    array-length v0, p1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, "null"

    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "load() called with response: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " bytes"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 2
    move-object v0, p0

    check-cast v0, Lcom/inmobi/media/ot;

    .line 3
    iget-object v0, v0, Lcom/inmobi/media/ot;->c:Lcom/inmobi/media/o90;

    .line 4
    instance-of v1, v0, Lcom/inmobi/media/uc;

    if-eqz v1, :cond_1

    check-cast v0, Lcom/inmobi/media/uc;

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    if-eqz v0, :cond_2

    invoke-virtual {v0, p1}, Lcom/inmobi/media/uc;->a([B)V

    :cond_2
    return-void
.end method

.method public final c()V
    .locals 10

    .line 2
    move-object v0, p0

    check-cast v0, Lcom/inmobi/media/ot;

    .line 3
    iget-object v0, v0, Lcom/inmobi/media/ot;->c:Lcom/inmobi/media/o90;

    .line 4
    instance-of v1, v0, Lcom/inmobi/media/uc;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    check-cast v0, Lcom/inmobi/media/uc;

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    if-eqz v0, :cond_5

    .line 5
    iget-object v1, v0, Lcom/inmobi/media/k1;->e:Lcom/inmobi/media/bm;

    const-string v3, "AUM-CreatedState"

    if-eqz v1, :cond_1

    .line 6
    const-string v4, "fetch called"

    invoke-virtual {v1, v3, v4}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 7
    :cond_1
    iget-object v1, v0, Lcom/inmobi/media/k1;->f:Lcom/inmobi/media/i1;

    .line 8
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 9
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    iput-wide v4, v1, Lcom/inmobi/media/i1;->a:J

    .line 10
    iget-object v1, v0, Lcom/inmobi/media/k1;->g:Lcom/inmobi/media/s1;

    .line 11
    iget-object v4, v1, Lcom/inmobi/media/s1;->a:Lkotlinx/coroutines/CoroutineScope;

    new-instance v7, Lcom/inmobi/media/l1;

    invoke-direct {v7, v1, v2}, Lcom/inmobi/media/l1;-><init>(Lcom/inmobi/media/s1;Lkotlin/coroutines/Continuation;)V

    const/4 v8, 0x3

    const/4 v9, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 12
    invoke-virtual {v0}, Lcom/inmobi/media/uc;->b()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 13
    iget-object v0, v0, Lcom/inmobi/media/k1;->e:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_2

    .line 14
    const-string v1, "Missing Dependencies"

    invoke-virtual {v0, v3, v1}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    return-void

    .line 19
    :cond_3
    iget-object v1, v0, Lcom/inmobi/media/uc;->h:Lcom/inmobi/media/u3;

    iget-object v2, v0, Lcom/inmobi/media/uc;->j:Lcom/inmobi/media/ot;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 20
    new-instance v3, Lcom/inmobi/media/jq;

    invoke-direct {v3, v1, v2}, Lcom/inmobi/media/jq;-><init>(Lcom/inmobi/media/u3;Lcom/inmobi/media/h;)V

    .line 21
    check-cast v0, Lcom/inmobi/media/hu;

    .line 22
    iget-object v1, v0, Lcom/inmobi/media/k1;->e:Lcom/inmobi/media/bm;

    if-eqz v1, :cond_4

    .line 23
    const-string v2, "AUM-NativeCreatedState"

    const-string v4, "transitionToFetchingState"

    invoke-virtual {v1, v2, v4}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 24
    :cond_4
    new-instance v1, Lcom/inmobi/media/pu;

    .line 25
    iget-object v2, v0, Lcom/inmobi/media/hu;->k:Lcom/inmobi/media/u3;

    .line 27
    iget-object v4, v0, Lcom/inmobi/media/hu;->l:Lcom/inmobi/media/vt;

    .line 28
    iget-object v5, v0, Lcom/inmobi/media/hu;->m:Lcom/inmobi/media/ot;

    .line 29
    invoke-direct {v1, v2, v3, v5, v4}, Lcom/inmobi/media/pu;-><init>(Lcom/inmobi/media/u3;Lcom/inmobi/media/y3;Lcom/inmobi/media/ot;Lcom/inmobi/media/vt;)V

    .line 35
    iget-object v2, v0, Lcom/inmobi/media/hu;->m:Lcom/inmobi/media/ot;

    invoke-virtual {v2, v1, v0}, Lcom/inmobi/media/r90;->a(Lcom/inmobi/media/o90;Lcom/inmobi/media/o90;)V

    return-void

    .line 36
    :cond_5
    const-string v0, "InMobi"

    const-string v1, "An ad load is already in progress. Please wait for the load to complete before requesting for another ad"

    const/4 v2, 0x1

    invoke-static {v2, v0, v1}, Lcom/inmobi/media/vr;->a(BLjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final d()V
    .locals 11

    .line 2
    move-object v0, p0

    check-cast v0, Lcom/inmobi/media/ot;

    .line 3
    iget-object v0, v0, Lcom/inmobi/media/ot;->c:Lcom/inmobi/media/o90;

    .line 4
    instance-of v1, v0, Lcom/inmobi/media/q70;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    check-cast v0, Lcom/inmobi/media/q70;

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    if-eqz v0, :cond_2

    .line 5
    iget-object v1, v0, Lcom/inmobi/media/f0;->a:Lcom/inmobi/media/e0;

    .line 6
    iget-object v1, v1, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 7
    iget-object v1, v1, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    if-eqz v1, :cond_1

    .line 8
    const-string v3, "AUM-RenderedState"

    const-string v4, "onAdImpression"

    invoke-virtual {v1, v3, v4}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 9
    :cond_1
    sget-object v5, Lcom/inmobi/media/nm;->g:Lkotlinx/coroutines/CoroutineScope;

    .line 10
    new-instance v8, Lcom/inmobi/media/o70;

    invoke-direct {v8, v0, v2}, Lcom/inmobi/media/o70;-><init>(Lcom/inmobi/media/q70;Lkotlin/coroutines/Continuation;)V

    const/4 v9, 0x3

    const/4 v10, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v5 .. v10}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_2
    return-void
.end method

.method public final g()V
    .locals 2

    .line 1
    move-object v0, p0

    check-cast v0, Lcom/inmobi/media/ot;

    .line 2
    iget-object v0, v0, Lcom/inmobi/media/ot;->c:Lcom/inmobi/media/o90;

    .line 3
    instance-of v1, v0, Lcom/inmobi/media/go;

    if-eqz v1, :cond_0

    check-cast v0, Lcom/inmobi/media/go;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    invoke-interface {v0}, Lcom/inmobi/media/go;->g()V

    :cond_1
    return-void
.end method

.method public final j()V
    .locals 2

    .line 1
    move-object v0, p0

    check-cast v0, Lcom/inmobi/media/ot;

    .line 2
    iget-object v0, v0, Lcom/inmobi/media/ot;->c:Lcom/inmobi/media/o90;

    .line 3
    instance-of v1, v0, Lcom/inmobi/media/g;

    if-eqz v1, :cond_0

    check-cast v0, Lcom/inmobi/media/g;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    invoke-interface {v0}, Lcom/inmobi/media/g;->j()V

    :cond_1
    return-void
.end method
