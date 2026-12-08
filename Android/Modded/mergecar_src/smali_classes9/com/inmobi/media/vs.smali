.class public final Lcom/inmobi/media/vs;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic a:Lcom/inmobi/media/xs;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/xs;Lkotlin/coroutines/Continuation;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/vs;->a:Lcom/inmobi/media/xs;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    .line 1
    new-instance p1, Lcom/inmobi/media/vs;

    iget-object v0, p0, Lcom/inmobi/media/vs;->a:Lcom/inmobi/media/xs;

    invoke-direct {p1, v0, p2}, Lcom/inmobi/media/vs;-><init>(Lcom/inmobi/media/xs;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 1
    new-instance p1, Lcom/inmobi/media/vs;

    iget-object v0, p0, Lcom/inmobi/media/vs;->a:Lcom/inmobi/media/xs;

    invoke-direct {p1, v0, p2}, Lcom/inmobi/media/vs;-><init>(Lcom/inmobi/media/xs;Lkotlin/coroutines/Continuation;)V

    .line 2
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/inmobi/media/vs;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 2
    iget-object p1, p0, Lcom/inmobi/media/vs;->a:Lcom/inmobi/media/xs;

    .line 3
    iget-object p1, p1, Lcom/inmobi/media/xs;->a:Lcom/inmobi/media/am;

    if-eqz p1, :cond_0

    .line 4
    check-cast p1, Lcom/inmobi/media/bm;

    const-string v0, "MediaViewManager"

    const-string v1, "destroy called"

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 5
    :cond_0
    iget-object p1, p0, Lcom/inmobi/media/vs;->a:Lcom/inmobi/media/xs;

    .line 6
    iget-object p1, p1, Lcom/inmobi/media/xs;->b:Lcom/inmobi/media/c7;

    if-eqz p1, :cond_1

    .line 7
    invoke-virtual {p1}, Lcom/inmobi/media/c7;->a()V

    .line 8
    :cond_1
    iget-object p1, p0, Lcom/inmobi/media/vs;->a:Lcom/inmobi/media/xs;

    const/4 v0, 0x0

    .line 9
    iput-object v0, p1, Lcom/inmobi/media/xs;->b:Lcom/inmobi/media/c7;

    .line 10
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
