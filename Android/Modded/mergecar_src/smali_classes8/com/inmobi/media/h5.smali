.class public final Lcom/inmobi/media/h5;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic a:Lcom/inmobi/media/j5;

.field public final synthetic b:Lcom/inmobi/media/k5;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/j5;Lcom/inmobi/media/k5;Lkotlin/coroutines/Continuation;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/h5;->a:Lcom/inmobi/media/j5;

    iput-object p2, p0, Lcom/inmobi/media/h5;->b:Lcom/inmobi/media/k5;

    const/4 p1, 0x1

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 3

    .line 1
    new-instance v0, Lcom/inmobi/media/h5;

    iget-object v1, p0, Lcom/inmobi/media/h5;->a:Lcom/inmobi/media/j5;

    iget-object v2, p0, Lcom/inmobi/media/h5;->b:Lcom/inmobi/media/k5;

    invoke-direct {v0, v1, v2, p1}, Lcom/inmobi/media/h5;-><init>(Lcom/inmobi/media/j5;Lcom/inmobi/media/k5;Lkotlin/coroutines/Continuation;)V

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    check-cast p1, Lkotlin/coroutines/Continuation;

    .line 1
    new-instance v0, Lcom/inmobi/media/h5;

    iget-object v1, p0, Lcom/inmobi/media/h5;->a:Lcom/inmobi/media/j5;

    iget-object v2, p0, Lcom/inmobi/media/h5;->b:Lcom/inmobi/media/k5;

    invoke-direct {v0, v1, v2, p1}, Lcom/inmobi/media/h5;-><init>(Lcom/inmobi/media/j5;Lcom/inmobi/media/k5;Lkotlin/coroutines/Continuation;)V

    .line 2
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, p1}, Lcom/inmobi/media/h5;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 2
    iget-object p1, p0, Lcom/inmobi/media/h5;->a:Lcom/inmobi/media/j5;

    .line 3
    iget-object p1, p1, Lcom/inmobi/media/pd;->a:Lcom/inmobi/media/qd;

    .line 4
    iget-object v0, p0, Lcom/inmobi/media/h5;->b:Lcom/inmobi/media/k5;

    .line 5
    invoke-virtual {p1, v0}, Lcom/inmobi/media/qd;->a(Lcom/inmobi/media/dn;)V

    .line 8
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
