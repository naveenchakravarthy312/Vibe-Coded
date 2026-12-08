.class public final Lcom/inmobi/media/gi;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic a:Lcom/inmobi/media/qi;


# direct methods
.method public constructor <init>(Lkotlin/coroutines/Continuation;Lcom/inmobi/media/qi;)V
    .locals 0

    .line 1
    iput-object p2, p0, Lcom/inmobi/media/gi;->a:Lcom/inmobi/media/qi;

    const/4 p2, 0x2

    invoke-direct {p0, p2, p1}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    .line 1
    new-instance p1, Lcom/inmobi/media/gi;

    iget-object v0, p0, Lcom/inmobi/media/gi;->a:Lcom/inmobi/media/qi;

    invoke-direct {p1, p2, v0}, Lcom/inmobi/media/gi;-><init>(Lkotlin/coroutines/Continuation;Lcom/inmobi/media/qi;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 1
    new-instance p1, Lcom/inmobi/media/gi;

    iget-object v0, p0, Lcom/inmobi/media/gi;->a:Lcom/inmobi/media/qi;

    invoke-direct {p1, p2, v0}, Lcom/inmobi/media/gi;-><init>(Lkotlin/coroutines/Continuation;Lcom/inmobi/media/qi;)V

    .line 2
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/inmobi/media/gi;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 308
    iget-object p1, p0, Lcom/inmobi/media/gi;->a:Lcom/inmobi/media/qi;

    .line 309
    iget-object p1, p1, Lcom/inmobi/media/qi;->n:Landroidx/media3/exoplayer/ExoPlayer;

    .line 310
    invoke-static {p1}, Lcom/safedk/android/internal/partials/InMobiVideoBridge;->exoPlayer3Pause(Landroidx/media3/common/Player;)V

    .line 311
    iget-object p1, p0, Lcom/inmobi/media/gi;->a:Lcom/inmobi/media/qi;

    .line 312
    iget-object p1, p1, Lcom/inmobi/media/qi;->x:Lcom/inmobi/media/vf;

    .line 313
    invoke-virtual {p1}, Lcom/inmobi/media/vf;->a()V

    .line 314
    iget-object p1, p0, Lcom/inmobi/media/gi;->a:Lcom/inmobi/media/qi;

    .line 315
    iget-object p1, p1, Lcom/inmobi/media/qi;->y:Lcom/inmobi/media/vi;

    .line 316
    iget-object v0, p1, Lcom/inmobi/media/vi;->b:Landroidx/media3/common/Player;

    const/4 v1, 0x0

    .line 317
    invoke-interface {v0, v1}, Landroidx/media3/common/Player;->setVolume(F)V

    .line 318
    iget-object p1, p1, Lcom/inmobi/media/vi;->d:Lcom/inmobi/media/f6;

    invoke-virtual {p1}, Lcom/inmobi/media/f6;->a()V

    .line 319
    iget-object p1, p0, Lcom/inmobi/media/gi;->a:Lcom/inmobi/media/qi;

    sget-object v0, Lcom/inmobi/media/z10;->e:Lcom/inmobi/media/z10;

    .line 320
    iget-object p1, p1, Lcom/inmobi/media/qi;->j:Ljava/util/concurrent/atomic/AtomicReference;

    .line 321
    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 322
    iget-object p1, p0, Lcom/inmobi/media/gi;->a:Lcom/inmobi/media/qi;

    new-instance v0, Lcom/inmobi/media/zj0;

    .line 323
    iget-object v1, p1, Lcom/inmobi/media/qi;->n:Landroidx/media3/exoplayer/ExoPlayer;

    .line 324
    invoke-interface {v1}, Landroidx/media3/exoplayer/ExoPlayer;->getCurrentPosition()J

    move-result-wide v1

    invoke-direct {v0, v1, v2}, Lcom/inmobi/media/zj0;-><init>(J)V

    .line 325
    invoke-virtual {p1, v0}, Lcom/inmobi/media/qi;->a(Lcom/inmobi/media/bi0;)V

    .line 326
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
