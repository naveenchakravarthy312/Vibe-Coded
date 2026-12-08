.class public final Lcom/inmobi/media/j70;
.super Lcom/inmobi/media/b70;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final m1:B

.field public final n1:Lcom/inmobi/media/am;

.field public final o1:Ljava/lang/String;

.field public final p1:Lcom/inmobi/media/b70;

.field public final q1:Lcom/inmobi/media/i70;


# direct methods
.method public constructor <init>(Landroid/content/Context;BLcom/inmobi/media/am;Lcom/inmobi/media/u1;Lcom/inmobi/media/vm0;Lcom/inmobi/media/c80;Lcom/inmobi/media/core/config/models/AdConfig;)V
    .locals 15

    move-object/from16 v12, p4

    invoke-virtual/range {p7 .. p7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-object v8, v12, Lcom/inmobi/media/u1;->s:Lcom/inmobi/media/f70;

    .line 2
    iget-object v5, v12, Lcom/inmobi/media/u1;->r:Ljava/lang/String;

    const-wide/16 v6, 0x0

    const/16 v14, 0x5c

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move-object/from16 v9, p3

    move-object/from16 v11, p5

    move-object/from16 v10, p6

    move-object/from16 v13, p7

    .line 3
    invoke-direct/range {v0 .. v14}, Lcom/inmobi/media/b70;-><init>(Landroid/content/Context;BLjava/util/LinkedHashSet;Ljava/lang/String;Ljava/lang/String;JLcom/inmobi/media/f70;Lcom/inmobi/media/am;Lcom/inmobi/media/c80;Lcom/inmobi/media/vm0;Lcom/inmobi/media/u1;Lcom/inmobi/media/core/config/models/AdConfig;I)V

    .line 4
    iput-byte v2, p0, Lcom/inmobi/media/j70;->m1:B

    .line 5
    iput-object v9, p0, Lcom/inmobi/media/j70;->n1:Lcom/inmobi/media/am;

    .line 6
    iget-object v1, v10, Lcom/inmobi/media/c80;->b:Ljava/lang/String;

    .line 7
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "RenderViewSibling - "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/inmobi/media/j70;->o1:Ljava/lang/String;

    .line 8
    iget-object v1, v11, Lcom/inmobi/media/vm0;->b:Ljava/util/concurrent/ConcurrentHashMap;

    const-string v2, "default"

    invoke-virtual {v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/inmobi/media/b70;

    .line 9
    iput-object v1, p0, Lcom/inmobi/media/j70;->p1:Lcom/inmobi/media/b70;

    .line 18
    new-instance v1, Lcom/inmobi/media/i70;

    invoke-direct {v1, p0, v11, v10}, Lcom/inmobi/media/i70;-><init>(Lcom/inmobi/media/j70;Lcom/inmobi/media/vm0;Lcom/inmobi/media/c80;)V

    iput-object v1, p0, Lcom/inmobi/media/j70;->q1:Lcom/inmobi/media/i70;

    return-void
.end method

.method public static final synthetic d(Lcom/inmobi/media/j70;)Lcom/inmobi/media/b70;
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/inmobi/media/j70;->getAdRenderView()Lcom/inmobi/media/b70;

    move-result-object p0

    return-object p0
.end method

.method private final getAdRenderView()Lcom/inmobi/media/b70;
    .locals 5

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/j70;->p1:Lcom/inmobi/media/b70;

    if-nez v0, :cond_0

    .line 2
    iget-object v0, p0, Lcom/inmobi/media/j70;->n1:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/inmobi/media/j70;->o1:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getRoute()Lcom/inmobi/media/c80;

    move-result-object v2

    .line 3
    iget-object v2, v2, Lcom/inmobi/media/c80;->b:Ljava/lang/String;

    .line 4
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Ad RenderView not found for id: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 6
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/j70;->p1:Lcom/inmobi/media/b70;

    return-object v0
.end method

.method private static synthetic getOverrideListener$annotations()V
    .locals 0

    return-void
.end method


# virtual methods
.method public final E()V
    .locals 0

    return-void
.end method

.method public final a(Lcom/inmobi/media/yz;)V
    .locals 4

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/j70;->n1:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/inmobi/media/j70;->o1:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "setOrientationProperties "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    invoke-virtual {p0, p1}, Lcom/inmobi/media/b70;->setOrientationProperties(Lcom/inmobi/media/yz;)V

    return-void
.end method

.method public final a0()V
    .locals 5

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/j70;->n1:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/inmobi/media/j70;->o1:Ljava/lang/String;

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "initialize RenderViewSibling"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/j70;->q1:Lcom/inmobi/media/i70;

    invoke-virtual {p0, v0}, Lcom/inmobi/media/b70;->a(Lcom/inmobi/media/d70;)V

    .line 3
    invoke-direct {p0}, Lcom/inmobi/media/j70;->getAdRenderView()Lcom/inmobi/media/b70;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/inmobi/media/b70;->getContextualDataHandler()Lcom/inmobi/media/yb;

    move-result-object v0

    goto :goto_0

    :cond_1
    move-object v0, v1

    :goto_0
    invoke-virtual {p0, v0}, Lcom/inmobi/media/b70;->setContextualDataHandler(Lcom/inmobi/media/yb;)V

    .line 4
    invoke-direct {p0}, Lcom/inmobi/media/j70;->getAdRenderView()Lcom/inmobi/media/b70;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/inmobi/media/b70;->getEmbeddedBrowserJsCallbacks()Lcom/inmobi/media/re;

    move-result-object v1

    :cond_2
    invoke-virtual {p0, v1}, Lcom/inmobi/media/b70;->setEmbeddedBrowserJsCallbacks(Lcom/inmobi/media/re;)V

    .line 5
    invoke-direct {p0}, Lcom/inmobi/media/j70;->getAdRenderView()Lcom/inmobi/media/b70;

    move-result-object v0

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Lcom/inmobi/media/b70;->getFriendlyViews()Ljava/util/Map;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 70
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    .line 71
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_3
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 72
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    .line 73
    instance-of v3, v3, Lcom/inmobi/media/j70;

    if-nez v3, :cond_3

    .line 141
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v3, v2}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 142
    :cond_4
    iget-object v0, p0, Lcom/inmobi/media/j70;->n1:Lcom/inmobi/media/am;

    if-eqz v0, :cond_5

    iget-object v2, p0, Lcom/inmobi/media/j70;->o1:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Setting friendly views from adRenderView: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v2, v3}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 143
    :cond_5
    invoke-static {v1}, Lkotlin/collections/MapsKt;->toMutableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/inmobi/media/b70;->setFriendlyViews(Ljava/util/Map;)V

    :cond_6
    return-void
