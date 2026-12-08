.class public final Lcom/inmobi/media/dv;
.super Lcom/inmobi/media/f0;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lcom/inmobi/media/l50;
.implements Lcom/inmobi/media/o90;
.implements Lcom/inmobi/media/p0;
.implements Lcom/inmobi/media/g;


# instance fields
.field public final b:Lcom/inmobi/media/tt;

.field public final c:Lcom/inmobi/media/e0;

.field public final d:Lcom/inmobi/media/y3;

.field public final e:Lcom/inmobi/media/ot;

.field public final f:Lcom/inmobi/media/qw;

.field public final g:Lcom/inmobi/media/e0;

.field public final h:Lcom/inmobi/media/tt;

.field public final i:Lcom/inmobi/media/vt;

.field public final j:Lcom/inmobi/media/ot;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/qw;Lcom/inmobi/media/e0;Lcom/inmobi/media/tt;Lcom/inmobi/media/y3;Lcom/inmobi/media/vt;Lcom/inmobi/media/ot;)V
    .locals 0

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0, p2}, Lcom/inmobi/media/f0;-><init>(Lcom/inmobi/media/e0;)V

    .line 2
    iput-object p3, p0, Lcom/inmobi/media/dv;->b:Lcom/inmobi/media/tt;

    .line 3
    iput-object p2, p0, Lcom/inmobi/media/dv;->c:Lcom/inmobi/media/e0;

    .line 4
    iput-object p4, p0, Lcom/inmobi/media/dv;->d:Lcom/inmobi/media/y3;

    .line 5
    iput-object p6, p0, Lcom/inmobi/media/dv;->e:Lcom/inmobi/media/ot;

    .line 6
    iput-object p1, p0, Lcom/inmobi/media/dv;->f:Lcom/inmobi/media/qw;

    .line 7
    iput-object p2, p0, Lcom/inmobi/media/dv;->g:Lcom/inmobi/media/e0;

    .line 8
    iput-object p3, p0, Lcom/inmobi/media/dv;->h:Lcom/inmobi/media/tt;

    .line 10
    iput-object p5, p0, Lcom/inmobi/media/dv;->i:Lcom/inmobi/media/vt;

    .line 11
    iput-object p6, p0, Lcom/inmobi/media/dv;->j:Lcom/inmobi/media/ot;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 9

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/f0;->a:Lcom/inmobi/media/e0;

    .line 2
    iget-object v0, v0, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 3
    iget-object v0, v0, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_0

    .line 4
    const-string v1, "AUM-NativeLoadedState"

    const-string v2, "Initialize Called - ad ready for display"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 5
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/f0;->a:Lcom/inmobi/media/e0;

    .line 6
    iget-object v0, v0, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 7
    iget-object v0, v0, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_1

    .line 8
    const-string v1, "AUM-LoadedState"

    const-string v2, "Initialize Called"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 9
    :cond_1
    iget-object v0, p0, Lcom/inmobi/media/dv;->d:Lcom/inmobi/media/y3;

    invoke-virtual {v0}, Lcom/inmobi/media/y3;->e()V

    .line 10
    iget-object v0, p0, Lcom/inmobi/media/f0;->a:Lcom/inmobi/media/e0;

    .line 11
    iget-object v0, v0, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 12
    iget-object v0, v0, Lcom/inmobi/media/u3;->d:Lcom/inmobi/media/i1;

    .line 13
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 14
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/inmobi/media/i1;->g:J

    .line 15
    sget-object v3, Lcom/inmobi/media/nm;->g:Lkotlinx/coroutines/CoroutineScope;

    .line 16
    new-instance v6, Lcom/inmobi/media/cv;

    const/4 v0, 0x0

    invoke-direct {v6, p0, v0}, Lcom/inmobi/media/cv;-><init>(Lcom/inmobi/media/dv;Lkotlin/coroutines/Continuation;)V

    const/4 v7, 0x3

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final a(Lcom/inmobi/media/ads/nativeAd/InMobiNativeViewData;)V
    .locals 3

    .line 17
    iget-object v0, p0, Lcom/inmobi/media/f0;->a:Lcom/inmobi/media/e0;

    .line 18
    iget-object v0, v0, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 19
    iget-object v0, v0, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_0

    .line 20
    const-string v1, "AUM-NativeLoadedState"

    const-string v2, "registerViewForTracking - delegating to ad unit"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 21
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/dv;->h:Lcom/inmobi/media/tt;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 22
    iget-object v0, v0, Lcom/inmobi/media/tt;->b:Lcom/inmobi/media/xt;

    invoke-virtual {v0, p1}, Lcom/inmobi/media/xt;->a(Lcom/inmobi/media/ads/nativeAd/InMobiNativeViewData;)V

    return-void
