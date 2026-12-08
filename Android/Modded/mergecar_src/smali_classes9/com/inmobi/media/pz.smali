.class public final Lcom/inmobi/media/pz;
.super Lcom/inmobi/media/pl0;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final d:Lcom/inmobi/media/ql0;

.field public e:Lcom/inmobi/media/px;

.field public final f:Lcom/inmobi/media/uj;

.field public final g:Lcom/inmobi/media/am;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/inmobi/media/b70;Lcom/inmobi/media/ql0;Lkotlinx/coroutines/CoroutineScope;Lcom/inmobi/media/px;Lcom/inmobi/media/uj;Lcom/inmobi/media/am;)V
    .locals 0

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0, p2}, Lcom/inmobi/media/pl0;-><init>(Lcom/inmobi/media/b70;)V

    .line 2
    iput-object p3, p0, Lcom/inmobi/media/pz;->d:Lcom/inmobi/media/ql0;

    .line 4
    iput-object p5, p0, Lcom/inmobi/media/pz;->e:Lcom/inmobi/media/px;

    .line 5
    iput-object p6, p0, Lcom/inmobi/media/pz;->f:Lcom/inmobi/media/uj;

    .line 6
    iput-object p7, p0, Lcom/inmobi/media/pz;->g:Lcom/inmobi/media/am;

    .line 13
    invoke-static {p4}, Lcom/inmobi/media/kc;->a(Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object p2

    if-eqz p7, :cond_0

    .line 14
    check-cast p7, Lcom/inmobi/media/bm;

    const-string p3, "pz"

    const-string p4, "initializeOMSDK called"

    invoke-virtual {p7, p3, p4}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 15
    :cond_0
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1}, Lcom/inmobi/media/bz;->a(Landroid/content/Context;)Z

    .line 16
    new-instance p4, Lcom/inmobi/media/oz;

    const/4 p1, 0x0

    invoke-direct {p4, p0, p1}, Lcom/inmobi/media/oz;-><init>(Lcom/inmobi/media/pz;Lkotlin/coroutines/Continuation;)V

    const/4 p5, 0x3

    const/4 p6, 0x0

    move-object p1, p2

    const/4 p2, 0x0

    const/4 p3, 0x0

    invoke-static/range {p1 .. p6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public static final a(Lcom/inmobi/media/pz;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;
    .locals 11

    .line 1
    instance-of v0, p1, Lcom/inmobi/media/nz;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lcom/inmobi/media/nz;

    iget v1, v0, Lcom/inmobi/media/nz;->c:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/inmobi/media/nz;->c:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/inmobi/media/nz;

    invoke-direct {v0, p0, p1}, Lcom/inmobi/media/nz;-><init>(Lcom/inmobi/media/pz;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)V

    :goto_0
    iget-object p1, v0, Lcom/inmobi/media/nz;->a:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 81
    iget v2, v0, Lcom/inmobi/media/nz;->c:I

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v4, :cond_1

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_2

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 82
    sget-object p1, Lcom/inmobi/media/gz;->a:Lcom/inmobi/media/gz;

    iput v4, v0, Lcom/inmobi/media/nz;->c:I

    .line 83
    sget-object p1, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-nez p1, :cond_3

    .line 84
    const-string p1, ""

    goto :goto_1

    .line 85
    :cond_3
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v2

    new-instance v4, Lcom/inmobi/media/ez;

    invoke-direct {v4, p1, v3}, Lcom/inmobi/media/ez;-><init>(Landroid/content/Context;Lkotlin/coroutines/Continuation;)V

    invoke-static {v2, v4, v0}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    :goto_1
    if-ne p1, v1, :cond_4

    return-object v1

    .line 86
    :cond_4
    :goto_2
    move-object v5, p1

    check-cast v5, Ljava/lang/String;

    .line 88
    iget-object p1, p0, Lcom/inmobi/media/pz;->f:Lcom/inmobi/media/uj;

    if-eqz p1, :cond_6

    .line 89
    iget-object v4, p0, Lcom/inmobi/media/pz;->e:Lcom/inmobi/media/px;

    if-eqz v4, :cond_5

    .line 90
    iget-object v6, p1, Lcom/inmobi/media/uj;->a:Ljava/util/ArrayList;

    .line 91
    iget-object v7, p1, Lcom/inmobi/media/uj;->b:Ljava/util/Map;

    .line 92
    iget-object v8, p1, Lcom/inmobi/media/uj;->d:Ljava/lang/String;

    .line 93
    iget-object v9, p1, Lcom/inmobi/media/uj;->c:Ljava/lang/String;

    .line 94
    iget-boolean v10, p1, Lcom/inmobi/media/uj;->e:Z

    .line 95
    invoke-virtual/range {v4 .. v10}, Lcom/inmobi/media/px;->a(Ljava/lang/String;Ljava/util/List;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Z)V

    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    :cond_5
    if-nez v3, :cond_7

    .line 103
    :cond_6
    iget-object p0, p0, Lcom/inmobi/media/pz;->g:Lcom/inmobi/media/am;

    if-eqz p0, :cond_7

    check-cast p0, Lcom/inmobi/media/bm;

    const-string p1, "pz"

    const-string v0, "OmidInfo is null, cannot track ad"

    invoke-virtual {p0, p1, v0}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 104
    :cond_7
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method


# virtual methods
.method public final a()V
    .locals 3

    .line 127
    iget-object v0, p0, Lcom/inmobi/media/pz;->g:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v1, "pz"

    const-string v2, "destroy"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 128
    :cond_0
    invoke-super {p0}, Lcom/inmobi/media/ql0;->a()V

    const/4 v0, 0x0

    .line 129
    iput-object v0, p0, Lcom/inmobi/media/pz;->e:Lcom/inmobi/media/px;

    .line 130
    iget-object v0, p0, Lcom/inmobi/media/pz;->d:Lcom/inmobi/media/ql0;

    invoke-virtual {v0}, Lcom/inmobi/media/ql0;->a()V

    return-void
.end method

.method public final a(Landroid/content/Context;B)V
    .locals 1

    .line 126
    iget-object v0, p0, Lcom/inmobi/media/pz;->d:Lcom/inmobi/media/ql0;

    invoke-virtual {v0, p1, p2}, Lcom/inmobi/media/ql0;->a(Landroid/content/Context;B)V

    return-void
.end method

.method public final a(Landroid/view/View;)V
    .locals 4

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 117
    iget-object v0, p0, Lcom/inmobi/media/pz;->e:Lcom/inmobi/media/px;

    if-eqz v0, :cond_1

    .line 118
    iget-object v1, v0, Lcom/inmobi/media/k3;->c:Lcom/iab/omid/library/inmobi/adsession/AdSession;

    if-nez v1, :cond_0

    goto :goto_0

    .line 123
    :cond_0
    iget-object v1, v0, Lcom/inmobi/media/k3;->a:Lkotlinx/coroutines/CoroutineScope;

    new-instance v2, Lcom/inmobi/media/g3;

    const/4 v3, 0x0

    invoke-direct {v2, v0, p1, v3}, Lcom/inmobi/media/g3;-><init>(Lcom/inmobi/media/k3;Landroid/view/View;Lkotlin/coroutines/Continuation;)V

    invoke-static {v1, v2}, Lcom/inmobi/media/kc;->a(Lkotlinx/coroutines/CoroutineScope;Lkotlin/jvm/functions/Function2;)Lkotlinx/coroutines/Job;

    :cond_1
    :goto_0
    return-void
.end method

.method public final a(Landroid/view/View;Lcom/iab/omid/library/inmobi/adsession/FriendlyObstructionPurpose;)V
    .locals 4

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 105
    iget-object v0, p0, Lcom/inmobi/media/pz;->e:Lcom/inmobi/media/px;

    if-eqz v0, :cond_2

    .line 106
    iget-object v1, v0, Lcom/inmobi/media/k3;->c:Lcom/iab/omid/library/inmobi/adsession/AdSession;

    .line 110
    iget-object v2, v0, Lcom/inmobi/media/k3;->b:Lcom/inmobi/media/am;

    const-string v3, "k3"

    if-nez v1, :cond_0

    if-eqz v2, :cond_2

    .line 111
    check-cast v2, Lcom/inmobi/media/bm;

    const-string p1, "Failed to addObstruction: adSession is null"

    invoke-virtual {v2, v3, p1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    if-eqz v2, :cond_1

    .line 114
    check-cast v2, Lcom/inmobi/media/bm;

    const-string v1, "addObstruction"

    invoke-virtual {v2, v3, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 116
    :cond_1
    iget-object v1, v0, Lcom/inmobi/media/k3;->a:Lkotlinx/coroutines/CoroutineScope;

    new-instance v2, Lcom/inmobi/media/d3;

    const/4 v3, 0x0

    invoke-direct {v2, v0, p1, p2, v3}, Lcom/inmobi/media/d3;-><init>(Lcom/inmobi/media/k3;Landroid/view/View;Lcom/iab/omid/library/inmobi/adsession/FriendlyObstructionPurpose;Lkotlin/coroutines/Continuation;)V

    invoke-static {v1, v2}, Lcom/inmobi/media/kc;->a(Lkotlinx/coroutines/CoroutineScope;Lkotlin/jvm/functions/Function2;)Lkotlinx/coroutines/Job;

    :cond_2
    return-void
.end method

.method public final a(Ljava/util/Map;)V
    .locals 3

    .line 124
    iget-object v0, p0, Lcom/inmobi/media/pz;->g:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v1, "pz"

    const-string v2, "startTrackingForImpression"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 125
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/pz;->d:Lcom/inmobi/media/ql0;

    invoke-virtual {v0, p1}, Lcom/inmobi/media/ql0;->a(Ljava/util/Map;)V

    return-void
.end method

.method public final b()Landroid/view/View;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/pz;->d:Lcom/inmobi/media/ql0;

    invoke-virtual {v0}, Lcom/inmobi/media/ql0;->b()Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method public final c()Landroid/view/View;
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/pz;->g:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v1, "pz"

    const-string v2, "inflateView called"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/pz;->d:Lcom/inmobi/media/ql0;

    invoke-virtual {v0}, Lcom/inmobi/media/ql0;->c()Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method public final d()Z
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/pz;->e:Lcom/inmobi/media/px;

    if-eqz v0, :cond_0

    .line 2
    iget-object v0, v0, Lcom/inmobi/media/k3;->c:Lcom/iab/omid/library/inmobi/adsession/AdSession;

    if-eqz v0, :cond_0

    goto :goto_0

    .line 3
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/pz;->d:Lcom/inmobi/media/ql0;

    invoke-virtual {v0}, Lcom/inmobi/media/ql0;->d()Z

    move-result v0

    if-eqz v0, :cond_1

    :goto_0
    const/4 v0, 0x1

    return v0

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public final e()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/pz;->g:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v1, "pz"

    const-string v2, "stopTrackingForImpression"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/pz;->d:Lcom/inmobi/media/ql0;

    invoke-virtual {v0}, Lcom/inmobi/media/ql0;->e()V

    return-void
.end method
