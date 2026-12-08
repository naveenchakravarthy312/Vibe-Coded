.class public final Lcom/inmobi/media/qi;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final A:Lcom/inmobi/media/oi;

.field public final B:Lcom/inmobi/media/ii;

.field public final C:Lkotlinx/coroutines/flow/MutableSharedFlow;

.field public final a:Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerRequest;

.field public final b:Lcom/inmobi/media/am;

.field public final c:Lkotlinx/coroutines/CoroutineScope;

.field public final d:Lkotlinx/coroutines/CoroutineScope;

.field public final e:Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerConfig;

.field public final f:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public final g:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public final h:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public final i:Ljava/util/List;

.field public final j:Ljava/util/concurrent/atomic/AtomicReference;

.field public final k:Lkotlinx/coroutines/flow/MutableSharedFlow;

.field public final l:Lcom/inmobi/media/aj;

.field public final m:Landroid/widget/ProgressBar;

.field public final n:Landroidx/media3/exoplayer/ExoPlayer;

.field public o:Ljava/lang/String;

.field public p:Ljava/lang/ref/WeakReference;

.field public final q:Ljava/util/List;

.field public r:Lcom/inmobi/media/z10;

.field public s:J

.field public t:Lkotlinx/coroutines/Job;

.field public u:Lcom/inmobi/media/jj0;

.field public v:Lcom/inmobi/media/jj0;

.field public final w:Lcom/inmobi/media/d8;

.field public final x:Lcom/inmobi/media/vf;

.field public final y:Lcom/inmobi/media/vi;

