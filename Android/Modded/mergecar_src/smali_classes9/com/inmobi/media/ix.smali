.class public final Lcom/inmobi/media/ix;
.super Lcom/inmobi/media/f0;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lcom/inmobi/media/o90;
.implements Lcom/inmobi/media/mf0;
.implements Lcom/inmobi/media/f;


# instance fields
.field public final b:Lcom/inmobi/media/jx;

.field public final c:Lcom/inmobi/media/xt;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/jx;Lcom/inmobi/media/xt;)V
    .locals 1

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-object v0, p1, Lcom/inmobi/media/jx;->g:Lcom/inmobi/media/st;

    .line 2
    iget-object v0, v0, Lcom/inmobi/media/st;->a:Lcom/inmobi/media/e0;

    .line 3
    invoke-direct {p0, v0}, Lcom/inmobi/media/f0;-><init>(Lcom/inmobi/media/e0;)V

    .line 4
    iput-object p1, p0, Lcom/inmobi/media/ix;->b:Lcom/inmobi/media/jx;

    .line 5
    iput-object p2, p0, Lcom/inmobi/media/ix;->c:Lcom/inmobi/media/xt;

    return-void
.end method


# virtual methods
.method public final a(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 8

    instance-of v0, p1, Lcom/inmobi/media/ww;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lcom/inmobi/media/ww;

    iget v1, v0, Lcom/inmobi/media/ww;->c:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/inmobi/media/ww;->c:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/inmobi/media/ww;

    check-cast p1, Lkotlin/coroutines/jvm/internal/ContinuationImpl;

    invoke-direct {v0, p0, p1}, Lcom/inmobi/media/ww;-><init>(Lcom/inmobi/media/ix;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)V

    :goto_0
    iget-object p1, v0, Lcom/inmobi/media/ww;->a:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 214
    iget v2, v0, Lcom/inmobi/media/ww;->c:I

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

    goto/16 :goto_3

    :cond_3
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 215
    iget-object p1, p0, Lcom/inmobi/media/f0;->a:Lcom/inmobi/media/e0;

    .line 216
    iget-object p1, p1, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 217
    iget-object p1, p1, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    if-eqz p1, :cond_4

    .line 218
    const-string v2, "NativeRenderedState"

    const-string v5, "onDestroy"

    invoke-virtual {p1, v2, v5}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 219
    :cond_4
    iget-object p1, p0, Lcom/inmobi/media/ix;->b:Lcom/inmobi/media/jx;

    .line 220
    iget-object p1, p1, Lcom/inmobi/media/jx;->e:Lcom/inmobi/media/k3;

    .line 221
    iget-object v2, p1, Lcom/inmobi/media/k3;->c:Lcom/iab/omid/library/inmobi/adsession/AdSession;

    .line 225
    iget-object v5, p1, Lcom/inmobi/media/k3;->b:Lcom/inmobi/media/am;

    const-string v6, "k3"

    const/4 v7, 0x0

    if-nez v2, :cond_5

    if-eqz v5, :cond_7

    .line 226
    check-cast v5, Lcom/inmobi/media/bm;

    const-string p1, "Failed to stopAdSession. adSession is null"

    invoke-virtual {v5, v6, p1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_5
    if-eqz v5, :cond_6

    .line 229
    check-cast v5, Lcom/inmobi/media/bm;

    const-string v2, "stopAdSession"

    invoke-virtual {v5, v6, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 231
    :cond_6
    iget-object v2, p1, Lcom/inmobi/media/k3;->a:Lkotlinx/coroutines/CoroutineScope;

    new-instance v5, Lcom/inmobi/media/i3;

    invoke-direct {v5, p1, v7}, Lcom/inmobi/media/i3;-><init>(Lcom/inmobi/media/k3;Lkotlin/coroutines/Continuation;)V

    invoke-static {v2, v5}, Lcom/inmobi/media/kc;->a(Lkotlinx/coroutines/CoroutineScope;Lkotlin/jvm/functions/Function2;)Lkotlinx/coroutines/Job;

    .line 232
    :cond_7
    :goto_1
    iget-object p1, p0, Lcom/inmobi/media/ix;->b:Lcom/inmobi/media/jx;

    .line 233
    iget-object p1, p1, Lcom/inmobi/media/jx;->o:Lkotlin/Lazy;

    .line 234
    invoke-interface {p1}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/inmobi/media/l30;

    .line 235
    iget-object v2, p0, Lcom/inmobi/media/ix;->b:Lcom/inmobi/media/jx;

    .line 236
    iget-object v2, v2, Lcom/inmobi/media/jx;->c:Lcom/inmobi/media/i30;

    .line 237
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 238
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 239
    iget-object p1, v2, Lcom/inmobi/media/i30;->a:Lcom/inmobi/media/ads/nativeAd/InMobiNativeViewData;

    .line 240
    invoke-virtual {p1}, Lcom/inmobi/media/ads/nativeAd/InMobiNativeViewData;->getParentView$media_release()Landroid/view/ViewGroup;

    move-result-object p1

    invoke-virtual {p1, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 241
    iget-object p1, v2, Lcom/inmobi/media/i30;->a:Lcom/inmobi/media/ads/nativeAd/InMobiNativeViewData;

    .line 242
    invoke-virtual {p1}, Lcom/inmobi/media/ads/nativeAd/InMobiNativeViewData;->getTitleView$media_release()Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_8

    invoke-virtual {p1, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 243
    :cond_8
    iget-object p1, v2, Lcom/inmobi/media/i30;->a:Lcom/inmobi/media/ads/nativeAd/InMobiNativeViewData;

    .line 244
    invoke-virtual {p1}, Lcom/inmobi/media/ads/nativeAd/InMobiNativeViewData;->getDescriptionView$media_release()Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_9

    invoke-virtual {p1, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 245
    :cond_9
    iget-object p1, v2, Lcom/inmobi/media/i30;->a:Lcom/inmobi/media/ads/nativeAd/InMobiNativeViewData;

    .line 246
    invoke-virtual {p1}, Lcom/inmobi/media/ads/nativeAd/InMobiNativeViewData;->getIconView$media_release()Landroid/widget/ImageView;

    move-result-object p1

    if-eqz p1, :cond_a

    invoke-virtual {p1, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 247
    :cond_a
    iget-object p1, v2, Lcom/inmobi/media/i30;->a:Lcom/inmobi/media/ads/nativeAd/InMobiNativeViewData;

    .line 248
    invoke-virtual {p1}, Lcom/inmobi/media/ads/nativeAd/InMobiNativeViewData;->getCtaView$media_release()Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_b

    invoke-virtual {p1, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 249
    :cond_b
    iget-object p1, v2, Lcom/inmobi/media/i30;->a:Lcom/inmobi/media/ads/nativeAd/InMobiNativeViewData;

    .line 250
    invoke-virtual {p1}, Lcom/inmobi/media/ads/nativeAd/InMobiNativeViewData;->getAdvertiserView$media_release()Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_c

    invoke-virtual {p1, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 251
    :cond_c
    iget-object p1, v2, Lcom/inmobi/media/i30;->a:Lcom/inmobi/media/ads/nativeAd/InMobiNativeViewData;

    .line 252
    invoke-virtual {p1}, Lcom/inmobi/media/ads/nativeAd/InMobiNativeViewData;->getRatingView$media_release()Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_d

    invoke-virtual {p1, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 253
    :cond_d
    iget-object p1, v2, Lcom/inmobi/media/i30;->c:Landroid/view/View;

    if-eqz p1, :cond_e

    .line 254
    invoke-virtual {p1, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 255
    :cond_e
    iget-object p1, p0, Lcom/inmobi/media/ix;->b:Lcom/inmobi/media/jx;

    .line 256
    iget-object p1, p1, Lcom/inmobi/media/jx;->g:Lcom/inmobi/media/st;

    .line 257
    iget-object p1, p1, Lcom/inmobi/media/st;->g:Lkotlin/Lazy;

    .line 258
    invoke-interface {p1}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/inmobi/media/xs;

    .line 259
    iput v4, v0, Lcom/inmobi/media/ww;->c:I

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 260
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v2

    new-instance v4, Lcom/inmobi/media/vs;

    invoke-direct {v4, p1, v7}, Lcom/inmobi/media/vs;-><init>(Lcom/inmobi/media/xs;Lkotlin/coroutines/Continuation;)V

    invoke-static {v2, v4, v0}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v2

    if-ne p1, v2, :cond_f

    goto :goto_2

    :cond_f
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    :goto_2
    if-ne p1, v1, :cond_10

    goto :goto_4

    .line 261
    :cond_10
    :goto_3
    iget-object p1, p0, Lcom/inmobi/media/ix;->b:Lcom/inmobi/media/jx;

    .line 262
    iget-object p1, p1, Lcom/inmobi/media/jx;->d:Lcom/inmobi/media/yb;

    .line 263
    invoke-virtual {p1}, Lcom/inmobi/media/yb;->b()V

    .line 264
    iget-object p1, p0, Lcom/inmobi/media/ix;->c:Lcom/inmobi/media/xt;

    new-instance v2, Lcom/inmobi/media/ju;

    invoke-direct {v2}, Lcom/inmobi/media/ju;-><init>()V

    iput v3, v0, Lcom/inmobi/media/ww;->c:I

    invoke-virtual {p1, v2, p0, v0}, Lcom/inmobi/media/r90;->a(Lcom/inmobi/media/ju;Lcom/inmobi/media/o90;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_11

    :goto_4
    return-object v1

    .line 265
    :cond_11
    :goto_5
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final a()V
    .locals 10

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/f0;->a:Lcom/inmobi/media/e0;

    .line 2
    iget-object v0, v0, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 3
    iget-object v0, v0, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    const-string v1, "NativeRenderedState"

    if-eqz v0, :cond_0

    .line 4
    const-string v2, "Initialize Called"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 5
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/ix;->b:Lcom/inmobi/media/jx;

    .line 6
    iget-object v0, v0, Lcom/inmobi/media/jx;->g:Lcom/inmobi/media/st;

    .line 7
    iget-object v0, v0, Lcom/inmobi/media/st;->c:Lcom/inmobi/media/ot;

    .line 8
    iget-object v0, v0, Lcom/inmobi/media/ot;->c:Lcom/inmobi/media/o90;

    .line 9
    instance-of v2, v0, Lcom/inmobi/media/p0;

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    check-cast v0, Lcom/inmobi/media/p0;

    goto :goto_0

    :cond_1
    move-object v0, v3

    :goto_0
    if-eqz v0, :cond_2

    invoke-interface {v0}, Lcom/inmobi/media/p0;->d()V

    .line 10
    :cond_2
    iget-object v0, p0, Lcom/inmobi/media/ix;->b:Lcom/inmobi/media/jx;

    .line 11
    iget-object v2, v0, Lcom/inmobi/media/jx;->b:Lcom/inmobi/media/r70;

    .line 12
    iget-boolean v4, v2, Lcom/inmobi/media/r70;->a:Z

    if-eqz v4, :cond_3

    goto/16 :goto_4

    :cond_3
    const/4 v4, 0x1

    .line 13
    iput-boolean v4, v2, Lcom/inmobi/media/r70;->a:Z

    .line 14
    iget-object v0, v0, Lcom/inmobi/media/jx;->e:Lcom/inmobi/media/k3;

    .line 15
    iget-object v2, v0, Lcom/inmobi/media/k3;->c:Lcom/iab/omid/library/inmobi/adsession/AdSession;

    .line 19
    iget-object v5, v0, Lcom/inmobi/media/k3;->b:Lcom/inmobi/media/am;

    const-string v6, "k3"

    if-nez v2, :cond_4

    if-eqz v5, :cond_6

    .line 20
    check-cast v5, Lcom/inmobi/media/bm;

    const-string v0, "Failed to startAdSession. adSession is null"

    invoke-virtual {v5, v6, v0}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_4
    if-eqz v5, :cond_5

    .line 23
    check-cast v5, Lcom/inmobi/media/bm;

    const-string v2, "startAdSession"

    invoke-virtual {v5, v6, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 25
    :cond_5
    iget-object v2, v0, Lcom/inmobi/media/k3;->a:Lkotlinx/coroutines/CoroutineScope;

    new-instance v5, Lcom/inmobi/media/h3;

    invoke-direct {v5, v0, v3}, Lcom/inmobi/media/h3;-><init>(Lcom/inmobi/media/k3;Lkotlin/coroutines/Continuation;)V

    invoke-static {v2, v5}, Lcom/inmobi/media/kc;->a(Lkotlinx/coroutines/CoroutineScope;Lkotlin/jvm/functions/Function2;)Lkotlinx/coroutines/Job;

    .line 26
    :cond_6
    :goto_1
    iget-object v0, p0, Lcom/inmobi/media/ix;->b:Lcom/inmobi/media/jx;

    .line 27
    iget-object v2, v0, Lcom/inmobi/media/jx;->e:Lcom/inmobi/media/k3;

    .line 28
    iget-object v0, v0, Lcom/inmobi/media/jx;->c:Lcom/inmobi/media/i30;

    .line 29
    iget-object v0, v0, Lcom/inmobi/media/i30;->a:Lcom/inmobi/media/ads/nativeAd/InMobiNativeViewData;

    .line 30
    invoke-virtual {v0}, Lcom/inmobi/media/ads/nativeAd/InMobiNativeViewData;->getParentView$media_release()Landroid/view/ViewGroup;

    move-result-object v0

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 31
    iget-object v5, v2, Lcom/inmobi/media/k3;->c:Lcom/iab/omid/library/inmobi/adsession/AdSession;

    .line 35
    iget-object v7, v2, Lcom/inmobi/media/k3;->b:Lcom/inmobi/media/am;

    if-nez v5, :cond_7

    if-eqz v7, :cond_9

    .line 36
    check-cast v7, Lcom/inmobi/media/bm;

    const-string v0, "Failed to registerAdView. adSession is null"

    invoke-virtual {v7, v6, v0}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    :cond_7
    if-eqz v7, :cond_8

    .line 39
    check-cast v7, Lcom/inmobi/media/bm;

    const-string v5, "registerAdView"

    invoke-virtual {v7, v6, v5}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 41
    :cond_8
    iget-object v5, v2, Lcom/inmobi/media/k3;->a:Lkotlinx/coroutines/CoroutineScope;

    new-instance v6, Lcom/inmobi/media/e3;

    invoke-direct {v6, v2, v0, v3}, Lcom/inmobi/media/e3;-><init>(Lcom/inmobi/media/k3;Landroid/view/View;Lkotlin/coroutines/Continuation;)V

    invoke-static {v5, v6}, Lcom/inmobi/media/kc;->a(Lkotlinx/coroutines/CoroutineScope;Lkotlin/jvm/functions/Function2;)Lkotlinx/coroutines/Job;

    .line 42
    :cond_9
    :goto_2
    iget-object v0, p0, Lcom/inmobi/media/f0;->a:Lcom/inmobi/media/e0;

    .line 43
    iget-object v0, v0, Lcom/inmobi/media/e0;->b:Lcom/inmobi/media/n0;

    .line 44
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 45
    iget-object v0, v0, Lcom/inmobi/media/n0;->d:Lcom/inmobi/media/ads/network/common/model/MetaInfo;

    if-eqz v0, :cond_a

    .line 46
    invoke-virtual {v0}, Lcom/inmobi/media/ads/network/common/model/MetaInfo;->getCreativeType()Ljava/lang/String;

    move-result-object v0

    goto :goto_3

    :cond_a
    move-object v0, v3

    :goto_3
    const-string v2, "video"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    .line 47
    iget-object v2, p0, Lcom/inmobi/media/ix;->b:Lcom/inmobi/media/jx;

    if-eqz v0, :cond_b

    .line 48
    iget-object v0, v2, Lcom/inmobi/media/jx;->e:Lcom/inmobi/media/k3;

    .line 49
    invoke-virtual {v0, v4}, Lcom/inmobi/media/k3;->a(Z)V

    goto :goto_4

    .line 50
    :cond_b
    iget-object v0, v2, Lcom/inmobi/media/jx;->e:Lcom/inmobi/media/k3;

    .line 51
    invoke-virtual {v0}, Lcom/inmobi/media/k3;->a()V

    .line 52
    :goto_4
    iget-object v0, p0, Lcom/inmobi/media/f0;->a:Lcom/inmobi/media/e0;

    .line 53
    iget-object v0, v0, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 54
    iget-object v0, v0, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_c

    .line 55
    const-string v2, "listenMediaEvents - setting up media event listener"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 56
    :cond_c
    iget-object v0, p0, Lcom/inmobi/media/ix;->b:Lcom/inmobi/media/jx;

    .line 57
    iget-object v0, v0, Lcom/inmobi/media/jx;->g:Lcom/inmobi/media/st;

    .line 58
    iget-object v0, v0, Lcom/inmobi/media/st;->g:Lkotlin/Lazy;

    .line 59
    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/inmobi/media/xs;

    .line 60
    iget-object v0, v0, Lcom/inmobi/media/xs;->e:Lkotlinx/coroutines/flow/MutableSharedFlow;

    .line 61
    iget-object v2, p0, Lcom/inmobi/media/ix;->b:Lcom/inmobi/media/jx;

    .line 62
    iget-object v4, v2, Lcom/inmobi/media/jx;->h:Lkotlinx/coroutines/CoroutineScope;

    .line 63
    new-instance v7, Lcom/inmobi/media/uw;

    invoke-direct {v7, v0, v3, p0}, Lcom/inmobi/media/uw;-><init>(Lkotlinx/coroutines/flow/Flow;Lkotlin/coroutines/Continuation;Lcom/inmobi/media/ix;)V

    const/4 v8, 0x3

    const/4 v9, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 64
    iget-object v0, p0, Lcom/inmobi/media/ix;->b:Lcom/inmobi/media/jx;

    .line 65
    iget-object v0, v0, Lcom/inmobi/media/jx;->h:Lkotlinx/coroutines/CoroutineScope;

    .line 66
    new-instance v2, Lcom/inmobi/media/rw;

    invoke-direct {v2, p0, v3}, Lcom/inmobi/media/rw;-><init>(Lcom/inmobi/media/ix;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v2}, Lcom/inmobi/media/kc;->a(Lkotlinx/coroutines/CoroutineScope;Lkotlin/jvm/functions/Function2;)Lkotlinx/coroutines/Job;

    .line 67
    iget-object v0, p0, Lcom/inmobi/media/ix;->b:Lcom/inmobi/media/jx;

    .line 68
    iget-object v2, v0, Lcom/inmobi/media/jx;->b:Lcom/inmobi/media/r70;

    .line 69
    iget-boolean v2, v2, Lcom/inmobi/media/r70;->b:Z

    if-eqz v2, :cond_d

    .line 70
    iget-object v0, p0, Lcom/inmobi/media/f0;->a:Lcom/inmobi/media/e0;

    .line 71
    iget-object v0, v0, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 72
    iget-object v0, v0, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_e

    .line 73
    const-string v2, "Track Views Attached to Telemetry - Already triggered, skipping"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_5

    .line 74
    :cond_d
    iget-object v4, v0, Lcom/inmobi/media/jx;->h:Lkotlinx/coroutines/CoroutineScope;

    .line 75
    new-instance v7, Lcom/inmobi/media/gx;

    invoke-direct {v7, p0, v3}, Lcom/inmobi/media/gx;-><init>(Lcom/inmobi/media/ix;Lkotlin/coroutines/Continuation;)V

    const/4 v8, 0x3

    const/4 v9, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 76
    :cond_e
    :goto_5
    iget-object v0, p0, Lcom/inmobi/media/ix;->b:Lcom/inmobi/media/jx;

    .line 77
    iget-object v0, v0, Lcom/inmobi/media/jx;->b:Lcom/inmobi/media/r70;

    .line 78
    iget-boolean v0, v0, Lcom/inmobi/media/r70;->c:Z

    .line 79
    iget-object v2, p0, Lcom/inmobi/media/f0;->a:Lcom/inmobi/media/e0;

    if-eqz v0, :cond_f

    .line 80
    iget-object v0, v2, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 81
    iget-object v0, v0, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_12

    .line 82
    const-string v2, "Impression Tracking - Already triggered, skipping"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_6

    .line 83
    :cond_f
    iget-object v0, v2, Lcom/inmobi/media/e0;->b:Lcom/inmobi/media/n0;

    .line 84
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 85
    iget-object v0, v0, Lcom/inmobi/media/n0;->m:Lcom/inmobi/media/m0;

    .line 86
    iget-byte v0, v0, Lcom/inmobi/media/m0;->a:B

    if-nez v0, :cond_11

    .line 87
    iget-object v0, p0, Lcom/inmobi/media/f0;->a:Lcom/inmobi/media/e0;

    .line 88
    iget-object v0, v0, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 89
    iget-object v0, v0, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_10

    .line 90
    const-string v2, "Impression Event Occurred - Load (immediate fire)"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 91
    :cond_10
    invoke-virtual {p0}, Lcom/inmobi/media/ix;->k()V

    goto :goto_6

    .line 95
    :cond_11
    iget-object v0, p0, Lcom/inmobi/media/ix;->b:Lcom/inmobi/media/jx;

    .line 96
    iget-object v4, v0, Lcom/inmobi/media/jx;->h:Lkotlinx/coroutines/CoroutineScope;

    .line 97
    new-instance v7, Lcom/inmobi/media/cx;

    invoke-direct {v7, p0, v3}, Lcom/inmobi/media/cx;-><init>(Lcom/inmobi/media/ix;Lkotlin/coroutines/Continuation;)V

    const/4 v8, 0x3

    const/4 v9, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 98
    :cond_12
    :goto_6
    iget-object v0, p0, Lcom/inmobi/media/ix;->b:Lcom/inmobi/media/jx;

    .line 99
    iget-object v0, v0, Lcom/inmobi/media/jx;->b:Lcom/inmobi/media/r70;

    .line 100
    iget-boolean v0, v0, Lcom/inmobi/media/r70;->d:Z

    if-eqz v0, :cond_13

    goto :goto_7

    .line 101
    :cond_13
    iget-object v0, p0, Lcom/inmobi/media/f0;->a:Lcom/inmobi/media/e0;

    .line 102
    iget-object v0, v0, Lcom/inmobi/media/e0;->b:Lcom/inmobi/media/n0;

    .line 103
    const-string v2, "mrc50"

    invoke-static {v0, v2}, Lcom/inmobi/media/ub;->a(Lcom/inmobi/media/n0;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    .line 105
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 106
    iget-object v0, p0, Lcom/inmobi/media/f0;->a:Lcom/inmobi/media/e0;

    .line 107
    iget-object v0, v0, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 108
    iget-object v0, v0, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_15

    .line 109
    const-string v2, "MRC50 Trackers unavailable"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_7

    .line 113
    :cond_14
    iget-object v0, p0, Lcom/inmobi/media/ix;->b:Lcom/inmobi/media/jx;

    .line 114
    iget-object v0, v0, Lcom/inmobi/media/jx;->g:Lcom/inmobi/media/st;

    .line 115
    iget-object v0, v0, Lcom/inmobi/media/st;->f:Lkotlin/Lazy;

    .line 116
    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/inmobi/media/rt;

    .line 117
    iget-object v0, v0, Lcom/inmobi/media/rt;->a:Lcom/inmobi/media/n0;

    .line 118
    invoke-static {v0}, Lcom/inmobi/media/se0;->a(Lcom/inmobi/media/n0;)Ljava/util/Map;

    move-result-object v0

    .line 119
    const-string v1, "MRCViewable50Started"

    invoke-static {v1, v0}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    .line 120
    iget-object v0, p0, Lcom/inmobi/media/ix;->b:Lcom/inmobi/media/jx;

    .line 121
    iget-object v4, v0, Lcom/inmobi/media/jx;->h:Lkotlinx/coroutines/CoroutineScope;

    .line 122
    new-instance v7, Lcom/inmobi/media/ex;

    invoke-direct {v7, p0, v3}, Lcom/inmobi/media/ex;-><init>(Lcom/inmobi/media/ix;Lkotlin/coroutines/Continuation;)V

    const/4 v8, 0x3

    const/4 v9, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 123
    :cond_15
    :goto_7
    iget-object v0, p0, Lcom/inmobi/media/ix;->b:Lcom/inmobi/media/jx;

    .line 124
    iget-object v0, v0, Lcom/inmobi/media/jx;->g:Lcom/inmobi/media/st;

    .line 125
    iget-object v0, v0, Lcom/inmobi/media/st;->g:Lkotlin/Lazy;

    .line 126
    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/inmobi/media/xs;

    .line 127
    iget-object v1, p0, Lcom/inmobi/media/ix;->b:Lcom/inmobi/media/jx;

    .line 128
    iget-object v1, v1, Lcom/inmobi/media/jx;->l:Lkotlin/Lazy;

    .line 129
    invoke-interface {v1}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/inmobi/media/jn0;

    .line 130
    iget-object v1, v1, Lcom/inmobi/media/jn0;->b:Lkotlinx/coroutines/flow/MutableStateFlow;

    .line 131
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 132
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 212
    iget-object v2, v0, Lcom/inmobi/media/xs;->a:Lcom/inmobi/media/am;

    if-eqz v2, :cond_16

    check-cast v2, Lcom/inmobi/media/bm;

    const-string v3, "MediaViewManager"

    const-string v4, "attachWindowLifecycleObserver called"

    invoke-virtual {v2, v3, v4}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 213
    :cond_16
    iget-object v0, v0, Lcom/inmobi/media/xs;->b:Lcom/inmobi/media/c7;

    if-eqz v0, :cond_17

    invoke-virtual {v0, v1}, Lcom/inmobi/media/c7;->a(Lkotlinx/coroutines/flow/MutableStateFlow;)V

    :cond_17
    return-void
.end method

.method public final c()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/f0;->a:Lcom/inmobi/media/e0;

    .line 2
    iget-object v0, v0, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 3
    iget-object v0, v0, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_0

    .line 4
    const-string v1, "NativeRenderedState"

    const-string v2, "Finalize Called"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 5
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/ix;->b:Lcom/inmobi/media/jx;

    .line 6
    iget-object v0, v0, Lcom/inmobi/media/f0;->a:Lcom/inmobi/media/e0;

    .line 7
    iget-object v0, v0, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 8
    iget-object v0, v0, Lcom/inmobi/media/u3;->e:Lkotlinx/coroutines/CoroutineScope;

    .line 9
    new-instance v1, Lcom/inmobi/media/sw;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/inmobi/media/sw;-><init>(Lcom/inmobi/media/ix;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v1}, Lcom/inmobi/media/kc;->a(Lkotlinx/coroutines/CoroutineScope;Lkotlin/jvm/functions/Function2;)Lkotlinx/coroutines/Job;

    .line 10
    iget-object v0, p0, Lcom/inmobi/media/ix;->b:Lcom/inmobi/media/jx;

    .line 11
    iget-object v0, v0, Lcom/inmobi/media/jx;->h:Lkotlinx/coroutines/CoroutineScope;

    .line 12
    invoke-static {v0}, Lcom/inmobi/media/ba;->a(Lkotlinx/coroutines/CoroutineScope;)V

    .line 13
    iget-object v0, p0, Lcom/inmobi/media/ix;->b:Lcom/inmobi/media/jx;

    .line 14
    iget-object v0, v0, Lcom/inmobi/media/jx;->k:Lkotlin/Lazy;

    .line 15
    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/inmobi/media/tv;

    .line 16
    iget-object v0, v0, Lcom/inmobi/media/tv;->a:Lcom/inmobi/media/ek;

    .line 17
    invoke-interface {v0}, Lcom/inmobi/media/ek;->destroy()V

    .line 18
    iget-object v0, p0, Lcom/inmobi/media/ix;->b:Lcom/inmobi/media/jx;

    .line 19
    iget-object v0, v0, Lcom/inmobi/media/jx;->j:Lkotlin/Lazy;

    .line 20
    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/inmobi/media/tu;

    .line 21
    invoke-virtual {v0}, Lcom/inmobi/media/l7;->destroy()V

    .line 22
    iget-object v0, p0, Lcom/inmobi/media/ix;->b:Lcom/inmobi/media/jx;

    .line 23
    iget-object v0, v0, Lcom/inmobi/media/jx;->l:Lkotlin/Lazy;

    .line 24
    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/inmobi/media/jn0;

    .line 25
    iget-object v0, v0, Lcom/inmobi/media/jn0;->a:Lkotlinx/coroutines/Job;

    .line 26
    invoke-static {v0}, Lcom/inmobi/media/hg;->a(Lkotlinx/coroutines/Job;)V

    return-void
.end method

.method public final f()V
    .locals 10

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/f0;->a:Lcom/inmobi/media/e0;

    .line 2
    iget-object v0, v0, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 3
    iget-object v0, v0, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_0

    .line 4
    const-string v1, "NativeRenderedState"

    const-string v2, "unTrackViews"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 5
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/ix;->b:Lcom/inmobi/media/jx;

    .line 6
    iget-object v0, v0, Lcom/inmobi/media/jx;->g:Lcom/inmobi/media/st;

    .line 7
    iget-object v0, v0, Lcom/inmobi/media/st;->g:Lkotlin/Lazy;

    .line 8
    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/inmobi/media/xs;

    .line 9
    iget-object v1, v0, Lcom/inmobi/media/xs;->a:Lcom/inmobi/media/am;

    if-eqz v1, :cond_1

    .line 10
    check-cast v1, Lcom/inmobi/media/bm;

    const-string v2, "MediaViewManager"

    const-string v3, "detachObserversAndPause called"

    invoke-virtual {v1, v2, v3}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 11
    :cond_1
    iget-object v0, v0, Lcom/inmobi/media/xs;->b:Lcom/inmobi/media/c7;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/inmobi/media/c7;->b()V

    .line 12
    :cond_2
    new-instance v1, Lcom/inmobi/media/nx;

    .line 13
    iget-object v0, p0, Lcom/inmobi/media/ix;->b:Lcom/inmobi/media/jx;

    .line 14
    iget-object v2, v0, Lcom/inmobi/media/jx;->c:Lcom/inmobi/media/i30;

    move-object v3, v2

    .line 15
    iget-object v2, v3, Lcom/inmobi/media/i30;->c:Landroid/view/View;

    .line 16
    iget-object v3, v3, Lcom/inmobi/media/i30;->b:Lcom/inmobi/media/ads/nativeAd/MediaView;

    .line 17
    iget-object v4, v0, Lcom/inmobi/media/jx;->b:Lcom/inmobi/media/r70;

    .line 18
    iget-object v5, v0, Lcom/inmobi/media/jx;->e:Lcom/inmobi/media/k3;

    .line 19
    iget-object v6, v0, Lcom/inmobi/media/jx;->d:Lcom/inmobi/media/yb;

    .line 20
    iget-object v7, v0, Lcom/inmobi/media/jx;->f:Lcom/inmobi/media/bu;

    .line 21
    iget-object v8, v0, Lcom/inmobi/media/jx;->g:Lcom/inmobi/media/st;

    .line 22
    iget-object v9, p0, Lcom/inmobi/media/ix;->c:Lcom/inmobi/media/xt;

    .line 23
    invoke-direct/range {v1 .. v9}, Lcom/inmobi/media/nx;-><init>(Landroid/view/View;Lcom/inmobi/media/ads/nativeAd/MediaView;Lcom/inmobi/media/r70;Lcom/inmobi/media/k3;Lcom/inmobi/media/yb;Lcom/inmobi/media/bu;Lcom/inmobi/media/st;Lcom/inmobi/media/xt;)V

    .line 33
    iget-object v0, p0, Lcom/inmobi/media/ix;->c:Lcom/inmobi/media/xt;

    invoke-virtual {v0, v1, p0}, Lcom/inmobi/media/r90;->a(Lcom/inmobi/media/o90;Lcom/inmobi/media/o90;)V

    return-void
.end method

.method public final k()V
    .locals 9

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/f0;->a:Lcom/inmobi/media/e0;

    .line 2
    iget-object v0, v0, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 3
    iget-object v0, v0, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_0

    .line 4
    const-string v1, "NativeRenderedState"

    const-string v2, "fireNativeImpression - Starting impression fire"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 5
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/ix;->b:Lcom/inmobi/media/jx;

    .line 6
    iget-object v0, v0, Lcom/inmobi/media/jx;->b:Lcom/inmobi/media/r70;

    const/4 v1, 0x1

    .line 7
    iput-boolean v1, v0, Lcom/inmobi/media/r70;->c:Z

    .line 8
    sget-object v0, Lcom/inmobi/media/lb0;->a:Lcom/inmobi/media/lb0;

    sget-object v0, Lcom/inmobi/media/oc0;->e:Lcom/inmobi/media/oc0;

    .line 9
    sget-object v1, Lcom/inmobi/media/lb0;->h:Lkotlin/Lazy;

    invoke-interface {v1}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/inmobi/media/core/config/models/SignalsConfig;

    .line 10
    invoke-virtual {v1}, Lcom/inmobi/media/core/config/models/SignalsConfig;->getSynapse()Lcom/inmobi/media/core/config/models/SignalsConfig$SynapseConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/inmobi/media/core/config/models/SignalsConfig$SynapseConfig;->isEnabled()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_1

    goto :goto_0

    .line 11
    :cond_1
    sget-object v1, Lcom/inmobi/media/lb0;->g:Lkotlin/Lazy;

    invoke-interface {v1}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/inmobi/media/pd0;

    .line 12
    iget-object v3, v1, Lcom/inmobi/media/pd0;->a:Lkotlinx/coroutines/CoroutineScope;

    new-instance v6, Lcom/inmobi/media/ld0;

    invoke-direct {v6, v1, v0, v2}, Lcom/inmobi/media/ld0;-><init>(Lcom/inmobi/media/pd0;Lcom/inmobi/media/oc0;Lkotlin/coroutines/Continuation;)V

    const/4 v7, 0x3

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 13
    :goto_0
    iget-object v0, p0, Lcom/inmobi/media/ix;->b:Lcom/inmobi/media/jx;

    .line 14
    iget-object v0, v0, Lcom/inmobi/media/jx;->g:Lcom/inmobi/media/st;

    .line 15
    iget-object v0, v0, Lcom/inmobi/media/st;->f:Lkotlin/Lazy;

    .line 16
    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/inmobi/media/rt;

    .line 17
    iget-object v0, v0, Lcom/inmobi/media/rt;->a:Lcom/inmobi/media/n0;

    .line 18
    invoke-static {v0}, Lcom/inmobi/media/se0;->a(Lcom/inmobi/media/n0;)Ljava/util/Map;

    move-result-object v0

    .line 19
    const-string v1, "AdImpressionSuccessful"

    invoke-static {v1, v0}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    .line 20
    iget-object v0, p0, Lcom/inmobi/media/ix;->b:Lcom/inmobi/media/jx;

    .line 21
    iget-object v0, v0, Lcom/inmobi/media/jx;->g:Lcom/inmobi/media/st;

    .line 22
    iget-object v0, v0, Lcom/inmobi/media/st;->c:Lcom/inmobi/media/ot;

    .line 23
    invoke-virtual {v0}, Lcom/inmobi/media/h;->d()V

    .line 24
    iget-object v0, p0, Lcom/inmobi/media/ix;->b:Lcom/inmobi/media/jx;

    .line 25
    iget-object v0, v0, Lcom/inmobi/media/jx;->f:Lcom/inmobi/media/bu;

    .line 26
    iget-object v0, v0, Lcom/inmobi/media/bu;->b:Lcom/inmobi/media/zt;

    .line 27
    iget-object v0, v0, Lcom/inmobi/media/zt;->f:Lcom/inmobi/media/n90;

    .line 28
    sget-object v1, Lcom/inmobi/media/jy;->a:Lcom/inmobi/media/jy;

    invoke-virtual {v0, v1}, Lcom/inmobi/media/y6;->a(Lcom/inmobi/media/v7;)V

    .line 29
    iget-object v0, p0, Lcom/inmobi/media/ix;->b:Lcom/inmobi/media/jx;

    .line 30
    iget-object v0, v0, Lcom/inmobi/media/jx;->e:Lcom/inmobi/media/k3;

    .line 31
    iget-object v1, v0, Lcom/inmobi/media/k3;->e:Lcom/iab/omid/library/inmobi/adsession/AdEvents;

    .line 35
    iget-object v3, v0, Lcom/inmobi/media/k3;->b:Lcom/inmobi/media/am;

    const-string v4, "k3"

    if-nez v1, :cond_3

    if-eqz v3, :cond_2

    .line 36
    check-cast v3, Lcom/inmobi/media/bm;

    const-string v0, "Failed to registerImpression: AdEvent is null"

    invoke-virtual {v3, v4, v0}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    return-void

    :cond_3
    if-eqz v3, :cond_4

    .line 39
    check-cast v3, Lcom/inmobi/media/bm;

    const-string v1, "registerImpression"

    invoke-virtual {v3, v4, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 41
    :cond_4
    iget-object v1, v0, Lcom/inmobi/media/k3;->a:Lkotlinx/coroutines/CoroutineScope;

    new-instance v3, Lcom/inmobi/media/f3;

    invoke-direct {v3, v0, v2}, Lcom/inmobi/media/f3;-><init>(Lcom/inmobi/media/k3;Lkotlin/coroutines/Continuation;)V

    invoke-static {v1, v3}, Lcom/inmobi/media/kc;->a(Lkotlinx/coroutines/CoroutineScope;Lkotlin/jvm/functions/Function2;)Lkotlinx/coroutines/Job;

    return-void
.end method
