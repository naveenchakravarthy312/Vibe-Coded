.class public final Lcom/inmobi/media/b40;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public a:I

.field public final synthetic b:I

.field public final synthetic c:Ljava/util/Map;

.field public final synthetic d:Lcom/inmobi/media/b50;

.field public final synthetic e:Landroid/content/Context;


# direct methods
.method public constructor <init>(ILjava/util/Map;Lcom/inmobi/media/b50;Landroid/content/Context;Lkotlin/coroutines/Continuation;)V
    .locals 0

    .line 1
    iput p1, p0, Lcom/inmobi/media/b40;->b:I

    iput-object p2, p0, Lcom/inmobi/media/b40;->c:Ljava/util/Map;

    iput-object p3, p0, Lcom/inmobi/media/b40;->d:Lcom/inmobi/media/b50;

    iput-object p4, p0, Lcom/inmobi/media/b40;->e:Landroid/content/Context;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 6

    .line 1
    new-instance v0, Lcom/inmobi/media/b40;

    iget v1, p0, Lcom/inmobi/media/b40;->b:I

    iget-object v2, p0, Lcom/inmobi/media/b40;->c:Ljava/util/Map;

    iget-object v3, p0, Lcom/inmobi/media/b40;->d:Lcom/inmobi/media/b50;

    iget-object v4, p0, Lcom/inmobi/media/b40;->e:Landroid/content/Context;

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/inmobi/media/b40;-><init>(ILjava/util/Map;Lcom/inmobi/media/b50;Landroid/content/Context;Lkotlin/coroutines/Continuation;)V

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 1
    invoke-virtual {p0, p1, p2}, Lcom/inmobi/media/b40;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/inmobi/media/b40;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/inmobi/media/b40;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 1
    iget v1, p0, Lcom/inmobi/media/b40;->a:I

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
    new-instance p1, Lcom/inmobi/media/l40;

    .line 4
    iget v1, p0, Lcom/inmobi/media/b40;->b:I

    .line 5
    iget-object v3, p0, Lcom/inmobi/media/b40;->c:Ljava/util/Map;

    .line 6
    invoke-direct {p1, v2, v1, v3}, Lcom/inmobi/media/l40;-><init>(ZILjava/util/Map;)V

    .line 11
    iget-object v1, p0, Lcom/inmobi/media/b40;->d:Lcom/inmobi/media/b50;

    iget-object v3, p0, Lcom/inmobi/media/b40;->e:Landroid/content/Context;

    iput v2, p0, Lcom/inmobi/media/b40;->a:I

    invoke-virtual {v1, v3, p1, p0}, Lcom/inmobi/media/b50;->a(Landroid/content/Context;Lcom/inmobi/media/l40;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    check-cast p1, Lcom/inmobi/media/p40;

    const/4 v0, 0x0

    if-nez p1, :cond_3

    return-object v0

    .line 12
    :cond_3
    iget v1, p1, Lcom/inmobi/media/p40;->a:I

    if-nez v1, :cond_4

    .line 13
    iget v1, p1, Lcom/inmobi/media/p40;->b:I

    if-nez v1, :cond_4

    return-object v0

    .line 14
    :cond_4
    sget-object v0, Lcom/inmobi/media/q40;->a:Ljava/util/Set;

    iget-object v0, p0, Lcom/inmobi/media/b40;->c:Ljava/util/Map;

    iget v1, p0, Lcom/inmobi/media/b40;->b:I

    invoke-static {p1, v0, v1}, Lcom/inmobi/media/q40;->a(Lcom/inmobi/media/p40;Ljava/util/Map;I)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1
.end method
