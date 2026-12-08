.class public final Lcom/inmobi/media/y30;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public a:I

.field public final synthetic b:Landroid/content/Context;

.field public final synthetic c:Lcom/inmobi/media/l40;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/inmobi/media/l40;Lkotlin/coroutines/Continuation;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/y30;->b:Landroid/content/Context;

    iput-object p2, p0, Lcom/inmobi/media/y30;->c:Lcom/inmobi/media/l40;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    .line 1
    new-instance p1, Lcom/inmobi/media/y30;

    iget-object v0, p0, Lcom/inmobi/media/y30;->b:Landroid/content/Context;

    iget-object v1, p0, Lcom/inmobi/media/y30;->c:Lcom/inmobi/media/l40;

    invoke-direct {p1, v0, v1, p2}, Lcom/inmobi/media/y30;-><init>(Landroid/content/Context;Lcom/inmobi/media/l40;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 1
    new-instance p1, Lcom/inmobi/media/y30;

    iget-object v0, p0, Lcom/inmobi/media/y30;->b:Landroid/content/Context;

    iget-object v1, p0, Lcom/inmobi/media/y30;->c:Lcom/inmobi/media/l40;

    invoke-direct {p1, v0, v1, p2}, Lcom/inmobi/media/y30;-><init>(Landroid/content/Context;Lcom/inmobi/media/l40;Lkotlin/coroutines/Continuation;)V

    .line 2
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/inmobi/media/y30;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 1
    iget v1, p0, Lcom/inmobi/media/y30;->a:I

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

    .line 3
    sget-object p1, Lcom/inmobi/media/d40;->a:Lcom/inmobi/media/d40;

    iget-object v1, p0, Lcom/inmobi/media/y30;->b:Landroid/content/Context;

    iget-object v3, p0, Lcom/inmobi/media/y30;->c:Lcom/inmobi/media/l40;

    iput v2, p0, Lcom/inmobi/media/y30;->a:I

    .line 4
    invoke-virtual {p1, v1, v3, p0}, Lcom/inmobi/media/d40;->a(Landroid/content/Context;Lcom/inmobi/media/l40;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    .line 5
    :cond_2
    :goto_0
    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
