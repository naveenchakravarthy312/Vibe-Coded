.class public final Lcom/inmobi/media/qm;
.super Lcom/inmobi/media/ql0;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final d:Lcom/inmobi/media/j70;

.field public final e:Lcom/inmobi/media/sh;

.field public final f:Lcom/inmobi/media/am;

.field public final g:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/j70;Lcom/inmobi/media/j70;Lcom/inmobi/media/sh;Lcom/inmobi/media/am;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/inmobi/media/ql0;-><init>(Lcom/inmobi/media/b70;)V

    .line 2
    iput-object p2, p0, Lcom/inmobi/media/qm;->d:Lcom/inmobi/media/j70;

    .line 3
    iput-object p3, p0, Lcom/inmobi/media/qm;->e:Lcom/inmobi/media/sh;

    .line 4
    iput-object p4, p0, Lcom/inmobi/media/qm;->f:Lcom/inmobi/media/am;

    .line 6
    const-string p1, "qm"

    iput-object p1, p0, Lcom/inmobi/media/qm;->g:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 3

    .line 41
    iget-object v0, p0, Lcom/inmobi/media/qm;->f:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/inmobi/media/qm;->g:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "destroy"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 42
    :cond_0
    invoke-virtual {p0}, Lcom/inmobi/media/ql0;->b()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 43
    iget-object v0, p0, Lcom/inmobi/media/qm;->f:Lcom/inmobi/media/am;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/inmobi/media/qm;->g:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "stopTrackingForVisibility"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 44
    :cond_1
    iget-object v0, p0, Lcom/inmobi/media/qm;->e:Lcom/inmobi/media/sh;

    invoke-virtual {p0}, Lcom/inmobi/media/ql0;->b()Landroid/view/View;

    move-result-object v1

    if-nez v1, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {v0, v1}, Lcom/inmobi/media/sh;->b(Landroid/view/View;)V

    .line 45
    :cond_3
    :goto_0
    invoke-super {p0}, Lcom/inmobi/media/ql0;->a()V

    return-void
.end method

