.class public final Lcom/inmobi/media/tx;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final a:Lkotlinx/coroutines/CoroutineScope;

.field public final b:Lcom/inmobi/media/fl0;

.field public final c:Lcom/inmobi/media/qx;

.field public final d:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public final e:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>(Lkotlinx/coroutines/CoroutineScope;Lcom/inmobi/media/fl0;)V
    .locals 6

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/inmobi/media/tx;->a:Lkotlinx/coroutines/CoroutineScope;

    .line 3
    iput-object p2, p0, Lcom/inmobi/media/tx;->b:Lcom/inmobi/media/fl0;

    .line 7
    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x0

    invoke-direct {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p1, p0, Lcom/inmobi/media/tx;->d:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 8
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/inmobi/media/tx;->e:Ljava/util/ArrayList;

    .line 11
    new-instance v5, Lcom/inmobi/media/ux;

    .line 12
    new-instance p1, Lcom/inmobi/media/hl0;

    .line 13
    iget-boolean v0, p2, Lcom/inmobi/media/fl0;->a:Z

    .line 14
    iget-object v1, p2, Lcom/inmobi/media/fl0;->c:Lcom/inmobi/media/yd;

    .line 15
    invoke-direct {p1, v0, v1}, Lcom/inmobi/media/hl0;-><init>(ZLcom/inmobi/media/yd;)V

    .line 20
    new-instance v0, Lcom/inmobi/media/hl0;

    .line 21
    iget-boolean v1, p2, Lcom/inmobi/media/fl0;->b:Z

    .line 22
    iget-object v2, p2, Lcom/inmobi/media/fl0;->d:Lcom/inmobi/media/yd;

    .line 23
    invoke-direct {v0, v1, v2}, Lcom/inmobi/media/hl0;-><init>(ZLcom/inmobi/media/yd;)V

    .line 24
    invoke-direct {v5, p1, v0}, Lcom/inmobi/media/ux;-><init>(Lcom/inmobi/media/hl0;Lcom/inmobi/media/hl0;)V

    .line 37
    new-instance v0, Lcom/inmobi/media/qx;

    .line 38
    iget-object p1, p2, Lcom/inmobi/media/fl0;->e:Lcom/inmobi/media/i30;

    .line 39
    iget-object p1, p1, Lcom/inmobi/media/i30;->a:Lcom/inmobi/media/ads/nativeAd/InMobiNativeViewData;

    .line 40
    invoke-virtual {p1}, Lcom/inmobi/media/ads/nativeAd/InMobiNativeViewData;->getParentView$media_release()Landroid/view/ViewGroup;

    move-result-object v1

    .line 41
    iget-object p1, p2, Lcom/inmobi/media/fl0;->e:Lcom/inmobi/media/i30;

    .line 42
    iget-object p1, p1, Lcom/inmobi/media/i30;->a:Lcom/inmobi/media/ads/nativeAd/InMobiNativeViewData;

    .line 43
    invoke-virtual {p1}, Lcom/inmobi/media/ads/nativeAd/InMobiNativeViewData;->getIconView$media_release()Landroid/widget/ImageView;

    move-result-object v2

    .line 44
    iget-object p1, p2, Lcom/inmobi/media/fl0;->e:Lcom/inmobi/media/i30;

    .line 45
    iget-object v3, p1, Lcom/inmobi/media/i30;->b:Lcom/inmobi/media/ads/nativeAd/MediaView;

    .line 46
    new-instance p2, Ljava/util/LinkedHashSet;

    invoke-direct {p2}, Ljava/util/LinkedHashSet;-><init>()V

    .line 47
    iget-object v4, p1, Lcom/inmobi/media/i30;->b:Lcom/inmobi/media/ads/nativeAd/MediaView;

    if-eqz v4, :cond_0

    .line 48
    invoke-interface {p2, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 49
    :cond_0
    iget-object v4, p1, Lcom/inmobi/media/i30;->c:Landroid/view/View;

    if-eqz v4, :cond_1

    .line 50
    invoke-interface {p2, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 51
    :cond_1
    iget-object v4, p1, Lcom/inmobi/media/i30;->a:Lcom/inmobi/media/ads/nativeAd/InMobiNativeViewData;

    .line 52
    invoke-virtual {v4}, Lcom/inmobi/media/ads/nativeAd/InMobiNativeViewData;->getCtaView$media_release()Landroid/view/View;

    move-result-object v4

    if-eqz v4, :cond_2

    invoke-interface {p2, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 53
    :cond_2
    iget-object v4, p1, Lcom/inmobi/media/i30;->a:Lcom/inmobi/media/ads/nativeAd/InMobiNativeViewData;

    .line 54
    invoke-virtual {v4}, Lcom/inmobi/media/ads/nativeAd/InMobiNativeViewData;->getIconView$media_release()Landroid/widget/ImageView;

    move-result-object v4

    if-eqz v4, :cond_3

    invoke-interface {p2, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 55
    :cond_3
    iget-object v4, p1, Lcom/inmobi/media/i30;->a:Lcom/inmobi/media/ads/nativeAd/InMobiNativeViewData;

    .line 56
    invoke-virtual {v4}, Lcom/inmobi/media/ads/nativeAd/InMobiNativeViewData;->getTitleView$media_release()Landroid/view/View;

    move-result-object v4

    if-eqz v4, :cond_4

    invoke-interface {p2, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 57
    :cond_4
    iget-object v4, p1, Lcom/inmobi/media/i30;->a:Lcom/inmobi/media/ads/nativeAd/InMobiNativeViewData;

    .line 58
    invoke-virtual {v4}, Lcom/inmobi/media/ads/nativeAd/InMobiNativeViewData;->getDescriptionView$media_release()Landroid/view/View;

    move-result-object v4

    if-eqz v4, :cond_5

    invoke-interface {p2, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 59
    :cond_5
    iget-object v4, p1, Lcom/inmobi/media/i30;->a:Lcom/inmobi/media/ads/nativeAd/InMobiNativeViewData;

    .line 60
    invoke-virtual {v4}, Lcom/inmobi/media/ads/nativeAd/InMobiNativeViewData;->getRatingView$media_release()Landroid/view/View;

    move-result-object v4

    if-eqz v4, :cond_6

    invoke-interface {p2, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 61
    :cond_6
    iget-object v4, p1, Lcom/inmobi/media/i30;->a:Lcom/inmobi/media/ads/nativeAd/InMobiNativeViewData;

    .line 62
    invoke-virtual {v4}, Lcom/inmobi/media/ads/nativeAd/InMobiNativeViewData;->getAdvertiserView$media_release()Landroid/view/View;

    move-result-object v4

    if-eqz v4, :cond_7

    invoke-interface {p2, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 63
    :cond_7
    iget-object p1, p1, Lcom/inmobi/media/i30;->a:Lcom/inmobi/media/ads/nativeAd/InMobiNativeViewData;

    .line 64
    invoke-virtual {p1}, Lcom/inmobi/media/ads/nativeAd/InMobiNativeViewData;->getExtraViews$media_release()Ljava/util/List;

    move-result-object p1

    invoke-interface {p2, p1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 65
    invoke-static {p2}, Lkotlin/collections/CollectionsKt;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v4

    .line 66
    invoke-direct/range {v0 .. v5}, Lcom/inmobi/media/qx;-><init>(Landroid/view/ViewGroup;Landroid/widget/ImageView;Lcom/inmobi/media/ads/nativeAd/MediaView;Ljava/util/List;Lcom/inmobi/media/ux;)V

    iput-object v0, p0, Lcom/inmobi/media/tx;->c:Lcom/inmobi/media/qx;

    return-void
.end method

.method public static final a(Lcom/inmobi/media/tx;Z)Lkotlin/Unit;
    .locals 0

    .line 23
    iget-object p0, p0, Lcom/inmobi/media/tx;->c:Lcom/inmobi/media/qx;

    .line 24
    iget-object p0, p0, Lcom/inmobi/media/qx;->e:Lcom/inmobi/media/ux;

    .line 25
    iget-object p0, p0, Lcom/inmobi/media/ux;->a:Lcom/inmobi/media/hl0;

    .line 26
    iput-boolean p1, p0, Lcom/inmobi/media/hl0;->b:Z

    .line 27
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final b(Lcom/inmobi/media/tx;Z)Lkotlin/Unit;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/inmobi/media/tx;->c:Lcom/inmobi/media/qx;

    .line 2
    iget-object p0, p0, Lcom/inmobi/media/qx;->e:Lcom/inmobi/media/ux;

    .line 3
    iget-object p0, p0, Lcom/inmobi/media/ux;->b:Lcom/inmobi/media/hl0;

    .line 4
    iput-boolean p1, p0, Lcom/inmobi/media/hl0;->b:Z

    .line 5
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method


# virtual methods
.method public final a()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/tx;->d:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->getAndSet(Z)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 3
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/tx;->b:Lcom/inmobi/media/fl0;

    .line 4
    iget-object v0, v0, Lcom/inmobi/media/fl0;->e:Lcom/inmobi/media/i30;

    .line 5
    iget-object v0, v0, Lcom/inmobi/media/i30;->a:Lcom/inmobi/media/ads/nativeAd/InMobiNativeViewData;

    .line 6
    invoke-virtual {v0}, Lcom/inmobi/media/ads/nativeAd/InMobiNativeViewData;->getParentView$media_release()Landroid/view/ViewGroup;

    move-result-object v0

    .line 8
    iget-object v1, p0, Lcom/inmobi/media/tx;->b:Lcom/inmobi/media/fl0;

    .line 9
    iget-object v1, v1, Lcom/inmobi/media/fl0;->e:Lcom/inmobi/media/i30;

    .line 10
    iget-object v1, v1, Lcom/inmobi/media/i30;->a:Lcom/inmobi/media/ads/nativeAd/InMobiNativeViewData;

    .line 11
    invoke-virtual {v1}, Lcom/inmobi/media/ads/nativeAd/InMobiNativeViewData;->getIconView$media_release()Landroid/widget/ImageView;

    move-result-object v1

    .line 12
    iget-object v2, p0, Lcom/inmobi/media/tx;->b:Lcom/inmobi/media/fl0;

    .line 13
    iget-boolean v2, v2, Lcom/inmobi/media/fl0;->a:Z

    .line 14
    new-instance v3, Lcom/inmobi/media/tx$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0}, Lcom/inmobi/media/tx$$ExternalSyntheticLambda0;-><init>(Lcom/inmobi/media/tx;)V

    invoke-virtual {p0, v1, v0, v2, v3}, Lcom/inmobi/media/tx;->a(Landroid/view/View;Landroid/view/ViewGroup;ZLkotlin/jvm/functions/Function1;)V

    .line 18
    iget-object v1, p0, Lcom/inmobi/media/tx;->b:Lcom/inmobi/media/fl0;

    .line 19
    iget-object v2, v1, Lcom/inmobi/media/fl0;->e:Lcom/inmobi/media/i30;

    .line 20
    iget-object v2, v2, Lcom/inmobi/media/i30;->b:Lcom/inmobi/media/ads/nativeAd/MediaView;

    .line 21
    iget-boolean v1, v1, Lcom/inmobi/media/fl0;->b:Z

    .line 22
    new-instance v3, Lcom/inmobi/media/tx$$ExternalSyntheticLambda1;

    invoke-direct {v3, p0}, Lcom/inmobi/media/tx$$ExternalSyntheticLambda1;-><init>(Lcom/inmobi/media/tx;)V

    invoke-virtual {p0, v2, v0, v1, v3}, Lcom/inmobi/media/tx;->a(Landroid/view/View;Landroid/view/ViewGroup;ZLkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method public final a(Landroid/view/View;Landroid/view/ViewGroup;ZLkotlin/jvm/functions/Function1;)V
    .locals 8

    if-eqz p1, :cond_1

    if-nez p3, :cond_0

    goto :goto_0

    .line 28
    :cond_0
    iget-object p3, p0, Lcom/inmobi/media/tx;->a:Lkotlinx/coroutines/CoroutineScope;

    .line 29
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 30
    new-instance v0, Lcom/inmobi/media/el0;

    const/4 v1, 0x0

    invoke-direct {v0, p1, p2, v1}, Lcom/inmobi/media/el0;-><init>(Landroid/view/View;Landroid/view/View;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0}, Lkotlinx/coroutines/flow/FlowKt;->callbackFlow(Lkotlin/jvm/functions/Function2;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    .line 45
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v2

    invoke-static {v0, v2}, Lkotlinx/coroutines/flow/FlowKt;->flowOn(Lkotlinx/coroutines/flow/Flow;Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    .line 46
    sget-object v2, Lkotlinx/coroutines/flow/SharingStarted;->Companion:Lkotlinx/coroutines/flow/SharingStarted$Companion;

    invoke-virtual {v2}, Lkotlinx/coroutines/flow/SharingStarted$Companion;->getLazily()Lkotlinx/coroutines/flow/SharingStarted;

    move-result-object v2

    .line 47
    invoke-static {p1, p2}, Lcom/inmobi/media/gl0;->b(Landroid/view/View;Landroid/view/View;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    .line 48
    invoke-static {v0, p3, v2, p1}, Lkotlinx/coroutines/flow/FlowKt;->stateIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/flow/SharingStarted;Ljava/lang/Object;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    .line 49
    iget-object v2, p0, Lcom/inmobi/media/tx;->a:Lkotlinx/coroutines/CoroutineScope;

    .line 54
    new-instance v5, Lcom/inmobi/media/sx;

    invoke-direct {v5, p1, v1, p4}, Lcom/inmobi/media/sx;-><init>(Lkotlinx/coroutines/flow/Flow;Lkotlin/coroutines/Continuation;Lkotlin/jvm/functions/Function1;)V

    const/4 v6, 0x3

    const/4 v7, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p1

    .line 55
    iget-object p2, p0, Lcom/inmobi/media/tx;->e:Ljava/util/ArrayList;

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    :goto_0
    return-void
.end method

.method public final b()V
    .locals 4

    .line 6
    iget-object v0, p0, Lcom/inmobi/media/tx;->d:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->getAndSet(Z)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 7
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/tx;->e:Ljava/util/ArrayList;

    .line 8
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 184
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    :goto_0
    if-ge v1, v2, :cond_1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v1, v1, 0x1

    check-cast v3, Lkotlinx/coroutines/Job;

    .line 185
    invoke-static {v3}, Lcom/inmobi/media/hg;->a(Lkotlinx/coroutines/Job;)V

    goto :goto_0

    .line 186
    :cond_1
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 187
    iget-object v0, p0, Lcom/inmobi/media/tx;->e:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    return-void
.end method
