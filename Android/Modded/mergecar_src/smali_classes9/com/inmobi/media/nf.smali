.class public final Lcom/inmobi/media/nf;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public a:I

.field public final synthetic b:J

.field public final synthetic c:Lcom/inmobi/media/ay;

.field public final synthetic d:I

.field public final synthetic e:Lcom/inmobi/media/df;

.field public final synthetic f:Ljava/lang/String;

.field public final synthetic g:I

.field public final synthetic h:J

.field public final synthetic i:Lcom/inmobi/media/kf0;

.field public final synthetic j:Lcom/inmobi/media/lf;

.field public final synthetic k:Z


# direct methods
.method public constructor <init>(JLcom/inmobi/media/ay;ILcom/inmobi/media/df;Ljava/lang/String;IJLcom/inmobi/media/kf0;Lcom/inmobi/media/lf;ZLkotlin/coroutines/Continuation;)V
    .locals 0

    .line 1
    iput-wide p1, p0, Lcom/inmobi/media/nf;->b:J

    iput-object p3, p0, Lcom/inmobi/media/nf;->c:Lcom/inmobi/media/ay;

    iput p4, p0, Lcom/inmobi/media/nf;->d:I

    iput-object p5, p0, Lcom/inmobi/media/nf;->e:Lcom/inmobi/media/df;

    iput-object p6, p0, Lcom/inmobi/media/nf;->f:Ljava/lang/String;

    iput p7, p0, Lcom/inmobi/media/nf;->g:I

    iput-wide p8, p0, Lcom/inmobi/media/nf;->h:J

    iput-object p10, p0, Lcom/inmobi/media/nf;->i:Lcom/inmobi/media/kf0;

    iput-object p11, p0, Lcom/inmobi/media/nf;->j:Lcom/inmobi/media/lf;

    iput-boolean p12, p0, Lcom/inmobi/media/nf;->k:Z

    const/4 p1, 0x2

    invoke-direct {p0, p1, p13}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 14

    .line 1
    new-instance v0, Lcom/inmobi/media/nf;

    iget-wide v1, p0, Lcom/inmobi/media/nf;->b:J

    iget-object v3, p0, Lcom/inmobi/media/nf;->c:Lcom/inmobi/media/ay;

    iget v4, p0, Lcom/inmobi/media/nf;->d:I

    iget-object v5, p0, Lcom/inmobi/media/nf;->e:Lcom/inmobi/media/df;

    iget-object v6, p0, Lcom/inmobi/media/nf;->f:Ljava/lang/String;

    iget v7, p0, Lcom/inmobi/media/nf;->g:I

    iget-wide v8, p0, Lcom/inmobi/media/nf;->h:J

    iget-object v10, p0, Lcom/inmobi/media/nf;->i:Lcom/inmobi/media/kf0;

    iget-object v11, p0, Lcom/inmobi/media/nf;->j:Lcom/inmobi/media/lf;

    iget-boolean v12, p0, Lcom/inmobi/media/nf;->k:Z

    move-object/from16 v13, p2

    invoke-direct/range {v0 .. v13}, Lcom/inmobi/media/nf;-><init>(JLcom/inmobi/media/ay;ILcom/inmobi/media/df;Ljava/lang/String;IJLcom/inmobi/media/kf0;Lcom/inmobi/media/lf;ZLkotlin/coroutines/Continuation;)V

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 1
    invoke-virtual {p0, p1, p2}, Lcom/inmobi/media/nf;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/inmobi/media/nf;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/inmobi/media/nf;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 13

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 1
    iget v1, p0, Lcom/inmobi/media/nf;->a:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eqz v1, :cond_2

    if-eq v1, v3, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_2

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 2
    iget-wide v4, p0, Lcom/inmobi/media/nf;->b:J

    const-wide/16 v6, 0x3e8

    mul-long/2addr v4, v6

    iput v3, p0, Lcom/inmobi/media/nf;->a:I

    invoke-static {v4, v5, p0}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    goto :goto_1

    .line 3
    :cond_3
    :goto_0
    sget-object p1, Lcom/inmobi/media/wx;->g:Lkotlin/Lazy;

    invoke-interface {p1}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/inmobi/media/hm;

    .line 4
    iget-object v1, p0, Lcom/inmobi/media/nf;->c:Lcom/inmobi/media/ay;

    iput v2, p0, Lcom/inmobi/media/nf;->a:I

    .line 5
    iget-object p1, p1, Lcom/inmobi/media/hm;->a:Lcom/inmobi/media/tb;

    .line 6
    invoke-virtual {p1, v1, p0}, Lcom/inmobi/media/tb;->a(Lcom/inmobi/media/cy;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_4

    :goto_1
    return-object v0

    .line 7
    :cond_4
    :goto_2
    check-cast p1, Lcom/inmobi/media/dy;

    .line 10
    sget-object v0, Lcom/inmobi/media/of;->a:Lkotlin/Lazy;

    .line 11
    invoke-static {p1}, Lcom/inmobi/media/qg0;->a(Lcom/inmobi/media/dy;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-nez v0, :cond_7

    .line 12
    iget v0, p0, Lcom/inmobi/media/nf;->d:I

    if-le v0, v3, :cond_5

    .line 15
    invoke-interface {p1}, Lcom/inmobi/media/dy;->a()I

    move-result v0

    invoke-interface {p1}, Lcom/inmobi/media/dy;->e()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unable to send events to server: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ". Will retry"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 18
    iget-object v4, p0, Lcom/inmobi/media/nf;->e:Lcom/inmobi/media/df;

    .line 19
    iget-object v5, p0, Lcom/inmobi/media/nf;->f:Ljava/lang/String;

    .line 20
    iget v6, p0, Lcom/inmobi/media/nf;->g:I

    .line 21
    iget p1, p0, Lcom/inmobi/media/nf;->d:I

    add-int/lit8 v7, p1, -0x1

    .line 22
    iget-wide v8, p0, Lcom/inmobi/media/nf;->h:J

    .line 23
    iget-object v10, p0, Lcom/inmobi/media/nf;->i:Lcom/inmobi/media/kf0;

    .line 24
    iget-object v11, p0, Lcom/inmobi/media/nf;->j:Lcom/inmobi/media/lf;

    .line 25
    iget-boolean v12, p0, Lcom/inmobi/media/nf;->k:Z

    .line 26
    invoke-static/range {v4 .. v12}, Lcom/inmobi/media/of;->a(Lcom/inmobi/media/df;Ljava/lang/String;IIJLcom/inmobi/media/kf0;Lcom/inmobi/media/lf;Z)V

    goto :goto_3

    .line 27
    :cond_5
    iget-object p1, p0, Lcom/inmobi/media/nf;->j:Lcom/inmobi/media/lf;

    iget-object v0, p0, Lcom/inmobi/media/nf;->e:Lcom/inmobi/media/df;

    .line 28
    new-instance v4, Lcom/inmobi/media/gf;

    invoke-direct {v4, v0, v3, p1, v2}, Lcom/inmobi/media/gf;-><init>(Lcom/inmobi/media/df;ZLcom/inmobi/media/lf;Lkotlin/coroutines/Continuation;)V

    invoke-static {v2, v4, v3, v2}, Lkotlinx/coroutines/BuildersKt;->runBlocking$default(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Ljava/lang/Object;

    .line 33
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {p1, v3, v4}, Lcom/inmobi/media/lf;->a(J)V

    .line 34
    iget-object v3, p1, Lcom/inmobi/media/lf;->d:Lcom/inmobi/media/e60;

    if-eqz v3, :cond_6

    .line 35
    iget-object v0, v0, Lcom/inmobi/media/df;->a:Ljava/util/ArrayList;

    .line 36
    sget-object v3, Lcom/inmobi/media/le0;->c:Ljava/lang/Integer;

    if-eqz v3, :cond_6

    .line 37
    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    .line 38
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 39
    sput-object v2, Lcom/inmobi/media/le0;->c:Ljava/lang/Integer;

    .line 40
    :cond_6
    iget-object p1, p1, Lcom/inmobi/media/lf;->e:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    goto :goto_3

    .line 41
    :cond_7
    iget-object p1, p0, Lcom/inmobi/media/nf;->j:Lcom/inmobi/media/lf;

    iget-object v0, p0, Lcom/inmobi/media/nf;->e:Lcom/inmobi/media/df;

    .line 42
    new-instance v4, Lcom/inmobi/media/hf;

    invoke-direct {v4, p1, v0, v2}, Lcom/inmobi/media/hf;-><init>(Lcom/inmobi/media/lf;Lcom/inmobi/media/df;Lkotlin/coroutines/Continuation;)V

    invoke-static {v2, v4, v3, v2}, Lkotlinx/coroutines/BuildersKt;->runBlocking$default(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Ljava/lang/Object;

    .line 45
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {p1, v3, v4}, Lcom/inmobi/media/lf;->a(J)V

    .line 46
    iget-object v3, p1, Lcom/inmobi/media/lf;->d:Lcom/inmobi/media/e60;

    if-eqz v3, :cond_9

    .line 47
    iget-object v0, v0, Lcom/inmobi/media/df;->a:Ljava/util/ArrayList;

    .line 48
    sget-object v3, Lcom/inmobi/media/le0;->c:Ljava/lang/Integer;

    if-eqz v3, :cond_9

    .line 49
    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    .line 50
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 51
    sput v1, Lcom/inmobi/media/le0;->b:I

    .line 52
    sget-object v0, Lcom/inmobi/media/le0;->a:Lcom/inmobi/media/lp;

    if-eqz v0, :cond_8

    sget-object v3, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    .line 53
    const-string v3, "count"

    invoke-virtual {v0, v3, v1, v1}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;IZ)V

    .line 54
    :cond_8
    sput-object v2, Lcom/inmobi/media/le0;->c:Ljava/lang/Integer;

    .line 55
    :cond_9
    iget-object p1, p1, Lcom/inmobi/media/lf;->e:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 56
    :goto_3
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
