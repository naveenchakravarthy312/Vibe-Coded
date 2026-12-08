.class public final Lcom/inmobi/media/ii;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Landroidx/media3/common/Player$Listener;


# instance fields
.field public final synthetic a:Lcom/inmobi/media/qi;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/qi;)V
    .locals 0

    iput-object p1, p0, Lcom/inmobi/media/ii;->a:Lcom/inmobi/media/qi;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onIsLoadingChanged(Z)V
    .locals 1

    .line 1
    invoke-super {p0, p1}, Landroidx/media3/common/Player$Listener;->onIsLoadingChanged(Z)V

    .line 5
    iget-object v0, p0, Lcom/inmobi/media/ii;->a:Lcom/inmobi/media/qi;

    .line 6
    iget-object v0, v0, Lcom/inmobi/media/qi;->m:Landroid/widget/ProgressBar;

    if-nez p1, :cond_0

    const/16 p1, 0x8

    .line 7
    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 9
    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    .line 11
    :goto_0
    iget-object p1, p0, Lcom/inmobi/media/ii;->a:Lcom/inmobi/media/qi;

    .line 12
    iget-object p1, p1, Lcom/inmobi/media/qi;->n:Landroidx/media3/exoplayer/ExoPlayer;

    .line 13
    invoke-interface {p1}, Landroidx/media3/exoplayer/ExoPlayer;->getPlaybackState()I

    move-result p1

    const/4 v0, 0x3

    if-ne p1, v0, :cond_1

    iget-object p1, p0, Lcom/inmobi/media/ii;->a:Lcom/inmobi/media/qi;

    .line 14
    iget-object p1, p1, Lcom/inmobi/media/qi;->n:Landroidx/media3/exoplayer/ExoPlayer;

    .line 15
    invoke-interface {p1}, Landroidx/media3/exoplayer/ExoPlayer;->getBufferedPercentage()I

    move-result p1

    const/16 v0, 0x64

    if-ne p1, v0, :cond_1

    .line 16
    iget-object p1, p0, Lcom/inmobi/media/ii;->a:Lcom/inmobi/media/qi;

    sget-object v0, Lcom/inmobi/media/zi;->a:Lcom/inmobi/media/zi;

    .line 17
    invoke-virtual {p1, v0}, Lcom/inmobi/media/qi;->a(Lcom/inmobi/media/bi0;)V

    :cond_1
    return-void
.end method

.method public final onPlaybackStateChanged(I)V
    .locals 8

    .line 1
    invoke-super {p0, p1}, Landroidx/media3/common/Player$Listener;->onPlaybackStateChanged(I)V

    const/4 v0, 0x4

    if-ne p1, v0, :cond_1

    .line 4
    iget-object p1, p0, Lcom/inmobi/media/ii;->a:Lcom/inmobi/media/qi;

    .line 5
    iget-object p1, p1, Lcom/inmobi/media/qi;->b:Lcom/inmobi/media/am;

    if-eqz p1, :cond_0

    .line 6
    check-cast p1, Lcom/inmobi/media/bm;

    const-string v0, "HtmlMediaPlayer"

    const-string v1, "Playback ended"

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 7
    :cond_0
    iget-object p1, p0, Lcom/inmobi/media/ii;->a:Lcom/inmobi/media/qi;

    .line 8
    iget-object p1, p1, Lcom/inmobi/media/qi;->x:Lcom/inmobi/media/vf;

    .line 9
    iget v0, p1, Lcom/inmobi/media/vf;->g:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    .line 10
    iput v1, p1, Lcom/inmobi/media/vf;->g:I

    .line 11
    iget-object v0, p1, Lcom/inmobi/media/vf;->a:Landroidx/media3/common/Player;

    invoke-interface {v0}, Landroidx/media3/common/Player;->getDuration()J

    move-result-wide v0

    .line 12
    iget-object v2, p1, Lcom/inmobi/media/vf;->b:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v3

    invoke-virtual {v3}, Lkotlinx/coroutines/MainCoroutineDispatcher;->getImmediate()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v3

    new-instance v5, Lcom/inmobi/media/rf;

    const/4 v4, 0x0

    invoke-direct {v5, p1, v0, v1, v4}, Lcom/inmobi/media/rf;-><init>(Lcom/inmobi/media/vf;JLkotlin/coroutines/Continuation;)V

    const/4 v6, 0x2

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_1
    return-void
.end method

.method public final onPlayerError(Landroidx/media3/common/PlaybackException;)V
    .locals 4

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/ii;->a:Lcom/inmobi/media/qi;

    .line 2
    iget-object v0, v0, Lcom/inmobi/media/qi;->b:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    .line 3
    invoke-virtual {p1}, Landroidx/media3/common/PlaybackException;->getErrorCodeName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Playback error: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "HtmlMediaPlayer"

    invoke-virtual {v0, v2, v1, p1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Exception;)V

    .line 4
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/ii;->a:Lcom/inmobi/media/qi;

    sget-object v1, Lcom/inmobi/media/z10;->g:Lcom/inmobi/media/z10;

    .line 5
    iget-object v0, v0, Lcom/inmobi/media/qi;->j:Ljava/util/concurrent/atomic/AtomicReference;

    .line 6
    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 7
    iget-object v0, p0, Lcom/inmobi/media/ii;->a:Lcom/inmobi/media/qi;

    .line 8
    new-instance v1, Lcom/inmobi/media/ads/common/models/HtmlVideoPlaybackError;

    .line 9
    iget v2, p1, Landroidx/media3/common/PlaybackException;->errorCode:I

    int-to-short v2, v2

    .line 10
    invoke-virtual {p1}, Landroidx/media3/common/PlaybackException;->getErrorCodeName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 11
    invoke-direct {v1, v2, p1}, Lcom/inmobi/media/ads/common/models/HtmlVideoPlaybackError;-><init>(SLjava/lang/String;)V

    .line 12
    invoke-virtual {v0, v1}, Lcom/inmobi/media/qi;->a(Lcom/inmobi/media/bi0;)V

    .line 13
    iget-object p1, p0, Lcom/inmobi/media/ii;->a:Lcom/inmobi/media/qi;

    invoke-virtual {p1}, Lcom/inmobi/media/qi;->f()V

    return-void
