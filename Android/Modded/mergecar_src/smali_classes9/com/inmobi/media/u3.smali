.class public final Lcom/inmobi/media/u3;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lcom/inmobi/media/zj;


# instance fields
.field public final a:Lcom/inmobi/media/v3;

.field public final b:Landroid/content/Context;

.field public final c:Lcom/inmobi/media/bm;

.field public final d:Lcom/inmobi/media/i1;

.field public final e:Lkotlinx/coroutines/CoroutineScope;

.field public final f:Lcom/inmobi/media/s1;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/inmobi/media/ut;Lcom/inmobi/media/v3;)V
    .locals 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p3, p0, Lcom/inmobi/media/u3;->a:Lcom/inmobi/media/v3;

    .line 2
    sget-object v0, Lkotlinx/coroutines/CoroutineExceptionHandler;->Key:Lkotlinx/coroutines/CoroutineExceptionHandler$Key;

    new-instance v1, Lcom/inmobi/media/t3;

    invoke-direct {v1, v0, p0}, Lcom/inmobi/media/t3;-><init>(Lkotlinx/coroutines/CoroutineExceptionHandler$Key;Lcom/inmobi/media/u3;)V

    .line 3
    iput-object p1, p0, Lcom/inmobi/media/u3;->b:Landroid/content/Context;

    .line 4
    iget-object p1, p2, Lcom/inmobi/media/ut;->a:Lcom/inmobi/media/bm;

    .line 5
    iput-object p1, p0, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    .line 6
    new-instance p1, Lcom/inmobi/media/i1;

    invoke-direct {p1}, Lcom/inmobi/media/i1;-><init>()V

    iput-object p1, p0, Lcom/inmobi/media/u3;->d:Lcom/inmobi/media/i1;

    .line 9
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p2

    const/4 v0, 0x0

    const/4 v2, 0x1

    invoke-static {v0, v2, v0}, Lkotlinx/coroutines/SupervisorKt;->SupervisorJob$default(Lkotlinx/coroutines/Job;ILjava/lang/Object;)Lkotlinx/coroutines/CompletableJob;

    move-result-object v0

    invoke-virtual {p2, v0}, Lkotlinx/coroutines/CoroutineDispatcher;->plus(Lkotlin/coroutines/CoroutineContext;)Lkotlin/coroutines/CoroutineContext;

    move-result-object p2

    invoke-interface {p2, v1}, Lkotlin/coroutines/CoroutineContext;->plus(Lkotlin/coroutines/CoroutineContext;)Lkotlin/coroutines/CoroutineContext;

    move-result-object p2

    invoke-static {p2}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object p2

    iput-object p2, p0, Lcom/inmobi/media/u3;->e:Lkotlinx/coroutines/CoroutineScope;

    .line 11
    new-instance v0, Lcom/inmobi/media/s1;

    invoke-direct {v0, p2, p3, p1}, Lcom/inmobi/media/s1;-><init>(Lkotlinx/coroutines/CoroutineScope;Lcom/inmobi/media/v3;Lcom/inmobi/media/i1;)V

    iput-object v0, p0, Lcom/inmobi/media/u3;->f:Lcom/inmobi/media/s1;

    return-void
.end method


# virtual methods
.method public final a()Lcom/inmobi/media/am;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    return-object v0
.end method

.method public final b()Lkotlinx/coroutines/CoroutineScope;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/u3;->e:Lkotlinx/coroutines/CoroutineScope;

    return-object v0
.end method

.method public final c()Lcom/inmobi/media/s1;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/u3;->f:Lcom/inmobi/media/s1;

    return-object v0
.end method
