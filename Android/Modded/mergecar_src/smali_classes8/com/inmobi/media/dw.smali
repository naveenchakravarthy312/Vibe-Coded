.class public final Lcom/inmobi/media/dw;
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
    iput-object p1, p0, Lcom/inmobi/media/dw;->a:Lcom/inmobi/media/hw;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    .line 1
    new-instance p1, Lcom/inmobi/media/dw;

    iget-object v0, p0, Lcom/inmobi/media/dw;->a:Lcom/inmobi/media/hw;

    invoke-direct {p1, v0, p2}, Lcom/inmobi/media/dw;-><init>(Lcom/inmobi/media/hw;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 1
    new-instance p1, Lcom/inmobi/media/dw;

    iget-object v0, p0, Lcom/inmobi/media/dw;->a:Lcom/inmobi/media/hw;

    invoke-direct {p1, v0, p2}, Lcom/inmobi/media/dw;-><init>(Lcom/inmobi/media/hw;Lkotlin/coroutines/Continuation;)V

    .line 2
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/inmobi/media/dw;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 3
    :try_start_0
    iget-object p1, p0, Lcom/inmobi/media/dw;->a:Lcom/inmobi/media/hw;

    .line 4
    iget-object p1, p1, Lcom/inmobi/media/hw;->j:Landroid/media/MediaPlayer;

    .line 5
    invoke-static {p1}, Lcom/safedk/android/internal/partials/InMobiVideoBridge;->MediaPlayerRelease(Landroid/media/MediaPlayer;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 7
    iget-object v0, p0, Lcom/inmobi/media/dw;->a:Lcom/inmobi/media/hw;

    .line 8
    iget-object v0, v0, Lcom/inmobi/media/hw;->c:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    .line 9
    check-cast v0, Lcom/inmobi/media/bm;

    const-string v1, "NativeMediaPlayer"

    const-string v2, "Failed to release MediaPlayer"

    invoke-virtual {v0, v1, v2, p1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Exception;)V

    .line 11
    :cond_0
    :goto_0
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
