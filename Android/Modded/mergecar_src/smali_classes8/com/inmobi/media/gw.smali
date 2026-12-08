.class public final Lcom/inmobi/media/gw;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lcom/inmobi/media/ua0;


# instance fields
.field public final synthetic a:Lcom/inmobi/media/hw;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/hw;)V
    .locals 0

    iput-object p1, p0, Lcom/inmobi/media/gw;->a:Lcom/inmobi/media/hw;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 5

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/gw;->a:Lcom/inmobi/media/hw;

    .line 2
    iget-object v1, v0, Lcom/inmobi/media/hw;->g:Lcom/inmobi/media/z10;

    .line 3
    sget-object v2, Lcom/inmobi/media/z10;->d:Lcom/inmobi/media/z10;

    if-eq v1, v2, :cond_0

    return-void

    .line 8
    :cond_0
    iget-object v1, v0, Lcom/inmobi/media/hw;->j:Landroid/media/MediaPlayer;

    .line 9
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 93
    :try_start_0
    invoke-static {v1}, Lcom/safedk/android/internal/partials/InMobiVideoBridge;->MediaPlayerPause(Landroid/media/MediaPlayer;)V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    .line 94
    :catch_0
    iget-object v1, v0, Lcom/inmobi/media/hw;->l:Lcom/inmobi/media/qk0;

    invoke-virtual {v1}, Lcom/inmobi/media/qk0;->c()V

    .line 95
    iget-object v1, v0, Lcom/inmobi/media/hw;->k:Lcom/inmobi/media/pw;

    .line 96
    iget-object v2, v1, Lcom/inmobi/media/pw;->b:Lkotlinx/coroutines/CoroutineScope;

    .line 97
    new-instance v3, Lcom/inmobi/media/mw;

    const/4 v4, 0x0

    invoke-direct {v3, v1, v4}, Lcom/inmobi/media/mw;-><init>(Lcom/inmobi/media/pw;Lkotlin/coroutines/Continuation;)V

    invoke-static {v2, v3}, Lcom/inmobi/media/kc;->a(Lkotlinx/coroutines/CoroutineScope;Lkotlin/jvm/functions/Function2;)Lkotlinx/coroutines/Job;

    .line 98
    new-instance v1, Lcom/inmobi/media/zj0;

    iget-object v2, v0, Lcom/inmobi/media/hw;->j:Landroid/media/MediaPlayer;

    invoke-virtual {v2}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v2

    int-to-long v2, v2

    invoke-direct {v1, v2, v3}, Lcom/inmobi/media/zj0;-><init>(J)V

    .line 99
    iget-object v2, v0, Lcom/inmobi/media/hw;->h:Lkotlinx/coroutines/flow/MutableSharedFlow;

    iget-object v3, v0, Lcom/inmobi/media/hw;->a:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {v2, v3, v1}, Lcom/inmobi/media/kc;->a(Lkotlinx/coroutines/flow/MutableSharedFlow;Lkotlinx/coroutines/CoroutineScope;Lcom/inmobi/media/ns;)V

    .line 100
    sget-object v1, Lcom/inmobi/media/z10;->e:Lcom/inmobi/media/z10;

    iput-object v1, v0, Lcom/inmobi/media/hw;->g:Lcom/inmobi/media/z10;

    return-void
.end method

.method public final b()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/gw;->a:Lcom/inmobi/media/hw;

    .line 2
    iget-object v1, v0, Lcom/inmobi/media/hw;->g:Lcom/inmobi/media/z10;

    .line 3
    sget-object v2, Lcom/inmobi/media/z10;->f:Lcom/inmobi/media/z10;

    if-eq v1, v2, :cond_0

    goto :goto_0

    .line 4
    :cond_0
    iget-object v0, v0, Lcom/inmobi/media/hw;->j:Landroid/media/MediaPlayer;

    .line 5
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v1, 0x0

    .line 65
    :try_start_0
    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->seekTo(I)V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_0
    return-void
.end method

.method public final c()V
    .locals 5

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/gw;->a:Lcom/inmobi/media/hw;

    .line 2
    iget-object v1, v0, Lcom/inmobi/media/hw;->g:Lcom/inmobi/media/z10;

    .line 3
    sget-object v2, Lcom/inmobi/media/z10;->e:Lcom/inmobi/media/z10;

    if-eq v1, v2, :cond_0

    sget-object v2, Lcom/inmobi/media/z10;->c:Lcom/inmobi/media/z10;

    if-ne v1, v2, :cond_1

    .line 4
    :cond_0
    iget-object v1, v0, Lcom/inmobi/media/hw;->i:Landroid/widget/RelativeLayout;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v2, v0, Lcom/inmobi/media/hw;->b:Lcom/inmobi/media/bk0;

    .line 5
    iget-boolean v2, v2, Lcom/inmobi/media/bk0;->a:Z

    .line 6
    invoke-static {v1, v2}, Lcom/inmobi/media/ck0;->a(Landroid/content/Context;Z)Z

    move-result v1

    if-nez v1, :cond_2

    :cond_1
    return-void

    .line 11
    :cond_2
    iget-object v1, v0, Lcom/inmobi/media/hw;->k:Lcom/inmobi/media/pw;

    .line 12
    iget-object v2, v1, Lcom/inmobi/media/pw;->b:Lkotlinx/coroutines/CoroutineScope;

    .line 13
    new-instance v3, Lcom/inmobi/media/nw;

    const/4 v4, 0x0

    invoke-direct {v3, v1, v4}, Lcom/inmobi/media/nw;-><init>(Lcom/inmobi/media/pw;Lkotlin/coroutines/Continuation;)V

    invoke-static {v2, v3}, Lcom/inmobi/media/kc;->a(Lkotlinx/coroutines/CoroutineScope;Lkotlin/jvm/functions/Function2;)Lkotlinx/coroutines/Job;

    .line 14
    iget-object v1, v0, Lcom/inmobi/media/hw;->l:Lcom/inmobi/media/qk0;

    invoke-virtual {v1}, Lcom/inmobi/media/qk0;->b()V

    .line 15
    iget-object v1, v0, Lcom/inmobi/media/hw;->j:Landroid/media/MediaPlayer;

    .line 16
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 88
    :try_start_0
    invoke-static {v1}, Lcom/safedk/android/internal/partials/InMobiVideoBridge;->MediaPlayerStart(Landroid/media/MediaPlayer;)V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    .line 89
    :catch_0
    new-instance v1, Lcom/inmobi/media/sk0;

    iget-object v2, v0, Lcom/inmobi/media/hw;->j:Landroid/media/MediaPlayer;

    invoke-virtual {v2}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v2

    int-to-long v2, v2

    invoke-direct {v1, v2, v3}, Lcom/inmobi/media/sk0;-><init>(J)V

    .line 90
    iget-object v2, v0, Lcom/inmobi/media/hw;->h:Lkotlinx/coroutines/flow/MutableSharedFlow;

    iget-object v3, v0, Lcom/inmobi/media/hw;->a:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {v2, v3, v1}, Lcom/inmobi/media/kc;->a(Lkotlinx/coroutines/flow/MutableSharedFlow;Lkotlinx/coroutines/CoroutineScope;Lcom/inmobi/media/ns;)V

    .line 91
    sget-object v1, Lcom/inmobi/media/z10;->d:Lcom/inmobi/media/z10;

    iput-object v1, v0, Lcom/inmobi/media/hw;->g:Lcom/inmobi/media/z10;

    return-void
.end method
