.class public final Lcom/inmobi/media/ng;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic a:Lcom/inmobi/media/mu;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/mu;Lkotlin/coroutines/Continuation;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/ng;->a:Lcom/inmobi/media/mu;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    .line 1
    new-instance p1, Lcom/inmobi/media/ng;

    iget-object v0, p0, Lcom/inmobi/media/ng;->a:Lcom/inmobi/media/mu;

    invoke-direct {p1, v0, p2}, Lcom/inmobi/media/ng;-><init>(Lcom/inmobi/media/mu;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 1
    new-instance p1, Lcom/inmobi/media/ng;

    iget-object v0, p0, Lcom/inmobi/media/ng;->a:Lcom/inmobi/media/mu;

    invoke-direct {p1, v0, p2}, Lcom/inmobi/media/ng;-><init>(Lcom/inmobi/media/mu;Lkotlin/coroutines/Continuation;)V

    .line 2
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/inmobi/media/ng;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 2
    iget-object p1, p0, Lcom/inmobi/media/ng;->a:Lcom/inmobi/media/mu;

    .line 3
    iget-object v0, p1, Lcom/inmobi/media/og;->d:Lcom/inmobi/ads/controllers/PublisherCallbacks;

    .line 4
    iget-object p1, p1, Lcom/inmobi/media/f0;->a:Lcom/inmobi/media/e0;

    .line 5
    iget-object p1, p1, Lcom/inmobi/media/e0;->b:Lcom/inmobi/media/n0;

    .line 6
    new-instance v1, Lcom/inmobi/ads/AdMetaInfo;

    iget-object v2, p1, Lcom/inmobi/media/n0;->e:Ljava/lang/String;

    iget-object p1, p1, Lcom/inmobi/media/n0;->l:Lorg/json/JSONObject;

    invoke-direct {v1, v2, p1}, Lcom/inmobi/ads/AdMetaInfo;-><init>(Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 7
    invoke-virtual {v0, v1}, Lcom/inmobi/ads/controllers/PublisherCallbacks;->onAdFetchSuccessful(Lcom/inmobi/ads/AdMetaInfo;)V

    .line 8
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
