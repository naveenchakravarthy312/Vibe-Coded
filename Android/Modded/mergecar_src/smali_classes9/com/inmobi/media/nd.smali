.class public final Lcom/inmobi/media/nd;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lcom/inmobi/media/o90;


# instance fields
.field public a:Lcom/inmobi/media/tt;

.field public b:Lcom/inmobi/media/y3;

.field public c:Lcom/inmobi/media/zj;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/tt;Lcom/inmobi/media/y3;Lcom/inmobi/media/zj;)V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    iput-object p1, p0, Lcom/inmobi/media/nd;->a:Lcom/inmobi/media/tt;

    .line 7
    iput-object p2, p0, Lcom/inmobi/media/nd;->b:Lcom/inmobi/media/y3;

    .line 8
    iput-object p3, p0, Lcom/inmobi/media/nd;->c:Lcom/inmobi/media/zj;

    return-void
.end method

.method public constructor <init>(Lcom/inmobi/media/zj;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 2
    iput-object v0, p0, Lcom/inmobi/media/nd;->a:Lcom/inmobi/media/tt;

    .line 3
    iput-object v0, p0, Lcom/inmobi/media/nd;->b:Lcom/inmobi/media/y3;

    .line 4
    iput-object p1, p0, Lcom/inmobi/media/nd;->c:Lcom/inmobi/media/zj;

    return-void
.end method

.method public static final a(Lcom/inmobi/media/nd;Ljava/lang/Throwable;)Lkotlin/Unit;
    .locals 1

    .line 7
    iget-object p1, p0, Lcom/inmobi/media/nd;->c:Lcom/inmobi/media/zj;

    if-eqz p1, :cond_0

    invoke-interface {p1}, Lcom/inmobi/media/zj;->a()Lcom/inmobi/media/am;

    move-result-object p1

    if-eqz p1, :cond_0

    check-cast p1, Lcom/inmobi/media/bm;

    invoke-virtual {p1}, Lcom/inmobi/media/bm;->a()V

    .line 8
    :cond_0
    iget-object p1, p0, Lcom/inmobi/media/nd;->c:Lcom/inmobi/media/zj;

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    invoke-interface {p1}, Lcom/inmobi/media/zj;->b()Lkotlinx/coroutines/CoroutineScope;

    move-result-object p1

    goto :goto_0

    :cond_1
    move-object p1, v0

    :goto_0
    invoke-static {p1}, Lcom/inmobi/media/ba;->a(Lkotlinx/coroutines/CoroutineScope;)V

    .line 9
    iput-object v0, p0, Lcom/inmobi/media/nd;->b:Lcom/inmobi/media/y3;

    .line 10
    iput-object v0, p0, Lcom/inmobi/media/nd;->c:Lcom/inmobi/media/zj;

    .line 11
    iput-object v0, p0, Lcom/inmobi/media/nd;->a:Lcom/inmobi/media/tt;

    .line 12
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method


# virtual methods
.method public final a()V
    .locals 7

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/nd;->c:Lcom/inmobi/media/zj;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/inmobi/media/zj;->a()Lcom/inmobi/media/am;

    move-result-object v0

    if-eqz v0, :cond_0

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v1, "AUM-DestroyedState"

    const-string v2, "Initialize Called"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 3
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/nd;->c:Lcom/inmobi/media/zj;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lcom/inmobi/media/zj;->b()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    if-eqz v1, :cond_1

    new-instance v4, Lcom/inmobi/media/md;

    const/4 v0, 0x0

    invoke-direct {v4, p0, v0}, Lcom/inmobi/media/md;-><init>(Lcom/inmobi/media/nd;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 6
    new-instance v1, Lcom/inmobi/media/nd$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/inmobi/media/nd$$ExternalSyntheticLambda0;-><init>(Lcom/inmobi/media/nd;)V

    invoke-interface {v0, v1}, Lkotlinx/coroutines/Job;->invokeOnCompletion(Lkotlin/jvm/functions/Function1;)Lkotlinx/coroutines/DisposableHandle;

    :cond_1
    return-void
.end method

.method public final c()V
    .locals 0

    return-void
.end method
