.class public final Lcom/inmobi/media/i9;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public a:I

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:Z

.field public final synthetic d:Lcom/inmobi/media/am;


# direct methods
.method public constructor <init>(Ljava/lang/String;ZLcom/inmobi/media/am;Lkotlin/coroutines/Continuation;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/i9;->b:Ljava/lang/String;

    iput-boolean p2, p0, Lcom/inmobi/media/i9;->c:Z

    iput-object p3, p0, Lcom/inmobi/media/i9;->d:Lcom/inmobi/media/am;

    const/4 p1, 0x1

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 4

    .line 1
    new-instance v0, Lcom/inmobi/media/i9;

    iget-object v1, p0, Lcom/inmobi/media/i9;->b:Ljava/lang/String;

    iget-boolean v2, p0, Lcom/inmobi/media/i9;->c:Z

    iget-object v3, p0, Lcom/inmobi/media/i9;->d:Lcom/inmobi/media/am;

    invoke-direct {v0, v1, v2, v3, p1}, Lcom/inmobi/media/i9;-><init>(Ljava/lang/String;ZLcom/inmobi/media/am;Lkotlin/coroutines/Continuation;)V

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlin/coroutines/Continuation;

    .line 1
    invoke-virtual {p0, p1}, Lcom/inmobi/media/i9;->create(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/inmobi/media/i9;

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, v0}, Lcom/inmobi/media/i9;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    const-string v0, "Received click ("

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 1
    iget v2, p0, Lcom/inmobi/media/i9;->a:I

    const-string v3, "s9"

    const/4 v4, 0x1

    if-eqz v2, :cond_1

    if-ne v2, v4, :cond_0

    :try_start_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 2
    sget-object p1, Lcom/inmobi/media/s9;->a:Lcom/inmobi/media/s9;

    iget-object p1, p0, Lcom/inmobi/media/i9;->b:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "ping launchWithPriority "

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 4
    :try_start_1
    sget-object p1, Lcom/inmobi/media/s9;->a:Lcom/inmobi/media/s9;

    .line 5
    const-class v2, Lcom/inmobi/media/core/config/models/RootConfig;

    .line 6
    sget-object v5, Lcom/inmobi/media/ua;->a:Lcom/inmobi/media/eb;

    invoke-virtual {v5, v2}, Lcom/inmobi/media/eb;->a(Ljava/lang/Class;)Lcom/inmobi/media/core/config/models/Config;

    move-result-object v2

    .line 7
    check-cast v2, Lcom/inmobi/media/core/config/models/RootConfig;

    .line 8
    invoke-virtual {v2}, Lcom/inmobi/media/core/config/models/RootConfig;->isMonetizationDisabled()Z

    move-result v2

    if-nez v2, :cond_3

    .line 9
    invoke-static {}, Lcom/inmobi/media/s9;->c()Lcom/inmobi/media/core/config/models/AdConfig$ImaiConfig;

    move-result-object v2

    .line 10
    invoke-virtual {v2}, Lcom/inmobi/media/core/config/models/AdConfig$ImaiConfig;->getMaxRetries()I

    move-result v2

    .line 11
    new-instance v5, Lcom/inmobi/media/n8;

    .line 12
    iget-object v6, p0, Lcom/inmobi/media/i9;->b:Ljava/lang/String;

    .line 13
    iget-boolean v7, p0, Lcom/inmobi/media/i9;->c:Z

    add-int/lit8 v9, v2, 0x1

    const/4 v8, 0x0

    const/16 v10, 0xc5

    .line 14
    invoke-direct/range {v5 .. v10}, Lcom/inmobi/media/n8;-><init>(Ljava/lang/String;ZZII)V

    .line 20
    iget-object v2, p0, Lcom/inmobi/media/i9;->d:Lcom/inmobi/media/am;

    if-eqz v2, :cond_2

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, ") for pinging over HTTP"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    check-cast v2, Lcom/inmobi/media/bm;

    invoke-virtual {v2, v3, v0}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 21
    :cond_2
    iget-object v0, p0, Lcom/inmobi/media/i9;->d:Lcom/inmobi/media/am;

    iput v4, p0, Lcom/inmobi/media/i9;->a:I

    const/4 v2, 0x0

    .line 22
    invoke-virtual {p1, v5, v2, v0, p0}, Lcom/inmobi/media/s9;->a(Lcom/inmobi/media/n8;Lcom/inmobi/media/g1;Lcom/inmobi/media/am;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    if-ne p1, v1, :cond_3

    return-object v1

    :catch_0
    move-exception v0

    move-object p1, v0

    .line 23
    iget-object v0, p0, Lcom/inmobi/media/i9;->d:Lcom/inmobi/media/am;

    if-eqz v0, :cond_3

    .line 24
    sget-object v1, Lcom/inmobi/media/s9;->a:Lcom/inmobi/media/s9;

    .line 25
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "SDK encountered unexpected error in pinging click; "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 26
    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v3, p1}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 31
    :cond_3
    :goto_0
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
