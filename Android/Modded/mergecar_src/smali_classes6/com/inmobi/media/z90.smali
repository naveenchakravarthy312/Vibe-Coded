.class public final Lcom/inmobi/media/z90;
.super Lcom/inmobi/media/pa;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Lcom/inmobi/media/am;

.field public final c:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/am;Landroid/content/Context;)V
    .locals 1

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0}, Lcom/inmobi/media/pa;-><init>()V

    .line 2
    iput-object p2, p0, Lcom/inmobi/media/z90;->a:Landroid/content/Context;

    .line 3
    iput-object p1, p0, Lcom/inmobi/media/z90;->b:Lcom/inmobi/media/am;

    .line 4
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Static-Companion-"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/inmobi/media/z90;->c:Ljava/lang/String;

    return-void
.end method

.method public static final a(Lcom/inmobi/media/z90;Ljava/lang/String;Lcom/inmobi/media/oa0;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;
    .locals 12

    .line 1
    instance-of v0, p3, Lcom/inmobi/media/w90;

    if-eqz v0, :cond_0

    move-object v0, p3

    check-cast v0, Lcom/inmobi/media/w90;

    iget v1, v0, Lcom/inmobi/media/w90;->e:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/inmobi/media/w90;->e:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/inmobi/media/w90;

    invoke-direct {v0, p0, p3}, Lcom/inmobi/media/w90;-><init>(Lcom/inmobi/media/z90;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)V

    :goto_0
    iget-object p3, v0, Lcom/inmobi/media/w90;->c:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 66
    iget v2, v0, Lcom/inmobi/media/w90;->e:I

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v2, :cond_3

    if-eq v2, v4, :cond_2

    if-ne v2, v3, :cond_1

    invoke-static {p3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_3

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    iget-object p2, v0, Lcom/inmobi/media/w90;->b:Lcom/inmobi/media/oa0;

    iget-object p1, v0, Lcom/inmobi/media/w90;->a:Ljava/lang/String;

    invoke-static {p3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    :cond_3
    invoke-static {p3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 67
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object p3

    new-instance v2, Lcom/inmobi/media/y90;

    invoke-direct {v2, p0, v5}, Lcom/inmobi/media/y90;-><init>(Lcom/inmobi/media/z90;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/inmobi/media/w90;->a:Ljava/lang/String;

    iput-object p2, v0, Lcom/inmobi/media/w90;->b:Lcom/inmobi/media/oa0;

    iput v4, v0, Lcom/inmobi/media/w90;->e:I

    invoke-static {p3, v2, v0}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p3

    if-ne p3, v1, :cond_4

    goto :goto_2

    :cond_4
    :goto_1
    move-object v9, p1

    move-object v7, p2

    .line 68
    move-object v10, p3

    check-cast v10, Landroid/graphics/Bitmap$Config;

    .line 71
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p1

    new-instance v6, Lcom/inmobi/media/x90;

    const/4 v11, 0x0

    move-object v8, p0

    invoke-direct/range {v6 .. v11}, Lcom/inmobi/media/x90;-><init>(Lcom/inmobi/media/oa0;Lcom/inmobi/media/z90;Ljava/lang/String;Landroid/graphics/Bitmap$Config;Lkotlin/coroutines/Continuation;)V

    iput-object v5, v0, Lcom/inmobi/media/w90;->a:Ljava/lang/String;

    iput-object v5, v0, Lcom/inmobi/media/w90;->b:Lcom/inmobi/media/oa0;

    iput v3, v0, Lcom/inmobi/media/w90;->e:I

    invoke-static {p1, v6, v0}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_5

    :goto_2
    return-object v1

    .line 88
    :cond_5
    :goto_3
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method


# virtual methods
.method public final a(Lcom/inmobi/media/u70;Lcom/inmobi/media/fa;)Ljava/lang/Object;
    .locals 3

    .line 89
    iget-object v0, p1, Lcom/inmobi/media/u70;->a:Ljava/lang/String;

    .line 90
    invoke-static {v0}, Landroid/webkit/URLUtil;->isNetworkUrl(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 94
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v0

    new-instance v1, Lcom/inmobi/media/v90;

    const/4 v2, 0x0

    invoke-direct {v1, p0, p1, v2}, Lcom/inmobi/media/v90;-><init>(Lcom/inmobi/media/z90;Lcom/inmobi/media/u70;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v1, p2}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    .line 95
    :cond_0
    new-instance p1, Lcom/inmobi/media/os;

    const-string p2, "Companion Invalid Resource Error"

    invoke-direct {p1, p2}, Lcom/inmobi/media/os;-><init>(Ljava/lang/String;)V

    throw p1
.end method