.end method

.method public final c()V
    .locals 0

    return-void
.end method

.method public final d()V
    .locals 5

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/f0;->a:Lcom/inmobi/media/e0;

    .line 2
    iget-object v0, v0, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 3
    iget-object v0, v0, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_0

    .line 4
    const-string v1, "AUM-LoadedState"

    const-string v2, "onAdDisplayed"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 5
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/f0;->a:Lcom/inmobi/media/e0;

    .line 6
    iget-object v0, v0, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 7
    iget-object v0, v0, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_1

    .line 8
    const-string v1, "AUM-NativeLoadedState"

    const-string v2, "transitionToRenderedState - ad is being displayed"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 9
    :cond_1
    new-instance v0, Lcom/inmobi/media/hx;

    .line 10
    iget-object v1, p0, Lcom/inmobi/media/dv;->h:Lcom/inmobi/media/tt;

    .line 11
    iget-object v2, p0, Lcom/inmobi/media/dv;->g:Lcom/inmobi/media/e0;

    .line 12
    iget-object v3, p0, Lcom/inmobi/media/dv;->i:Lcom/inmobi/media/vt;

    .line 13
    iget-object v4, p0, Lcom/inmobi/media/dv;->j:Lcom/inmobi/media/ot;

    .line 14
    invoke-direct {v0, v1, v2, v3, v4}, Lcom/inmobi/media/hx;-><init>(Lcom/inmobi/media/tt;Lcom/inmobi/media/e0;Lcom/inmobi/ads/controllers/PublisherCallbacks;Lcom/inmobi/media/r90;)V

    .line 20
    iget-object v1, p0, Lcom/inmobi/media/dv;->j:Lcom/inmobi/media/ot;

    invoke-virtual {v1, v0, p0}, Lcom/inmobi/media/r90;->a(Lcom/inmobi/media/o90;Lcom/inmobi/media/o90;)V

    return-void
.end method

.method public final j()V
    .locals 5

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/f0;->a:Lcom/inmobi/media/e0;

    .line 2
    iget-object v0, v0, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 3
    iget-object v0, v0, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_0

    .line 4
    const-string v1, "AUM-LoadedState"

    const-string v2, "onDestroy"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 5
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/dv;->e:Lcom/inmobi/media/ot;

    new-instance v1, Lcom/inmobi/media/nd;

    iget-object v2, p0, Lcom/inmobi/media/dv;->b:Lcom/inmobi/media/tt;

    iget-object v3, p0, Lcom/inmobi/media/dv;->d:Lcom/inmobi/media/y3;

    iget-object v4, p0, Lcom/inmobi/media/dv;->c:Lcom/inmobi/media/e0;

    invoke-direct {v1, v2, v3, v4}, Lcom/inmobi/media/nd;-><init>(Lcom/inmobi/media/tt;Lcom/inmobi/media/y3;Lcom/inmobi/media/zj;)V

    invoke-virtual {v0, v1, p0}, Lcom/inmobi/media/r90;->a(Lcom/inmobi/media/o90;Lcom/inmobi/media/o90;)V

    return-void
.end method
