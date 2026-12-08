.class public final Lcom/inmobi/media/ot;
.super Lcom/inmobi/media/h;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lcom/inmobi/media/l50;
.implements Lcom/inmobi/media/mf0;
.implements Lcom/inmobi/media/cn0;
.implements Lcom/inmobi/media/ci0;


# instance fields
.field public volatile c:Lcom/inmobi/media/o90;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/u3;Lcom/inmobi/media/vt;)V
    .locals 1

    .line 1
    iget-object v0, p1, Lcom/inmobi/media/u3;->e:Lkotlinx/coroutines/CoroutineScope;

    .line 2
    invoke-direct {p0, v0}, Lcom/inmobi/media/h;-><init>(Lkotlinx/coroutines/CoroutineScope;)V

    .line 9
    new-instance v0, Lcom/inmobi/media/hu;

    invoke-direct {v0, p1, p2, p0}, Lcom/inmobi/media/hu;-><init>(Lcom/inmobi/media/u3;Lcom/inmobi/media/vt;Lcom/inmobi/media/ot;)V

    iput-object v0, p0, Lcom/inmobi/media/ot;->c:Lcom/inmobi/media/o90;

    return-void
.end method


# virtual methods
.method public final a()Lcom/inmobi/media/o90;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/ot;->c:Lcom/inmobi/media/o90;

    return-object v0
.end method

.method public final a(D)Ljava/lang/String;
    .locals 2

    .line 15
    iget-object v0, p0, Lcom/inmobi/media/ot;->c:Lcom/inmobi/media/o90;

    .line 16
    instance-of v1, v0, Lcom/inmobi/media/qv;

    if-eqz v1, :cond_0

    check-cast v0, Lcom/inmobi/media/qv;

    .line 17
    iget-object v0, v0, Lcom/inmobi/media/qv;->j:Lcom/inmobi/media/tt;

    goto :goto_0

    .line 18
    :cond_0
    instance-of v1, v0, Lcom/inmobi/media/dv;

    if-eqz v1, :cond_1

    check-cast v0, Lcom/inmobi/media/dv;

    .line 19
    iget-object v0, v0, Lcom/inmobi/media/dv;->h:Lcom/inmobi/media/tt;

    goto :goto_0

    .line 20
    :cond_1
    instance-of v1, v0, Lcom/inmobi/media/hx;

    if-eqz v1, :cond_2

    check-cast v0, Lcom/inmobi/media/hx;

    .line 21
    iget-object v0, v0, Lcom/inmobi/media/hx;->f:Lcom/inmobi/media/tt;

    goto :goto_0

    .line 22
    :cond_2
    instance-of v1, v0, Lcom/inmobi/media/mx;

    if-eqz v1, :cond_3

    check-cast v0, Lcom/inmobi/media/mx;

    .line 23
    iget-object v0, v0, Lcom/inmobi/media/mx;->a:Lcom/inmobi/media/tt;

    goto :goto_0

    :cond_3
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_5

    .line 24
    iget-object v0, v0, Lcom/inmobi/media/tt;->a:Lcom/inmobi/media/st;

    .line 25
    iget-object v0, v0, Lcom/inmobi/media/st;->a:Lcom/inmobi/media/e0;

    .line 26
    invoke-static {v0, p1, p2}, Lcom/inmobi/media/bn0;->a(Lcom/inmobi/media/e0;D)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_4

    goto :goto_1

    :cond_4
    return-object p1

    .line 27
    :cond_5
    :goto_1
    const-string p1, "Ad not ready for Win/Loss notification. AdUnit must be inflated first."

    return-object p1
.end method