.end method

.method public final b()V
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->m()V

    .line 2
    invoke-virtual {p0}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 3
    invoke-virtual {p0}, Landroid/webkit/WebView;->destroy()V

    return-void
.end method

.method public final getLogger()Lcom/inmobi/media/am;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/j70;->n1:Lcom/inmobi/media/am;

    return-object v0
.end method

.method public final getMPlacementType()B
    .locals 1

    .line 1
    iget-byte v0, p0, Lcom/inmobi/media/j70;->m1:B

    return v0
.end method

.method public getViewableAd()Lcom/inmobi/media/ql0;
    .locals 8

    .line 1
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getMViewableAd()Lcom/inmobi/media/ql0;

    move-result-object v0

    if-nez v0, :cond_0

    .line 2
    new-instance v1, Lcom/inmobi/media/sh;

    .line 3
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getImpressionType()B

    move-result v2

    .line 4
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getMCreativeType()Ljava/lang/String;

    move-result-object v3

    .line 5
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getMImpressionMinTimeViewed()I

    move-result v4

    .line 6
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getMImpressionMinPercentageViewed()I

    move-result v5

    .line 7
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getAdConfig()Lcom/inmobi/media/core/config/models/AdConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig;->getViewability()Lcom/inmobi/media/core/config/models/AdConfig$ViewabilityConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig$ViewabilityConfig;->getCompanionVisibilityMinPercentageViewed()I

    move-result v6

    .line 8
    iget-object v7, p0, Lcom/inmobi/media/j70;->n1:Lcom/inmobi/media/am;

    .line 9
    invoke-direct/range {v1 .. v7}, Lcom/inmobi/media/sh;-><init>(BLjava/lang/String;IIILcom/inmobi/media/am;)V

    .line 17
    new-instance v0, Lcom/inmobi/media/qm;

    .line 21
    iget-object v2, p0, Lcom/inmobi/media/j70;->n1:Lcom/inmobi/media/am;

    .line 22
    invoke-direct {v0, p0, p0, v1, v2}, Lcom/inmobi/media/qm;-><init>(Lcom/inmobi/media/j70;Lcom/inmobi/media/j70;Lcom/inmobi/media/sh;Lcom/inmobi/media/am;)V

    invoke-virtual {p0, v0}, Lcom/inmobi/media/b70;->setMViewableAd(Lcom/inmobi/media/ql0;)V

    .line 29
    :cond_0
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getMViewableAd()Lcom/inmobi/media/ql0;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-object v0
.end method

