.class public final Lcom/inmobi/media/rk;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final a:Ljava/util/WeakHashMap;

.field public final b:Ljava/util/WeakHashMap;

.field public final c:Lcom/inmobi/media/wi;

.field public final d:Ljava/lang/String;

.field public final e:Landroid/os/Handler;

.field public final f:Lcom/inmobi/media/qk;

.field public final g:J

.field public final h:Lcom/inmobi/media/qh;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/core/config/models/AdConfig$ViewabilityConfig;Lcom/inmobi/media/wi;Lcom/inmobi/media/qh;)V
    .locals 4

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    .line 2
    new-instance v1, Ljava/util/WeakHashMap;

    invoke-direct {v1}, Ljava/util/WeakHashMap;-><init>()V

    .line 4
    new-instance v2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    iput-object v0, p0, Lcom/inmobi/media/rk;->a:Ljava/util/WeakHashMap;

    .line 9
    iput-object v1, p0, Lcom/inmobi/media/rk;->b:Ljava/util/WeakHashMap;

    .line 11
    iput-object p2, p0, Lcom/inmobi/media/rk;->c:Lcom/inmobi/media/wi;

    .line 17
    const-string v0, "rk"

    iput-object v0, p0, Lcom/inmobi/media/rk;->d:Ljava/lang/String;

    .line 29
    invoke-virtual {p1}, Lcom/inmobi/media/core/config/models/AdConfig$ViewabilityConfig;->getImpressionPollIntervalMillis()I

    move-result p1

    int-to-long v0, p1

    iput-wide v0, p0, Lcom/inmobi/media/rk;->g:J

    .line 36
    new-instance p1, Lcom/inmobi/media/ok;

    invoke-direct {p1, p0}, Lcom/inmobi/media/ok;-><init>(Lcom/inmobi/media/rk;)V

    .line 37
    iget-object v0, p2, Lcom/inmobi/media/dm0;->d:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v1, "VisibilityTracker"

    const-string v3, "setVisibilityTrackerListener logger"

    invoke-virtual {v0, v1, v3}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 38
    :cond_0
    iput-object p1, p2, Lcom/inmobi/media/dm0;->h:Lcom/inmobi/media/am0;

    .line 39
    iput-object v2, p0, Lcom/inmobi/media/rk;->e:Landroid/os/Handler;

    .line 40
    new-instance p1, Lcom/inmobi/media/qk;

    invoke-direct {p1, p0}, Lcom/inmobi/media/qk;-><init>(Lcom/inmobi/media/rk;)V

    iput-object p1, p0, Lcom/inmobi/media/rk;->f:Lcom/inmobi/media/qk;

    .line 41
    iput-object p3, p0, Lcom/inmobi/media/rk;->h:Lcom/inmobi/media/qh;

    return-void
.end method


# virtual methods
.method public final a(Landroid/view/View;)V
    .locals 1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/rk;->a:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p1}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    iget-object v0, p0, Lcom/inmobi/media/rk;->b:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p1}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3
    iget-object v0, p0, Lcom/inmobi/media/rk;->c:Lcom/inmobi/media/wi;

    invoke-virtual {v0, p1}, Lcom/inmobi/media/dm0;->a(Landroid/view/View;)V

    return-void
.end method
