.class public final Lcom/inmobi/media/qk;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final a:Ljava/util/ArrayList;

.field public final b:Ljava/lang/ref/WeakReference;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/rk;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/inmobi/media/qk;->a:Ljava/util/ArrayList;

    .line 8
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/inmobi/media/qk;->b:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 9

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/qk;->b:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/inmobi/media/rk;

    if-eqz v0, :cond_6

    .line 2
    iget-object v1, v0, Lcom/inmobi/media/rk;->b:Ljava/util/WeakHashMap;

    .line 3
    invoke-virtual {v1}, Ljava/util/WeakHashMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/inmobi/media/pk;

    .line 4
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "inside for "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 5
    iget-wide v4, v2, Lcom/inmobi/media/pk;->d:J

    .line 6
    iget v6, v2, Lcom/inmobi/media/pk;->c:I

    .line 7
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v7

    sub-long/2addr v7, v4

    int-to-long v4, v6

    cmp-long v4, v7, v4

    if-ltz v4, :cond_0

    .line 8
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "hasRequiredTimeElapsed "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 9
    iget-object v2, v0, Lcom/inmobi/media/rk;->h:Lcom/inmobi/media/qh;

    .line 10
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 11
    instance-of v4, v3, Lcom/inmobi/media/b70;

    if-eqz v4, :cond_2

    .line 12
    iget-object v2, v2, Lcom/inmobi/media/qh;->a:Lcom/inmobi/media/sh;

    .line 13
    iget-object v2, v2, Lcom/inmobi/media/sh;->f:Lcom/inmobi/media/am;

    if-eqz v2, :cond_1

    .line 14
    check-cast v2, Lcom/inmobi/media/bm;

    const-string v4, "HtmlAdTracker"

    const-string v5, "fireImpression"

    invoke-virtual {v2, v4, v5}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 15
    :cond_1
    move-object v2, v3

    check-cast v2, Lcom/inmobi/media/b70;

    invoke-virtual {v2}, Lcom/inmobi/media/b70;->w()V

    .line 16
    :cond_2
    iget-object v2, p0, Lcom/inmobi/media/qk;->a:Ljava/util/ArrayList;

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 19
    :cond_3
    iget-object v1, p0, Lcom/inmobi/media/qk;->a:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    move v4, v3

    :goto_1
    if-ge v4, v2, :cond_4

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    check-cast v5, Landroid/view/View;

    .line 20
    invoke-virtual {v0, v5}, Lcom/inmobi/media/rk;->a(Landroid/view/View;)V

    goto :goto_1

    .line 22
    :cond_4
    iget-object v1, p0, Lcom/inmobi/media/qk;->a:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 23
    iget-object v1, v0, Lcom/inmobi/media/rk;->b:Ljava/util/WeakHashMap;

    .line 24
    invoke-virtual {v1}, Ljava/util/WeakHashMap;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_6

    .line 25
    iget-object v1, v0, Lcom/inmobi/media/rk;->e:Landroid/os/Handler;

    invoke-virtual {v1, v3}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v1

    if-eqz v1, :cond_5

    goto :goto_2

    .line 28
    :cond_5
    iget-object v1, v0, Lcom/inmobi/media/rk;->e:Landroid/os/Handler;

    iget-object v2, v0, Lcom/inmobi/media/rk;->f:Lcom/inmobi/media/qk;

    iget-wide v3, v0, Lcom/inmobi/media/rk;->g:J

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_6
    :goto_2
    return-void
.end method
