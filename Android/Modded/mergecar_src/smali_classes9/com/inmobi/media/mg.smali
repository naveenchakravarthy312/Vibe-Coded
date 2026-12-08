.class public final Lcom/inmobi/media/mg;
.super Lcom/inmobi/media/d7;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final d:Ljava/util/Map;

.field public final e:Lcom/inmobi/ads/InMobiAdRequestStatus;

.field public final f:Lcom/inmobi/ads/controllers/PublisherCallbacks;


# direct methods
.method public constructor <init>(Ljava/util/Map;Lcom/inmobi/ads/InMobiAdRequestStatus;Lcom/inmobi/media/y3;Lcom/inmobi/media/u3;Lcom/inmobi/ads/controllers/PublisherCallbacks;Lcom/inmobi/media/h;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0, p3, p4, p6}, Lcom/inmobi/media/d7;-><init>(Lcom/inmobi/media/y3;Lcom/inmobi/media/zj;Lcom/inmobi/media/h;)V

    .line 2
    iput-object p1, p0, Lcom/inmobi/media/mg;->d:Ljava/util/Map;

    .line 4
    iput-object p2, p0, Lcom/inmobi/media/mg;->e:Lcom/inmobi/ads/InMobiAdRequestStatus;

    .line 8
    iput-object p5, p0, Lcom/inmobi/media/mg;->f:Lcom/inmobi/ads/controllers/PublisherCallbacks;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 9

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/d7;->b:Lcom/inmobi/media/zj;

    .line 2
    invoke-interface {v0}, Lcom/inmobi/media/zj;->a()Lcom/inmobi/media/am;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 4
    iget-object v1, p0, Lcom/inmobi/media/mg;->d:Ljava/util/Map;

    iget-object v2, p0, Lcom/inmobi/media/mg;->e:Lcom/inmobi/ads/InMobiAdRequestStatus;

    invoke-virtual {v2}, Lcom/inmobi/ads/InMobiAdRequestStatus;->getStatusCode()Lcom/inmobi/ads/InMobiAdRequestStatus$StatusCode;

    move-result-object v2

    iget-object v3, p0, Lcom/inmobi/media/mg;->e:Lcom/inmobi/ads/InMobiAdRequestStatus;

    invoke-virtual {v3}, Lcom/inmobi/ads/InMobiAdRequestStatus;->getMessage()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Initialized Called : "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 5
    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "AUM-FetchFailedState"

    invoke-virtual {v0, v2, v1}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 6
    :cond_0
    sget-object v3, Lcom/inmobi/media/nm;->g:Lkotlinx/coroutines/CoroutineScope;

    .line 7
    new-instance v6, Lcom/inmobi/media/lg;

    const/4 v0, 0x0

    invoke-direct {v6, p0, v0}, Lcom/inmobi/media/lg;-><init>(Lcom/inmobi/media/mg;Lkotlin/coroutines/Continuation;)V

    const/4 v7, 0x3

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 8
    iget-object v1, p0, Lcom/inmobi/media/d7;->b:Lcom/inmobi/media/zj;

    .line 9
    invoke-interface {v1}, Lcom/inmobi/media/zj;->c()Lcom/inmobi/media/s1;

    move-result-object v1

    iget-object v2, p0, Lcom/inmobi/media/mg;->d:Ljava/util/Map;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 10
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 87
    iget-object v3, v1, Lcom/inmobi/media/s1;->a:Lkotlinx/coroutines/CoroutineScope;

    new-instance v6, Lcom/inmobi/media/p1;

    invoke-direct {v6, v1, v2, v0}, Lcom/inmobi/media/p1;-><init>(Lcom/inmobi/media/s1;Ljava/util/Map;Lkotlin/coroutines/Continuation;)V

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 88
    iget-object v0, p0, Lcom/inmobi/media/d7;->a:Lcom/inmobi/media/y3;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/inmobi/media/y3;->a()V

    .line 89
    :cond_1
    invoke-virtual {p0}, Lcom/inmobi/media/d7;->j()V

    return-void
.end method
