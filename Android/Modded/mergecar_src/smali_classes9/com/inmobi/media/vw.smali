.class public final Lcom/inmobi/media/vw;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic a:Lcom/inmobi/media/hx;

.field public final synthetic b:Z


# direct methods
.method public constructor <init>(Lcom/inmobi/media/hx;ZLkotlin/coroutines/Continuation;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/vw;->a:Lcom/inmobi/media/hx;

    iput-boolean p2, p0, Lcom/inmobi/media/vw;->b:Z

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    .line 1
    new-instance p1, Lcom/inmobi/media/vw;

    iget-object v0, p0, Lcom/inmobi/media/vw;->a:Lcom/inmobi/media/hx;

    iget-boolean v1, p0, Lcom/inmobi/media/vw;->b:Z

    invoke-direct {p1, v0, v1, p2}, Lcom/inmobi/media/vw;-><init>(Lcom/inmobi/media/hx;ZLkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 1
    new-instance p1, Lcom/inmobi/media/vw;

    iget-object v0, p0, Lcom/inmobi/media/vw;->a:Lcom/inmobi/media/hx;

    iget-boolean v1, p0, Lcom/inmobi/media/vw;->b:Z

    invoke-direct {p1, v0, v1, p2}, Lcom/inmobi/media/vw;-><init>(Lcom/inmobi/media/hx;ZLkotlin/coroutines/Continuation;)V

    .line 2
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/inmobi/media/vw;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 2
    iget-object p1, p0, Lcom/inmobi/media/vw;->a:Lcom/inmobi/media/hx;

    .line 3
    iget-object p1, p1, Lcom/inmobi/media/hx;->h:Lcom/inmobi/ads/controllers/PublisherCallbacks;

    .line 4
    iget-boolean v0, p0, Lcom/inmobi/media/vw;->b:Z

    invoke-virtual {p1, v0}, Lcom/inmobi/ads/controllers/PublisherCallbacks;->onAudioStateChanged(Z)V

    .line 5
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
