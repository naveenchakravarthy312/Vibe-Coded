.class public final Lcom/inmobi/media/c20;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic a:Lcom/inmobi/media/d20;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/d20;Lkotlin/coroutines/Continuation;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/c20;->a:Lcom/inmobi/media/d20;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    .line 1
    new-instance p1, Lcom/inmobi/media/c20;

    iget-object v0, p0, Lcom/inmobi/media/c20;->a:Lcom/inmobi/media/d20;

    invoke-direct {p1, v0, p2}, Lcom/inmobi/media/c20;-><init>(Lcom/inmobi/media/d20;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 1
    new-instance p1, Lcom/inmobi/media/c20;

    iget-object v0, p0, Lcom/inmobi/media/c20;->a:Lcom/inmobi/media/d20;

    invoke-direct {p1, v0, p2}, Lcom/inmobi/media/c20;-><init>(Lcom/inmobi/media/d20;Lkotlin/coroutines/Continuation;)V

    .line 2
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/inmobi/media/c20;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 2
    iget-object p1, p0, Lcom/inmobi/media/c20;->a:Lcom/inmobi/media/d20;

    .line 3
    iget-object v0, p1, Lcom/inmobi/media/d20;->b:Lkotlinx/coroutines/flow/MutableStateFlow;

    .line 4
    iget-object p1, p1, Lcom/inmobi/media/d20;->a:Lcom/inmobi/media/yl0;

    invoke-interface {p1}, Lcom/inmobi/media/yl0;->isVisible()Lcom/inmobi/media/xl0;

    move-result-object p1

    invoke-interface {v0, p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    .line 5
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
