.class public final Lcom/inmobi/media/n9;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public a:I

.field public final synthetic b:Lcom/inmobi/media/n8;

.field public final synthetic c:Lcom/inmobi/media/am;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/n8;Lcom/inmobi/media/am;Lkotlin/coroutines/Continuation;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/n9;->b:Lcom/inmobi/media/n8;

    iput-object p2, p0, Lcom/inmobi/media/n9;->c:Lcom/inmobi/media/am;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    .line 1
    new-instance p1, Lcom/inmobi/media/n9;

    iget-object v0, p0, Lcom/inmobi/media/n9;->b:Lcom/inmobi/media/n8;

    iget-object v1, p0, Lcom/inmobi/media/n9;->c:Lcom/inmobi/media/am;

    invoke-direct {p1, v0, v1, p2}, Lcom/inmobi/media/n9;-><init>(Lcom/inmobi/media/n8;Lcom/inmobi/media/am;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 1
    new-instance p1, Lcom/inmobi/media/n9;

    iget-object v0, p0, Lcom/inmobi/media/n9;->b:Lcom/inmobi/media/n8;

    iget-object v1, p0, Lcom/inmobi/media/n9;->c:Lcom/inmobi/media/am;

    invoke-direct {p1, v0, v1, p2}, Lcom/inmobi/media/n9;-><init>(Lcom/inmobi/media/n8;Lcom/inmobi/media/am;Lkotlin/coroutines/Continuation;)V

    .line 2
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/inmobi/media/n9;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 1
    iget v1, p0, Lcom/inmobi/media/n9;->a:I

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
    sget-object p1, Lcom/inmobi/media/s9;->a:Lcom/inmobi/media/s9;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 3
    iget-object p1, p0, Lcom/inmobi/media/n9;->b:Lcom/inmobi/media/n8;

    .line 4
    iget-boolean p1, p1, Lcom/inmobi/media/n8;->e:Z

    .line 5
    iget-object v1, p0, Lcom/inmobi/media/n9;->c:Lcom/inmobi/media/am;

    const-string v3, "s9"

    if-eqz p1, :cond_3

    if-eqz v1, :cond_2

    .line 6
    check-cast v1, Lcom/inmobi/media/bm;

    const-string p1, "ping in web view"

    invoke-virtual {v1, v3, p1}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 7
    :cond_2
    new-instance p1, Lcom/inmobi/media/e9;

    .line 8
    sget-object v0, Lcom/inmobi/media/s9;->l:Lcom/inmobi/media/p9;

    .line 9
    invoke-direct {p1, v0}, Lcom/inmobi/media/e9;-><init>(Lcom/inmobi/media/h9;)V

    iget-object v0, p0, Lcom/inmobi/media/n9;->b:Lcom/inmobi/media/n8;

    invoke-virtual {p1, v0}, Lcom/inmobi/media/e9;->a(Lcom/inmobi/media/n8;)V

    goto :goto_1

    :cond_3
    if-eqz v1, :cond_4

    .line 11
    check-cast v1, Lcom/inmobi/media/bm;

    const-string p1, "ping in http executor"

    invoke-virtual {v1, v3, p1}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 12
    :cond_4
    new-instance p1, Lcom/inmobi/media/g9;

    invoke-direct {p1}, Lcom/inmobi/media/g9;-><init>()V

    iget-object v1, p0, Lcom/inmobi/media/n9;->b:Lcom/inmobi/media/n8;

    iput v2, p0, Lcom/inmobi/media/n9;->a:I

    invoke-virtual {p1, v1, p0}, Lcom/inmobi/media/g9;->a(Lcom/inmobi/media/n8;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_5

    return-object v0

    :cond_5
    :goto_0
    check-cast p1, Lcom/inmobi/media/ze;

    .line 14
    iget-object v0, p0, Lcom/inmobi/media/n9;->b:Lcom/inmobi/media/n8;

    if-eqz p1, :cond_6

    .line 15
    sget-object v1, Lcom/inmobi/media/s9;->l:Lcom/inmobi/media/p9;

    .line 16
    invoke-virtual {v1, v0, p1}, Lcom/inmobi/media/p9;->a(Lcom/inmobi/media/n8;Lcom/inmobi/media/ze;)V

    goto :goto_1

    .line 17
    :cond_6
    sget-object p1, Lcom/inmobi/media/s9;->l:Lcom/inmobi/media/p9;

    .line 18
    invoke-virtual {p1, v0}, Lcom/inmobi/media/p9;->a(Lcom/inmobi/media/n8;)V

    .line 21
    :goto_1
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