.method public final a(Landroid/content/Context;B)V
    .locals 4

    const-string p1, "UnHandled sate ( "

    .line 18
    iget-object v0, p0, Lcom/inmobi/media/qm;->f:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/inmobi/media/qm;->g:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onActivityStateChanged - state - "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    if-nez p2, :cond_1

    .line 21
    :try_start_0
    iget-object p1, p0, Lcom/inmobi/media/qm;->e:Lcom/inmobi/media/sh;

    invoke-virtual {p1}, Lcom/inmobi/media/sh;->a()V

    return-void

    :catch_0
    move-exception p1

    goto :goto_0

    :cond_1
    const/4 v0, 0x1

    if-ne p2, v0, :cond_2

    .line 22
    iget-object p1, p0, Lcom/inmobi/media/qm;->e:Lcom/inmobi/media/sh;

    invoke-virtual {p1}, Lcom/inmobi/media/sh;->b()V

    return-void

    :cond_2
    const/4 v0, 0x2

    if-ne p2, v0, :cond_6

    .line 23
    iget-object p1, p0, Lcom/inmobi/media/qm;->e:Lcom/inmobi/media/sh;

    .line 24
    iget-object p2, p1, Lcom/inmobi/media/sh;->f:Lcom/inmobi/media/am;

    if-eqz p2, :cond_3

    .line 25
    const-string v0, "HtmlAdTracker"

    const-string v1, "onActivityDestroyed"

    check-cast p2, Lcom/inmobi/media/bm;

    invoke-virtual {p2, v0, v1}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 26
    :cond_3
    iget-object p2, p1, Lcom/inmobi/media/sh;->g:Lcom/inmobi/media/rk;

    if-eqz p2, :cond_4

    .line 27
    iget-object v0, p2, Lcom/inmobi/media/rk;->a:Ljava/util/WeakHashMap;

    invoke-virtual {v0}, Ljava/util/WeakHashMap;->clear()V

    .line 28
    iget-object v0, p2, Lcom/inmobi/media/rk;->b:Ljava/util/WeakHashMap;

    invoke-virtual {v0}, Ljava/util/WeakHashMap;->clear()V

    .line 29
    iget-object v0, p2, Lcom/inmobi/media/rk;->c:Lcom/inmobi/media/wi;

    invoke-virtual {v0}, Lcom/inmobi/media/dm0;->a()V

    .line 30
    iget-object v0, p2, Lcom/inmobi/media/rk;->e:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 31
    iget-object p2, p2, Lcom/inmobi/media/rk;->c:Lcom/inmobi/media/wi;

    invoke-virtual {p2}, Lcom/inmobi/media/dm0;->b()V

    :cond_4
    const/4 p2, 0x0

    .line 32
    iput-object p2, p1, Lcom/inmobi/media/sh;->g:Lcom/inmobi/media/rk;

    .line 33
    iget-object v0, p1, Lcom/inmobi/media/sh;->h:Lcom/inmobi/media/wi;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Lcom/inmobi/media/dm0;->b()V

    .line 34
    :cond_5
    iput-object p2, p1, Lcom/inmobi/media/sh;->h:Lcom/inmobi/media/wi;

    return-void

    .line 35
    :cond_6
    iget-object v0, p0, Lcom/inmobi/media/qm;->g:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " ) received in onActivityStateChanged()"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 38
    :goto_0
    iget-object p2, p0, Lcom/inmobi/media/qm;->f:Lcom/inmobi/media/am;

    if-eqz p2, :cond_7

    iget-object v0, p0, Lcom/inmobi/media/qm;->g:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Exception in onActivityStateChanged with message : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast p2, Lcom/inmobi/media/bm;

    invoke-virtual {p2, v0, v1}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 39
    :cond_7
    sget-object p2, Lcom/inmobi/media/cn;->a:Lkotlin/Lazy;

    .line 40
    invoke-static {p1}, Lcom/inmobi/media/wl;->a(Ljava/lang/Exception;)V

    return-void
.end method

.method public final a(Landroid/view/View;)V
    .locals 1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 16
    iget-object v0, p0, Lcom/inmobi/media/qm;->d:Lcom/inmobi/media/j70;

    invoke-virtual {v0}, Lcom/inmobi/media/b70;->getFriendlyViews()Ljava/util/Map;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/iab/omid/library/inmobi/adsession/FriendlyObstructionPurpose;

    .line 17
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/qm;->d:Lcom/inmobi/media/j70;

    invoke-virtual {v0}, Lcom/inmobi/media/b70;->getExposureTracker()Lcom/inmobi/media/a1;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1}, Lcom/inmobi/media/a1;->b(Landroid/view/View;)V

    :cond_1
    return-void
.end method

.method public final a(Landroid/view/View;Lcom/iab/omid/library/inmobi/adsession/FriendlyObstructionPurpose;)V
    .locals 4

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 13
    iget-object v0, p0, Lcom/inmobi/media/qm;->f:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/inmobi/media/qm;->g:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "addFriendlyView - childView: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", obstructionCode: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 14
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/qm;->d:Lcom/inmobi/media/j70;

    invoke-virtual {v0}, Lcom/inmobi/media/b70;->getFriendlyViews()Ljava/util/Map;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/iab/omid/library/inmobi/adsession/FriendlyObstructionPurpose;

    .line 15
    :cond_1
    iget-object p2, p0, Lcom/inmobi/media/qm;->d:Lcom/inmobi/media/j70;

    invoke-virtual {p2}, Lcom/inmobi/media/b70;->getExposureTracker()Lcom/inmobi/media/a1;

    move-result-object p2

    if-eqz p2, :cond_2

    invoke-virtual {p2, p1}, Lcom/inmobi/media/a1;->a(Landroid/view/View;)V

    :cond_2
    return-void
.end method

