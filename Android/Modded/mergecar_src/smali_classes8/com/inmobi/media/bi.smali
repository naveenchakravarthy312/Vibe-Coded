.class public final Lcom/inmobi/media/bi;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic a:Lcom/inmobi/media/qi;

.field public final synthetic b:Lcom/inmobi/media/jj;


# direct methods
.method public constructor <init>(Lkotlin/coroutines/Continuation;Lcom/inmobi/media/qi;Lcom/inmobi/media/jj;)V
    .locals 0

    .line 1
    iput-object p2, p0, Lcom/inmobi/media/bi;->a:Lcom/inmobi/media/qi;

    iput-object p3, p0, Lcom/inmobi/media/bi;->b:Lcom/inmobi/media/jj;

    const/4 p2, 0x2

    invoke-direct {p0, p2, p1}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    .line 1
    new-instance p1, Lcom/inmobi/media/bi;

    iget-object v0, p0, Lcom/inmobi/media/bi;->a:Lcom/inmobi/media/qi;

    iget-object v1, p0, Lcom/inmobi/media/bi;->b:Lcom/inmobi/media/jj;

    invoke-direct {p1, p2, v0, v1}, Lcom/inmobi/media/bi;-><init>(Lkotlin/coroutines/Continuation;Lcom/inmobi/media/qi;Lcom/inmobi/media/jj;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 1
    new-instance p1, Lcom/inmobi/media/bi;

    iget-object v0, p0, Lcom/inmobi/media/bi;->a:Lcom/inmobi/media/qi;

    iget-object v1, p0, Lcom/inmobi/media/bi;->b:Lcom/inmobi/media/jj;

    invoke-direct {p1, p2, v0, v1}, Lcom/inmobi/media/bi;-><init>(Lkotlin/coroutines/Continuation;Lcom/inmobi/media/qi;Lcom/inmobi/media/jj;)V

    .line 2
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/inmobi/media/bi;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 185
    iget-object p1, p0, Lcom/inmobi/media/bi;->a:Lcom/inmobi/media/qi;

    sget-object v0, Lcom/inmobi/media/z10;->c:Lcom/inmobi/media/z10;

    .line 186
    iget-object p1, p1, Lcom/inmobi/media/qi;->j:Ljava/util/concurrent/atomic/AtomicReference;

    .line 187
    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 188
    iget-object p1, p0, Lcom/inmobi/media/bi;->a:Lcom/inmobi/media/qi;

    .line 189
    iget-object p1, p1, Lcom/inmobi/media/qi;->n:Landroidx/media3/exoplayer/ExoPlayer;

    const-wide/16 v0, 0x0

    .line 190
    invoke-interface {p1, v0, v1}, Landroidx/media3/exoplayer/ExoPlayer;->seekTo(J)V

    .line 191
    iget-object p1, p0, Lcom/inmobi/media/bi;->a:Lcom/inmobi/media/qi;

    .line 192
    iget-object p1, p1, Lcom/inmobi/media/qi;->z:Lcom/inmobi/media/rj;

    .line 193
    iget-boolean v0, p1, Lcom/inmobi/media/rj;->g:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 194
    :cond_0
    iget-object v0, p1, Lcom/inmobi/media/rj;->e:Landroid/view/Surface;

    if-eqz v0, :cond_1

    const/4 v1, 0x1

    .line 195
    iput-boolean v1, p1, Lcom/inmobi/media/rj;->g:Z

    .line 196
    iget-object p1, p1, Lcom/inmobi/media/rj;->b:Landroidx/media3/common/Player;

    invoke-interface {p1, v0}, Landroidx/media3/common/Player;->setVideoSurface(Landroid/view/Surface;)V

    .line 197
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/inmobi/media/bi;->a:Lcom/inmobi/media/qi;

    .line 199
    new-instance v0, Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlaybackState;

    invoke-direct {v0}, Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlaybackState;-><init>()V

    .line 200
    iget-object v1, p0, Lcom/inmobi/media/bi;->b:Lcom/inmobi/media/jj;

    .line 201
    iget-wide v1, v1, Lcom/inmobi/media/jj;->b:J

    long-to-float v1, v1

    const/high16 v2, 0x447a0000    # 1000.0f

    div-float/2addr v1, v2

    .line 202
    invoke-virtual {v0, v1}, Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlaybackState;->setDuration(F)V

    .line 203
    iget-object v1, p0, Lcom/inmobi/media/bi;->b:Lcom/inmobi/media/jj;

    .line 204
    iget-object v1, v1, Lcom/inmobi/media/jj;->a:Ljava/lang/String;

    .line 205
    invoke-virtual {v0, v1}, Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlaybackState;->setVideoUrl(Ljava/lang/String;)V

    .line 206
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iget-object v1, p0, Lcom/inmobi/media/bi;->a:Lcom/inmobi/media/qi;

    .line 207
    iget-wide v5, v1, Lcom/inmobi/media/qi;->s:J

    sub-long/2addr v3, v5

    .line 208
    invoke-static {v3, v4}, Lkotlin/coroutines/jvm/internal/Boxing;->boxLong(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlaybackState;->setLatency(Ljava/lang/Long;)V

    .line 209
    iget-object v1, p0, Lcom/inmobi/media/bi;->a:Lcom/inmobi/media/qi;

    .line 210
    iget-object v1, v1, Lcom/inmobi/media/qi;->y:Lcom/inmobi/media/vi;

    .line 211
    iget-boolean v1, v1, Lcom/inmobi/media/vi;->e:Z

    .line 212
    invoke-virtual {v0, v1}, Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlaybackState;->setMuted(Z)V

    .line 213
    sget-object v1, Lcom/inmobi/media/mj;->a:[Lcom/inmobi/media/mj;

    const-string v1, "ready"

    invoke-virtual {v0, v1}, Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlaybackState;->setState(Ljava/lang/String;)V

    .line 214
    iget-object v1, p0, Lcom/inmobi/media/bi;->a:Lcom/inmobi/media/qi;

    .line 215
    iget-object v1, v1, Lcom/inmobi/media/qi;->n:Landroidx/media3/exoplayer/ExoPlayer;

    .line 216
    invoke-interface {v1}, Landroidx/media3/exoplayer/ExoPlayer;->getCurrentPosition()J

    move-result-wide v3

    long-to-float v1, v3

    div-float/2addr v1, v2

    invoke-virtual {v0, v1}, Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlaybackState;->setTime(F)V

    .line 218
    iget-object v1, p0, Lcom/inmobi/media/bi;->b:Lcom/inmobi/media/jj;

    .line 219
    iget v1, v1, Lcom/inmobi/media/jj;->c:I

    .line 220
    new-instance v2, Lcom/inmobi/media/kj;

    invoke-direct {v2, v0, v1}, Lcom/inmobi/media/kj;-><init>(Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlaybackState;I)V

    .line 221
    invoke-virtual {p1, v2}, Lcom/inmobi/media/qi;->a(Lcom/inmobi/media/bi0;)V

    .line 222
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
