.class public final Lcom/inmobi/media/c10;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public a:I

.field public final synthetic b:Lcom/inmobi/media/d10;

.field public final synthetic c:Lcom/inmobi/media/l00;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/d10;Lcom/inmobi/media/l00;Lkotlin/coroutines/Continuation;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/c10;->b:Lcom/inmobi/media/d10;

    iput-object p2, p0, Lcom/inmobi/media/c10;->c:Lcom/inmobi/media/l00;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    .line 1
    new-instance p1, Lcom/inmobi/media/c10;

    iget-object v0, p0, Lcom/inmobi/media/c10;->b:Lcom/inmobi/media/d10;

    iget-object v1, p0, Lcom/inmobi/media/c10;->c:Lcom/inmobi/media/l00;

    invoke-direct {p1, v0, v1, p2}, Lcom/inmobi/media/c10;-><init>(Lcom/inmobi/media/d10;Lcom/inmobi/media/l00;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 1
    new-instance p1, Lcom/inmobi/media/c10;

    iget-object v0, p0, Lcom/inmobi/media/c10;->b:Lcom/inmobi/media/d10;

    iget-object v1, p0, Lcom/inmobi/media/c10;->c:Lcom/inmobi/media/l00;

    invoke-direct {p1, v0, v1, p2}, Lcom/inmobi/media/c10;-><init>(Lcom/inmobi/media/d10;Lcom/inmobi/media/l00;Lkotlin/coroutines/Continuation;)V

    .line 2
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/inmobi/media/c10;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 1
    iget v1, p0, Lcom/inmobi/media/c10;->a:I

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
    iget-object p1, p0, Lcom/inmobi/media/c10;->b:Lcom/inmobi/media/d10;

    iget-object v1, p0, Lcom/inmobi/media/c10;->c:Lcom/inmobi/media/l00;

    .line 3
    iget-object v1, v1, Lcom/inmobi/media/l00;->e:Ljava/lang/String;

    .line 4
    iget-object p1, p1, Lcom/inmobi/media/d10;->b:Lcom/inmobi/media/l70;

    if-eqz p1, :cond_2

    .line 5
    invoke-virtual {p1, v1}, Lcom/inmobi/media/l70;->b(Ljava/lang/String;)V

    .line 6
    :cond_2
    iget-object p1, p0, Lcom/inmobi/media/c10;->b:Lcom/inmobi/media/d10;

    iget-object v1, p0, Lcom/inmobi/media/c10;->c:Lcom/inmobi/media/l00;

    iput v2, p0, Lcom/inmobi/media/c10;->a:I

    .line 7
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, p0}, Lcom/inmobi/media/d10;->a(Lcom/inmobi/media/l00;Lcom/inmobi/media/c10;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    return-object v0

    .line 8
    :cond_3
    :goto_0
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
