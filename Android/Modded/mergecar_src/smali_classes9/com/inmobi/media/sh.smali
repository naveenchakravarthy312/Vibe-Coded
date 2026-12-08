.class public final Lcom/inmobi/media/sh;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# static fields
.field public static final k:Lcom/inmobi/media/ph;


# instance fields
.field public final a:B

.field public final b:Ljava/lang/String;

.field public final c:I

.field public final d:I

.field public final e:I

.field public final f:Lcom/inmobi/media/am;

.field public g:Lcom/inmobi/media/rk;

.field public h:Lcom/inmobi/media/wi;

.field public final i:Ljava/util/LinkedHashMap;

.field public final j:Lcom/inmobi/media/qh;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lcom/inmobi/media/ph;

    invoke-direct {v0}, Lcom/inmobi/media/ph;-><init>()V

    sput-object v0, Lcom/inmobi/media/sh;->k:Lcom/inmobi/media/ph;

    return-void
.end method

.method public constructor <init>(BLjava/lang/String;IIILcom/inmobi/media/am;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-byte p1, p0, Lcom/inmobi/media/sh;->a:B

    .line 3
    iput-object p2, p0, Lcom/inmobi/media/sh;->b:Ljava/lang/String;

    .line 4
    iput p3, p0, Lcom/inmobi/media/sh;->c:I

    .line 5
    iput p4, p0, Lcom/inmobi/media/sh;->d:I

    .line 6
    iput p5, p0, Lcom/inmobi/media/sh;->e:I

    .line 7
    iput-object p6, p0, Lcom/inmobi/media/sh;->f:Lcom/inmobi/media/am;

    .line 12
    new-instance p1, Ljava/util/LinkedHashMap;

    invoke-direct {p1}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object p1, p0, Lcom/inmobi/media/sh;->i:Ljava/util/LinkedHashMap;

    .line 175
    new-instance p1, Lcom/inmobi/media/qh;

    invoke-direct {p1, p0}, Lcom/inmobi/media/qh;-><init>(Lcom/inmobi/media/sh;)V

    iput-object p1, p0, Lcom/inmobi/media/sh;->j:Lcom/inmobi/media/qh;

    return-void
.end method


# virtual methods
.method public final a(BLcom/inmobi/media/core/config/models/AdConfig$ViewabilityConfig;)Lcom/inmobi/media/rk;
    .locals 5

    .line 213
    iget-object v0, p0, Lcom/inmobi/media/sh;->g:Lcom/inmobi/media/rk;

    if-nez v0, :cond_2

    .line 215
    iget-object v0, p0, Lcom/inmobi/media/sh;->f:Lcom/inmobi/media/am;

    const-string v1, "HtmlAdTracker"

    if-eqz v0, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "creating Visibility Tracker for "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 216
    :cond_0
    new-instance v0, Lcom/inmobi/media/wi;

    .line 220
    iget-object v2, p0, Lcom/inmobi/media/sh;->f:Lcom/inmobi/media/am;

    .line 221
    invoke-direct {v0, p2, p1, v2}, Lcom/inmobi/media/wi;-><init>(Lcom/inmobi/media/core/config/models/AdConfig$ViewabilityConfig;BLcom/inmobi/media/am;)V

    .line 227
    iget-object v2, p0, Lcom/inmobi/media/sh;->f:Lcom/inmobi/media/am;

    if-eqz v2, :cond_1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "creating Impression Tracker for "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast v2, Lcom/inmobi/media/bm;

    invoke-virtual {v2, v1, p1}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 229
    :cond_1
    new-instance p1, Lcom/inmobi/media/rk;

    iget-object v1, p0, Lcom/inmobi/media/sh;->j:Lcom/inmobi/media/qh;

    invoke-direct {p1, p2, v0, v1}, Lcom/inmobi/media/rk;-><init>(Lcom/inmobi/media/core/config/models/AdConfig$ViewabilityConfig;Lcom/inmobi/media/wi;Lcom/inmobi/media/qh;)V

    .line 230
    iput-object p1, p0, Lcom/inmobi/media/sh;->g:Lcom/inmobi/media/rk;

    return-object p1

    :cond_2
    return-object v0
.end method

.method public final a()V
    .locals 6

    .line 61
    iget-object v0, p0, Lcom/inmobi/media/sh;->f:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v1, "HtmlAdTracker"

    const-string v2, "onActivityStarted"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 62
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/sh;->g:Lcom/inmobi/media/rk;

    if-eqz v0, :cond_3

    .line 63
    iget-object v1, v0, Lcom/inmobi/media/rk;->d:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 64
    iget-object v1, v0, Lcom/inmobi/media/rk;->a:Ljava/util/WeakHashMap;

    invoke-virtual {v1}, Ljava/util/WeakHashMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/inmobi/media/pk;

    .line 65
    iget-object v4, v0, Lcom/inmobi/media/rk;->c:Lcom/inmobi/media/wi;

    .line 66
    iget-object v5, v2, Lcom/inmobi/media/pk;->a:Landroid/view/View;

    .line 67
    iget v2, v2, Lcom/inmobi/media/pk;->b:I

    .line 68
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 69
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 206
    invoke-virtual {v4, v3, v3, v5, v2}, Lcom/inmobi/media/dm0;->a(Landroid/view/View;Landroid/view/View;Landroid/view/View;I)V

    goto :goto_0

    .line 207
    :cond_1
    iget-object v1, v0, Lcom/inmobi/media/rk;->e:Landroid/os/Handler;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_1

    .line 210
    :cond_2
    iget-object v1, v0, Lcom/inmobi/media/rk;->e:Landroid/os/Handler;

    iget-object v2, v0, Lcom/inmobi/media/rk;->f:Lcom/inmobi/media/qk;

    iget-wide v3, v0, Lcom/inmobi/media/rk;->g:J

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 211
    :goto_1
    iget-object v0, v0, Lcom/inmobi/media/rk;->c:Lcom/inmobi/media/wi;

    invoke-virtual {v0}, Lcom/inmobi/media/dm0;->f()V

    .line 212
    :cond_3
    iget-object v0, p0, Lcom/inmobi/media/sh;->h:Lcom/inmobi/media/wi;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lcom/inmobi/media/dm0;->f()V

    :cond_4
    return-void
.end method

.method public final a(Landroid/view/View;)V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/sh;->f:Lcom/inmobi/media/am;

    const-string v1, "HtmlAdTracker"

    if-eqz v0, :cond_0

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "stopTrackingForImpression"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/sh;->b:Ljava/lang/String;

    const-string v2, "video"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/inmobi/media/sh;->b:Ljava/lang/String;

    const-string v2, "audio"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 6
    :cond_1
    iget-object v0, p0, Lcom/inmobi/media/sh;->g:Lcom/inmobi/media/rk;

    if-eqz v0, :cond_4

    .line 7
    iget-object v2, v0, Lcom/inmobi/media/rk;->a:Ljava/util/WeakHashMap;

    invoke-virtual {v2, p1}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 8
    iget-object v2, v0, Lcom/inmobi/media/rk;->b:Ljava/util/WeakHashMap;

    invoke-virtual {v2, p1}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    iget-object v2, v0, Lcom/inmobi/media/rk;->c:Lcom/inmobi/media/wi;

    invoke-virtual {v2, p1}, Lcom/inmobi/media/dm0;->a(Landroid/view/View;)V

    .line 10
    iget-object p1, v0, Lcom/inmobi/media/rk;->a:Ljava/util/WeakHashMap;

    invoke-virtual {p1}, Ljava/util/WeakHashMap;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 11
    iget-object p1, p0, Lcom/inmobi/media/sh;->f:Lcom/inmobi/media/am;

    if-eqz p1, :cond_2

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v0, "Impression tracker is free, removing it"

    invoke-virtual {p1, v1, v0}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 12
    :cond_2
    iget-object p1, p0, Lcom/inmobi/media/sh;->g:Lcom/inmobi/media/rk;

    if-eqz p1, :cond_3

    .line 13
    iget-object v0, p1, Lcom/inmobi/media/rk;->a:Ljava/util/WeakHashMap;

    invoke-virtual {v0}, Ljava/util/WeakHashMap;->clear()V

    .line 14
    iget-object v0, p1, Lcom/inmobi/media/rk;->b:Ljava/util/WeakHashMap;

    invoke-virtual {v0}, Ljava/util/WeakHashMap;->clear()V

    .line 15
    iget-object v0, p1, Lcom/inmobi/media/rk;->c:Lcom/inmobi/media/wi;

    invoke-virtual {v0}, Lcom/inmobi/media/dm0;->a()V

    .line 16
    iget-object v0, p1, Lcom/inmobi/media/rk;->e:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 17
    iget-object p1, p1, Lcom/inmobi/media/rk;->c:Lcom/inmobi/media/wi;

    invoke-virtual {p1}, Lcom/inmobi/media/dm0;->b()V

    :cond_3
    const/4 p1, 0x0

    .line 18
    iput-object p1, p0, Lcom/inmobi/media/sh;->g:Lcom/inmobi/media/rk;

    :cond_4
    :goto_0
    return-void
.end method

.method public final a(Landroid/view/View;Landroid/view/View;Lcom/inmobi/media/wl0;Lcom/inmobi/media/core/config/models/AdConfig$ViewabilityConfig;Z)V
    .locals 5

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 19
    iget-object v0, p0, Lcom/inmobi/media/sh;->f:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v1, "HtmlAdTracker"

    const-string v2, "startTrackingForVisibility"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 20
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/sh;->h:Lcom/inmobi/media/wi;

    if-nez v0, :cond_2

    .line 35
    iget-object v0, p0, Lcom/inmobi/media/sh;->f:Lcom/inmobi/media/am;

    if-eqz p5, :cond_1

    .line 36
    new-instance v1, Lcom/inmobi/media/oa;

    invoke-direct {v1, p4, v0}, Lcom/inmobi/media/oa;-><init>(Lcom/inmobi/media/core/config/models/AdConfig$ViewabilityConfig;Lcom/inmobi/media/am;)V

    goto :goto_0

    .line 43
    :cond_1
    new-instance v1, Lcom/inmobi/media/wi;

    const/4 v2, 0x1

    invoke-direct {v1, p4, v2, v0}, Lcom/inmobi/media/wi;-><init>(Lcom/inmobi/media/core/config/models/AdConfig$ViewabilityConfig;BLcom/inmobi/media/am;)V

    :goto_0
    move-object v0, v1

    .line 50
    iput-object v0, p0, Lcom/inmobi/media/sh;->h:Lcom/inmobi/media/wi;

    .line 52
    :cond_2
    new-instance v1, Lcom/inmobi/media/rh;

    invoke-direct {v1, p0}, Lcom/inmobi/media/rh;-><init>(Lcom/inmobi/media/sh;)V

    .line 53
    iget-object v2, v0, Lcom/inmobi/media/dm0;->d:Lcom/inmobi/media/am;

    if-eqz v2, :cond_3

    check-cast v2, Lcom/inmobi/media/bm;

    const-string v3, "VisibilityTracker"

    const-string v4, "setVisibilityTrackerListener logger"

    invoke-virtual {v2, v3, v4}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 54
    :cond_3
    iput-object v1, v0, Lcom/inmobi/media/dm0;->h:Lcom/inmobi/media/am0;

    .line 55
    iget-object v1, p0, Lcom/inmobi/media/sh;->i:Ljava/util/LinkedHashMap;

    invoke-interface {v1, p1, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p5, :cond_4

    .line 57
    invoke-virtual {p4}, Lcom/inmobi/media/core/config/models/AdConfig$ViewabilityConfig;->getCompanionVisibilityMinPercentageViewed()I

    move-result p3

    goto :goto_1

    .line 59
    :cond_4
    iget p3, p0, Lcom/inmobi/media/sh;->e:I

    .line 60
    :goto_1
    invoke-virtual {v0, p1, p1, p2, p3}, Lcom/inmobi/media/dm0;->a(Landroid/view/View;Landroid/view/View;Landroid/view/View;I)V

    return-void
.end method

.method public final b()V
    .locals 3

    .line 9
    iget-object v0, p0, Lcom/inmobi/media/sh;->f:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v1, "HtmlAdTracker"

    const-string v2, "onActivityStopped"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 10
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/sh;->g:Lcom/inmobi/media/rk;

    if-eqz v0, :cond_1

    .line 11
    iget-object v1, v0, Lcom/inmobi/media/rk;->d:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 12
    iget-object v1, v0, Lcom/inmobi/media/rk;->c:Lcom/inmobi/media/wi;

    invoke-virtual {v1}, Lcom/inmobi/media/dm0;->a()V

    .line 13
    iget-object v1, v0, Lcom/inmobi/media/rk;->e:Landroid/os/Handler;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 14
    iget-object v0, v0, Lcom/inmobi/media/rk;->b:Ljava/util/WeakHashMap;

    invoke-virtual {v0}, Ljava/util/WeakHashMap;->clear()V

    .line 15
    :cond_1
    iget-object v0, p0, Lcom/inmobi/media/sh;->h:Lcom/inmobi/media/wi;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/inmobi/media/dm0;->e()V

    :cond_2
    return-void
.end method

.method public final b(Landroid/view/View;)V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/sh;->f:Lcom/inmobi/media/am;

    const-string v1, "HtmlAdTracker"

    if-eqz v0, :cond_0

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "stopTrackingForVisibility"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/sh;->h:Lcom/inmobi/media/wi;

    if-eqz v0, :cond_3

    .line 3
    invoke-virtual {v0, p1}, Lcom/inmobi/media/dm0;->a(Landroid/view/View;)V

    .line 4
    iget-object v0, v0, Lcom/inmobi/media/dm0;->a:Ljava/util/WeakHashMap;

    invoke-virtual {v0}, Ljava/util/WeakHashMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 5
    iget-object v0, p0, Lcom/inmobi/media/sh;->f:Lcom/inmobi/media/am;

    if-eqz v0, :cond_1

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "Visibility tracker is free, removing it"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 6
    :cond_1
    iget-object v0, p0, Lcom/inmobi/media/sh;->h:Lcom/inmobi/media/wi;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/inmobi/media/dm0;->b()V

    :cond_2
    const/4 v0, 0x0

    .line 7
    iput-object v0, p0, Lcom/inmobi/media/sh;->h:Lcom/inmobi/media/wi;

    .line 8
    :cond_3
    iget-object v0, p0, Lcom/inmobi/media/sh;->i:Ljava/util/LinkedHashMap;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
