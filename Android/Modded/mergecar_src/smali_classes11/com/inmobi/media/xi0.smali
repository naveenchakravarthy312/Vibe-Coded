.class public final Lcom/inmobi/media/xi0;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic a:Lcom/inmobi/media/zi0;

.field public final synthetic b:Lcom/inmobi/media/ga;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/zi0;Lcom/inmobi/media/ga;Lkotlin/coroutines/Continuation;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/xi0;->a:Lcom/inmobi/media/zi0;

    iput-object p2, p0, Lcom/inmobi/media/xi0;->b:Lcom/inmobi/media/ga;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    .line 1
    new-instance p1, Lcom/inmobi/media/xi0;

    iget-object v0, p0, Lcom/inmobi/media/xi0;->a:Lcom/inmobi/media/zi0;

    iget-object v1, p0, Lcom/inmobi/media/xi0;->b:Lcom/inmobi/media/ga;

    invoke-direct {p1, v0, v1, p2}, Lcom/inmobi/media/xi0;-><init>(Lcom/inmobi/media/zi0;Lcom/inmobi/media/ga;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 1
    new-instance p1, Lcom/inmobi/media/xi0;

    iget-object v0, p0, Lcom/inmobi/media/xi0;->a:Lcom/inmobi/media/zi0;

    iget-object v1, p0, Lcom/inmobi/media/xi0;->b:Lcom/inmobi/media/ga;

    invoke-direct {p1, v0, v1, p2}, Lcom/inmobi/media/xi0;-><init>(Lcom/inmobi/media/zi0;Lcom/inmobi/media/ga;Lkotlin/coroutines/Continuation;)V

    .line 2
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/inmobi/media/xi0;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 2
    iget-object p1, p0, Lcom/inmobi/media/xi0;->a:Lcom/inmobi/media/zi0;

    .line 3
    iget-object p1, p1, Lcom/inmobi/media/zi0;->e:Lcom/inmobi/media/am;

    if-eqz p1, :cond_0

    .line 4
    check-cast p1, Lcom/inmobi/media/bm;

    const-string v0, "VideoExperienceManager"

    const-string v1, "Companion Ad Rendered"

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 5
    :cond_0
    iget-object p1, p0, Lcom/inmobi/media/xi0;->a:Lcom/inmobi/media/zi0;

    .line 6
    iget-object p1, p1, Lcom/inmobi/media/zi0;->k:Landroid/view/ViewGroup;

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    .line 7
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    goto :goto_0

    :cond_1
    move-object p1, v0

    :goto_0
    instance-of v1, p1, Landroid/widget/FrameLayout;

    if-eqz v1, :cond_2

    check-cast p1, Landroid/widget/FrameLayout;

    goto :goto_1

    :cond_2
    move-object p1, v0

    :goto_1
    if-eqz p1, :cond_3

    .line 8
    invoke-virtual {p1}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 11
    :cond_3
    iget-object v1, p0, Lcom/inmobi/media/xi0;->a:Lcom/inmobi/media/zi0;

    .line 12
    iput-object v0, v1, Lcom/inmobi/media/zi0;->k:Landroid/view/ViewGroup;

    .line 13
    iget-object v1, v1, Lcom/inmobi/media/zi0;->i:Lcom/inmobi/media/qs;

    if-nez v1, :cond_4

    .line 14
    const-string v1, "mediaPlayer"

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v1, v0

    :cond_4
    check-cast v1, Lcom/inmobi/media/hw;

    invoke-virtual {v1}, Lcom/inmobi/media/hw;->a()V

    if-eqz p1, :cond_e

    .line 17
    iget-object v0, p0, Lcom/inmobi/media/xi0;->b:Lcom/inmobi/media/ga;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 18
    iget-object v1, v0, Lcom/inmobi/media/ga;->i:Lcom/inmobi/media/la;

    sget-object v2, Lcom/inmobi/media/ha;->a:Lcom/inmobi/media/ha;

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    .line 19
    iget-object p1, v0, Lcom/inmobi/media/ga;->i:Lcom/inmobi/media/la;

    .line 20
    sget-object v0, Lcom/inmobi/media/ia;->a:Lcom/inmobi/media/ia;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 21
    sget-object v0, Lcom/inmobi/media/ka;->a:Lcom/inmobi/media/ka;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    .line 22
    sget-object v0, Lcom/inmobi/media/ja;->a:Lcom/inmobi/media/ja;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    const-string p1, "Companion ad failed to load"

    goto :goto_2

    .line 23
    :cond_5
    const-string p1, "Companion ad view is not available"

    goto :goto_2

    .line 24
    :cond_6
    const-string p1, "Companion ad is still loading"

    goto :goto_2

    .line 25
    :cond_7
    const-string p1, "Companion ad has not started loading"

    .line 31
    :goto_2
    new-instance v0, Lcom/inmobi/media/ea;

    invoke-direct {v0, p1}, Lcom/inmobi/media/ea;-><init>(Ljava/lang/String;)V

    throw v0

    .line 34
    :cond_8
    iget-object v1, v0, Lcom/inmobi/media/ga;->c:Lcom/inmobi/media/am;

    if-eqz v1, :cond_9

    check-cast v1, Lcom/inmobi/media/bm;

    const-string v2, "CompanionAdManager"

    const-string v3, "renderCompanionView"

    invoke-virtual {v1, v2, v3}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 35
    :cond_9
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0x11

    .line 38
    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 39
    iget-object v2, v0, Lcom/inmobi/media/ga;->f:Landroid/view/View;

    invoke-virtual {p1, v2, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 40
    invoke-virtual {v0}, Lcom/inmobi/media/ga;->b()V

    .line 41
    iget-object p1, v0, Lcom/inmobi/media/ga;->g:Lcom/inmobi/media/wg0;

    if-eqz p1, :cond_d

    .line 42
    iget-object v1, p1, Lcom/inmobi/media/wg0;->b:Ljava/util/ArrayList;

    iget-object p1, p1, Lcom/inmobi/media/wg0;->c:Ljava/util/List;

    invoke-static {v1, p1}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    .line 43
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 44
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_a
    :goto_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lcom/inmobi/media/kx;

    .line 45
    iget-object v3, v3, Lcom/inmobi/media/kx;->b:Ljava/lang/String;

    .line 46
    const-string v4, "creativeView"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a

    .line 56
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 58
    :cond_b
    new-instance p1, Ljava/util/ArrayList;

    const/16 v2, 0xa

    invoke-static {v1, v2}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-direct {p1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 59
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_4
    if-ge v3, v2, :cond_c

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    .line 60
    check-cast v4, Lcom/inmobi/media/kx;

    .line 61
    iget-object v4, v4, Lcom/inmobi/media/kx;->a:Ljava/lang/String;

    .line 62
    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 63
    :cond_c
    iget-object v1, v0, Lcom/inmobi/media/ga;->b:Lcom/inmobi/media/ra;

    .line 64
    iget-object v1, v1, Lcom/inmobi/media/ra;->a:Lcom/inmobi/media/n0;

    .line 65
    invoke-static {v1}, Lcom/inmobi/media/se0;->a(Lcom/inmobi/media/n0;)Ljava/util/Map;

    move-result-object v1

    .line 66
    const-string v2, "CompanionAdRendered"

    invoke-static {v2, v1}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    .line 67
    iget-object v1, v0, Lcom/inmobi/media/ga;->d:Lkotlinx/coroutines/flow/MutableSharedFlow;

    iget-object v0, v0, Lcom/inmobi/media/ga;->a:Lkotlinx/coroutines/CoroutineScope;

    new-instance v2, Lcom/inmobi/media/sa;

    invoke-direct {v2, p1}, Lcom/inmobi/media/sa;-><init>(Ljava/util/ArrayList;)V

    invoke-static {v1, v0, v2}, Lcom/inmobi/media/kc;->a(Lkotlinx/coroutines/flow/MutableSharedFlow;Lkotlinx/coroutines/CoroutineScope;Lcom/inmobi/media/ns;)V

    .line 68
    :cond_d
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    :cond_e
    return-object v0
.end method
