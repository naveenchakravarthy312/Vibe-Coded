.class public final Lcom/inmobi/media/yj;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final a:Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerRequest;

.field public final b:Lcom/inmobi/media/l70;

.field public final c:Lcom/inmobi/media/am;

.field public final d:Lkotlinx/coroutines/CoroutineScope;

.field public final e:Lkotlinx/coroutines/CoroutineScope;

.field public f:Lkotlinx/coroutines/Job;

.field public final g:Ljava/lang/ref/WeakReference;

.field public h:Z

.field public final i:Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerConfig;

.field public final j:Lcom/inmobi/media/qi;

.field public k:Z

.field public l:Lcom/inmobi/media/t60;

.field public m:Lcom/inmobi/media/z60;

.field public n:Z

.field public o:Lcom/inmobi/media/pz;

.field public final p:Ljava/util/concurrent/atomic/AtomicReference;

.field public final q:S


# direct methods
.method public constructor <init>(Lcom/inmobi/media/b70;Lcom/inmobi/media/core/config/models/AdConfig$HybridNativeConfig;Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerRequest;Lcom/inmobi/media/z60;Lcom/inmobi/media/l70;Lcom/inmobi/media/am;)V
    .locals 7

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    iput-object p3, p0, Lcom/inmobi/media/yj;->a:Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerRequest;

    .line 6
    iput-object p5, p0, Lcom/inmobi/media/yj;->b:Lcom/inmobi/media/l70;

    .line 7
    iput-object p6, p0, Lcom/inmobi/media/yj;->c:Lcom/inmobi/media/am;

    .line 784
    sget-object p5, Lkotlinx/coroutines/CoroutineExceptionHandler;->Key:Lkotlinx/coroutines/CoroutineExceptionHandler$Key;

    new-instance v0, Lcom/inmobi/media/xj;

    invoke-direct {v0, p5, p0}, Lcom/inmobi/media/xj;-><init>(Lkotlinx/coroutines/CoroutineExceptionHandler$Key;Lcom/inmobi/media/yj;)V

    .line 785
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p5

    invoke-virtual {p5, v0}, Lkotlinx/coroutines/CoroutineDispatcher;->plus(Lkotlin/coroutines/CoroutineContext;)Lkotlin/coroutines/CoroutineContext;

    move-result-object p5

    invoke-static {p5}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v4

    iput-object v4, p0, Lcom/inmobi/media/yj;->d:Lkotlinx/coroutines/CoroutineScope;

    .line 789
    invoke-static {v4, v0}, Lcom/inmobi/media/kc;->a(Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineExceptionHandler;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object p5

    iput-object p5, p0, Lcom/inmobi/media/yj;->e:Lkotlinx/coroutines/CoroutineScope;

    .line 792
    new-instance p5, Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p5, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p5, p0, Lcom/inmobi/media/yj;->g:Ljava/lang/ref/WeakReference;

    .line 794
    invoke-virtual {p3}, Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerRequest;->getConfig()Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerConfig;

    move-result-object p5

    iput-object p5, p0, Lcom/inmobi/media/yj;->i:Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerConfig;

    .line 796
    new-instance v1, Lcom/inmobi/media/qi;

    .line 797
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-object v3, p2

    move-object v5, p3

    move-object v6, p6

    .line 798
    invoke-direct/range {v1 .. v6}, Lcom/inmobi/media/qi;-><init>(Landroid/content/Context;Lcom/inmobi/media/core/config/models/AdConfig$HybridNativeConfig;Lkotlinx/coroutines/CoroutineScope;Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerRequest;Lcom/inmobi/media/am;)V

    iput-object v1, p0, Lcom/inmobi/media/yj;->j:Lcom/inmobi/media/qi;

    .line 807
    iput-object p4, p0, Lcom/inmobi/media/yj;->m:Lcom/inmobi/media/z60;

    .line 813
    new-instance p1, Ljava/util/concurrent/atomic/AtomicReference;

    sget-object p2, Lcom/inmobi/media/vj;->a:Lcom/inmobi/media/vj;

    invoke-direct {p1, p2}, Ljava/util/concurrent/atomic/AtomicReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/inmobi/media/yj;->p:Ljava/util/concurrent/atomic/AtomicReference;

    const/16 p1, -0x3e5

    .line 815
    iput-short p1, p0, Lcom/inmobi/media/yj;->q:S

    return-void
.end method

.method public static synthetic a(Lcom/inmobi/media/yj;[Lcom/inmobi/media/vj;Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/vj;I)Z
    .locals 2

    and-int/lit8 v0, p5, 0x2

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    move-object p2, v1

    :cond_0
    and-int/lit8 v0, p5, 0x4

    if-eqz v0, :cond_1

    move-object p3, v1

    :cond_1
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_2

    move-object p4, v1

    .line 1
    :cond_2
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/inmobi/media/yj;->a([Lcom/inmobi/media/vj;Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/vj;)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public final a()V
    .locals 11

    .line 84
    iget-object v0, p0, Lcom/inmobi/media/yj;->p:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    sget-object v1, Lcom/inmobi/media/vj;->i:Lcom/inmobi/media/vj;

    if-ne v0, v1, :cond_0

    return-void

    .line 89
    :cond_0
    sget-object v0, Lcom/inmobi/media/ej;->a:[Lcom/inmobi/media/ej;

    .line 90
    const-string v0, "executeVideoPlayerActions"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lcom/inmobi/media/yj;->a(Lcom/inmobi/media/vj;Ljava/lang/String;Ljava/lang/String;)Z

    .line 91
    iget-object v0, p0, Lcom/inmobi/media/yj;->c:Lcom/inmobi/media/am;

    if-eqz v0, :cond_1

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v1, "HybridVideoPlayerHandler"

    const-string v3, "destroy video player"

    invoke-virtual {v0, v1, v3}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 92
    :cond_1
    iget-object v0, p0, Lcom/inmobi/media/yj;->j:Lcom/inmobi/media/qi;

    .line 93
    iget-object v1, v0, Lcom/inmobi/media/qi;->h:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v3, 0x1

    .line 94
    invoke-virtual {v1, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->getAndSet(Z)Z

    move-result v1

    if-eqz v1, :cond_2

    goto/16 :goto_2

    .line 95
    :cond_2
    iget-object v1, v0, Lcom/inmobi/media/qi;->b:Lcom/inmobi/media/am;

    if-eqz v1, :cond_3

    check-cast v1, Lcom/inmobi/media/bm;

    const-string v4, "HtmlMediaPlayer"

    const-string v5, "destroy called"

    invoke-virtual {v1, v4, v5}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 96
    :cond_3
    iget-object v1, v0, Lcom/inmobi/media/qi;->t:Lkotlinx/coroutines/Job;

    if-eqz v1, :cond_4

    invoke-static {v1, v2, v3, v2}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 97
    :cond_4
    iput-object v2, v0, Lcom/inmobi/media/qi;->t:Lkotlinx/coroutines/Job;

    .line 98
    sget-object v1, Lcom/inmobi/media/z10;->h:Lcom/inmobi/media/z10;

    .line 99
    iget-object v4, v0, Lcom/inmobi/media/qi;->j:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v4, v1}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 100
    iget-object v1, v0, Lcom/inmobi/media/qi;->g:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v4, 0x0

    invoke-virtual {v1, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 101
    iget-object v1, v0, Lcom/inmobi/media/qi;->i:Ljava/util/List;

    invoke-static {v1}, Lcom/inmobi/media/kc;->a(Ljava/util/List;)V

    .line 102
    iget-object v1, v0, Lcom/inmobi/media/qi;->x:Lcom/inmobi/media/vf;

    invoke-virtual {v1}, Lcom/inmobi/media/vf;->a()V

    .line 103
    iget-object v1, v0, Lcom/inmobi/media/qi;->f:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-nez v1, :cond_5

    goto :goto_0

    .line 104
    :cond_5
    iget-object v1, v0, Lcom/inmobi/media/qi;->f:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 273
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-static {v1, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 274
    iget-object v1, v0, Lcom/inmobi/media/qi;->n:Landroidx/media3/exoplayer/ExoPlayer;

    .line 275
    iget-object v4, v0, Lcom/inmobi/media/qi;->B:Lcom/inmobi/media/ii;

    .line 276
    invoke-interface {v1, v4}, Landroidx/media3/exoplayer/ExoPlayer;->removeListener(Landroidx/media3/common/Player$Listener;)V

    goto :goto_0

    .line 447
    :cond_6
    iget-object v5, v0, Lcom/inmobi/media/qi;->c:Lkotlinx/coroutines/CoroutineScope;

    new-instance v8, Lcom/inmobi/media/li;

    invoke-direct {v8, v2, v0}, Lcom/inmobi/media/li;-><init>(Lkotlin/coroutines/Continuation;Lcom/inmobi/media/qi;)V

    const/4 v9, 0x3

    const/4 v10, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v5 .. v10}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 448
    :goto_0
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-static {v1, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 449
    iget-object v1, v0, Lcom/inmobi/media/qi;->n:Landroidx/media3/exoplayer/ExoPlayer;

    .line 450
    invoke-static {v1}, Lcom/safedk/android/internal/partials/InMobiVideoBridge;->exoPlayer3Stop(Landroidx/media3/common/Player;)V

    .line 451
    iget-object v1, v0, Lcom/inmobi/media/qi;->n:Landroidx/media3/exoplayer/ExoPlayer;

    .line 452
    invoke-interface {v1}, Landroidx/media3/exoplayer/ExoPlayer;->clearMediaItems()V

    .line 453
    iget-object v1, v0, Lcom/inmobi/media/qi;->n:Landroidx/media3/exoplayer/ExoPlayer;

    .line 454
    invoke-static {v1}, Lcom/safedk/android/internal/partials/InMobiVideoBridge;->exoPlayer3Release(Landroidx/media3/common/Player;)V

    .line 455
    iget-object v1, v0, Lcom/inmobi/media/qi;->z:Lcom/inmobi/media/rj;

    .line 456
    invoke-virtual {v1}, Lcom/inmobi/media/rj;->a()V

    .line 457
    iget-object v1, v0, Lcom/inmobi/media/qi;->y:Lcom/inmobi/media/vi;

    .line 458
    iget-object v1, v1, Lcom/inmobi/media/vi;->d:Lcom/inmobi/media/f6;

    .line 459
    invoke-virtual {v1}, Lcom/inmobi/media/f6;->c()V

    goto :goto_1

    .line 460
    :cond_7
    iget-object v4, v0, Lcom/inmobi/media/qi;->c:Lkotlinx/coroutines/CoroutineScope;

    new-instance v7, Lcom/inmobi/media/ki;

    invoke-direct {v7, v2, v0}, Lcom/inmobi/media/ki;-><init>(Lkotlin/coroutines/Continuation;Lcom/inmobi/media/qi;)V

    const/4 v8, 0x3

    const/4 v9, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 461
    :goto_1
    iget-object v1, v0, Lcom/inmobi/media/qi;->l:Lcom/inmobi/media/aj;

    invoke-virtual {v1, v2}, Lcom/inmobi/media/aj;->setOnPositionChangeListener(Lcom/inmobi/media/rz;)V

    .line 462
    iget-object v1, v0, Lcom/inmobi/media/qi;->z:Lcom/inmobi/media/rj;

    .line 463
    iget-object v1, v1, Lcom/inmobi/media/rj;->d:Lcom/inmobi/media/si;

    .line 464
    iput-object v2, v1, Lcom/inmobi/media/si;->f:Lcom/inmobi/media/rz;

    .line 465
    iget-object v1, v1, Lcom/inmobi/media/si;->a:Lcom/inmobi/media/dd;

    invoke-virtual {v1, v2}, Lcom/inmobi/media/dd;->setOnPositionChangeListener(Lcom/inmobi/media/rz;)V

    .line 466
    iget-object v1, v0, Lcom/inmobi/media/qi;->l:Lcom/inmobi/media/aj;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 467
    iget-object v1, v0, Lcom/inmobi/media/qi;->p:Ljava/lang/ref/WeakReference;

    if-eqz v1, :cond_8

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    if-eqz v1, :cond_8

    iget-object v4, v0, Lcom/inmobi/media/qi;->l:Lcom/inmobi/media/aj;

    invoke-virtual {v1, v4}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 468
    :cond_8
    iget-object v1, v0, Lcom/inmobi/media/qi;->p:Ljava/lang/ref/WeakReference;

    if-eqz v1, :cond_9

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->clear()V

    .line 469
    :cond_9
    iget-object v1, v0, Lcom/inmobi/media/qi;->c:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {v1, v2, v3, v2}, Lkotlinx/coroutines/CoroutineScopeKt;->cancel$default(Lkotlinx/coroutines/CoroutineScope;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 470
    iget-object v0, v0, Lcom/inmobi/media/qi;->d:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {v0, v2, v3, v2}, Lkotlinx/coroutines/CoroutineScopeKt;->cancel$default(Lkotlinx/coroutines/CoroutineScope;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 471
    :goto_2
    iget-object v0, p0, Lcom/inmobi/media/yj;->j:Lcom/inmobi/media/qi;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 472
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 473
    iget-object v4, v0, Lcom/inmobi/media/qi;->n:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v4}, Landroidx/media3/exoplayer/ExoPlayer;->getDuration()J

    move-result-wide v4

    const-string v6, "totalDuration"

    invoke-virtual {v1, v6, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 474
    iget-object v4, v0, Lcom/inmobi/media/qi;->n:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v4}, Landroidx/media3/exoplayer/ExoPlayer;->getCurrentPosition()J

    move-result-wide v4

    const-string v6, "playbackTime"

    invoke-virtual {v1, v6, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 475
    iget-object v0, v0, Lcom/inmobi/media/qi;->n:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->getBufferedPosition()J

    move-result-wide v4

    const-string v0, "bufferTime"

    invoke-virtual {v1, v0, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 476
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 477
    iget-object v1, p0, Lcom/inmobi/media/yj;->b:Lcom/inmobi/media/l70;

    if-eqz v1, :cond_a

    .line 478
    invoke-virtual {v1}, Lcom/inmobi/media/l70;->a()Ljava/util/Map;

    move-result-object v1

    .line 479
    const-string v4, "payload"

    invoke-interface {v1, v4, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 480
    const-string v0, "VideoDestroyed"

    invoke-static {v0, v1}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    .line 481
    :cond_a
    iget-object v0, p0, Lcom/inmobi/media/yj;->m:Lcom/inmobi/media/z60;

    if-eqz v0, :cond_b

    .line 482
    sget-object v1, Lcom/inmobi/media/sj;->i:Lcom/inmobi/media/sj;

    .line 483
    iget-object v0, v0, Lcom/inmobi/media/z60;->a:Lcom/inmobi/media/b70;

    .line 484
    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/b70;->a(Lcom/inmobi/media/sj;Ljava/lang/Object;)V

    .line 485
    :cond_b
    iget-object v0, p0, Lcom/inmobi/media/yj;->f:Lkotlinx/coroutines/Job;

    if-eqz v0, :cond_c

    invoke-static {v0, v2, v3, v2}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 486
    :cond_c
    iput-object v2, p0, Lcom/inmobi/media/yj;->f:Lkotlinx/coroutines/Job;

    .line 487
    iput-object v2, p0, Lcom/inmobi/media/yj;->l:Lcom/inmobi/media/t60;

    return-void
.end method

.method public final a(Lcom/inmobi/media/bi0;)V
    .locals 11

    .line 488
    iget-object v0, p0, Lcom/inmobi/media/yj;->c:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "handleMediaEvent: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "HybridVideoPlayerHandler"

    invoke-virtual {v0, v2, v1}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 490
    :cond_0
    instance-of v0, p1, Lcom/inmobi/media/hj0;

    if-eqz v0, :cond_2

    .line 491
    iget-object v1, p0, Lcom/inmobi/media/yj;->m:Lcom/inmobi/media/z60;

    if-eqz v1, :cond_1

    .line 492
    sget-object v2, Lcom/inmobi/media/sj;->f:Lcom/inmobi/media/sj;

    .line 493
    sget-object v3, Lcom/inmobi/media/dj;->a:[Lcom/inmobi/media/dj;

    .line 494
    iget-object v1, v1, Lcom/inmobi/media/z60;->a:Lcom/inmobi/media/b70;

    .line 495
    const-string v3, "q1"

    invoke-virtual {v1, v2, v3}, Lcom/inmobi/media/b70;->a(Lcom/inmobi/media/sj;Ljava/lang/Object;)V

    :cond_1
    :goto_0
    move-object v5, p0

    goto/16 :goto_1

    .line 496
    :cond_2
    instance-of v1, p1, Lcom/inmobi/media/tk0;

    if-eqz v1, :cond_3

    .line 497
    iget-object v1, p0, Lcom/inmobi/media/yj;->m:Lcom/inmobi/media/z60;

    if-eqz v1, :cond_1

    .line 498
    sget-object v2, Lcom/inmobi/media/sj;->f:Lcom/inmobi/media/sj;

    .line 499
    sget-object v3, Lcom/inmobi/media/dj;->a:[Lcom/inmobi/media/dj;

    .line 500
    iget-object v1, v1, Lcom/inmobi/media/z60;->a:Lcom/inmobi/media/b70;

    .line 501
    const-string v3, "q2"

    invoke-virtual {v1, v2, v3}, Lcom/inmobi/media/b70;->a(Lcom/inmobi/media/sj;Ljava/lang/Object;)V

    goto :goto_0

    .line 502
    :cond_3
    instance-of v1, p1, Lcom/inmobi/media/cl0;

    if-eqz v1, :cond_4

    .line 503
    iget-object v1, p0, Lcom/inmobi/media/yj;->m:Lcom/inmobi/media/z60;

    if-eqz v1, :cond_1

    .line 504
    sget-object v2, Lcom/inmobi/media/sj;->f:Lcom/inmobi/media/sj;

    .line 505
    sget-object v3, Lcom/inmobi/media/dj;->a:[Lcom/inmobi/media/dj;

    .line 506
    iget-object v1, v1, Lcom/inmobi/media/z60;->a:Lcom/inmobi/media/b70;

    .line 507
    const-string v3, "q3"

    invoke-virtual {v1, v2, v3}, Lcom/inmobi/media/b70;->a(Lcom/inmobi/media/sj;Ljava/lang/Object;)V

    goto :goto_0

    .line 508
    :cond_4
    instance-of v1, p1, Lcom/inmobi/media/ij0;

    if-eqz v1, :cond_5

    .line 509
    iget-object v1, p0, Lcom/inmobi/media/yj;->m:Lcom/inmobi/media/z60;

    if-eqz v1, :cond_1

    .line 510
    sget-object v2, Lcom/inmobi/media/sj;->f:Lcom/inmobi/media/sj;

    .line 511
    sget-object v3, Lcom/inmobi/media/dj;->a:[Lcom/inmobi/media/dj;

    .line 512
    iget-object v1, v1, Lcom/inmobi/media/z60;->a:Lcom/inmobi/media/b70;

    .line 513
    const-string v3, "q4"

    invoke-virtual {v1, v2, v3}, Lcom/inmobi/media/b70;->a(Lcom/inmobi/media/sj;Ljava/lang/Object;)V

    goto :goto_0

    .line 514
    :cond_5
    instance-of v1, p1, Lcom/inmobi/media/zh0;

    const/4 v2, 0x0

    if-eqz v1, :cond_6

    .line 516
    sget-object v1, Lcom/inmobi/media/vj;->g:Lcom/inmobi/media/vj;

    .line 517
    invoke-virtual {p0, v1, v2, v2}, Lcom/inmobi/media/yj;->a(Lcom/inmobi/media/vj;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 518
    iget-object v1, p0, Lcom/inmobi/media/yj;->m:Lcom/inmobi/media/z60;

    if-eqz v1, :cond_1

    .line 519
    sget-object v3, Lcom/inmobi/media/sj;->c:Lcom/inmobi/media/sj;

    .line 520
    iget-object v1, v1, Lcom/inmobi/media/z60;->a:Lcom/inmobi/media/b70;

    .line 521
    invoke-virtual {v1, v3, v2}, Lcom/inmobi/media/b70;->a(Lcom/inmobi/media/sj;Ljava/lang/Object;)V

    goto :goto_0

    .line 522
    :cond_6
    instance-of v1, p1, Lcom/inmobi/media/kj;

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v1, :cond_9

    .line 525
    new-array v6, v4, [Lcom/inmobi/media/vj;

    sget-object v1, Lcom/inmobi/media/vj;->b:Lcom/inmobi/media/vj;

    aput-object v1, v6, v3

    .line 526
    sget-object v9, Lcom/inmobi/media/vj;->c:Lcom/inmobi/media/vj;

    const/4 v8, 0x0

    const/4 v10, 0x6

    const/4 v7, 0x0

    move-object v5, p0

    .line 527
    invoke-static/range {v5 .. v10}, Lcom/inmobi/media/yj;->a(Lcom/inmobi/media/yj;[Lcom/inmobi/media/vj;Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/vj;I)Z

    move-result v1

    if-eqz v1, :cond_17

    .line 532
    iget-object v1, v5, Lcom/inmobi/media/yj;->l:Lcom/inmobi/media/t60;

    if-eqz v1, :cond_8

    move-object v2, p1

    check-cast v2, Lcom/inmobi/media/kj;

    .line 533
    iget-object v2, v2, Lcom/inmobi/media/kj;->a:Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlaybackState;

    .line 534
    iget-object v3, v1, Lcom/inmobi/media/t60;->a:Lcom/inmobi/media/b70;

    .line 535
    iget-object v3, v3, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v3, :cond_7

    .line 536
    check-cast v3, Lcom/inmobi/media/bm;

    const-string v4, "HtmlVideoPlayer"

    const-string v6, "onVideoLoadSuccess"

    invoke-virtual {v3, v4, v6}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 537
    :cond_7
    iget-object v1, v1, Lcom/inmobi/media/t60;->a:Lcom/inmobi/media/b70;

    .line 538
    sget-object v3, Lcom/inmobi/media/sj;->b:Lcom/inmobi/media/sj;

    .line 539
    const-class v4, Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlaybackState;

    invoke-static {v2, v4}, Lcom/inmobi/media/to;->a(Ljava/lang/Object;Ljava/lang/Class;)Lorg/json/JSONObject;

    move-result-object v2

    .line 540
    invoke-virtual {v1, v3, v2}, Lcom/inmobi/media/b70;->a(Lcom/inmobi/media/sj;Ljava/lang/Object;)V

    .line 541
    :cond_8
    iget-boolean v1, v5, Lcom/inmobi/media/yj;->n:Z

    if-eqz v1, :cond_17

    .line 543
    iget-object v1, v5, Lcom/inmobi/media/yj;->j:Lcom/inmobi/media/qi;

    invoke-virtual {v1}, Lcom/inmobi/media/qi;->e()V

    goto/16 :goto_1

    :cond_9
    move-object v5, p0

    .line 548
    instance-of v1, p1, Lcom/inmobi/media/fj;

    if-eqz v1, :cond_a

    move v1, v3

    .line 551
    new-array v3, v4, [Lcom/inmobi/media/vj;

    sget-object v2, Lcom/inmobi/media/vj;->b:Lcom/inmobi/media/vj;

    aput-object v2, v3, v1

    .line 552
    sget-object v6, Lcom/inmobi/media/vj;->d:Lcom/inmobi/media/vj;

    const/4 v5, 0x0

    const/4 v7, 0x6

    const/4 v4, 0x0

    move-object v2, p0

    .line 553
    invoke-static/range {v2 .. v7}, Lcom/inmobi/media/yj;->a(Lcom/inmobi/media/yj;[Lcom/inmobi/media/vj;Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/vj;I)Z

    move-result v1

    move-object v5, v2

    if-eqz v1, :cond_17

    .line 558
    iget-object v1, v5, Lcom/inmobi/media/yj;->l:Lcom/inmobi/media/t60;

    if-eqz v1, :cond_17

    move-object v2, p1

    check-cast v2, Lcom/inmobi/media/fj;

    invoke-virtual {v1, v2}, Lcom/inmobi/media/t60;->a(Lcom/inmobi/media/fj;)V

    goto/16 :goto_1

    :cond_a
    move v1, v3

    .line 562
    instance-of v3, p1, Lcom/inmobi/media/ads/common/models/HtmlVideoPlaybackError;

    if-eqz v3, :cond_c

    .line 564
    sget-object v1, Lcom/inmobi/media/vj;->h:Lcom/inmobi/media/vj;

    .line 565
    invoke-virtual {p0, v1, v2, v2}, Lcom/inmobi/media/yj;->a(Lcom/inmobi/media/vj;Ljava/lang/String;Ljava/lang/String;)Z

    .line 566
    iget-object v1, v5, Lcom/inmobi/media/yj;->m:Lcom/inmobi/media/z60;

    if-eqz v1, :cond_17

    .line 567
    sget-object v2, Lcom/inmobi/media/sj;->b:Lcom/inmobi/media/sj;

    .line 568
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-static {p1, v2}, Lcom/inmobi/media/to;->a(Ljava/lang/Object;Ljava/lang/Class;)Lorg/json/JSONObject;

    move-result-object v2

    if-nez v2, :cond_b

    .line 569
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 570
    :cond_b
    iget-object v1, v1, Lcom/inmobi/media/z60;->a:Lcom/inmobi/media/b70;

    const-string v3, "VideoPlaybackError"

    invoke-virtual {v1, v2, v3}, Lcom/inmobi/media/b70;->a(Lorg/json/JSONObject;Ljava/lang/String;)V

    goto/16 :goto_1

    .line 571
    :cond_c
    instance-of v3, p1, Lcom/inmobi/media/zj0;

    if-eqz v3, :cond_d

    .line 573
    new-array v3, v4, [Lcom/inmobi/media/vj;

    sget-object v2, Lcom/inmobi/media/vj;->e:Lcom/inmobi/media/vj;

    aput-object v2, v3, v1

    .line 574
    sget-object v6, Lcom/inmobi/media/vj;->f:Lcom/inmobi/media/vj;

    const/4 v5, 0x0

    const/4 v7, 0x6

    const/4 v4, 0x0

    move-object v2, p0

    .line 575
    invoke-static/range {v2 .. v7}, Lcom/inmobi/media/yj;->a(Lcom/inmobi/media/yj;[Lcom/inmobi/media/vj;Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/vj;I)Z

    move-object v5, v2

    .line 579
    iget-object v1, v5, Lcom/inmobi/media/yj;->p:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v6, :cond_17

    .line 580
    iget-object v1, v5, Lcom/inmobi/media/yj;->m:Lcom/inmobi/media/z60;

    if-eqz v1, :cond_17

    .line 581
    sget-object v2, Lcom/inmobi/media/sj;->d:Lcom/inmobi/media/sj;

    .line 582
    iget-object v3, v5, Lcom/inmobi/media/yj;->j:Lcom/inmobi/media/qi;

    invoke-virtual {v3}, Lcom/inmobi/media/qi;->b()Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlaybackState;

    move-result-object v3

    .line 583
    const-class v4, Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlaybackState;

    invoke-static {v3, v4}, Lcom/inmobi/media/to;->a(Ljava/lang/Object;Ljava/lang/Class;)Lorg/json/JSONObject;

    move-result-object v3

    .line 584
    iget-object v1, v1, Lcom/inmobi/media/z60;->a:Lcom/inmobi/media/b70;

    .line 585
    invoke-virtual {v1, v2, v3}, Lcom/inmobi/media/b70;->a(Lcom/inmobi/media/sj;Ljava/lang/Object;)V

    goto/16 :goto_1

    .line 586
    :cond_d
    instance-of v3, p1, Lcom/inmobi/media/sk0;

    if-eqz v3, :cond_e

    const/4 v2, 0x3

    .line 590
    new-array v3, v2, [Lcom/inmobi/media/vj;

    sget-object v2, Lcom/inmobi/media/vj;->c:Lcom/inmobi/media/vj;

    aput-object v2, v3, v1

    sget-object v1, Lcom/inmobi/media/vj;->f:Lcom/inmobi/media/vj;

    aput-object v1, v3, v4

    sget-object v1, Lcom/inmobi/media/vj;->g:Lcom/inmobi/media/vj;

    const/4 v2, 0x2

    aput-object v1, v3, v2

    .line 591
    sget-object v6, Lcom/inmobi/media/vj;->e:Lcom/inmobi/media/vj;

    const/4 v5, 0x0

    const/4 v7, 0x6

    const/4 v4, 0x0

    move-object v2, p0

    .line 592
    invoke-static/range {v2 .. v7}, Lcom/inmobi/media/yj;->a(Lcom/inmobi/media/yj;[Lcom/inmobi/media/vj;Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/vj;I)Z

    move-object v5, v2

    .line 598
    iget-object v1, v5, Lcom/inmobi/media/yj;->p:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v6, :cond_17

    .line 599
    iget-object v1, v5, Lcom/inmobi/media/yj;->m:Lcom/inmobi/media/z60;

    if-eqz v1, :cond_17

    .line 600
    sget-object v2, Lcom/inmobi/media/sj;->d:Lcom/inmobi/media/sj;

    .line 601
    iget-object v3, v5, Lcom/inmobi/media/yj;->j:Lcom/inmobi/media/qi;

    invoke-virtual {v3}, Lcom/inmobi/media/qi;->b()Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlaybackState;

    move-result-object v3

    .line 602
    const-class v4, Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlaybackState;

    invoke-static {v3, v4}, Lcom/inmobi/media/to;->a(Ljava/lang/Object;Ljava/lang/Class;)Lorg/json/JSONObject;

    move-result-object v3

    .line 603
    iget-object v1, v1, Lcom/inmobi/media/z60;->a:Lcom/inmobi/media/b70;

    .line 604
    invoke-virtual {v1, v2, v3}, Lcom/inmobi/media/b70;->a(Lcom/inmobi/media/sj;Ljava/lang/Object;)V

    goto/16 :goto_1

    .line 605
    :cond_e
    instance-of v1, p1, Lcom/inmobi/media/vk0;

    if-eqz v1, :cond_f

    .line 606
    iget-object v1, v5, Lcom/inmobi/media/yj;->m:Lcom/inmobi/media/z60;

    if-eqz v1, :cond_17

    .line 607
    sget-object v2, Lcom/inmobi/media/sj;->f:Lcom/inmobi/media/sj;

    .line 608
    sget-object v3, Lcom/inmobi/media/dj;->a:[Lcom/inmobi/media/dj;

    .line 609
    iget-object v1, v1, Lcom/inmobi/media/z60;->a:Lcom/inmobi/media/b70;

    .line 610
    const-string v3, "q0"

    invoke-virtual {v1, v2, v3}, Lcom/inmobi/media/b70;->a(Lcom/inmobi/media/sj;Ljava/lang/Object;)V

    goto/16 :goto_1

    .line 611
    :cond_f
    instance-of v1, p1, Lcom/inmobi/media/oj;

    if-eqz v1, :cond_10

    .line 612
    move-object v1, p1

    check-cast v1, Lcom/inmobi/media/oj;

    .line 613
    iget-wide v2, v1, Lcom/inmobi/media/oj;->a:J

    long-to-float v2, v2

    const/high16 v3, 0x447a0000    # 1000.0f

    div-float/2addr v2, v3

    .line 614
    iget-wide v6, v1, Lcom/inmobi/media/oj;->b:J

    long-to-float v1, v6

    div-float/2addr v1, v3

    .line 615
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 616
    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    const-string v4, "time"

    invoke-virtual {v3, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 617
    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "duration"

    invoke-virtual {v3, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 619
    iget-object v1, v5, Lcom/inmobi/media/yj;->m:Lcom/inmobi/media/z60;

    if-eqz v1, :cond_17

    .line 620
    sget-object v2, Lcom/inmobi/media/sj;->e:Lcom/inmobi/media/sj;

    .line 621
    iget-object v1, v1, Lcom/inmobi/media/z60;->a:Lcom/inmobi/media/b70;

    .line 622
    invoke-virtual {v1, v2, v3}, Lcom/inmobi/media/b70;->a(Lcom/inmobi/media/sj;Ljava/lang/Object;)V

    goto/16 :goto_1

    .line 623
    :cond_10
    instance-of v1, p1, Lcom/inmobi/media/nj;

    if-eqz v1, :cond_12

    .line 624
    move-object v1, p1

    check-cast v1, Lcom/inmobi/media/nj;

    .line 625
    iget-object v1, v1, Lcom/inmobi/media/nj;->a:Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;

    .line 626
    const-class v2, Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;

    invoke-static {v1, v2}, Lcom/inmobi/media/to;->a(Ljava/lang/Object;Ljava/lang/Class;)Lorg/json/JSONObject;

    move-result-object v1

    .line 627
    iget-object v2, v5, Lcom/inmobi/media/yj;->m:Lcom/inmobi/media/z60;

    if-eqz v2, :cond_11

    .line 628
    sget-object v3, Lcom/inmobi/media/sj;->k:Lcom/inmobi/media/sj;

    .line 629
    iget-object v2, v2, Lcom/inmobi/media/z60;->a:Lcom/inmobi/media/b70;

    .line 630
    invoke-virtual {v2, v3, v1}, Lcom/inmobi/media/b70;->a(Lcom/inmobi/media/sj;Ljava/lang/Object;)V

    .line 631
    :cond_11
    iget-object v2, v5, Lcom/inmobi/media/yj;->m:Lcom/inmobi/media/z60;

    if-eqz v2, :cond_17

    .line 632
    sget-object v3, Lcom/inmobi/media/sj;->o:Lcom/inmobi/media/sj;

    .line 633
    iget-object v2, v2, Lcom/inmobi/media/z60;->a:Lcom/inmobi/media/b70;

    .line 634
    invoke-virtual {v2, v3, v1}, Lcom/inmobi/media/b70;->a(Lcom/inmobi/media/sj;Ljava/lang/Object;)V

    goto :goto_1

    .line 635
    :cond_12
    instance-of v1, p1, Lcom/inmobi/media/bj;

    if-eqz v1, :cond_13

    .line 636
    iget-object v1, v5, Lcom/inmobi/media/yj;->m:Lcom/inmobi/media/z60;

    if-eqz v1, :cond_17

    .line 637
    sget-object v2, Lcom/inmobi/media/sj;->n:Lcom/inmobi/media/sj;

    .line 638
    move-object v3, p1

    check-cast v3, Lcom/inmobi/media/bj;

    .line 639
    iget-object v3, v3, Lcom/inmobi/media/bj;->a:Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;

    .line 640
    const-class v4, Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;

    invoke-static {v3, v4}, Lcom/inmobi/media/to;->a(Ljava/lang/Object;Ljava/lang/Class;)Lorg/json/JSONObject;

    move-result-object v3

    .line 641
    iget-object v1, v1, Lcom/inmobi/media/z60;->a:Lcom/inmobi/media/b70;

    .line 642
    invoke-virtual {v1, v2, v3}, Lcom/inmobi/media/b70;->a(Lcom/inmobi/media/sj;Ljava/lang/Object;)V

    goto :goto_1

    .line 643
    :cond_13
    instance-of v1, p1, Lcom/inmobi/media/zi;

    if-eqz v1, :cond_14

    .line 644
    iget-object v1, v5, Lcom/inmobi/media/yj;->m:Lcom/inmobi/media/z60;

    if-eqz v1, :cond_17

    .line 645
    sget-object v3, Lcom/inmobi/media/sj;->l:Lcom/inmobi/media/sj;

    .line 646
    iget-object v1, v1, Lcom/inmobi/media/z60;->a:Lcom/inmobi/media/b70;

    .line 647
    invoke-virtual {v1, v3, v2}, Lcom/inmobi/media/b70;->a(Lcom/inmobi/media/sj;Ljava/lang/Object;)V

    goto :goto_1

    .line 648
    :cond_14
    instance-of v1, p1, Lcom/inmobi/media/lj;

    if-eqz v1, :cond_15

    .line 649
    iget-object v1, v5, Lcom/inmobi/media/yj;->m:Lcom/inmobi/media/z60;

    if-eqz v1, :cond_17

    .line 650
    sget-object v3, Lcom/inmobi/media/sj;->m:Lcom/inmobi/media/sj;

    .line 651
    iget-object v1, v1, Lcom/inmobi/media/z60;->a:Lcom/inmobi/media/b70;

    .line 652
    invoke-virtual {v1, v3, v2}, Lcom/inmobi/media/b70;->a(Lcom/inmobi/media/sj;Ljava/lang/Object;)V

    goto :goto_1

    .line 653
    :cond_15
    instance-of v1, p1, Lcom/inmobi/media/h6;

    if-eqz v1, :cond_16

    .line 654
    iget-object v1, v5, Lcom/inmobi/media/yj;->m:Lcom/inmobi/media/z60;

    if-eqz v1, :cond_17

    .line 655
    sget-object v2, Lcom/inmobi/media/sj;->d:Lcom/inmobi/media/sj;

    .line 656
    iget-object v3, v5, Lcom/inmobi/media/yj;->j:Lcom/inmobi/media/qi;

    invoke-virtual {v3}, Lcom/inmobi/media/qi;->b()Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlaybackState;

    move-result-object v3

    .line 657
    const-class v4, Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlaybackState;

    invoke-static {v3, v4}, Lcom/inmobi/media/to;->a(Ljava/lang/Object;Ljava/lang/Class;)Lorg/json/JSONObject;

    move-result-object v3

    .line 658
    iget-object v1, v1, Lcom/inmobi/media/z60;->a:Lcom/inmobi/media/b70;

    .line 659
    invoke-virtual {v1, v2, v3}, Lcom/inmobi/media/b70;->a(Lcom/inmobi/media/sj;Ljava/lang/Object;)V

    goto :goto_1

    .line 660
    :cond_16
    instance-of v1, p1, Lcom/inmobi/media/tj;

    if-eqz v1, :cond_17

    .line 661
    iget-object v1, v5, Lcom/inmobi/media/yj;->b:Lcom/inmobi/media/l70;

    if-eqz v1, :cond_17

    .line 662
    invoke-virtual {v1}, Lcom/inmobi/media/l70;->a()Ljava/util/Map;

    move-result-object v1

    .line 663
    const-string v2, "ViewStateOnParentAttached"

    invoke-static {v2, v1}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    :cond_17
    :goto_1
    if-nez v0, :cond_18

    .line 664
    instance-of v0, p1, Lcom/inmobi/media/tk0;

    if-nez v0, :cond_18

    .line 665
    instance-of v0, p1, Lcom/inmobi/media/cl0;

    if-nez v0, :cond_18

    .line 666
    instance-of v0, p1, Lcom/inmobi/media/zh0;

    if-nez v0, :cond_18

    .line 667
    instance-of v0, p1, Lcom/inmobi/media/vk0;

    if-nez v0, :cond_18

    .line 668
    instance-of v0, p1, Lcom/inmobi/media/zj0;

    if-nez v0, :cond_18

    .line 669
    instance-of v0, p1, Lcom/inmobi/media/sk0;

    if-nez v0, :cond_18

    .line 670
    instance-of v0, p1, Lcom/inmobi/media/ads/common/models/HtmlVideoPlaybackError;

    if-nez v0, :cond_18

    .line 671
    instance-of v0, p1, Lcom/inmobi/media/h6;

    if-eqz v0, :cond_19

    .line 672
    :cond_18
    iget-object v0, v5, Lcom/inmobi/media/yj;->o:Lcom/inmobi/media/pz;

    if-eqz v0, :cond_19

    .line 673
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 812
    iget-object v0, v0, Lcom/inmobi/media/pz;->e:Lcom/inmobi/media/px;

    if-eqz v0, :cond_19

    invoke-virtual {v0, p1}, Lcom/inmobi/media/q7;->a(Lcom/inmobi/media/bi0;)V

    :cond_19
    return-void
.end method

.method public final a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Short;Ljava/lang/String;)V
    .locals 3

    .line 46
    iget-object v0, p0, Lcom/inmobi/media/yj;->c:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Manager error ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "): "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "HybridVideoPlayerHandler"

    invoke-virtual {v0, v2, v1}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 47
    :cond_0
    sget-object v0, Lcom/inmobi/media/ej;->a:[Lcom/inmobi/media/ej;

    const-string v0, "unknown"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 48
    :cond_1
    new-instance v0, Lcom/inmobi/media/ads/common/models/HtmlVideoCommandError;

    invoke-direct {v0, p3, p2, p1, p4}, Lcom/inmobi/media/ads/common/models/HtmlVideoCommandError;-><init>(Ljava/lang/Short;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 54
    iget-object p1, p0, Lcom/inmobi/media/yj;->m:Lcom/inmobi/media/z60;

    if-eqz p1, :cond_3

    .line 55
    sget-object p2, Lcom/inmobi/media/sj;->b:Lcom/inmobi/media/sj;

    .line 56
    const-class p2, Lcom/inmobi/media/ads/common/models/HtmlVideoCommandError;

    invoke-static {v0, p2}, Lcom/inmobi/media/to;->a(Ljava/lang/Object;Ljava/lang/Class;)Lorg/json/JSONObject;

    move-result-object p2

    if-nez p2, :cond_2

    .line 57
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    .line 58
    :cond_2
    iget-object p1, p1, Lcom/inmobi/media/z60;->a:Lcom/inmobi/media/b70;

    const-string p3, "VideoCommandError"

    invoke-virtual {p1, p2, p3}, Lcom/inmobi/media/b70;->a(Lorg/json/JSONObject;Ljava/lang/String;)V

    :cond_3
    :goto_0
    return-void
.end method

.method public final a(Lcom/inmobi/media/vj;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 4

    .line 12
    iget-object v0, p0, Lcom/inmobi/media/yj;->p:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/inmobi/media/vj;

    const/4 v1, 0x1

    if-ne v0, p1, :cond_0

    return v1

    .line 14
    :cond_0
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 15
    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    packed-switch v2, :pswitch_data_0

    new-instance p1, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p1}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p1

    .line 23
    :pswitch_0
    sget-object v2, Lcom/inmobi/media/vj;->i:Lcom/inmobi/media/vj;

    if-ne p1, v2, :cond_1

    goto/16 :goto_1

    .line 24
    :pswitch_1
    sget-object v2, Lcom/inmobi/media/vj;->e:Lcom/inmobi/media/vj;

    if-eq p1, v2, :cond_4

    sget-object v2, Lcom/inmobi/media/vj;->i:Lcom/inmobi/media/vj;

    if-eq p1, v2, :cond_4

    sget-object v2, Lcom/inmobi/media/vj;->h:Lcom/inmobi/media/vj;

    if-ne p1, v2, :cond_1

    goto/16 :goto_1

    .line 25
    :pswitch_2
    sget-object v2, Lcom/inmobi/media/vj;->e:Lcom/inmobi/media/vj;

    if-eq p1, v2, :cond_4

    sget-object v2, Lcom/inmobi/media/vj;->i:Lcom/inmobi/media/vj;

    if-eq p1, v2, :cond_4

    sget-object v2, Lcom/inmobi/media/vj;->h:Lcom/inmobi/media/vj;

    if-ne p1, v2, :cond_1

    goto/16 :goto_1

    .line 26
    :pswitch_3
    sget-object v2, Lcom/inmobi/media/vj;->f:Lcom/inmobi/media/vj;

    if-eq p1, v2, :cond_4

    sget-object v2, Lcom/inmobi/media/vj;->g:Lcom/inmobi/media/vj;

    if-eq p1, v2, :cond_4

    sget-object v2, Lcom/inmobi/media/vj;->h:Lcom/inmobi/media/vj;

    if-eq p1, v2, :cond_4

    sget-object v2, Lcom/inmobi/media/vj;->i:Lcom/inmobi/media/vj;

    if-ne p1, v2, :cond_1

    goto :goto_1

    .line 27
    :pswitch_4
    sget-object v2, Lcom/inmobi/media/vj;->i:Lcom/inmobi/media/vj;

    if-ne p1, v2, :cond_1

    goto :goto_1

    .line 28
    :pswitch_5
    sget-object v2, Lcom/inmobi/media/vj;->e:Lcom/inmobi/media/vj;

    if-eq p1, v2, :cond_4

    sget-object v2, Lcom/inmobi/media/vj;->f:Lcom/inmobi/media/vj;

    if-eq p1, v2, :cond_4

    sget-object v2, Lcom/inmobi/media/vj;->i:Lcom/inmobi/media/vj;

    if-eq p1, v2, :cond_4

    sget-object v2, Lcom/inmobi/media/vj;->h:Lcom/inmobi/media/vj;

    if-ne p1, v2, :cond_1

    goto :goto_1

    .line 29
    :pswitch_6
    sget-object v2, Lcom/inmobi/media/vj;->c:Lcom/inmobi/media/vj;

    if-eq p1, v2, :cond_4

    sget-object v2, Lcom/inmobi/media/vj;->d:Lcom/inmobi/media/vj;

    if-eq p1, v2, :cond_4

    sget-object v2, Lcom/inmobi/media/vj;->h:Lcom/inmobi/media/vj;

    if-eq p1, v2, :cond_4

    sget-object v2, Lcom/inmobi/media/vj;->i:Lcom/inmobi/media/vj;

    if-ne p1, v2, :cond_1

    goto :goto_1

    .line 30
    :pswitch_7
    sget-object v2, Lcom/inmobi/media/vj;->b:Lcom/inmobi/media/vj;

    if-eq p1, v2, :cond_4

    sget-object v2, Lcom/inmobi/media/vj;->i:Lcom/inmobi/media/vj;

    if-ne p1, v2, :cond_1

    goto :goto_1

    :cond_1
    :pswitch_8
    if-eqz p2, :cond_3

    if-nez p3, :cond_2

    .line 34
    const-string v1, "state transition"

    goto :goto_0

    :cond_2
    move-object v1, p3

    :goto_0
    filled-new-array {v0, p1, v1}, [Ljava/lang/Object;

    move-result-object p1

    const/4 v0, 0x3

    .line 35
    invoke-static {p1, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Illegal state transition from %s to %s for %s"

    invoke-static {v0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const/16 v0, -0x3e5

    .line 40
    invoke-static {v0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v0

    invoke-virtual {p0, p2, p1, v0, p3}, Lcom/inmobi/media/yj;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Short;Ljava/lang/String;)V

    :cond_3
    const/4 p1, 0x0

    return p1

    .line 44
    :cond_4
    :goto_1
    iget-object p2, p0, Lcom/inmobi/media/yj;->c:Lcom/inmobi/media/am;

    if-eqz p2, :cond_5

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "State transition: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " -> "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " (cause="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, ")"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    check-cast p2, Lcom/inmobi/media/bm;

    const-string v0, "HybridVideoPlayerHandler"

    invoke-virtual {p2, v0, p3}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 45
    :cond_5
    iget-object p2, p0, Lcom/inmobi/media/yj;->p:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {p2, p1}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    return v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_8
    .end packed-switch
.end method

.method public final a(Z)Z
    .locals 9

    const/4 v0, 0x3

    .line 59
    new-array v2, v0, [Lcom/inmobi/media/vj;

    sget-object v0, Lcom/inmobi/media/vj;->c:Lcom/inmobi/media/vj;

    const/4 v7, 0x0

    aput-object v0, v2, v7

    sget-object v0, Lcom/inmobi/media/vj;->e:Lcom/inmobi/media/vj;

    const/4 v8, 0x1

    aput-object v0, v2, v8

    sget-object v0, Lcom/inmobi/media/vj;->f:Lcom/inmobi/media/vj;

    const/4 v1, 0x2

    aput-object v0, v2, v1

    .line 60
    sget-object v0, Lcom/inmobi/media/ej;->a:[Lcom/inmobi/media/ej;

    if-eqz p1, :cond_0

    .line 62
    const-string v0, "mute"

    goto :goto_0

    :cond_0
    const-string v0, "unmute"

    :goto_0
    move-object v4, v0

    const/4 v5, 0x0

    const/16 v6, 0x8

    .line 63
    const-string v3, "executeVideoPlayerActions"

    move-object v1, p0

    invoke-static/range {v1 .. v6}, Lcom/inmobi/media/yj;->a(Lcom/inmobi/media/yj;[Lcom/inmobi/media/vj;Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/vj;I)Z

    move-result v0

    if-nez v0, :cond_1

    return v7

    .line 73
    :cond_1
    iget-object v0, v1, Lcom/inmobi/media/yj;->j:Lcom/inmobi/media/qi;

    .line 74
    iget-object v2, v0, Lcom/inmobi/media/qi;->h:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 75
    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_1

    .line 79
    :cond_2
    iget-object v0, v0, Lcom/inmobi/media/qi;->y:Lcom/inmobi/media/vi;

    if-eqz p1, :cond_3

    .line 80
    invoke-virtual {v0}, Lcom/inmobi/media/vi;->a()V

    .line 81
    iget-object p1, v0, Lcom/inmobi/media/vi;->d:Lcom/inmobi/media/f6;

    invoke-virtual {p1}, Lcom/inmobi/media/f6;->a()V

    goto :goto_1

    .line 82
    :cond_3
    iget-object p1, v0, Lcom/inmobi/media/vi;->a:Lkotlinx/coroutines/CoroutineScope;

    .line 83
    new-instance v2, Lcom/inmobi/media/ui;

    const/4 v3, 0x0

    invoke-direct {v2, v0, v3}, Lcom/inmobi/media/ui;-><init>(Lcom/inmobi/media/vi;Lkotlin/coroutines/Continuation;)V

    invoke-static {p1, v2}, Lcom/inmobi/media/kc;->a(Lkotlinx/coroutines/CoroutineScope;Lkotlin/jvm/functions/Function2;)Lkotlinx/coroutines/Job;

    :goto_1
    return v8
.end method

.method public final a([Lcom/inmobi/media/vj;Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/vj;)Z
    .locals 14

    move-object/from16 v0, p2

    move-object/from16 v1, p3

    move-object/from16 v2, p4

    .line 2
    iget-object v3, p0, Lcom/inmobi/media/yj;->p:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/inmobi/media/vj;

    move-object v4, p1

    .line 3
    invoke-static {p1, v3}, Lkotlin/collections/ArraysKt;->contains([Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    const/4 v13, 0x0

    if-eqz v5, :cond_1

    const/4 v3, 0x1

    if-eqz v2, :cond_0

    .line 5
    invoke-virtual {p0, v2, v0, v1}, Lcom/inmobi/media/yj;->a(Lcom/inmobi/media/vj;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    move v13, v3

    :cond_0
    xor-int/lit8 v0, v13, 0x1

    return v0

    :cond_1
    if-eqz v0, :cond_2

    const/16 v11, 0x3f

    const/4 v12, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    .line 9
    invoke-static/range {v4 .. v12}, Lkotlin/collections/ArraysKt;->joinToString$default([Ljava/lang/Object;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 10
    filled-new-array {v3, v1, v2}, [Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x3

    invoke-static {v2, v3}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v2

    const-string v3, "Invalid state %s for %s. Allowed: %s"

    invoke-static {v3, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, -0x3e5

    .line 11
    invoke-static {v3}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v3

    invoke-virtual {p0, v0, v2, v3, v1}, Lcom/inmobi/media/yj;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Short;Ljava/lang/String;)V

    :cond_2
    return v13
.end method

.method public final b(Z)Z
    .locals 16

    move/from16 v0, p1

    const/4 v1, 0x4

    .line 1
    new-array v3, v1, [Lcom/inmobi/media/vj;

    sget-object v1, Lcom/inmobi/media/vj;->c:Lcom/inmobi/media/vj;

    const/4 v8, 0x0

    aput-object v1, v3, v8

    sget-object v1, Lcom/inmobi/media/vj;->e:Lcom/inmobi/media/vj;

    const/4 v9, 0x1

    aput-object v1, v3, v9

    sget-object v1, Lcom/inmobi/media/vj;->f:Lcom/inmobi/media/vj;

    const/4 v2, 0x2

    aput-object v1, v3, v2

    sget-object v1, Lcom/inmobi/media/vj;->g:Lcom/inmobi/media/vj;

    const/4 v2, 0x3

    aput-object v1, v3, v2

    .line 2
    sget-object v1, Lcom/inmobi/media/ej;->a:[Lcom/inmobi/media/ej;

    if-eqz v0, :cond_0

    .line 4
    const-string v1, "show"

    goto :goto_0

    :cond_0
    const-string v1, "hide"

    :goto_0
    move-object v5, v1

    const/4 v6, 0x0

    const/16 v7, 0x8

    .line 5
    const-string v4, "executeVideoPlayerActions"

    move-object/from16 v2, p0

    invoke-static/range {v2 .. v7}, Lcom/inmobi/media/yj;->a(Lcom/inmobi/media/yj;[Lcom/inmobi/media/vj;Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/vj;I)Z

    move-result v1

    if-nez v1, :cond_1

    return v8

    :cond_1
    move-object/from16 v2, p0

    .line 16
    iget-object v1, v2, Lcom/inmobi/media/yj;->j:Lcom/inmobi/media/qi;

    .line 17
    iget-object v3, v1, Lcom/inmobi/media/qi;->h:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 18
    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_3

    :cond_2
    if-eqz v0, :cond_3

    .line 19
    invoke-virtual {v1}, Lcom/inmobi/media/qi;->e()V

    goto :goto_1

    :cond_3
    invoke-virtual {v1}, Lcom/inmobi/media/qi;->f()V

    .line 245
    :goto_1
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 246
    iget-object v1, v1, Lcom/inmobi/media/qi;->l:Lcom/inmobi/media/aj;

    if-eqz v0, :cond_4

    goto :goto_2

    :cond_4
    const/16 v8, 0x8

    .line 247
    :goto_2
    invoke-virtual {v1, v8}, Landroid/view/View;->setVisibility(I)V

    goto :goto_3

    .line 474
    :cond_5
    iget-object v10, v1, Lcom/inmobi/media/qi;->c:Lkotlinx/coroutines/CoroutineScope;

    new-instance v13, Lcom/inmobi/media/ai;

    const/4 v3, 0x0

    invoke-direct {v13, v3, v1, v0}, Lcom/inmobi/media/ai;-><init>(Lkotlin/coroutines/Continuation;Lcom/inmobi/media/qi;Z)V

    const/4 v14, 0x3

    const/4 v15, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-static/range {v10 .. v15}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :goto_3
    return v9
.end method
