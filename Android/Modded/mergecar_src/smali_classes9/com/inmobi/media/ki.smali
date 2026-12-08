.class public final Lcom/inmobi/media/ki;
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
    iput-object p2, p0, Lcom/inmobi/media/ki;->a:Lcom/inmobi/media/qi;

    const/4 p2, 0x2

    invoke-direct {p0, p2, p1}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    .line 1
    new-instance p1, Lcom/inmobi/media/ki;

    iget-object v0, p0, Lcom/inmobi/media/ki;->a:Lcom/inmobi/media/qi;

    invoke-direct {p1, p2, v0}, Lcom/inmobi/media/ki;-><init>(Lkotlin/coroutines/Continuation;Lcom/inmobi/media/qi;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 1
    new-instance p1, Lcom/inmobi/media/ki;

    iget-object v0, p0, Lcom/inmobi/media/ki;->a:Lcom/inmobi/media/qi;

    invoke-direct {p1, p2, v0}, Lcom/inmobi/media/ki;-><init>(Lkotlin/coroutines/Continuation;Lcom/inmobi/media/qi;)V

    .line 2
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/inmobi/media/ki;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 47
    iget-object p1, p0, Lcom/inmobi/media/ki;->a:Lcom/inmobi/media/qi;

    .line 48
    iget-object p1, p1, Lcom/inmobi/media/qi;->n:Landroidx/media3/exoplayer/ExoPlayer;

    .line 49
    invoke-static {p1}, Lcom/safedk/android/internal/partials/InMobiVideoBridge;->exoPlayer3Stop(Landroidx/media3/common/Player;)V

    .line 50
    iget-object p1, p0, Lcom/inmobi/media/ki;->a:Lcom/inmobi/media/qi;

    .line 51
    iget-object p1, p1, Lcom/inmobi/media/qi;->n:Landroidx/media3/exoplayer/ExoPlayer;

    .line 52
    invoke-interface {p1}, Landroidx/media3/exoplayer/ExoPlayer;->clearMediaItems()V

    .line 53
    iget-object p1, p0, Lcom/inmobi/media/ki;->a:Lcom/inmobi/media/qi;

    .line 54
    iget-object p1, p1, Lcom/inmobi/media/qi;->n:Landroidx/media3/exoplayer/ExoPlayer;

    .line 55
    invoke-static {p1}, Lcom/safedk/android/internal/partials/InMobiVideoBridge;->exoPlayer3Release(Landroidx/media3/common/Player;)V

    .line 56
    iget-object p1, p0, Lcom/inmobi/media/ki;->a:Lcom/inmobi/media/qi;

    .line 57
    iget-object p1, p1, Lcom/inmobi/media/qi;->z:Lcom/inmobi/media/rj;

    .line 58
    invoke-virtual {p1}, Lcom/inmobi/media/rj;->a()V

    .line 59
    iget-object p1, p0, Lcom/inmobi/media/ki;->a:Lcom/inmobi/media/qi;

    .line 60
    iget-object p1, p1, Lcom/inmobi/media/qi;->y:Lcom/inmobi/media/vi;

    .line 61
    iget-object p1, p1, Lcom/inmobi/media/vi;->d:Lcom/inmobi/media/f6;

    .line 62
    invoke-virtual {p1}, Lcom/inmobi/media/f6;->c()V

    .line 63
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