.method public final a(Ljava/util/Map;)V
    .locals 8

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/qm;->f:Lcom/inmobi/media/am;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-object v2, p0, Lcom/inmobi/media/qm;->g:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz p1, :cond_0

    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    goto :goto_0

    :cond_0
    move-object v3, v1

    :goto_0
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "startTrackingForImpression with "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " friendly views"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v2, v3}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_1
    iget-object v0, p0, Lcom/inmobi/media/qm;->d:Lcom/inmobi/media/j70;

    invoke-virtual {v0, p1}, Lcom/inmobi/media/b70;->setFriendlyViews(Ljava/util/Map;)V

    .line 3
    iget-object p1, p0, Lcom/inmobi/media/qm;->f:Lcom/inmobi/media/am;

    if-eqz p1, :cond_2

    iget-object v0, p0, Lcom/inmobi/media/qm;->g:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v2, "startTrackingVisibility"

    invoke-virtual {p1, v0, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 4
    :cond_2
    iget-object p1, p0, Lcom/inmobi/media/ql0;->a:Lcom/inmobi/media/b70;

    .line 5
    instance-of v0, p1, Lcom/inmobi/media/j70;

    if-eqz v0, :cond_3

    move-object v1, p1

    check-cast v1, Lcom/inmobi/media/j70;

    :cond_3
    if-nez v1, :cond_4

    goto :goto_1

    .line 6
    :cond_4
    iget-object v2, p0, Lcom/inmobi/media/qm;->e:Lcom/inmobi/media/sh;

    .line 7
    invoke-virtual {p0}, Lcom/inmobi/media/ql0;->b()Landroid/view/View;

    move-result-object v3

    if-nez v3, :cond_5

    goto :goto_1

    .line 8
    :cond_5
    invoke-virtual {p0}, Lcom/inmobi/media/ql0;->b()Landroid/view/View;

    move-result-object v4

    if-nez v4, :cond_6

    :goto_1
    return-void

    .line 9
    :cond_6
    invoke-virtual {v1}, Lcom/inmobi/media/b70;->getVISIBILITY_CHANGE_LISTENER()Lcom/inmobi/media/wl0;

    move-result-object v5

    .line 10
    iget-object p1, p0, Lcom/inmobi/media/ql0;->c:Lcom/inmobi/media/core/config/models/AdConfig;

    .line 11
    invoke-virtual {p1}, Lcom/inmobi/media/core/config/models/AdConfig;->getViewability()Lcom/inmobi/media/core/config/models/AdConfig$ViewabilityConfig;

    move-result-object v6

    const/4 v7, 0x1

    .line 12
    invoke-virtual/range {v2 .. v7}, Lcom/inmobi/media/sh;->a(Landroid/view/View;Landroid/view/View;Lcom/inmobi/media/wl0;Lcom/inmobi/media/core/config/models/AdConfig$ViewabilityConfig;Z)V

    return-void
.end method

.method public final c()Landroid/view/View;
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/qm;->d:Lcom/inmobi/media/j70;

    .line 2
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v1, p0, Lcom/inmobi/media/ql0;->b:Ljava/lang/ref/WeakReference;

    .line 3
    iget-object v0, p0, Lcom/inmobi/media/qm;->d:Lcom/inmobi/media/j70;

    return-object v0
.end method

.method public final e()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/qm;->f:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/inmobi/media/qm;->g:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "stopTrackingForImpression"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/qm;->f:Lcom/inmobi/media/am;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/inmobi/media/qm;->g:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "stopTrackingForVisibility"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 3
    :cond_1
    iget-object v0, p0, Lcom/inmobi/media/qm;->e:Lcom/inmobi/media/sh;

    invoke-virtual {p0}, Lcom/inmobi/media/ql0;->b()Landroid/view/View;

    move-result-object v1

    if-nez v1, :cond_2

    return-void

    :cond_2
    invoke-virtual {v0, v1}, Lcom/inmobi/media/sh;->b(Landroid/view/View;)V

    return-void
.end method
