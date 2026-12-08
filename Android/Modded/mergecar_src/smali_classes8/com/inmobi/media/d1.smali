.class public final Lcom/inmobi/media/d1;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final a:Lcom/inmobi/media/i1;

.field public final b:Lcom/inmobi/media/s1;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/i1;Lcom/inmobi/media/s1;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/inmobi/media/d1;->a:Lcom/inmobi/media/i1;

    .line 3
    iput-object p2, p0, Lcom/inmobi/media/d1;->b:Lcom/inmobi/media/s1;

    return-void
.end method


# virtual methods
.method public final a(Lcom/inmobi/media/c1;)V
    .locals 7

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    instance-of v0, p1, Lcom/inmobi/media/oq;

    if-eqz v0, :cond_0

    .line 2
    iget-object p1, p0, Lcom/inmobi/media/d1;->a:Lcom/inmobi/media/i1;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 3
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p1, Lcom/inmobi/media/i1;->b:J

    return-void

    .line 4
    :cond_0
    instance-of v0, p1, Lcom/inmobi/media/b00;

    if-eqz v0, :cond_1

    .line 5
    iget-object p1, p0, Lcom/inmobi/media/d1;->a:Lcom/inmobi/media/i1;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p1, Lcom/inmobi/media/i1;->f:J

    return-void

    .line 7
    :cond_1
    instance-of v0, p1, Lcom/inmobi/media/w80;

    if-eqz v0, :cond_2

    .line 8
    iget-object v0, p0, Lcom/inmobi/media/d1;->b:Lcom/inmobi/media/s1;

    check-cast p1, Lcom/inmobi/media/w80;

    .line 9
    iget-object p1, p1, Lcom/inmobi/media/w80;->a:Ljava/util/Map;

    .line 10
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 11
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 48
    iget-object v1, v0, Lcom/inmobi/media/s1;->a:Lkotlinx/coroutines/CoroutineScope;

    new-instance v4, Lcom/inmobi/media/q1;

    const/4 v2, 0x0

    invoke-direct {v4, v0, p1, v2}, Lcom/inmobi/media/q1;-><init>(Lcom/inmobi/media/s1;Ljava/util/Map;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void

    .line 49
    :cond_2
    new-instance p1, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p1}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p1
.end method
