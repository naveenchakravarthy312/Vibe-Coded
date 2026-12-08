.class public final Lcom/inmobi/media/cg0;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Z)V
    .locals 8

    .line 1
    sget-object v0, Lcom/inmobi/media/k80;->e:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    const/4 v0, 0x6

    const/4 v1, 0x0

    if-eqz p0, :cond_0

    .line 2
    sget-object v2, Lcom/inmobi/media/k80;->g:Lkotlin/Lazy;

    invoke-interface {v2}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/inmobi/media/lt;

    .line 3
    new-instance v3, Lcom/inmobi/media/b8;

    const/16 v4, 0x65

    invoke-direct {v3, v4, v0, v1}, Lcom/inmobi/media/b8;-><init>(IILjava/lang/String;)V

    invoke-virtual {v2, v3}, Lcom/inmobi/media/lt;->b(Lcom/inmobi/media/b8;)V

    goto :goto_0

    .line 4
    :cond_0
    sget-object v2, Lcom/inmobi/media/k80;->g:Lkotlin/Lazy;

    invoke-interface {v2}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/inmobi/media/lt;

    .line 5
    new-instance v3, Lcom/inmobi/media/b8;

    const/16 v4, 0x66

    invoke-direct {v3, v4, v0, v1}, Lcom/inmobi/media/b8;-><init>(IILjava/lang/String;)V

    invoke-virtual {v2, v3}, Lcom/inmobi/media/lt;->b(Lcom/inmobi/media/b8;)V

    .line 6
    :goto_0
    new-instance v0, Lcom/inmobi/media/bg0;

    invoke-direct {v0, p0, v1}, Lcom/inmobi/media/bg0;-><init>(ZLkotlin/coroutines/Continuation;)V

    .line 7
    sget-object v2, Lcom/inmobi/media/k80;->j:Lkotlinx/coroutines/CoroutineScope;

    new-instance v5, Lcom/inmobi/media/j80;

    invoke-direct {v5, v0, v1}, Lcom/inmobi/media/j80;-><init>(Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)V

    const/4 v6, 0x3

    const/4 v7, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method
