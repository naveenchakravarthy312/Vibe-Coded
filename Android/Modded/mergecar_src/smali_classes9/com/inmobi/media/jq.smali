.class public final Lcom/inmobi/media/jq;
.super Lcom/inmobi/media/y3;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final b:Lcom/inmobi/media/u3;

.field public final c:Lcom/inmobi/media/h;

.field public d:Lkotlinx/coroutines/Job;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/u3;Lcom/inmobi/media/h;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0, p1}, Lcom/inmobi/media/y3;-><init>(Lcom/inmobi/media/u3;)V

    .line 2
    iput-object p1, p0, Lcom/inmobi/media/jq;->b:Lcom/inmobi/media/u3;

    .line 3
    iput-object p2, p0, Lcom/inmobi/media/jq;->c:Lcom/inmobi/media/h;

    return-void
.end method

.method public static final a(Lcom/inmobi/media/jq;)Lkotlin/Unit;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/inmobi/media/jq;->c:Lcom/inmobi/media/h;

    invoke-virtual {p0}, Lcom/inmobi/media/h;->g()V

    .line 2
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method


# virtual methods
.method public final a()V
    .locals 1

    .line 3
    iget-object v0, p0, Lcom/inmobi/media/jq;->d:Lkotlinx/coroutines/Job;

    invoke-static {v0}, Lcom/inmobi/media/hg;->a(Lkotlinx/coroutines/Job;)V

    const/4 v0, 0x0

    .line 4
    iput-object v0, p0, Lcom/inmobi/media/jq;->d:Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final b()V
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/inmobi/media/jq;->g()V

    return-void
.end method

.method public final d()V
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/inmobi/media/jq;->g()V

    return-void
.end method

.method public final e()V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/jq;->d:Lkotlinx/coroutines/Job;

    invoke-static {v0}, Lcom/inmobi/media/hg;->a(Lkotlinx/coroutines/Job;)V

    const/4 v0, 0x0

    .line 2
    iput-object v0, p0, Lcom/inmobi/media/jq;->d:Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final g()V
    .locals 9

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/y3;->a:Lcom/inmobi/media/zs;

    .line 2
    iget v0, v0, Lcom/inmobi/media/zs;->c:I

    int-to-long v0, v0

    .line 3
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "[AdFlow] startLoadTimeoutJob called: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 4
    iget-object v2, p0, Lcom/inmobi/media/jq;->b:Lcom/inmobi/media/u3;

    .line 5
    iget-object v3, v2, Lcom/inmobi/media/u3;->e:Lkotlinx/coroutines/CoroutineScope;

    .line 6
    new-instance v2, Lcom/inmobi/media/jq$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lcom/inmobi/media/jq$$ExternalSyntheticLambda0;-><init>(Lcom/inmobi/media/jq;)V

    .line 7
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 29
    new-instance v6, Lcom/inmobi/media/cf0;

    const/4 v4, 0x0

    invoke-direct {v6, v0, v1, v2, v4}, Lcom/inmobi/media/cf0;-><init>(JLkotlin/jvm/functions/Function0;Lkotlin/coroutines/Continuation;)V

    const/4 v7, 0x3

    const/4 v8, 0x0

    const/4 v5, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v0

    .line 30
    iput-object v0, p0, Lcom/inmobi/media/jq;->d:Lkotlinx/coroutines/Job;

    return-void
.end method
