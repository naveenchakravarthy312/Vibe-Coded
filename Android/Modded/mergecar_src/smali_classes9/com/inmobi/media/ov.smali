.class public final Lcom/inmobi/media/ov;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public a:Lcom/inmobi/media/bu;

.field public b:I

.field public synthetic c:Ljava/lang/Object;

.field public final synthetic d:Lcom/inmobi/media/rv;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/rv;Lkotlin/coroutines/Continuation;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/ov;->d:Lcom/inmobi/media/rv;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    .line 1
    new-instance v0, Lcom/inmobi/media/ov;

    iget-object v1, p0, Lcom/inmobi/media/ov;->d:Lcom/inmobi/media/rv;

    invoke-direct {v0, v1, p2}, Lcom/inmobi/media/ov;-><init>(Lcom/inmobi/media/rv;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/inmobi/media/ov;->c:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 1
    new-instance v0, Lcom/inmobi/media/ov;

    iget-object v1, p0, Lcom/inmobi/media/ov;->d:Lcom/inmobi/media/rv;

    invoke-direct {v0, v1, p2}, Lcom/inmobi/media/ov;-><init>(Lcom/inmobi/media/rv;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/inmobi/media/ov;->c:Ljava/lang/Object;

    .line 2
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, p1}, Lcom/inmobi/media/ov;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 14

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 1
    iget v1, p0, Lcom/inmobi/media/ov;->b:I

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x1

    const-string v5, "NativeLoadingState"

    const/4 v6, 0x0

    if-eqz v1, :cond_3

    if-eq v1, v4, :cond_2

    if-eq v1, v3, :cond_1

    if-ne v1, v2, :cond_0

    iget-object v0, p0, Lcom/inmobi/media/ov;->a:Lcom/inmobi/media/bu;

    iget-object v1, p0, Lcom/inmobi/media/ov;->c:Ljava/lang/Object;

    check-cast v1, Landroid/view/View;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_6

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    iget-object v1, p0, Lcom/inmobi/media/ov;->c:Ljava/lang/Object;

    check-cast v1, Landroid/view/View;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_3

    :cond_2
    iget-object v1, p0, Lcom/inmobi/media/ov;->c:Ljava/lang/Object;

    check-cast v1, Lkotlinx/coroutines/Deferred;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_2

    :cond_3
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/inmobi/media/ov;->c:Ljava/lang/Object;

    move-object v7, p1

    check-cast v7, Lkotlinx/coroutines/CoroutineScope;

    .line 2
    iget-object p1, p0, Lcom/inmobi/media/ov;->d:Lcom/inmobi/media/rv;

    .line 3
    iget-object p1, p1, Lcom/inmobi/media/f0;->a:Lcom/inmobi/media/e0;

    .line 4
    iget-object p1, p1, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 5
    iget-object p1, p1, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    if-eqz p1, :cond_4

    .line 6
    const-string v1, "loadMediaViews - building experience loader"

    invoke-virtual {p1, v5, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 7
    :cond_4
    iget-object p1, p0, Lcom/inmobi/media/ov;->d:Lcom/inmobi/media/rv;

    .line 8
    iget-object v1, p1, Lcom/inmobi/media/rv;->b:Lcom/inmobi/media/st;

    .line 9
    iget-object p1, p1, Lcom/inmobi/media/rv;->d:Lcom/inmobi/media/k3;

    .line 10
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 11
    iget-object v8, v1, Lcom/inmobi/media/st;->b:Lcom/inmobi/media/ads/network/inmobiJson/model/InMobiJsonResponse;

    .line 12
    invoke-virtual {v8}, Lcom/inmobi/media/ads/network/inmobiJson/model/InMobiJsonResponse;->getAssetsObject()Lcom/inmobi/media/ads/network/inmobiJson/model/JsonAssetObject;

    move-result-object v8

    if-eqz v8, :cond_5

    invoke-virtual {v8}, Lcom/inmobi/media/ads/network/inmobiJson/model/JsonAssetObject;->getMedia()Lcom/inmobi/media/ads/network/inmobiJson/model/NativeMedia;

    move-result-object v8

    if-eqz v8, :cond_5

    invoke-virtual {v8}, Lcom/inmobi/media/ads/network/inmobiJson/model/NativeMedia;->getType()Ljava/lang/String;

    move-result-object v8

    goto :goto_0

    :cond_5
    move-object v8, v6

    .line 14
    :goto_0
    const-string v9, "static"

    invoke-static {v8, v9}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_6

    .line 15
    new-instance v8, Lcom/inmobi/media/ba0;

    invoke-direct {v8, v1, p1}, Lcom/inmobi/media/ba0;-><init>(Lcom/inmobi/media/st;Lcom/inmobi/media/k3;)V

    goto :goto_1

    .line 18
    :cond_6
    const-string v9, "video"

    invoke-static {v8, v9}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_7

    .line 19
    new-instance v8, Lcom/inmobi/media/gi0;

    invoke-direct {v8, v1, p1}, Lcom/inmobi/media/gi0;-><init>(Lcom/inmobi/media/st;Lcom/inmobi/media/k3;)V

    goto :goto_1

    .line 23
    :cond_7
    new-instance v8, Lcom/inmobi/media/lf0;

    invoke-direct {v8, v1, p1}, Lcom/inmobi/media/lf0;-><init>(Lcom/inmobi/media/st;Lcom/inmobi/media/k3;)V

    .line 24
    :goto_1
    new-instance v10, Lcom/inmobi/media/nv;

    invoke-direct {v10, v8, v6}, Lcom/inmobi/media/nv;-><init>(Lcom/inmobi/media/xf;Lkotlin/coroutines/Continuation;)V

    const/4 v11, 0x3

    const/4 v12, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-static/range {v7 .. v12}, Lkotlinx/coroutines/BuildersKt;->async$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Deferred;

    move-result-object v1

    .line 25
    new-instance v10, Lcom/inmobi/media/mv;

    iget-object p1, p0, Lcom/inmobi/media/ov;->d:Lcom/inmobi/media/rv;

    invoke-direct {v10, p1, v6}, Lcom/inmobi/media/mv;-><init>(Lcom/inmobi/media/rv;Lkotlin/coroutines/Continuation;)V

    invoke-static/range {v7 .. v12}, Lkotlinx/coroutines/BuildersKt;->async$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Deferred;

    move-result-object p1

    .line 27
    iget-object v7, p0, Lcom/inmobi/media/ov;->d:Lcom/inmobi/media/rv;

    iput-object v1, p0, Lcom/inmobi/media/ov;->c:Ljava/lang/Object;

    iput v4, p0, Lcom/inmobi/media/ov;->b:I

    .line 28
    invoke-virtual {v7, p1, p0}, Lcom/inmobi/media/rv;->a(Lkotlinx/coroutines/Deferred;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_8

    goto/16 :goto_5

    .line 29
    :cond_8
    :goto_2
    check-cast p1, Landroid/view/View;

    .line 38
    iput-object p1, p0, Lcom/inmobi/media/ov;->c:Ljava/lang/Object;

    iput v3, p0, Lcom/inmobi/media/ov;->b:I

    invoke-interface {v1, p0}, Lkotlinx/coroutines/Deferred;->await(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_9

    goto/16 :goto_5

    :cond_9
    move-object v13, v1

    move-object v1, p1

    move-object p1, v13

    .line 39
    :goto_3
    check-cast p1, Lcom/inmobi/media/dg;

    .line 49
    instance-of v3, p1, Lcom/inmobi/media/ag;

    if-eqz v3, :cond_b

    .line 50
    iget-object v0, p0, Lcom/inmobi/media/ov;->d:Lcom/inmobi/media/rv;

    .line 51
    iget-object v0, v0, Lcom/inmobi/media/f0;->a:Lcom/inmobi/media/e0;

    .line 52
    iget-object v0, v0, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 53
    iget-object v0, v0, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_a

    .line 54
    move-object v1, p1

    check-cast v1, Lcom/inmobi/media/ag;

    .line 55
    iget-short v1, v1, Lcom/inmobi/media/ag;->a:S

    .line 56
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Experience Result Failure - errorCode: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 57
    invoke-virtual {v0, v5, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 61
    :cond_a
    iget-object v0, p0, Lcom/inmobi/media/ov;->d:Lcom/inmobi/media/rv;

    check-cast p1, Lcom/inmobi/media/ag;

    .line 62
    iget-short p1, p1, Lcom/inmobi/media/ag;->a:S

    .line 63
    invoke-virtual {v0, p1}, Lcom/inmobi/media/rv;->a(S)V

    goto/16 :goto_7

    .line 64
    :cond_b
    instance-of v3, p1, Lcom/inmobi/media/bg;

    if-eqz v3, :cond_d

    .line 65
    iget-object v0, p0, Lcom/inmobi/media/ov;->d:Lcom/inmobi/media/rv;

    .line 66
    iget-object v0, v0, Lcom/inmobi/media/f0;->a:Lcom/inmobi/media/e0;

    .line 67
    iget-object v0, v0, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 68
    iget-object v0, v0, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_c

    .line 69
    const-string v2, "Experience Result Success - mediaView loaded"

    invoke-virtual {v0, v5, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 71
    :cond_c
    iget-object v0, p0, Lcom/inmobi/media/ov;->d:Lcom/inmobi/media/rv;

    check-cast p1, Lcom/inmobi/media/bg;

    .line 72
    iget-object v2, p1, Lcom/inmobi/media/bg;->b:Lcom/inmobi/media/ug0;

    .line 73
    new-instance v3, Lcom/inmobi/media/bu;

    .line 74
    iget-object v4, v0, Lcom/inmobi/media/f0;->a:Lcom/inmobi/media/e0;

    .line 75
    iget-object v4, v4, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 76
    iget-object v4, v4, Lcom/inmobi/media/u3;->d:Lcom/inmobi/media/i1;

    .line 77
    iget-object v0, v0, Lcom/inmobi/media/rv;->b:Lcom/inmobi/media/st;

    .line 78
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 98
    new-instance v5, Lcom/inmobi/media/v70;

    .line 99
    iget-object v0, v0, Lcom/inmobi/media/st;->a:Lcom/inmobi/media/e0;

    .line 100
    iget-object v0, v0, Lcom/inmobi/media/e0;->b:Lcom/inmobi/media/n0;

    .line 101
    iget-object v0, v0, Lcom/inmobi/media/n0;->g:Ljava/util/List;

    .line 102
    invoke-direct {v5, v0}, Lcom/inmobi/media/v70;-><init>(Ljava/util/List;)V

    .line 103
    invoke-direct {v3, v2, v4, v5}, Lcom/inmobi/media/bu;-><init>(Lcom/inmobi/media/ug0;Lcom/inmobi/media/i1;Lcom/inmobi/media/v70;)V

    .line 104
    iget-object v0, p0, Lcom/inmobi/media/ov;->d:Lcom/inmobi/media/rv;

    .line 105
    iget-object p1, p1, Lcom/inmobi/media/bg;->a:Lcom/inmobi/media/ads/nativeAd/MediaView;

    .line 106
    invoke-virtual {v0, p1, v1, v3}, Lcom/inmobi/media/rv;->a(Lcom/inmobi/media/ads/nativeAd/MediaView;Landroid/view/View;Lcom/inmobi/media/bu;)V

    goto :goto_7

    .line 107
    :cond_d
    instance-of v3, p1, Lcom/inmobi/media/cg;

    if-eqz v3, :cond_11

    .line 108
    iget-object v3, p0, Lcom/inmobi/media/ov;->d:Lcom/inmobi/media/rv;

    .line 109
    iget-object v3, v3, Lcom/inmobi/media/f0;->a:Lcom/inmobi/media/e0;

    .line 110
    iget-object v3, v3, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 111
    iget-object v3, v3, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    if-eqz v3, :cond_e

    .line 112
    const-string v4, "Experience Result UnAvailable - no media view"

    invoke-virtual {v3, v5, v4}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 114
    :cond_e
    iget-object v3, p0, Lcom/inmobi/media/ov;->d:Lcom/inmobi/media/rv;

    check-cast p1, Lcom/inmobi/media/cg;

    .line 115
    iget-object p1, p1, Lcom/inmobi/media/cg;->a:Lcom/inmobi/media/ug0;

    .line 116
    new-instance v4, Lcom/inmobi/media/bu;

    .line 117
    iget-object v5, v3, Lcom/inmobi/media/f0;->a:Lcom/inmobi/media/e0;

    .line 118
    iget-object v5, v5, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 119
    iget-object v5, v5, Lcom/inmobi/media/u3;->d:Lcom/inmobi/media/i1;

    .line 120
    iget-object v3, v3, Lcom/inmobi/media/rv;->b:Lcom/inmobi/media/st;

    .line 121
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 141
    new-instance v7, Lcom/inmobi/media/v70;

    .line 142
    iget-object v3, v3, Lcom/inmobi/media/st;->a:Lcom/inmobi/media/e0;

    .line 143
    iget-object v3, v3, Lcom/inmobi/media/e0;->b:Lcom/inmobi/media/n0;

    .line 144
    iget-object v3, v3, Lcom/inmobi/media/n0;->g:Ljava/util/List;

    .line 145
    invoke-direct {v7, v3}, Lcom/inmobi/media/v70;-><init>(Ljava/util/List;)V

    .line 146
    invoke-direct {v4, p1, v5, v7}, Lcom/inmobi/media/bu;-><init>(Lcom/inmobi/media/ug0;Lcom/inmobi/media/i1;Lcom/inmobi/media/v70;)V

    .line 147
    iget-object p1, p0, Lcom/inmobi/media/ov;->d:Lcom/inmobi/media/rv;

    .line 148
    iget-object p1, p1, Lcom/inmobi/media/rv;->b:Lcom/inmobi/media/st;

    .line 149
    iget-object p1, p1, Lcom/inmobi/media/st;->g:Lkotlin/Lazy;

    .line 150
    invoke-interface {p1}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/inmobi/media/xs;

    .line 151
    iput-object v1, p0, Lcom/inmobi/media/ov;->c:Ljava/lang/Object;

    iput-object v4, p0, Lcom/inmobi/media/ov;->a:Lcom/inmobi/media/bu;

    iput v2, p0, Lcom/inmobi/media/ov;->b:I

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 152
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v2

    new-instance v3, Lcom/inmobi/media/vs;

    invoke-direct {v3, p1, v6}, Lcom/inmobi/media/vs;-><init>(Lcom/inmobi/media/xs;Lkotlin/coroutines/Continuation;)V

    invoke-static {v2, v3, p0}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v2

    if-ne p1, v2, :cond_f

    goto :goto_4

    :cond_f
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    :goto_4
    if-ne p1, v0, :cond_10

    :goto_5
    return-object v0

    :cond_10
    move-object v0, v4

    .line 153
    :goto_6
    iget-object p1, p0, Lcom/inmobi/media/ov;->d:Lcom/inmobi/media/rv;

    .line 154
    invoke-virtual {p1, v6, v1, v0}, Lcom/inmobi/media/rv;->a(Lcom/inmobi/media/ads/nativeAd/MediaView;Landroid/view/View;Lcom/inmobi/media/bu;)V

    .line 155
    :goto_7
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 156
    :cond_11
    new-instance p1, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p1}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p1
.end method
