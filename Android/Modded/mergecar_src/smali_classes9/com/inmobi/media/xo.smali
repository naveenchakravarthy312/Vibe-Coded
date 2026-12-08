.class public final Lcom/inmobi/media/xo;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic a:Lcom/inmobi/media/cp;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/cp;Lkotlin/coroutines/Continuation;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/xo;->a:Lcom/inmobi/media/cp;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    .line 1
    new-instance p1, Lcom/inmobi/media/xo;

    iget-object v0, p0, Lcom/inmobi/media/xo;->a:Lcom/inmobi/media/cp;

    invoke-direct {p1, v0, p2}, Lcom/inmobi/media/xo;-><init>(Lcom/inmobi/media/cp;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 1
    new-instance p1, Lcom/inmobi/media/xo;

    iget-object v0, p0, Lcom/inmobi/media/xo;->a:Lcom/inmobi/media/cp;

    invoke-direct {p1, v0, p2}, Lcom/inmobi/media/xo;-><init>(Lcom/inmobi/media/cp;Lkotlin/coroutines/Continuation;)V

    .line 2
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/inmobi/media/xo;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 2
    iget-object p1, p0, Lcom/inmobi/media/xo;->a:Lcom/inmobi/media/cp;

    .line 3
    iget-object p1, p1, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_0

    .line 4
    sget-object v0, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v1, "destroyVideoPlayer is called"

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 5
    :cond_0
    iget-object p1, p0, Lcom/inmobi/media/xo;->a:Lcom/inmobi/media/cp;

    .line 6
    iget-object p1, p1, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    const/4 v0, 0x0

    .line 7
    iput-object v0, p1, Lcom/inmobi/media/b70;->d1:Lcom/inmobi/media/z60;

    .line 8
    iget-object p1, p1, Lcom/inmobi/media/b70;->b1:Lcom/inmobi/media/yj;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/inmobi/media/yj;->a()V

    .line 9
    :cond_1
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
