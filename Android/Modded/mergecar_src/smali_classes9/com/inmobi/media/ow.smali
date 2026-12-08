.class public final Lcom/inmobi/media/ow;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic a:Lcom/inmobi/media/pw;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/pw;Lkotlin/coroutines/Continuation;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/ow;->a:Lcom/inmobi/media/pw;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    .line 1
    new-instance p1, Lcom/inmobi/media/ow;

    iget-object v0, p0, Lcom/inmobi/media/ow;->a:Lcom/inmobi/media/pw;

    invoke-direct {p1, v0, p2}, Lcom/inmobi/media/ow;-><init>(Lcom/inmobi/media/pw;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 1
    new-instance p1, Lcom/inmobi/media/ow;

    iget-object v0, p0, Lcom/inmobi/media/ow;->a:Lcom/inmobi/media/pw;

    invoke-direct {p1, v0, p2}, Lcom/inmobi/media/ow;-><init>(Lcom/inmobi/media/pw;Lkotlin/coroutines/Continuation;)V

    .line 2
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/inmobi/media/ow;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 2
    iget-object p1, p0, Lcom/inmobi/media/ow;->a:Lcom/inmobi/media/pw;

    .line 3
    iget-object p1, p1, Lcom/inmobi/media/pw;->f:Lcom/inmobi/media/f6;

    .line 4
    invoke-virtual {p1}, Lcom/inmobi/media/f6;->d()Z

    move-result p1

    .line 7
    iget-object v0, p0, Lcom/inmobi/media/ow;->a:Lcom/inmobi/media/pw;

    if-eqz p1, :cond_0

    .line 8
    iget-object p1, v0, Lcom/inmobi/media/pw;->c:Landroid/media/MediaPlayer;

    const/high16 v1, 0x3f800000    # 1.0f

    .line 9
    :try_start_0
    invoke-virtual {p1, v1, v1}, Landroid/media/MediaPlayer;->setVolume(FF)V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    .line 10
    :catch_0
    iget-object p1, v0, Lcom/inmobi/media/pw;->k:Lcom/inmobi/media/fd;

    iget-object v2, v0, Lcom/inmobi/media/pw;->j:Lcom/inmobi/media/fd;

    invoke-virtual {v0, p1, v2}, Lcom/inmobi/media/pw;->a(Lcom/inmobi/media/fd;Lcom/inmobi/media/fd;)V

    .line 11
    iget-object p1, v0, Lcom/inmobi/media/pw;->e:Lkotlinx/coroutines/flow/MutableSharedFlow;

    iget-object v2, v0, Lcom/inmobi/media/pw;->b:Lkotlinx/coroutines/CoroutineScope;

    new-instance v3, Lcom/inmobi/media/h6;

    const/4 v4, 0x0

    invoke-direct {v3, v1, v4}, Lcom/inmobi/media/h6;-><init>(FZ)V

    invoke-static {p1, v2, v3}, Lcom/inmobi/media/kc;->a(Lkotlinx/coroutines/flow/MutableSharedFlow;Lkotlinx/coroutines/CoroutineScope;Lcom/inmobi/media/ns;)V

    .line 12
    iput-boolean v4, v0, Lcom/inmobi/media/pw;->i:Z

    goto :goto_0

    .line 13
    :cond_0
    invoke-virtual {v0}, Lcom/inmobi/media/pw;->a()V

    .line 14
    :goto_0
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