.end method

.method public final onTracksChanged(Landroidx/media3/common/Tracks;)V
    .locals 9

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-virtual {p1}, Landroidx/media3/common/Tracks;->getGroups()Lcom/google/common/collect/ImmutableList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Ljava/util/AbstractCollection;->size()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :cond_0
    if-ge v2, v0, :cond_1

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    move-object v4, v3

    check-cast v4, Landroidx/media3/common/Tracks$Group;

    invoke-virtual {v4}, Landroidx/media3/common/Tracks$Group;->getType()I

    move-result v4

    const/4 v5, 0x2

    if-ne v4, v5, :cond_0

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    :goto_0
    check-cast v3, Landroidx/media3/common/Tracks$Group;

    if-eqz v3, :cond_3

    .line 2
    iget-object p1, p0, Lcom/inmobi/media/ii;->a:Lcom/inmobi/media/qi;

    .line 3
    invoke-virtual {v3}, Landroidx/media3/common/Tracks$Group;->getMediaTrackGroup()Landroidx/media3/common/TrackGroup;

    move-result-object v0

    iget v0, v0, Landroidx/media3/common/TrackGroup;->length:I

    :goto_1
    if-ge v1, v0, :cond_3

    .line 4
    invoke-virtual {v3}, Landroidx/media3/common/Tracks$Group;->getMediaTrackGroup()Landroidx/media3/common/TrackGroup;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroidx/media3/common/TrackGroup;->getFormat(I)Landroidx/media3/common/Format;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    iget-object v4, p1, Lcom/inmobi/media/qi;->b:Lcom/inmobi/media/am;

    if-eqz v4, :cond_2

    .line 6
    iget v5, v2, Landroidx/media3/common/Format;->width:I

    iget v6, v2, Landroidx/media3/common/Format;->height:I

    iget-object v2, v2, Landroidx/media3/common/Format;->sampleMimeType:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "Metadata loaded: "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, "x"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 7
    check-cast v4, Lcom/inmobi/media/bm;

    const-string v5, "HtmlMediaPlayer"

    invoke-virtual {v4, v5, v2}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 11
    :cond_2
    sget-object v2, Lcom/inmobi/media/lj;->a:Lcom/inmobi/media/lj;

    .line 12
    invoke-virtual {p1, v2}, Lcom/inmobi/media/qi;->a(Lcom/inmobi/media/bi0;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_3
    return-void
.end method

.method public final onVideoSizeChanged(Landroidx/media3/common/VideoSize;)V
    .locals 6

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/ii;->a:Lcom/inmobi/media/qi;

    .line 2
    iget-object v0, v0, Lcom/inmobi/media/qi;->b:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    .line 3
    iget v1, p1, Landroidx/media3/common/VideoSize;->width:I

    iget v2, p1, Landroidx/media3/common/VideoSize;->height:I

    iget v3, p1, Landroidx/media3/common/VideoSize;->pixelWidthHeightRatio:F

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "onVideoSizeChanged: width="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, ", height="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", ratio="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 4
    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "HtmlMediaPlayer"

    invoke-virtual {v0, v2, v1}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 8
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/ii;->a:Lcom/inmobi/media/qi;

    iget v1, p1, Landroidx/media3/common/VideoSize;->width:I

    .line 9
    iget-object v0, v0, Lcom/inmobi/media/qi;->z:Lcom/inmobi/media/rj;

    .line 10
    iget p1, p1, Landroidx/media3/common/VideoSize;->height:I

    .line 11
    iget-object v0, v0, Lcom/inmobi/media/rj;->d:Lcom/inmobi/media/si;

    .line 12
    invoke-virtual {v0, v1, p1}, Lcom/inmobi/media/si;->a(II)V

    return-void
.end method

.method public final onVolumeChanged(F)V
    .locals 2

    .line 1
    invoke-super {p0, p1}, Landroidx/media3/common/Player$Listener;->onVolumeChanged(F)V

    const/4 v0, 0x0

    cmpg-float v0, p1, v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/high16 v0, 0x3f800000    # 1.0f

    cmpg-float p1, p1, v0

    if-nez p1, :cond_1

    :goto_0
    return-void

    .line 3
    :cond_1
    iget-object p1, p0, Lcom/inmobi/media/ii;->a:Lcom/inmobi/media/qi;

    .line 4
    new-instance v0, Lcom/inmobi/media/gm0;

    .line 5
    iget-object v1, p1, Lcom/inmobi/media/qi;->y:Lcom/inmobi/media/vi;

    .line 6
    iget-boolean v1, v1, Lcom/inmobi/media/vi;->e:Z

    .line 7
    invoke-direct {v0}, Lcom/inmobi/media/gm0;-><init>()V

    .line 8
    invoke-virtual {p1, v0}, Lcom/inmobi/media/qi;->a(Lcom/inmobi/media/bi0;)V

    return-void
.end method
