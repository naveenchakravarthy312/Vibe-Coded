.class public final Lcom/inmobi/media/bc0;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public a:I

.field public final synthetic b:Lcom/inmobi/media/cc0;

.field public final synthetic c:Landroid/content/Context;

.field public final synthetic d:Ljava/lang/String;

.field public final synthetic e:Lcom/inmobi/media/core/config/models/SignalsConfig$SynapseConfig;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/cc0;Landroid/content/Context;Ljava/lang/String;Lcom/inmobi/media/core/config/models/SignalsConfig$SynapseConfig;Lkotlin/coroutines/Continuation;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/bc0;->b:Lcom/inmobi/media/cc0;

    iput-object p2, p0, Lcom/inmobi/media/bc0;->c:Landroid/content/Context;

    iput-object p3, p0, Lcom/inmobi/media/bc0;->d:Ljava/lang/String;

    iput-object p4, p0, Lcom/inmobi/media/bc0;->e:Lcom/inmobi/media/core/config/models/SignalsConfig$SynapseConfig;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 6

    .line 1
    new-instance v0, Lcom/inmobi/media/bc0;

    iget-object v1, p0, Lcom/inmobi/media/bc0;->b:Lcom/inmobi/media/cc0;

    iget-object v2, p0, Lcom/inmobi/media/bc0;->c:Landroid/content/Context;

    iget-object v3, p0, Lcom/inmobi/media/bc0;->d:Ljava/lang/String;

    iget-object v4, p0, Lcom/inmobi/media/bc0;->e:Lcom/inmobi/media/core/config/models/SignalsConfig$SynapseConfig;

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/inmobi/media/bc0;-><init>(Lcom/inmobi/media/cc0;Landroid/content/Context;Ljava/lang/String;Lcom/inmobi/media/core/config/models/SignalsConfig$SynapseConfig;Lkotlin/coroutines/Continuation;)V

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 1
    invoke-virtual {p0, p1, p2}, Lcom/inmobi/media/bc0;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/inmobi/media/bc0;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/inmobi/media/bc0;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 1
    iget v1, p0, Lcom/inmobi/media/bc0;->a:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 2
    iget-object v1, p0, Lcom/inmobi/media/bc0;->b:Lcom/inmobi/media/cc0;

    move p1, v2

    iget-object v2, p0, Lcom/inmobi/media/bc0;->c:Landroid/content/Context;

    iget-object v3, p0, Lcom/inmobi/media/bc0;->d:Ljava/lang/String;

    iget-object v4, p0, Lcom/inmobi/media/bc0;->e:Lcom/inmobi/media/core/config/models/SignalsConfig$SynapseConfig;

    iput p1, p0, Lcom/inmobi/media/bc0;->a:I

    sget-object p1, Lcom/inmobi/media/cc0;->a:Ljava/util/Set;

    const/16 v5, 0x9ec

    move-object v6, p0

    .line 3
    invoke-virtual/range {v1 .. v6}, Lcom/inmobi/media/cc0;->a(Landroid/content/Context;Ljava/lang/String;Lcom/inmobi/media/core/config/models/SignalsConfig$SynapseConfig;SLkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    .line 4
    :cond_2
    :goto_0
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
