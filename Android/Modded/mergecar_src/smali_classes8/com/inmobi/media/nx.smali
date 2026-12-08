.class public final Lcom/inmobi/media/nx;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lcom/inmobi/media/o90;
.implements Lcom/inmobi/media/l50;
.implements Lcom/inmobi/media/f;


# instance fields
.field public final a:Landroid/view/View;

.field public final b:Lcom/inmobi/media/ads/nativeAd/MediaView;

.field public final c:Lcom/inmobi/media/r70;

.field public final d:Lcom/inmobi/media/k3;

.field public final e:Lcom/inmobi/media/yb;

.field public final f:Lcom/inmobi/media/bu;

.field public final g:Lcom/inmobi/media/st;

.field public final h:Lcom/inmobi/media/xt;


# direct methods
.method public constructor <init>(Landroid/view/View;Lcom/inmobi/media/ads/nativeAd/MediaView;Lcom/inmobi/media/r70;Lcom/inmobi/media/k3;Lcom/inmobi/media/yb;Lcom/inmobi/media/bu;Lcom/inmobi/media/st;Lcom/inmobi/media/xt;)V
    .locals 0

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/inmobi/media/nx;->a:Landroid/view/View;

    .line 3
    iput-object p2, p0, Lcom/inmobi/media/nx;->b:Lcom/inmobi/media/ads/nativeAd/MediaView;

    .line 4
    iput-object p3, p0, Lcom/inmobi/media/nx;->c:Lcom/inmobi/media/r70;

    .line 5
    iput-object p4, p0, Lcom/inmobi/media/nx;->d:Lcom/inmobi/media/k3;

    .line 6
    iput-object p5, p0, Lcom/inmobi/media/nx;->e:Lcom/inmobi/media/yb;

    .line 7
    iput-object p6, p0, Lcom/inmobi/media/nx;->f:Lcom/inmobi/media/bu;

    .line 8
    iput-object p7, p0, Lcom/inmobi/media/nx;->g:Lcom/inmobi/media/st;

    .line 9
    iput-object p8, p0, Lcom/inmobi/media/nx;->h:Lcom/inmobi/media/xt;

    return-void
.end method