.method public final onAttachedToWindow()V
    .locals 3

    .line 1
    invoke-super {p0}, Lcom/inmobi/media/b70;->onAttachedToWindow()V

    .line 2
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getWebViewFactory()Lcom/inmobi/media/vm0;

    move-result-object v0

    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getRoute()Lcom/inmobi/media/c80;

    move-result-object v1

    .line 3
    iget-object v1, v1, Lcom/inmobi/media/c80;->a:Ljava/lang/String;

    .line 4
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 122
    iget-object v0, v0, Lcom/inmobi/media/vm0;->b:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/inmobi/media/b70;

    if-nez v0, :cond_1

    .line 123
    iget-object v0, p0, Lcom/inmobi/media/j70;->n1:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/inmobi/media/j70;->o1:Ljava/lang/String;

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "Not able to give show success as the source view is not present"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void

    .line 126
    :cond_1
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getRoute()Lcom/inmobi/media/c80;

    move-result-object v1

    .line 127
    iget-object v1, v1, Lcom/inmobi/media/c80;->b:Ljava/lang/String;

    .line 128
    invoke-virtual {p0, v0, v1}, Lcom/inmobi/media/b70;->c(Lcom/inmobi/media/b70;Ljava/lang/String;)V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 1
    .param p1, "widthMeasureSpec"    # I
    .param p2, "heightMeasureSpec"    # I

    const-string v0, "com.inmobi"

    const/4 v0, 0x1

    if-nez v0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, v0, v0}, Lcom/inmobi/media/j70;->setMeasuredDimension(II)V

    return-void

    :cond_0
    invoke-super {p0, p1, p2}, Lcom/inmobi/media/b70;->onMeasure(II)V

    return-void
.end method

.method public final p()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/j70;->n1:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/inmobi/media/j70;->o1:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "dismissCurrentViewContainer "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getMediaProcessor()Lcom/inmobi/media/jt;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 3
    iget-object v1, v0, Lcom/inmobi/media/jt;->c:Lcom/inmobi/media/ts;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lcom/inmobi/media/ts;->b()V

    :cond_1
    const/4 v1, 0x0

    .line 4
    iput-object v1, v0, Lcom/inmobi/media/jt;->c:Lcom/inmobi/media/ts;

    .line 5
    :cond_2
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getViewState()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Default"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 6
    const-string v0, "Hidden"

    invoke-virtual {p0, v0}, Lcom/inmobi/media/b70;->setAndUpdateViewState(Ljava/lang/String;)V

    :cond_3
    return-void
.end method

.method public final w()V
    .locals 0

    return-void
.end method
