.class public final Lcom/inmobi/media/cd0;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public a:I

.field public final synthetic b:Lcom/inmobi/media/fd0;

.field public final synthetic c:Lcom/inmobi/media/gc0;

.field public final synthetic d:Lcom/inmobi/media/ic0;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/fd0;Lcom/inmobi/media/gc0;Lcom/inmobi/media/ic0;Lkotlin/coroutines/Continuation;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/cd0;->b:Lcom/inmobi/media/fd0;

    iput-object p2, p0, Lcom/inmobi/media/cd0;->c:Lcom/inmobi/media/gc0;

    iput-object p3, p0, Lcom/inmobi/media/cd0;->d:Lcom/inmobi/media/ic0;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 3

    .line 1
    new-instance p1, Lcom/inmobi/media/cd0;

    iget-object v0, p0, Lcom/inmobi/media/cd0;->b:Lcom/inmobi/media/fd0;

    iget-object v1, p0, Lcom/inmobi/media/cd0;->c:Lcom/inmobi/media/gc0;

    iget-object v2, p0, Lcom/inmobi/media/cd0;->d:Lcom/inmobi/media/ic0;

    invoke-direct {p1, v0, v1, v2, p2}, Lcom/inmobi/media/cd0;-><init>(Lcom/inmobi/media/fd0;Lcom/inmobi/media/gc0;Lcom/inmobi/media/ic0;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 1
    invoke-virtual {p0, p1, p2}, Lcom/inmobi/media/cd0;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/inmobi/media/cd0;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/inmobi/media/cd0;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 1
    iget v1, p0, Lcom/inmobi/media/cd0;->a:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    return-object p1

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/inmobi/media/cd0;->b:Lcom/inmobi/media/fd0;

    .line 2
    iget-object v1, p1, Lcom/inmobi/media/fd0;->a:Landroid/content/Context;

    .line 3
    iget-object v3, p0, Lcom/inmobi/media/cd0;->c:Lcom/inmobi/media/gc0;

    iget-object v4, p0, Lcom/inmobi/media/cd0;->d:Lcom/inmobi/media/ic0;

    iput v2, p0, Lcom/inmobi/media/cd0;->a:I

    invoke-static {p1, v1, v3, v4, p0}, Lcom/inmobi/media/fd0;->a(Lcom/inmobi/media/fd0;Landroid/content/Context;Lcom/inmobi/media/gc0;Lcom/inmobi/media/ic0;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    return-object p1
.end method