.method public final a(ID)Ljava/lang/String;
    .locals 2

    .line 2
    iget-object v0, p0, Lcom/inmobi/media/ot;->c:Lcom/inmobi/media/o90;

    .line 3
    instance-of v1, v0, Lcom/inmobi/media/qv;

    if-eqz v1, :cond_0

    check-cast v0, Lcom/inmobi/media/qv;

    .line 4
    iget-object v0, v0, Lcom/inmobi/media/qv;->j:Lcom/inmobi/media/tt;

    goto :goto_0

    .line 5
    :cond_0
    instance-of v1, v0, Lcom/inmobi/media/dv;

    if-eqz v1, :cond_1

    check-cast v0, Lcom/inmobi/media/dv;

    .line 6
    iget-object v0, v0, Lcom/inmobi/media/dv;->h:Lcom/inmobi/media/tt;

    goto :goto_0

    .line 7
    :cond_1
    instance-of v1, v0, Lcom/inmobi/media/hx;

    if-eqz v1, :cond_2

    check-cast v0, Lcom/inmobi/media/hx;

    .line 8
    iget-object v0, v0, Lcom/inmobi/media/hx;->f:Lcom/inmobi/media/tt;

    goto :goto_0

    .line 9
    :cond_2
    instance-of v1, v0, Lcom/inmobi/media/mx;

    if-eqz v1, :cond_3

    check-cast v0, Lcom/inmobi/media/mx;

    .line 10
    iget-object v0, v0, Lcom/inmobi/media/mx;->a:Lcom/inmobi/media/tt;

    goto :goto_0

    :cond_3
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_5

    .line 11
    iget-object v0, v0, Lcom/inmobi/media/tt;->a:Lcom/inmobi/media/st;

    .line 12
    iget-object v0, v0, Lcom/inmobi/media/st;->a:Lcom/inmobi/media/e0;

    .line 13
    invoke-static {v0, p1, p2, p3}, Lcom/inmobi/media/bn0;->a(Lcom/inmobi/media/e0;ID)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_4

    goto :goto_1

    :cond_4
    return-object p1

    .line 14
    :cond_5
    :goto_1
    const-string p1, "Ad not ready for Win/Loss notification. AdUnit must be inflated first."

    return-object p1
.end method

.method public final a(Lcom/inmobi/media/ads/nativeAd/InMobiNativeViewData;)V
    .locals 2

    .line 30
    iget-object v0, p0, Lcom/inmobi/media/ot;->c:Lcom/inmobi/media/o90;

    .line 31
    instance-of v1, v0, Lcom/inmobi/media/l50;

    if-eqz v1, :cond_0

    check-cast v0, Lcom/inmobi/media/l50;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    invoke-interface {v0, p1}, Lcom/inmobi/media/l50;->a(Lcom/inmobi/media/ads/nativeAd/InMobiNativeViewData;)V

    :cond_1
    return-void
.end method

.method public final a(Lcom/inmobi/media/o90;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 32
    iput-object p1, p0, Lcom/inmobi/media/ot;->c:Lcom/inmobi/media/o90;

    return-void
.end method

.method public final a(Z)V
    .locals 2

    .line 28
    iget-object v0, p0, Lcom/inmobi/media/ot;->c:Lcom/inmobi/media/o90;

    .line 29
    instance-of v1, v0, Lcom/inmobi/media/ci0;

    if-eqz v1, :cond_0

    check-cast v0, Lcom/inmobi/media/ci0;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    invoke-interface {v0, p1}, Lcom/inmobi/media/ci0;->a(Z)V

    :cond_1
    return-void
.end method

.method public final b()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/ot;->c:Lcom/inmobi/media/o90;

    .line 2
    instance-of v1, v0, Lcom/inmobi/media/ci0;

    if-eqz v1, :cond_0

    check-cast v0, Lcom/inmobi/media/ci0;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    invoke-interface {v0}, Lcom/inmobi/media/ci0;->b()V

    :cond_1
    return-void
.end method

.method public final e()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/ot;->c:Lcom/inmobi/media/o90;

    .line 2
    instance-of v1, v0, Lcom/inmobi/media/ci0;

    if-eqz v1, :cond_0

    check-cast v0, Lcom/inmobi/media/ci0;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    invoke-interface {v0}, Lcom/inmobi/media/ci0;->e()V

    :cond_1
    return-void
.end method

.method public final f()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/ot;->c:Lcom/inmobi/media/o90;

    .line 2
    instance-of v1, v0, Lcom/inmobi/media/mf0;

    if-eqz v1, :cond_0

    check-cast v0, Lcom/inmobi/media/mf0;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    invoke-interface {v0}, Lcom/inmobi/media/mf0;->f()V

    :cond_1
    return-void
.end method

.method public final h()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/ot;->c:Lcom/inmobi/media/o90;

    .line 2
    instance-of v1, v0, Lcom/inmobi/media/ci0;

    if-eqz v1, :cond_0

    check-cast v0, Lcom/inmobi/media/ci0;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    invoke-interface {v0}, Lcom/inmobi/media/ci0;->h()V

    :cond_1
    return-void
.end method

.method public final i()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/ot;->c:Lcom/inmobi/media/o90;

    .line 2
    instance-of v1, v0, Lcom/inmobi/media/ci0;

    if-eqz v1, :cond_0

    check-cast v0, Lcom/inmobi/media/ci0;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    invoke-interface {v0}, Lcom/inmobi/media/ci0;->i()V

    :cond_1
    return-void
.end method