# virtual methods
.method public final a(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 8

    instance-of v0, p1, Lcom/inmobi/media/lx;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lcom/inmobi/media/lx;

    iget v1, v0, Lcom/inmobi/media/lx;->c:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/inmobi/media/lx;->c:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/inmobi/media/lx;

    check-cast p1, Lkotlin/coroutines/jvm/internal/ContinuationImpl;

    invoke-direct {v0, p0, p1}, Lcom/inmobi/media/lx;-><init>(Lcom/inmobi/media/nx;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)V

    :goto_0
    iget-object p1, v0, Lcom/inmobi/media/lx;->a:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 24
    iget v2, v0, Lcom/inmobi/media/lx;->c:I

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v2, :cond_3

    if-eq v2, v4, :cond_2

    if-ne v2, v3, :cond_1

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_5

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_3

    :cond_3
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 25
    iget-object p1, p0, Lcom/inmobi/media/nx;->d:Lcom/inmobi/media/k3;

    .line 26
    iget-object v2, p1, Lcom/inmobi/media/k3;->c:Lcom/iab/omid/library/inmobi/adsession/AdSession;

    .line 30
    iget-object v5, p1, Lcom/inmobi/media/k3;->b:Lcom/inmobi/media/am;

    const-string v6, "k3"

    const/4 v7, 0x0

    if-nez v2, :cond_4

    if-eqz v5, :cond_6

    .line 31
    check-cast v5, Lcom/inmobi/media/bm;

    const-string p1, "Failed to stopAdSession. adSession is null"

    invoke-virtual {v5, v6, p1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_4
    if-eqz v5, :cond_5

    .line 34
    check-cast v5, Lcom/inmobi/media/bm;

    const-string v2, "stopAdSession"

    invoke-virtual {v5, v6, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 36
    :cond_5
    iget-object v2, p1, Lcom/inmobi/media/k3;->a:Lkotlinx/coroutines/CoroutineScope;

    new-instance v5, Lcom/inmobi/media/i3;

    invoke-direct {v5, p1, v7}, Lcom/inmobi/media/i3;-><init>(Lcom/inmobi/media/k3;Lkotlin/coroutines/Continuation;)V

    invoke-static {v2, v5}, Lcom/inmobi/media/kc;->a(Lkotlinx/coroutines/CoroutineScope;Lkotlin/jvm/functions/Function2;)Lkotlinx/coroutines/Job;

    .line 37
    :cond_6
    :goto_1
    iget-object p1, p0, Lcom/inmobi/media/nx;->g:Lcom/inmobi/media/st;

    .line 38
    iget-object p1, p1, Lcom/inmobi/media/st;->g:Lkotlin/Lazy;

    .line 39
    invoke-interface {p1}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/inmobi/media/xs;

    .line 40
    iput v4, v0, Lcom/inmobi/media/lx;->c:I

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 41
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v2

    new-instance v4, Lcom/inmobi/media/vs;

    invoke-direct {v4, p1, v7}, Lcom/inmobi/media/vs;-><init>(Lcom/inmobi/media/xs;Lkotlin/coroutines/Continuation;)V

    invoke-static {v2, v4, v0}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v2

    if-ne p1, v2, :cond_7

    goto :goto_2

    :cond_7
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    :goto_2
    if-ne p1, v1, :cond_8

    goto :goto_4

    .line 42
    :cond_8
    :goto_3
    iget-object p1, p0, Lcom/inmobi/media/nx;->e:Lcom/inmobi/media/yb;

    invoke-virtual {p1}, Lcom/inmobi/media/yb;->b()V

    .line 43
    iget-object p1, p0, Lcom/inmobi/media/nx;->h:Lcom/inmobi/media/xt;

    new-instance v2, Lcom/inmobi/media/ju;

    invoke-direct {v2}, Lcom/inmobi/media/ju;-><init>()V

    iput v3, v0, Lcom/inmobi/media/lx;->c:I

    invoke-virtual {p1, v2, p0, v0}, Lcom/inmobi/media/r90;->a(Lcom/inmobi/media/ju;Lcom/inmobi/media/o90;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_9

    :goto_4
    return-object v1

    .line 44
    :cond_9
    :goto_5
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final a()V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/nx;->g:Lcom/inmobi/media/st;

    .line 2
    iget-object v0, v0, Lcom/inmobi/media/st;->a:Lcom/inmobi/media/e0;

    .line 3
    iget-object v0, v0, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 4
    iget-object v0, v0, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_0

    .line 5
    invoke-virtual {v0}, Lcom/inmobi/media/bm;->b()V

    :cond_0
    return-void
.end method

.method public final a(Lcom/inmobi/media/ads/nativeAd/InMobiNativeViewData;)V
    .locals 7

    .line 6
    new-instance v2, Lcom/inmobi/media/i30;

    iget-object v0, p0, Lcom/inmobi/media/nx;->b:Lcom/inmobi/media/ads/nativeAd/MediaView;

    iget-object v1, p0, Lcom/inmobi/media/nx;->a:Landroid/view/View;

    invoke-direct {v2, p1, v0, v1}, Lcom/inmobi/media/i30;-><init>(Lcom/inmobi/media/ads/nativeAd/InMobiNativeViewData;Lcom/inmobi/media/ads/nativeAd/MediaView;Landroid/view/View;)V

    .line 7
    new-instance v0, Lcom/inmobi/media/jx;

    .line 8
    iget-object v1, p0, Lcom/inmobi/media/nx;->c:Lcom/inmobi/media/r70;

    .line 10
    iget-object v3, p0, Lcom/inmobi/media/nx;->e:Lcom/inmobi/media/yb;

    .line 11
    iget-object v4, p0, Lcom/inmobi/media/nx;->d:Lcom/inmobi/media/k3;

    .line 12
    iget-object v5, p0, Lcom/inmobi/media/nx;->f:Lcom/inmobi/media/bu;

    .line 13
    iget-object v6, p0, Lcom/inmobi/media/nx;->g:Lcom/inmobi/media/st;

    .line 14
    invoke-direct/range {v0 .. v6}, Lcom/inmobi/media/jx;-><init>(Lcom/inmobi/media/r70;Lcom/inmobi/media/i30;Lcom/inmobi/media/yb;Lcom/inmobi/media/k3;Lcom/inmobi/media/bu;Lcom/inmobi/media/st;)V

    .line 22
    new-instance p1, Lcom/inmobi/media/ix;

    iget-object v1, p0, Lcom/inmobi/media/nx;->h:Lcom/inmobi/media/xt;

    invoke-direct {p1, v0, v1}, Lcom/inmobi/media/ix;-><init>(Lcom/inmobi/media/jx;Lcom/inmobi/media/xt;)V

    .line 23
    iget-object v0, p0, Lcom/inmobi/media/nx;->h:Lcom/inmobi/media/xt;

    invoke-virtual {v0, p1, p0}, Lcom/inmobi/media/r90;->a(Lcom/inmobi/media/o90;Lcom/inmobi/media/o90;)V

    return-void
.end method

.method public final c()V
    .locals 0

    return-void
.end method
