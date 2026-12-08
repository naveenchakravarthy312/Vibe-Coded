.class public final Lcom/inmobi/media/ga;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final a:Lkotlinx/coroutines/CoroutineScope;

.field public final b:Lcom/inmobi/media/ra;

.field public final c:Lcom/inmobi/media/am;

.field public final d:Lkotlinx/coroutines/flow/MutableSharedFlow;

.field public e:Lkotlinx/coroutines/Job;

.field public f:Landroid/view/View;

.field public g:Lcom/inmobi/media/wg0;

.field public h:Lcom/inmobi/media/z90;

.field public i:Lcom/inmobi/media/la;

.field public final j:Lcom/inmobi/media/qa;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lcom/inmobi/media/ra;Lcom/inmobi/media/am;)V
    .locals 1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    iput-object p2, p0, Lcom/inmobi/media/ga;->a:Lkotlinx/coroutines/CoroutineScope;

    .line 4
    iput-object p3, p0, Lcom/inmobi/media/ga;->b:Lcom/inmobi/media/ra;

    .line 5
    iput-object p4, p0, Lcom/inmobi/media/ga;->c:Lcom/inmobi/media/am;

    const/4 p2, 0x0

    const/4 p3, 0x7

    const/4 v0, 0x0

    .line 8
    invoke-static {v0, v0, p2, p3, p2}, Lkotlinx/coroutines/flow/SharedFlowKt;->MutableSharedFlow$default(IILkotlinx/coroutines/channels/BufferOverflow;ILjava/lang/Object;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object p2

    iput-object p2, p0, Lcom/inmobi/media/ga;->d:Lkotlinx/coroutines/flow/MutableSharedFlow;

    .line 14
    sget-object p2, Lcom/inmobi/media/ia;->a:Lcom/inmobi/media/ia;

    iput-object p2, p0, Lcom/inmobi/media/ga;->i:Lcom/inmobi/media/la;

    .line 15
    new-instance p2, Lcom/inmobi/media/qa;

    invoke-direct {p2, p4, p1}, Lcom/inmobi/media/qa;-><init>(Lcom/inmobi/media/am;Landroid/content/Context;)V

    iput-object p2, p0, Lcom/inmobi/media/ga;->j:Lcom/inmobi/media/qa;

    return-void
.end method

.method public static final a(Lcom/inmobi/media/ga;Landroid/view/View;)V
    .locals 4

    .line 16
    iget-object p1, p0, Lcom/inmobi/media/ga;->g:Lcom/inmobi/media/wg0;

    if-eqz p1, :cond_3

    .line 17
    iget-object v0, p1, Lcom/inmobi/media/wg0;->b:Ljava/util/ArrayList;

    iget-object p1, p1, Lcom/inmobi/media/wg0;->c:Ljava/util/List;

    invoke-static {v0, p1}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    .line 18
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 19
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lcom/inmobi/media/kx;

    .line 20
    iget-object v2, v2, Lcom/inmobi/media/kx;->b:Ljava/lang/String;

    .line 21
    const-string v3, "click"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 68
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 70
    :cond_1
    new-instance p1, Ljava/util/ArrayList;

    const/16 v1, 0xa

    invoke-static {v0, v1}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {p1, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 71
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_1
    if-ge v2, v1, :cond_2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    .line 72
    check-cast v3, Lcom/inmobi/media/kx;

    .line 73
    iget-object v3, v3, Lcom/inmobi/media/kx;->a:Ljava/lang/String;

    .line 74
    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 75
    :cond_2
    iget-object v0, p0, Lcom/inmobi/media/ga;->d:Lkotlinx/coroutines/flow/MutableSharedFlow;

    iget-object p0, p0, Lcom/inmobi/media/ga;->a:Lkotlinx/coroutines/CoroutineScope;

    new-instance v1, Lcom/inmobi/media/ma;

    invoke-direct {v1, p1}, Lcom/inmobi/media/ma;-><init>(Ljava/util/ArrayList;)V

    invoke-static {v0, p0, v1}, Lcom/inmobi/media/kc;->a(Lkotlinx/coroutines/flow/MutableSharedFlow;Lkotlinx/coroutines/CoroutineScope;Lcom/inmobi/media/ns;)V

    :cond_3
    return-void
.end method


# virtual methods
.method public final a()V
    .locals 3

    .line 76
    iget-object v0, p0, Lcom/inmobi/media/ga;->c:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v1, "CompanionAdManager"

    const-string v2, "destroy"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 77
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/ga;->h:Lcom/inmobi/media/z90;

    if-eqz v0, :cond_1

    .line 78
    sget-object v1, Lcom/inmobi/media/k00;->a:Lcom/squareup/picasso/Picasso;

    iget-object v1, v0, Lcom/inmobi/media/z90;->a:Landroid/content/Context;

    invoke-static {v1}, Lcom/inmobi/media/k00;->b(Landroid/content/Context;)Lcom/squareup/picasso/Picasso;

    move-result-object v1

    iget-object v0, v0, Lcom/inmobi/media/z90;->c:Ljava/lang/String;

    invoke-virtual {v1, v0}, Lcom/squareup/picasso/Picasso;->cancelTag(Ljava/lang/Object;)V

    .line 79
    :cond_1
    iget-object v0, p0, Lcom/inmobi/media/ga;->e:Lkotlinx/coroutines/Job;

    invoke-static {v0}, Lcom/inmobi/media/hg;->a(Lkotlinx/coroutines/Job;)V

    .line 80
    iget-object v0, p0, Lcom/inmobi/media/ga;->f:Landroid/view/View;

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 81
    instance-of v2, v0, Landroid/view/ViewGroup;

    if-eqz v2, :cond_2

    check-cast v0, Landroid/view/ViewGroup;

    goto :goto_0

    :cond_2
    move-object v0, v1

    :goto_0
    if-eqz v0, :cond_3

    iget-object v2, p0, Lcom/inmobi/media/ga;->f:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 83
    :cond_3
    iput-object v1, p0, Lcom/inmobi/media/ga;->e:Lkotlinx/coroutines/Job;

    .line 84
    iput-object v1, p0, Lcom/inmobi/media/ga;->h:Lcom/inmobi/media/z90;

    .line 85
    iput-object v1, p0, Lcom/inmobi/media/ga;->f:Landroid/view/View;

    .line 86
    sget-object v0, Lcom/inmobi/media/ia;->a:Lcom/inmobi/media/ia;

    iput-object v0, p0, Lcom/inmobi/media/ga;->i:Lcom/inmobi/media/la;

    return-void
.end method

.method public final a(Ljava/util/List;)V
    .locals 8

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 6
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/ga;->i:Lcom/inmobi/media/la;

    sget-object v1, Lcom/inmobi/media/ia;->a:Lcom/inmobi/media/ia;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 7
    iget-object p1, p0, Lcom/inmobi/media/ga;->i:Lcom/inmobi/media/la;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Calling Inflate on Invalid State: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    return-void

    .line 11
    :cond_1
    iget-object v0, p0, Lcom/inmobi/media/ga;->b:Lcom/inmobi/media/ra;

    .line 12
    iget-object v0, v0, Lcom/inmobi/media/ra;->a:Lcom/inmobi/media/n0;

    .line 13
    invoke-static {v0}, Lcom/inmobi/media/se0;->a(Lcom/inmobi/media/n0;)Ljava/util/Map;

    move-result-object v0

    .line 14
    const-string v1, "CompanionAdAvailable"

    invoke-static {v1, v0}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    .line 15
    iget-object v2, p0, Lcom/inmobi/media/ga;->a:Lkotlinx/coroutines/CoroutineScope;

    new-instance v5, Lcom/inmobi/media/fa;

    const/4 v0, 0x0

    invoke-direct {v5, p0, p1, v0}, Lcom/inmobi/media/fa;-><init>(Lcom/inmobi/media/ga;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    const/4 v6, 0x3

    const/4 v7, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p1

    iput-object p1, p0, Lcom/inmobi/media/ga;->e:Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final b()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/ga;->f:Landroid/view/View;

    if-eqz v0, :cond_0

    new-instance v1, Lcom/inmobi/media/ga$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/inmobi/media/ga$$ExternalSyntheticLambda0;-><init>(Lcom/inmobi/media/ga;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_0
    return-void
.end method
