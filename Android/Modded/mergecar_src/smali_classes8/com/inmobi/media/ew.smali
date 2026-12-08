.class public final Lcom/inmobi/media/ew;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic a:Lcom/inmobi/media/hw;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/hw;Lkotlin/coroutines/Continuation;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/ew;->a:Lcom/inmobi/media/hw;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    .line 1
    new-instance p1, Lcom/inmobi/media/ew;

    iget-object v0, p0, Lcom/inmobi/media/ew;->a:Lcom/inmobi/media/hw;

    invoke-direct {p1, v0, p2}, Lcom/inmobi/media/ew;-><init>(Lcom/inmobi/media/hw;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 1
    new-instance p1, Lcom/inmobi/media/ew;

    iget-object v0, p0, Lcom/inmobi/media/ew;->a:Lcom/inmobi/media/hw;

    invoke-direct {p1, v0, p2}, Lcom/inmobi/media/ew;-><init>(Lcom/inmobi/media/hw;Lkotlin/coroutines/Continuation;)V

    .line 2
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/inmobi/media/ew;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 2
    iget-object p1, p0, Lcom/inmobi/media/ew;->a:Lcom/inmobi/media/hw;

    .line 3
    iget-object v0, p1, Lcom/inmobi/media/hw;->b:Lcom/inmobi/media/bk0;

    .line 4
    iget-boolean v0, v0, Lcom/inmobi/media/bk0;->b:Z

    .line 5
    iget-object p1, p1, Lcom/inmobi/media/hw;->l:Lcom/inmobi/media/qk0;

    if-eqz v0, :cond_0

    .line 6
    invoke-virtual {p1}, Lcom/inmobi/media/qk0;->c()V

    const/4 v0, -0x1

    .line 7
    iput v0, p1, Lcom/inmobi/media/qk0;->g:I

    .line 8
    invoke-virtual {p1}, Lcom/inmobi/media/qk0;->b()V

    .line 9
    iget-object p1, p0, Lcom/inmobi/media/ew;->a:Lcom/inmobi/media/hw;

    .line 10
    iget-object p1, p1, Lcom/inmobi/media/hw;->j:Landroid/media/MediaPlayer;

    .line 11
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, 0x0

    .line 71
    :try_start_0
    invoke-virtual {p1, v0}, Landroid/media/MediaPlayer;->seekTo(I)V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    .line 72
    :catch_0
    iget-object p1, p0, Lcom/inmobi/media/ew;->a:Lcom/inmobi/media/hw;

    .line 73
    iget-object p1, p1, Lcom/inmobi/media/hw;->j:Landroid/media/MediaPlayer;

    .line 74
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 146
    :try_start_1
    invoke-static {p1}, Lcom/safedk/android/internal/partials/InMobiVideoBridge;->MediaPlayerStart(Landroid/media/MediaPlayer;)V
    :try_end_1
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    .line 147
    :cond_0
    invoke-virtual {p1}, Lcom/inmobi/media/qk0;->c()V

    .line 148
    iget-object p1, p0, Lcom/inmobi/media/ew;->a:Lcom/inmobi/media/hw;

    .line 149
    iget-object p1, p1, Lcom/inmobi/media/hw;->m:Lcom/inmobi/media/al0;

    .line 150
    iget-object p1, p1, Lcom/inmobi/media/al0;->i:Lcom/inmobi/media/hk0;

    .line 151
    iget-object p1, p1, Lcom/inmobi/media/hk0;->d:Lkotlin/Lazy;

    .line 152
    invoke-interface {p1}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/inmobi/media/d20;

    .line 153
    invoke-virtual {p1}, Lcom/inmobi/media/d20;->b()V

    .line 154
    iget-object p1, p0, Lcom/inmobi/media/ew;->a:Lcom/inmobi/media/hw;

    sget-object v0, Lcom/inmobi/media/z10;->f:Lcom/inmobi/media/z10;

    .line 155
    iput-object v0, p1, Lcom/inmobi/media/hw;->g:Lcom/inmobi/media/z10;

    .line 156
    :catch_1
    :goto_0
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
