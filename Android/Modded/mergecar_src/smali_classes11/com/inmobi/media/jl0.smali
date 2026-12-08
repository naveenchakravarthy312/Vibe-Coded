.class public final Lcom/inmobi/media/jl0;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# instance fields
.field public final synthetic a:Lkotlinx/coroutines/CoroutineScope;

.field public final synthetic b:Lcom/inmobi/media/ml0;


# direct methods
.method public constructor <init>(Lkotlinx/coroutines/CoroutineScope;Lcom/inmobi/media/ml0;)V
    .locals 0

    .line 1
    iput-object p2, p0, Lcom/inmobi/media/jl0;->b:Lcom/inmobi/media/ml0;

    iput-object p1, p0, Lcom/inmobi/media/jl0;->a:Lkotlinx/coroutines/CoroutineScope;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 6

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/jl0;->a:Lkotlinx/coroutines/CoroutineScope;

    check-cast p1, Lcom/inmobi/media/xl0;

    .line 2
    sget-object p2, Lcom/inmobi/media/xl0;->b:Lcom/inmobi/media/xl0;

    .line 11
    iget-object v1, p0, Lcom/inmobi/media/jl0;->b:Lcom/inmobi/media/ml0;

    .line 12
    iget-object v2, v1, Lcom/inmobi/media/ml0;->d:Lcom/inmobi/media/nl0;

    const/4 v3, 0x0

    if-ne p1, p2, :cond_2

    .line 13
    iget-boolean p1, v2, Lcom/inmobi/media/nl0;->b:Z

    if-nez p1, :cond_4

    .line 14
    iget-object p1, v2, Lcom/inmobi/media/nl0;->a:Lkotlinx/coroutines/Job;

    if-eqz p1, :cond_0

    .line 15
    invoke-interface {p1}, Lkotlinx/coroutines/Job;->isActive()Z

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_1

    goto :goto_1

    .line 16
    :cond_1
    iget-object p1, p0, Lcom/inmobi/media/jl0;->b:Lcom/inmobi/media/ml0;

    .line 17
    iget-object p1, p1, Lcom/inmobi/media/ml0;->d:Lcom/inmobi/media/nl0;

    move-object p2, v3

    .line 18
    new-instance v3, Lcom/inmobi/media/ll0;

    iget-object v1, p0, Lcom/inmobi/media/jl0;->b:Lcom/inmobi/media/ml0;

    invoke-direct {v3, v1, p2}, Lcom/inmobi/media/ll0;-><init>(Lcom/inmobi/media/ml0;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p2

    .line 19
    iput-object p2, p1, Lcom/inmobi/media/nl0;->a:Lkotlinx/coroutines/Job;

    goto :goto_1

    :cond_2
    move-object p2, v3

    .line 20
    iget-object p1, v2, Lcom/inmobi/media/nl0;->a:Lkotlinx/coroutines/Job;

    if-eqz p1, :cond_3

    const/4 v0, 0x1

    .line 21
    invoke-static {p1, p2, v0, p2}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 22
    :cond_3
    iget-object p1, v1, Lcom/inmobi/media/ml0;->d:Lcom/inmobi/media/nl0;

    .line 23
    iput-object p2, p1, Lcom/inmobi/media/nl0;->a:Lkotlinx/coroutines/Job;

    .line 24
    :cond_4
    :goto_1
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