.field public final z:Lcom/inmobi/media/rj;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/inmobi/media/core/config/models/AdConfig$HybridNativeConfig;Lkotlinx/coroutines/CoroutineScope;Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerRequest;Lcom/inmobi/media/am;)V
    .locals 9

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    iput-object p4, p0, Lcom/inmobi/media/qi;->a:Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerRequest;

    .line 6
    iput-object p5, p0, Lcom/inmobi/media/qi;->b:Lcom/inmobi/media/am;

    .line 654
    sget-object v0, Lkotlinx/coroutines/CoroutineExceptionHandler;->Key:Lkotlinx/coroutines/CoroutineExceptionHandler$Key;

    new-instance v1, Lcom/inmobi/media/ni;

    invoke-direct {v1, v0, p0}, Lcom/inmobi/media/ni;-><init>(Lkotlinx/coroutines/CoroutineExceptionHandler$Key;Lcom/inmobi/media/qi;)V

    .line 655
    invoke-static {p3, v1}, Lcom/inmobi/media/kc;->a(Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineExceptionHandler;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    iput-object v0, p0, Lcom/inmobi/media/qi;->c:Lkotlinx/coroutines/CoroutineScope;

    .line 658
    invoke-static {p3}, Lcom/inmobi/media/kc;->a(Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    iput-object v3, p0, Lcom/inmobi/media/qi;->d:Lkotlinx/coroutines/CoroutineScope;

    .line 676
    invoke-virtual {p4}, Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerRequest;->getConfig()Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerConfig;

    move-result-object p3

    iput-object p3, p0, Lcom/inmobi/media/qi;->e:Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerConfig;

    .line 679
    new-instance p4, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x0

    invoke-direct {p4, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p4, p0, Lcom/inmobi/media/qi;->f:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 682
    new-instance p4, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {p4, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p4, p0, Lcom/inmobi/media/qi;->g:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 685
    new-instance p4, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {p4, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p4, p0, Lcom/inmobi/media/qi;->h:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 695
    new-instance p4, Ljava/util/ArrayList;

    invoke-direct {p4}, Ljava/util/ArrayList;-><init>()V

    invoke-static {p4}, Ljava/util/Collections;->synchronizedList(Ljava/util/List;)Ljava/util/List;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object p4, p0, Lcom/inmobi/media/qi;->i:Ljava/util/List;

    .line 698
    new-instance p4, Ljava/util/concurrent/atomic/AtomicReference;

    sget-object v1, Lcom/inmobi/media/z10;->a:Lcom/inmobi/media/z10;

    invoke-direct {p4, v1}, Ljava/util/concurrent/atomic/AtomicReference;-><init>(Ljava/lang/Object;)V

    iput-object p4, p0, Lcom/inmobi/media/qi;->j:Ljava/util/concurrent/atomic/AtomicReference;

    const/4 p4, 0x0

    const/4 v2, 0x7

    .line 705
    invoke-static {v0, v0, p4, v2, p4}, Lkotlinx/coroutines/flow/SharedFlowKt;->MutableSharedFlow$default(IILkotlinx/coroutines/channels/BufferOverflow;ILjava/lang/Object;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v6

    iput-object v6, p0, Lcom/inmobi/media/qi;->k:Lkotlinx/coroutines/flow/MutableSharedFlow;

    .line 706
    new-instance p4, Lcom/inmobi/media/aj;

    invoke-direct {p4, p1}, Lcom/inmobi/media/aj;-><init>(Landroid/content/Context;)V

    iput-object p4, p0, Lcom/inmobi/media/qi;->l:Lcom/inmobi/media/aj;

    .line 707
    new-instance v0, Landroid/widget/ProgressBar;

    invoke-direct {v0, p1}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/inmobi/media/qi;->m:Landroid/widget/ProgressBar;

    .line 708
    new-instance v0, Landroidx/media3/exoplayer/ExoPlayer$Builder;

    invoke-direct {v0, p1}, Landroidx/media3/exoplayer/ExoPlayer$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Landroidx/media3/exoplayer/ExoPlayer$Builder;->build()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object v2, p0, Lcom/inmobi/media/qi;->n:Landroidx/media3/exoplayer/ExoPlayer;

    .line 712
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    invoke-static {p1}, Ljava/util/Collections;->synchronizedList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object p1, p0, Lcom/inmobi/media/qi;->q:Ljava/util/List;

    .line 713
    iput-object v1, p0, Lcom/inmobi/media/qi;->r:Lcom/inmobi/media/z10;

    .line 716
    new-instance p1, Lcom/inmobi/media/jj0;

    invoke-direct {p1}, Lcom/inmobi/media/jj0;-><init>()V

    iput-object p1, p0, Lcom/inmobi/media/qi;->u:Lcom/inmobi/media/jj0;

    .line 717
    new-instance p1, Lcom/inmobi/media/jj0;

    invoke-direct {p1}, Lcom/inmobi/media/jj0;-><init>()V

    iput-object p1, p0, Lcom/inmobi/media/qi;->v:Lcom/inmobi/media/jj0;

    .line 718
    sget-object p1, Lcom/inmobi/media/d8;->g:Lkotlin/Lazy;

    .line 719
    invoke-interface {p1}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/inmobi/media/d8;

    .line 720
    iput-object p1, p0, Lcom/inmobi/media/qi;->w:Lcom/inmobi/media/d8;

    .line 722
    new-instance v1, Lcom/inmobi/media/vf;

    move-object v7, v6

    .line 726
    invoke-virtual {p3}, Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerConfig;->getPlaybackUpdateInterval()J

    move-result-wide v5

    .line 728
    invoke-virtual {p3}, Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerConfig;->getTrackPercentages()Lcom/inmobi/media/videoPlayer/model/TrackPercentage;

    move-result-object v8

    move-object v4, v3

    move-object v3, p2

    .line 729
    invoke-direct/range {v1 .. v8}, Lcom/inmobi/media/vf;-><init>(Landroidx/media3/exoplayer/ExoPlayer;Lcom/inmobi/media/core/config/models/AdConfig$HybridNativeConfig;Lkotlinx/coroutines/CoroutineScope;JLkotlinx/coroutines/flow/MutableSharedFlow;Lcom/inmobi/media/videoPlayer/model/TrackPercentage;)V

    move-object v3, v4

    iput-object v1, p0, Lcom/inmobi/media/qi;->x:Lcom/inmobi/media/vf;

    .line 738
    new-instance v1, Lcom/inmobi/media/vi;

    move-object v4, v2

    .line 739
    invoke-virtual {p4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 742
    invoke-virtual {p3}, Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerConfig;->getMuted()Z

    move-result v5

    move-object v6, v7

    .line 743
    invoke-direct/range {v1 .. v6}, Lcom/inmobi/media/vi;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Landroidx/media3/exoplayer/ExoPlayer;ZLkotlinx/coroutines/flow/MutableSharedFlow;)V

    move-object v2, v4

    iput-object v1, p0, Lcom/inmobi/media/qi;->y:Lcom/inmobi/media/vi;

    .line 751
    new-instance p1, Lcom/inmobi/media/rj;

    invoke-direct {p1, v3, v2, p4, p5}, Lcom/inmobi/media/rj;-><init>(Lkotlinx/coroutines/CoroutineScope;Landroidx/media3/exoplayer/ExoPlayer;Lcom/inmobi/media/aj;Lcom/inmobi/media/am;)V

    .line 757
    new-instance p2, Lcom/inmobi/media/ci;

    invoke-direct {p2, p0}, Lcom/inmobi/media/ci;-><init>(Lcom/inmobi/media/qi;)V

    .line 758
    iget-object p3, p1, Lcom/inmobi/media/rj;->d:Lcom/inmobi/media/si;

    .line 759
    iput-object p2, p3, Lcom/inmobi/media/si;->f:Lcom/inmobi/media/rz;

    .line 760
    iget-object p3, p3, Lcom/inmobi/media/si;->a:Lcom/inmobi/media/dd;

    invoke-virtual {p3, p2}, Lcom/inmobi/media/dd;->setOnPositionChangeListener(Lcom/inmobi/media/rz;)V

    .line 761
    iput-object p1, p0, Lcom/inmobi/media/qi;->z:Lcom/inmobi/media/rj;

    .line 770
    new-instance p1, Lcom/inmobi/media/oi;

    invoke-direct {p1, p0}, Lcom/inmobi/media/oi;-><init>(Lcom/inmobi/media/qi;)V

    iput-object p1, p0, Lcom/inmobi/media/qi;->A:Lcom/inmobi/media/oi;

    .line 780
    new-instance p1, Lcom/inmobi/media/ii;

    invoke-direct {p1, p0}, Lcom/inmobi/media/ii;-><init>(Lcom/inmobi/media/qi;)V

    iput-object p1, p0, Lcom/inmobi/media/qi;->B:Lcom/inmobi/media/ii;

    .line 858
    iput-object v7, p0, Lcom/inmobi/media/qi;->C:Lkotlinx/coroutines/flow/MutableSharedFlow;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 3

    .line 1359
    iget-object v0, p0, Lcom/inmobi/media/qi;->u:Lcom/inmobi/media/jj0;

    .line 1360
    iget v1, v0, Lcom/inmobi/media/jj0;->c:I

    if-lez v1, :cond_1

    .line 1361
    iget v0, v0, Lcom/inmobi/media/jj0;->d:I

    if-lez v0, :cond_1

    .line 1362
    iget-object v0, p0, Lcom/inmobi/media/qi;->v:Lcom/inmobi/media/jj0;

    .line 1363
    iget v1, v0, Lcom/inmobi/media/jj0;->c:I

    if-lez v1, :cond_1

    .line 1364
    iget v0, v0, Lcom/inmobi/media/jj0;->d:I

    if-gtz v0, :cond_0

    goto :goto_0

    .line 1365
    :cond_0
    new-instance v0, Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;

    invoke-direct {v0}, Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;-><init>()V

    .line 1366
    iget-object v1, p0, Lcom/inmobi/media/qi;->u:Lcom/inmobi/media/jj0;

    .line 1367
    iget v1, v1, Lcom/inmobi/media/jj0;->a:I

    .line 1368
    iget-object v2, p0, Lcom/inmobi/media/qi;->v:Lcom/inmobi/media/jj0;

    .line 1369
    iget v2, v2, Lcom/inmobi/media/jj0;->a:I

    add-int/2addr v1, v2

    .line 1370
    invoke-static {v1}, Lcom/inmobi/media/ba;->a(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;->setX(I)V

    .line 1371
    iget-object v1, p0, Lcom/inmobi/media/qi;->u:Lcom/inmobi/media/jj0;

    .line 1372
    iget v1, v1, Lcom/inmobi/media/jj0;->b:I

    .line 1373
    iget-object v2, p0, Lcom/inmobi/media/qi;->v:Lcom/inmobi/media/jj0;

    .line 1374
    iget v2, v2, Lcom/inmobi/media/jj0;->b:I

    add-int/2addr v1, v2

    .line 1375
    invoke-static {v1}, Lcom/inmobi/media/ba;->a(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;->setY(I)V

    .line 1376
    iget-object v1, p0, Lcom/inmobi/media/qi;->v:Lcom/inmobi/media/jj0;

    .line 1377
    iget v1, v1, Lcom/inmobi/media/jj0;->c:I

    .line 1378
    invoke-static {v1}, Lcom/inmobi/media/ba;->a(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;->setWidth(I)V

    .line 1379
    iget-object v1, p0, Lcom/inmobi/media/qi;->v:Lcom/inmobi/media/jj0;

    .line 1380
    iget v1, v1, Lcom/inmobi/media/jj0;->d:I

    .line 1381
    invoke-static {v1}, Lcom/inmobi/media/ba;->a(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;->setHeight(I)V

    .line 1383
    new-instance v1, Lcom/inmobi/media/nj;

    invoke-direct {v1, v0}, Lcom/inmobi/media/nj;-><init>(Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;)V

    invoke-virtual {p0, v1}, Lcom/inmobi/media/qi;->a(Lcom/inmobi/media/bi0;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public final a(Landroid/widget/RelativeLayout;)V
    .locals 13

    .line 2
    iget-object v0, p0, Lcom/inmobi/media/qi;->h:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_7

    .line 3
    :cond_0
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/inmobi/media/qi;->p:Ljava/lang/ref/WeakReference;

    .line 4
    iget-object v0, p0, Lcom/inmobi/media/qi;->z:Lcom/inmobi/media/rj;

    iget-object v1, p0, Lcom/inmobi/media/qi;->A:Lcom/inmobi/media/oi;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 82
    iget-object v2, v0, Lcom/inmobi/media/rj;->a:Lkotlinx/coroutines/CoroutineScope;

    new-instance v3, Lcom/inmobi/media/pj;

    const/4 v4, 0x0

    invoke-direct {v3, v0, v1, v4}, Lcom/inmobi/media/pj;-><init>(Lcom/inmobi/media/rj;Lcom/inmobi/media/ua0;Lkotlin/coroutines/Continuation;)V

    invoke-static {v2, v3}, Lcom/inmobi/media/kc;->a(Lkotlinx/coroutines/CoroutineScope;Lkotlin/jvm/functions/Function2;)Lkotlinx/coroutines/Job;

    .line 83
    iget-object v0, p0, Lcom/inmobi/media/qi;->l:Lcom/inmobi/media/aj;

    .line 84
    new-instance v1, Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;

    invoke-direct {v1}, Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;-><init>()V

    .line 85
    iget-object v2, p0, Lcom/inmobi/media/qi;->e:Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerConfig;

    invoke-virtual {v2}, Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerConfig;->getVideoViewPosition()Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;

    move-result-object v2

    .line 86
    iget-object v3, p0, Lcom/inmobi/media/qi;->e:Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerConfig;

    invoke-virtual {v3}, Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerConfig;->getFullscreenEnabled()Z

    move-result v3

    const/4 v5, -0x1

    const/4 v6, 0x0

    if-eqz v3, :cond_1

    .line 87
    invoke-virtual {v1, v6}, Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;->setX(I)V

    .line 88
    invoke-virtual {v1, v6}, Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;->setY(I)V

    .line 89
    invoke-virtual {v1, v5}, Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;->setWidth(I)V

    .line 90
    invoke-virtual {v1, v5}, Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;->setHeight(I)V

    goto :goto_3

    :cond_1
    if-eqz v2, :cond_2

    .line 92
    invoke-virtual {v2}, Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;->getX()I

    move-result v3

    int-to-float v3, v3

    .line 93
    invoke-static {}, Lcom/inmobi/media/ie;->b()F

    move-result v7

    mul-float/2addr v7, v3

    float-to-int v3, v7

    goto :goto_0

    :cond_2
    move v3, v6

    .line 94
    :goto_0
    invoke-virtual {v1, v3}, Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;->setX(I)V

    if-eqz v2, :cond_3

    .line 95
    invoke-virtual {v2}, Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;->getY()I

    move-result v3

    int-to-float v3, v3

    .line 96
    invoke-static {}, Lcom/inmobi/media/ie;->b()F

    move-result v7

    mul-float/2addr v7, v3

    float-to-int v3, v7

    goto :goto_1

    :cond_3
    move v3, v6

    .line 97
    :goto_1
    invoke-virtual {v1, v3}, Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;->setY(I)V

    const/4 v3, -0x2

    if-eqz v2, :cond_4

    .line 98
    invoke-virtual {v2}, Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;->getWidth()I

    move-result v7

    int-to-float v7, v7

    .line 99
    invoke-static {}, Lcom/inmobi/media/ie;->b()F

    move-result v8

    mul-float/2addr v8, v7

    float-to-int v7, v8

    goto :goto_2

    :cond_4
    move v7, v3

    .line 100
    :goto_2
    invoke-virtual {v1, v7}, Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;->setWidth(I)V

    if-eqz v2, :cond_5

    .line 102
    invoke-virtual {v2}, Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;->getHeight()I

    move-result v2

    int-to-float v2, v2

    .line 103
    invoke-static {}, Lcom/inmobi/media/ie;->b()F

    move-result v3

    mul-float/2addr v3, v2

    float-to-int v3, v3

    .line 104
    :cond_5
    invoke-virtual {v1, v3}, Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;->setHeight(I)V

    .line 105
    :goto_3
    new-instance v2, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-virtual {v1}, Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;->getWidth()I

    move-result v3

    invoke-virtual {v1}, Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;->getHeight()I

    move-result v7

    invoke-direct {v2, v3, v7}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 106
    iget-object v3, p0, Lcom/inmobi/media/qi;->e:Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerConfig;

    invoke-virtual {v3}, Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerConfig;->getFullscreenEnabled()Z

    move-result v3

    if-nez v3, :cond_6

    .line 107
    invoke-virtual {v1}, Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;->getX()I

    move-result v3

    invoke-virtual {v1}, Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;->getY()I

    move-result v1

    invoke-virtual {v2, v3, v1, v6, v6}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    goto :goto_4

    :cond_6
    const/16 v1, 0xd

    .line 109
    invoke-virtual {v2, v1, v5}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 110
    :goto_4
    invoke-virtual {v0, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 111
    iget-object v0, p0, Lcom/inmobi/media/qi;->l:Lcom/inmobi/media/aj;

    new-instance v1, Lcom/inmobi/media/ei;

    invoke-direct {v1, p0}, Lcom/inmobi/media/ei;-><init>(Lcom/inmobi/media/qi;)V

    invoke-virtual {v0, v1}, Lcom/inmobi/media/aj;->setOnPositionChangeListener(Lcom/inmobi/media/rz;)V

    .line 112
    iget-object v0, p0, Lcom/inmobi/media/qi;->m:Landroid/widget/ProgressBar;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_7

    .line 113
    check-cast v0, Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/inmobi/media/qi;->m:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 115
    :cond_7
    iget-object v0, p0, Lcom/inmobi/media/qi;->m:Landroid/widget/ProgressBar;

    .line 117
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v2, 0x64

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0x11

    .line 118
    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 120
    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 121
    invoke-virtual {v0, v6}, Landroid/view/View;->setVisibility(I)V

    .line 240
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 241
    iget-object v0, p0, Lcom/inmobi/media/qi;->l:Lcom/inmobi/media/aj;

    .line 242
    iget-object v1, p0, Lcom/inmobi/media/qi;->m:Landroid/widget/ProgressBar;

    .line 243
    invoke-virtual {v0, v1, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    goto :goto_5

    .line 362
    :cond_8
    iget-object v7, p0, Lcom/inmobi/media/qi;->c:Lkotlinx/coroutines/CoroutineScope;

    new-instance v10, Lcom/inmobi/media/mi;

    invoke-direct {v10, v4, p0}, Lcom/inmobi/media/mi;-><init>(Lkotlin/coroutines/Continuation;Lcom/inmobi/media/qi;)V

    const/4 v11, 0x3

    const/4 v12, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-static/range {v7 .. v12}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 363
    :goto_5
    iget-object v0, p0, Lcom/inmobi/media/qi;->l:Lcom/inmobi/media/aj;

    .line 769
    invoke-static {v0}, Landroidx/core/view/ViewCompat;->isAttachedToWindow(Landroid/view/View;)Z

    move-result v1

    const-string v2, "HtmlMediaPlayer"

    if-eqz v1, :cond_a

    .line 770
    iget-object v0, p0, Lcom/inmobi/media/qi;->b:Lcom/inmobi/media/am;

    if-eqz v0, :cond_9

    .line 771
    check-cast v0, Lcom/inmobi/media/bm;

    const-string v1, "inflate: MediaPlayerLayout is attached to window"

    invoke-virtual {v0, v2, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 772
    :cond_9
    sget-object v0, Lcom/inmobi/media/tj;->a:Lcom/inmobi/media/tj;

    .line 773
    invoke-virtual {p0, v0}, Lcom/inmobi/media/qi;->a(Lcom/inmobi/media/bi0;)V

    goto :goto_6

    .line 774
    :cond_a
    new-instance v1, Lcom/inmobi/media/di;

    invoke-direct {v1, v0, p0}, Lcom/inmobi/media/di;-><init>(Landroid/view/View;Lcom/inmobi/media/qi;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 775
    :goto_6
    iget-object v0, p0, Lcom/inmobi/media/qi;->l:Lcom/inmobi/media/aj;

    invoke-virtual {p1, v0, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    .line 776
    iget-object p1, p0, Lcom/inmobi/media/qi;->j:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast p1, Lcom/inmobi/media/z10;

    .line 777
    sget-object v0, Lcom/inmobi/media/z10;->c:Lcom/inmobi/media/z10;

    if-eq p1, v0, :cond_b

    .line 778
    iget-object p1, p0, Lcom/inmobi/media/qi;->b:Lcom/inmobi/media/am;

    if-eqz p1, :cond_b

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v0, "inflate() called before successful load \u2013 waiting for load to complete"

    invoke-virtual {p1, v2, v0}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_b
    :goto_7
    return-void
.end method

.method public final a(Lcom/inmobi/media/bi0;)V
    .locals 6

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/qi;->c:Lkotlinx/coroutines/CoroutineScope;

    new-instance v3, Lcom/inmobi/media/ji;

    const/4 v1, 0x0

    invoke-direct {v3, p0, p1, v1}, Lcom/inmobi/media/ji;-><init>(Lcom/inmobi/media/qi;Lcom/inmobi/media/bi0;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    const/4 v2, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final a(Lcom/inmobi/media/ij;)V
    .locals 8

    .line 1311
    instance-of v0, p1, Lcom/inmobi/media/jj;

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    .line 1312
    check-cast p1, Lcom/inmobi/media/jj;

    .line 1313
    iget-object v0, p1, Lcom/inmobi/media/jj;->a:Ljava/lang/String;

    .line 1314
    iput-object v0, p0, Lcom/inmobi/media/qi;->o:Ljava/lang/String;

    .line 1315
    iput-object v1, p0, Lcom/inmobi/media/qi;->t:Lkotlinx/coroutines/Job;

    .line 1316
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1317
    sget-object v0, Lcom/inmobi/media/z10;->c:Lcom/inmobi/media/z10;

    .line 1318
    iget-object v1, p0, Lcom/inmobi/media/qi;->j:Ljava/util/concurrent/atomic/AtomicReference;

    .line 1319
    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 1320
    iget-object v0, p0, Lcom/inmobi/media/qi;->n:Landroidx/media3/exoplayer/ExoPlayer;

    const-wide/16 v1, 0x0

    .line 1321
    invoke-interface {v0, v1, v2}, Landroidx/media3/exoplayer/ExoPlayer;->seekTo(J)V

    .line 1322
    iget-object v0, p0, Lcom/inmobi/media/qi;->z:Lcom/inmobi/media/rj;

    .line 1323
    iget-boolean v1, v0, Lcom/inmobi/media/rj;->g:Z

    if-eqz v1, :cond_0

    goto :goto_0

    .line 1324
    :cond_0
    iget-object v1, v0, Lcom/inmobi/media/rj;->e:Landroid/view/Surface;

    if-eqz v1, :cond_1

    const/4 v2, 0x1

    .line 1325
    iput-boolean v2, v0, Lcom/inmobi/media/rj;->g:Z

    .line 1326
    iget-object v0, v0, Lcom/inmobi/media/rj;->b:Landroidx/media3/common/Player;

    invoke-interface {v0, v1}, Landroidx/media3/common/Player;->setVideoSurface(Landroid/view/Surface;)V

    .line 1327
    :cond_1
    :goto_0
    new-instance v0, Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlaybackState;

    invoke-direct {v0}, Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlaybackState;-><init>()V

    .line 1328
    iget-wide v1, p1, Lcom/inmobi/media/jj;->b:J

    long-to-float v1, v1

    const/high16 v2, 0x447a0000    # 1000.0f

    div-float/2addr v1, v2

    .line 1329
    invoke-virtual {v0, v1}, Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlaybackState;->setDuration(F)V

    .line 1330
    iget-object v1, p1, Lcom/inmobi/media/jj;->a:Ljava/lang/String;

    .line 1331
    invoke-virtual {v0, v1}, Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlaybackState;->setVideoUrl(Ljava/lang/String;)V

    .line 1332
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 1333
    iget-wide v5, p0, Lcom/inmobi/media/qi;->s:J

    sub-long/2addr v3, v5

    .line 1334
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlaybackState;->setLatency(Ljava/lang/Long;)V

    .line 1335
    iget-object v1, p0, Lcom/inmobi/media/qi;->y:Lcom/inmobi/media/vi;

    .line 1336
    iget-boolean v1, v1, Lcom/inmobi/media/vi;->e:Z

    .line 1337
    invoke-virtual {v0, v1}, Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlaybackState;->setMuted(Z)V

    .line 1338
    sget-object v1, Lcom/inmobi/media/mj;->a:[Lcom/inmobi/media/mj;

    const-string v1, "ready"

    invoke-virtual {v0, v1}, Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlaybackState;->setState(Ljava/lang/String;)V

    .line 1339
    iget-object v1, p0, Lcom/inmobi/media/qi;->n:Landroidx/media3/exoplayer/ExoPlayer;

    .line 1340
    invoke-interface {v1}, Landroidx/media3/exoplayer/ExoPlayer;->getCurrentPosition()J

    move-result-wide v3

    long-to-float v1, v3

    div-float/2addr v1, v2

    invoke-virtual {v0, v1}, Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlaybackState;->setTime(F)V

    .line 1341
    iget p1, p1, Lcom/inmobi/media/jj;->c:I

    .line 1342
    new-instance v1, Lcom/inmobi/media/kj;

    invoke-direct {v1, v0, p1}, Lcom/inmobi/media/kj;-><init>(Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlaybackState;I)V

    .line 1343
    invoke-virtual {p0, v1}, Lcom/inmobi/media/qi;->a(Lcom/inmobi/media/bi0;)V

    return-void

    .line 1344
    :cond_2
    iget-object v2, p0, Lcom/inmobi/media/qi;->c:Lkotlinx/coroutines/CoroutineScope;

    new-instance v5, Lcom/inmobi/media/bi;

    invoke-direct {v5, v1, p0, p1}, Lcom/inmobi/media/bi;-><init>(Lkotlin/coroutines/Continuation;Lcom/inmobi/media/qi;Lcom/inmobi/media/jj;)V

    const/4 v6, 0x3

    const/4 v7, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void

    .line 1345
    :cond_3
    instance-of v0, p1, Lcom/inmobi/media/gj;

    if-eqz v0, :cond_4

    .line 1346
    sget-object v0, Lcom/inmobi/media/z10;->g:Lcom/inmobi/media/z10;

    .line 1347
    iget-object v2, p0, Lcom/inmobi/media/qi;->j:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v2, v0}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 1348
    iput-object v1, p0, Lcom/inmobi/media/qi;->t:Lkotlinx/coroutines/Job;

    .line 1350
    new-instance v0, Lcom/inmobi/media/fj;

    .line 1351
    iget-object v1, p0, Lcom/inmobi/media/qi;->a:Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerRequest;

    .line 1352
    check-cast p1, Lcom/inmobi/media/gj;

    .line 1353
    iget-object p1, p1, Lcom/inmobi/media/gj;->a:Lcom/inmobi/media/lj0;

    .line 1354
    iget-object p1, p1, Lcom/inmobi/media/lj0;->a:Lcom/inmobi/media/cj;

    .line 1355
    iget-short p1, p1, Lcom/inmobi/media/cj;->a:S

    .line 1356
    invoke-direct {v0, v1, p1}, Lcom/inmobi/media/fj;-><init>(Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerRequest;S)V

    .line 1357
    invoke-virtual {p0, v0}, Lcom/inmobi/media/qi;->a(Lcom/inmobi/media/bi0;)V

    return-void

    .line 1358
    :cond_4
    new-instance p1, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p1}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p1
.end method

.method public final a(Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;)V
    .locals 6

    .line 779
    iget-object v0, p0, Lcom/inmobi/media/qi;->h:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 1041
    :cond_0
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1042
    iget-object v0, p0, Lcom/inmobi/media/qi;->l:Lcom/inmobi/media/aj;

    .line 1043
    invoke-static {v0}, Landroid/transition/TransitionManager;->beginDelayedTransition(Landroid/view/ViewGroup;)V

    .line 1044
    iget-object v0, p0, Lcom/inmobi/media/qi;->e:Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerConfig;

    .line 1045
    invoke-virtual {v0, p1}, Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerConfig;->setVideoViewPosition(Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;)V

    .line 1046
    invoke-virtual {p1}, Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;->getWidth()I

    move-result v0

    int-to-float v0, v0

    .line 1047
    invoke-static {}, Lcom/inmobi/media/ie;->b()F

    move-result v1

    mul-float/2addr v1, v0

    float-to-int v0, v1

    .line 1048
    invoke-virtual {p1}, Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;->getHeight()I

    move-result v1

    int-to-float v1, v1

    .line 1049
    invoke-static {}, Lcom/inmobi/media/ie;->b()F

    move-result v2

    mul-float/2addr v2, v1

    float-to-int v1, v2

    .line 1050
    iget-object v2, p0, Lcom/inmobi/media/qi;->l:Lcom/inmobi/media/aj;

    .line 1051
    new-instance v3, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v3, v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 1052
    iget-object v0, p0, Lcom/inmobi/media/qi;->e:Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerConfig;

    .line 1053
    invoke-virtual {v0}, Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerConfig;->getVideoViewPosition()Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1055
    invoke-virtual {p1}, Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;->getX()I

    move-result v0

    int-to-float v0, v0

    .line 1056
    invoke-static {}, Lcom/inmobi/media/ie;->b()F

    move-result v1

    mul-float/2addr v1, v0

    float-to-int v0, v1

    .line 1057
    invoke-virtual {p1}, Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;->getY()I

    move-result p1

    int-to-float p1, p1

    .line 1058
    invoke-static {}, Lcom/inmobi/media/ie;->b()F

    move-result v1

    mul-float/2addr v1, p1

    float-to-int p1, v1

    const/4 v1, 0x0

    .line 1059
    invoke-virtual {v3, v0, p1, v1, v1}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 1060
    :cond_1
    invoke-virtual {v2, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1061
    iget-object p1, p0, Lcom/inmobi/media/qi;->l:Lcom/inmobi/media/aj;

    .line 1062
    invoke-virtual {p1}, Landroid/view/View;->requestLayout()V

    return-void

    .line 1310
    :cond_2
    iget-object v0, p0, Lcom/inmobi/media/qi;->c:Lkotlinx/coroutines/CoroutineScope;

    new-instance v3, Lcom/inmobi/media/pi;

    const/4 v1, 0x0

    invoke-direct {v3, v1, p0, p1}, Lcom/inmobi/media/pi;-><init>(Lkotlin/coroutines/Continuation;Lcom/inmobi/media/qi;Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    const/4 v2, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final b()Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlaybackState;
    .locals 5

    .line 1
    new-instance v0, Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlaybackState;

    invoke-direct {v0}, Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlaybackState;-><init>()V

    .line 2
    iget-object v1, p0, Lcom/inmobi/media/qi;->j:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v1, Lcom/inmobi/media/z10;

    .line 3
    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    if-eq v1, v2, :cond_4

    const/4 v2, 0x3

    if-eq v1, v2, :cond_3

    const/4 v2, 0x4

    if-eq v1, v2, :cond_2

    const/4 v2, 0x5

    if-eq v1, v2, :cond_1

    const/4 v2, 0x6

    if-eq v1, v2, :cond_0

    .line 9
    sget-object v1, Lcom/inmobi/media/mj;->a:[Lcom/inmobi/media/mj;

    .line 10
    const-string v1, "loading"

    goto :goto_0

    .line 11
    :cond_0
    sget-object v1, Lcom/inmobi/media/mj;->a:[Lcom/inmobi/media/mj;

    .line 12
    const-string v1, "failed"

    goto :goto_0

    .line 13
    :cond_1
    sget-object v1, Lcom/inmobi/media/mj;->a:[Lcom/inmobi/media/mj;

    .line 14
    const-string v1, "stopped"

    goto :goto_0

    .line 15
    :cond_2
    sget-object v1, Lcom/inmobi/media/mj;->a:[Lcom/inmobi/media/mj;

    .line 16
    const-string v1, "paused"

    goto :goto_0

    .line 17
    :cond_3
    sget-object v1, Lcom/inmobi/media/mj;->a:[Lcom/inmobi/media/mj;

    .line 18
    const-string v1, "playing"

    goto :goto_0

    .line 19
    :cond_4
    sget-object v1, Lcom/inmobi/media/mj;->a:[Lcom/inmobi/media/mj;

    .line 20
    const-string v1, "ready"

    .line 21
    :goto_0
    invoke-virtual {v0, v1}, Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlaybackState;->setState(Ljava/lang/String;)V

    .line 29
    iget-object v1, p0, Lcom/inmobi/media/qi;->n:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v1}, Landroidx/media3/exoplayer/ExoPlayer;->getDuration()J

    move-result-wide v1

    long-to-float v1, v1

    const/high16 v2, 0x447a0000    # 1000.0f

    div-float/2addr v1, v2

    invoke-virtual {v0, v1}, Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlaybackState;->setDuration(F)V

    .line 30
    iget-object v1, p0, Lcom/inmobi/media/qi;->n:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v1}, Landroidx/media3/exoplayer/ExoPlayer;->getCurrentPosition()J

    move-result-wide v3

    long-to-float v1, v3

    div-float/2addr v1, v2

    invoke-virtual {v0, v1}, Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlaybackState;->setTime(F)V

    .line 31
    iget-object v1, p0, Lcom/inmobi/media/qi;->y:Lcom/inmobi/media/vi;

    .line 32
    iget-boolean v1, v1, Lcom/inmobi/media/vi;->e:Z

    .line 33
    invoke-virtual {v0, v1}, Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlaybackState;->setMuted(Z)V

    return-object v0
.end method

.method public final c()V
    .locals 9

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/qi;->h:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 2
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/qi;->j:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v0, Lcom/inmobi/media/z10;

    .line 3
    sget-object v1, Lcom/inmobi/media/z10;->d:Lcom/inmobi/media/z10;

    if-eq v0, v1, :cond_1

    :goto_0
    return-void

    .line 335
    :cond_1
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 336
    iget-object v0, p0, Lcom/inmobi/media/qi;->n:Landroidx/media3/exoplayer/ExoPlayer;

    .line 337
    invoke-static {v0}, Lcom/safedk/android/internal/partials/InMobiVideoBridge;->exoPlayer3Pause(Landroidx/media3/common/Player;)V

    .line 338
    iget-object v0, p0, Lcom/inmobi/media/qi;->x:Lcom/inmobi/media/vf;

    .line 339
    invoke-virtual {v0}, Lcom/inmobi/media/vf;->a()V

    .line 340
    iget-object v0, p0, Lcom/inmobi/media/qi;->y:Lcom/inmobi/media/vi;

    .line 341
    iget-object v1, v0, Lcom/inmobi/media/vi;->b:Landroidx/media3/common/Player;

    const/4 v2, 0x0

    .line 342
    invoke-interface {v1, v2}, Landroidx/media3/common/Player;->setVolume(F)V

    .line 343
    iget-object v0, v0, Lcom/inmobi/media/vi;->d:Lcom/inmobi/media/f6;

    invoke-virtual {v0}, Lcom/inmobi/media/f6;->a()V

    .line 344
    sget-object v0, Lcom/inmobi/media/z10;->e:Lcom/inmobi/media/z10;

    .line 345
    iget-object v1, p0, Lcom/inmobi/media/qi;->j:Ljava/util/concurrent/atomic/AtomicReference;

    .line 346
    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 347
    new-instance v0, Lcom/inmobi/media/zj0;

    .line 348
    iget-object v1, p0, Lcom/inmobi/media/qi;->n:Landroidx/media3/exoplayer/ExoPlayer;

    .line 349
    invoke-interface {v1}, Landroidx/media3/exoplayer/ExoPlayer;->getCurrentPosition()J

    move-result-wide v1

    invoke-direct {v0, v1, v2}, Lcom/inmobi/media/zj0;-><init>(J)V

    .line 350
    invoke-virtual {p0, v0}, Lcom/inmobi/media/qi;->a(Lcom/inmobi/media/bi0;)V

    return-void

    .line 351
    :cond_2
    iget-object v3, p0, Lcom/inmobi/media/qi;->c:Lkotlinx/coroutines/CoroutineScope;

    new-instance v6, Lcom/inmobi/media/gi;

    const/4 v0, 0x0

    invoke-direct {v6, v0, p0}, Lcom/inmobi/media/gi;-><init>(Lkotlin/coroutines/Continuation;Lcom/inmobi/media/qi;)V

    const/4 v7, 0x3

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final d()V
    .locals 9

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/qi;->h:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 2
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/qi;->b:Lcom/inmobi/media/am;

    const-string v1, "HtmlMediaPlayer"

    if-eqz v0, :cond_1

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "playVideo called"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 3
    :cond_1
    iget-object v0, p0, Lcom/inmobi/media/qi;->j:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v0, Lcom/inmobi/media/z10;

    .line 4
    sget-object v2, Lcom/inmobi/media/z10;->e:Lcom/inmobi/media/z10;

    if-eq v0, v2, :cond_4

    .line 5
    iget-object v0, p0, Lcom/inmobi/media/qi;->j:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v0, Lcom/inmobi/media/z10;

    .line 6
    sget-object v2, Lcom/inmobi/media/z10;->c:Lcom/inmobi/media/z10;

    if-eq v0, v2, :cond_4

    .line 7
    iget-object v0, p0, Lcom/inmobi/media/qi;->j:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v0, Lcom/inmobi/media/z10;

    .line 8
    sget-object v2, Lcom/inmobi/media/z10;->f:Lcom/inmobi/media/z10;

    if-ne v0, v2, :cond_2

    goto :goto_1

    .line 9
    :cond_2
    iget-object v0, p0, Lcom/inmobi/media/qi;->b:Lcom/inmobi/media/am;

    if-eqz v0, :cond_3

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "playVideo: Player not in playable state"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    :goto_0
    return-void

    .line 358
    :cond_4
    :goto_1
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    .line 359
    iget-object v0, p0, Lcom/inmobi/media/qi;->j:Ljava/util/concurrent/atomic/AtomicReference;

    .line 360
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v0, Lcom/inmobi/media/z10;

    .line 361
    sget-object v2, Lcom/inmobi/media/z10;->f:Lcom/inmobi/media/z10;

    if-ne v0, v2, :cond_5

    .line 362
    iget-object v0, p0, Lcom/inmobi/media/qi;->n:Landroidx/media3/exoplayer/ExoPlayer;

    const-wide/16 v2, 0x0

    .line 363
    invoke-interface {v0, v2, v3}, Landroidx/media3/exoplayer/ExoPlayer;->seekTo(J)V

    .line 364
    sget-object v0, Lcom/inmobi/media/z10;->c:Lcom/inmobi/media/z10;

    .line 365
    iget-object v2, p0, Lcom/inmobi/media/qi;->j:Ljava/util/concurrent/atomic/AtomicReference;

    .line 366
    invoke-virtual {v2, v0}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 367
    :cond_5
    iget-object v0, p0, Lcom/inmobi/media/qi;->y:Lcom/inmobi/media/vi;

    .line 368
    iget-boolean v2, v0, Lcom/inmobi/media/vi;->e:Z

    if-eqz v2, :cond_6

    .line 369
    invoke-virtual {v0}, Lcom/inmobi/media/vi;->a()V

    .line 370
    iget-object v0, v0, Lcom/inmobi/media/vi;->d:Lcom/inmobi/media/f6;

    invoke-virtual {v0}, Lcom/inmobi/media/f6;->a()V

    goto :goto_2

    .line 371
    :cond_6
    iget-object v2, v0, Lcom/inmobi/media/vi;->a:Lkotlinx/coroutines/CoroutineScope;

    new-instance v3, Lcom/inmobi/media/ui;

    invoke-direct {v3, v0, v1}, Lcom/inmobi/media/ui;-><init>(Lcom/inmobi/media/vi;Lkotlin/coroutines/Continuation;)V

    invoke-static {v2, v3}, Lcom/inmobi/media/kc;->a(Lkotlinx/coroutines/CoroutineScope;Lkotlin/jvm/functions/Function2;)Lkotlinx/coroutines/Job;

    .line 372
    :goto_2
    iget-object v0, p0, Lcom/inmobi/media/qi;->x:Lcom/inmobi/media/vf;

    .line 373
    iget-object v2, v0, Lcom/inmobi/media/vf;->d:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v3, 0x1

    .line 374
    invoke-virtual {v2, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->getAndSet(Z)Z

    move-result v2

    if-eqz v2, :cond_7

    goto :goto_3

    .line 377
    :cond_7
    iget-object v3, v0, Lcom/inmobi/media/vf;->b:Lkotlinx/coroutines/CoroutineScope;

    .line 379
    iget-wide v4, v0, Lcom/inmobi/media/vf;->k:J

    .line 380
    new-instance v2, Lcom/inmobi/media/tf;

    invoke-direct {v2, v0, v1}, Lcom/inmobi/media/tf;-><init>(Lcom/inmobi/media/vf;Lkotlin/coroutines/Continuation;)V

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 381
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v6

    invoke-virtual {v6}, Lkotlinx/coroutines/MainCoroutineDispatcher;->getImmediate()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v6

    move-wide v7, v4

    move-object v4, v6

    new-instance v6, Lcom/inmobi/media/y9;

    invoke-direct {v6, v7, v8, v1, v2}, Lcom/inmobi/media/y9;-><init>(JLkotlin/coroutines/Continuation;Lkotlin/jvm/functions/Function1;)V

    const/4 v7, 0x2

    const/4 v8, 0x0

    const/4 v5, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v2

    .line 382
    iput-object v2, v0, Lcom/inmobi/media/vf;->e:Lkotlinx/coroutines/Job;

    .line 394
    iget-object v3, v0, Lcom/inmobi/media/vf;->b:Lkotlinx/coroutines/CoroutineScope;

    .line 396
    iget-wide v4, v0, Lcom/inmobi/media/vf;->l:J

    .line 397
    new-instance v2, Lcom/inmobi/media/uf;

    invoke-direct {v2, v0, v1}, Lcom/inmobi/media/uf;-><init>(Lcom/inmobi/media/vf;Lkotlin/coroutines/Continuation;)V

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 398
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v6

    invoke-virtual {v6}, Lkotlinx/coroutines/MainCoroutineDispatcher;->getImmediate()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v6

    move-wide v7, v4

    move-object v4, v6

    new-instance v6, Lcom/inmobi/media/y9;

    invoke-direct {v6, v7, v8, v1, v2}, Lcom/inmobi/media/y9;-><init>(JLkotlin/coroutines/Continuation;Lkotlin/jvm/functions/Function1;)V

    const/4 v7, 0x2

    const/4 v8, 0x0

    const/4 v5, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v1

    .line 399
    iput-object v1, v0, Lcom/inmobi/media/vf;->f:Lkotlinx/coroutines/Job;

    .line 400
    :goto_3
    iget-object v0, p0, Lcom/inmobi/media/qi;->n:Landroidx/media3/exoplayer/ExoPlayer;

    .line 401
    invoke-static {v0}, Lcom/safedk/android/internal/partials/InMobiVideoBridge;->exoPlayer3Play(Landroidx/media3/common/Player;)V

    .line 402
    sget-object v0, Lcom/inmobi/media/z10;->d:Lcom/inmobi/media/z10;

    .line 403
    iget-object v1, p0, Lcom/inmobi/media/qi;->j:Ljava/util/concurrent/atomic/AtomicReference;

    .line 404
    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 405
    new-instance v0, Lcom/inmobi/media/sk0;

    .line 406
    iget-object v1, p0, Lcom/inmobi/media/qi;->n:Landroidx/media3/exoplayer/ExoPlayer;

    .line 407
    invoke-interface {v1}, Landroidx/media3/exoplayer/ExoPlayer;->getCurrentPosition()J

    move-result-wide v1

    invoke-direct {v0, v1, v2}, Lcom/inmobi/media/sk0;-><init>(J)V

    .line 408
    invoke-virtual {p0, v0}, Lcom/inmobi/media/qi;->a(Lcom/inmobi/media/bi0;)V

    return-void

    .line 409
    :cond_8
    iget-object v3, p0, Lcom/inmobi/media/qi;->c:Lkotlinx/coroutines/CoroutineScope;

    new-instance v6, Lcom/inmobi/media/hi;

    invoke-direct {v6, v1, p0}, Lcom/inmobi/media/hi;-><init>(Lkotlin/coroutines/Continuation;Lcom/inmobi/media/qi;)V

    const/4 v7, 0x3

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final e()V
    .locals 10

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/qi;->h:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_3

    .line 2
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/qi;->o:Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 3
    iget-object v2, p0, Lcom/inmobi/media/qi;->q:Ljava/util/List;

    .line 138
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/inmobi/media/videoPlayer/model/HtmlVideoFile;

    .line 139
    invoke-virtual {v3}, Lcom/inmobi/media/videoPlayer/model/HtmlVideoFile;->getUrl()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_0

    :cond_2
    move-object v3, v1

    :goto_0
    if-nez v3, :cond_3

    .line 140
    iget-object v0, p0, Lcom/inmobi/media/qi;->b:Lcom/inmobi/media/am;

    if-eqz v0, :cond_7

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v1, "HtmlMediaPlayer"

    const-string v2, "start() called before successful load \u2013 ignoring"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 141
    :cond_3
    iget-object v0, p0, Lcom/inmobi/media/qi;->g:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_4

    goto :goto_1

    .line 142
    :cond_4
    iget-object v0, p0, Lcom/inmobi/media/qi;->g:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 143
    iget-object v0, p0, Lcom/inmobi/media/qi;->C:Lkotlinx/coroutines/flow/MutableSharedFlow;

    .line 328
    new-instance v3, Lcom/inmobi/media/zh;

    invoke-direct {v3, v0}, Lcom/inmobi/media/zh;-><init>(Lkotlinx/coroutines/flow/MutableSharedFlow;)V

    .line 329
    iget-object v4, p0, Lcom/inmobi/media/qi;->c:Lkotlinx/coroutines/CoroutineScope;

    .line 515
    new-instance v7, Lcom/inmobi/media/wh;

    invoke-direct {v7, v3, v1, p0}, Lcom/inmobi/media/wh;-><init>(Lcom/inmobi/media/zh;Lkotlin/coroutines/Continuation;Lcom/inmobi/media/qi;)V

    const/4 v8, 0x3

    const/4 v9, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v0

    .line 516
    iget-object v3, p0, Lcom/inmobi/media/qi;->i:Ljava/util/List;

    .line 517
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 537
    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 538
    :goto_1
    iget-object v0, p0, Lcom/inmobi/media/qi;->f:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_2

    .line 539
    :cond_5
    iget-object v0, p0, Lcom/inmobi/media/qi;->f:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 708
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 709
    iget-object v0, p0, Lcom/inmobi/media/qi;->n:Landroidx/media3/exoplayer/ExoPlayer;

    .line 710
    iget-object v1, p0, Lcom/inmobi/media/qi;->B:Lcom/inmobi/media/ii;

    .line 711
    invoke-interface {v0, v1}, Landroidx/media3/exoplayer/ExoPlayer;->addListener(Landroidx/media3/common/Player$Listener;)V

    goto :goto_2

    .line 882
    :cond_6
    iget-object v2, p0, Lcom/inmobi/media/qi;->c:Lkotlinx/coroutines/CoroutineScope;

    new-instance v5, Lcom/inmobi/media/uh;

    invoke-direct {v5, v1, p0}, Lcom/inmobi/media/uh;-><init>(Lkotlin/coroutines/Continuation;Lcom/inmobi/media/qi;)V

    const/4 v6, 0x3

    const/4 v7, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 883
    :goto_2
    iget-object v0, p0, Lcom/inmobi/media/qi;->e:Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerConfig;

    invoke-virtual {v0}, Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerConfig;->getAutoplay()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 884
    invoke-virtual {p0}, Lcom/inmobi/media/qi;->d()V

    :cond_7
    :goto_3
    return-void
.end method

.method public final f()V
    .locals 9

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/qi;->h:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 2
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/qi;->j:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v0, Lcom/inmobi/media/z10;

    .line 3
    sget-object v1, Lcom/inmobi/media/z10;->d:Lcom/inmobi/media/z10;

    if-ne v0, v1, :cond_1

    .line 4
    invoke-virtual {p0}, Lcom/inmobi/media/qi;->c()V

    .line 5
    :cond_1
    iget-object v0, p0, Lcom/inmobi/media/qi;->f:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_2

    goto :goto_0

    .line 6
    :cond_2
    iget-object v0, p0, Lcom/inmobi/media/qi;->f:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 175
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 176
    iget-object v0, p0, Lcom/inmobi/media/qi;->n:Landroidx/media3/exoplayer/ExoPlayer;

    .line 177
    iget-object v2, p0, Lcom/inmobi/media/qi;->B:Lcom/inmobi/media/ii;

    .line 178
    invoke-interface {v0, v2}, Landroidx/media3/exoplayer/ExoPlayer;->removeListener(Landroidx/media3/common/Player$Listener;)V

    goto :goto_0

    .line 349
    :cond_3
    iget-object v3, p0, Lcom/inmobi/media/qi;->c:Lkotlinx/coroutines/CoroutineScope;

    new-instance v6, Lcom/inmobi/media/li;

    const/4 v0, 0x0

    invoke-direct {v6, v0, p0}, Lcom/inmobi/media/li;-><init>(Lkotlin/coroutines/Continuation;Lcom/inmobi/media/qi;)V

    const/4 v7, 0x3

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 350
    :goto_0
    iget-object v0, p0, Lcom/inmobi/media/qi;->x:Lcom/inmobi/media/vf;

    invoke-virtual {v0}, Lcom/inmobi/media/vf;->a()V

    .line 351
    iget-object v0, p0, Lcom/inmobi/media/qi;->g:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 352
    iget-object v0, p0, Lcom/inmobi/media/qi;->i:Ljava/util/List;

    invoke-static {v0}, Lcom/inmobi/media/kc;->a(Ljava/util/List;)V

    return-void
.end method
