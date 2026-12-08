.class public final Lcom/inmobi/media/rp;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public a:I

.field public final synthetic b:Lcom/inmobi/media/sp;

.field public final synthetic c:Lcom/inmobi/media/dn;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/sp;Lcom/inmobi/media/dn;Lkotlin/coroutines/Continuation;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/rp;->b:Lcom/inmobi/media/sp;

    iput-object p2, p0, Lcom/inmobi/media/rp;->c:Lcom/inmobi/media/dn;

    const/4 p1, 0x1

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 3

    .line 1
    new-instance v0, Lcom/inmobi/media/rp;

    iget-object v1, p0, Lcom/inmobi/media/rp;->b:Lcom/inmobi/media/sp;

    iget-object v2, p0, Lcom/inmobi/media/rp;->c:Lcom/inmobi/media/dn;

    invoke-direct {v0, v1, v2, p1}, Lcom/inmobi/media/rp;-><init>(Lcom/inmobi/media/sp;Lcom/inmobi/media/dn;Lkotlin/coroutines/Continuation;)V

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    check-cast p1, Lkotlin/coroutines/Continuation;

    .line 1
    new-instance v0, Lcom/inmobi/media/rp;

    iget-object v1, p0, Lcom/inmobi/media/rp;->b:Lcom/inmobi/media/sp;

    iget-object v2, p0, Lcom/inmobi/media/rp;->c:Lcom/inmobi/media/dn;

    invoke-direct {v0, v1, v2, p1}, Lcom/inmobi/media/rp;-><init>(Lcom/inmobi/media/sp;Lcom/inmobi/media/dn;Lkotlin/coroutines/Continuation;)V

    .line 2
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, p1}, Lcom/inmobi/media/rp;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 1
    iget v1, p0, Lcom/inmobi/media/rp;->a:I

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v1, :cond_2

    if-eq v1, v4, :cond_1

    if-eq v1, v3, :cond_1

    if-ne v1, v2, :cond_0

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    :goto_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_2

    :cond_2
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 2
    iget-object p1, p0, Lcom/inmobi/media/rp;->b:Lcom/inmobi/media/sp;

    .line 3
    iget-object p1, p1, Lcom/inmobi/media/sp;->a:Lcom/inmobi/media/core/config/models/CrashConfig;

    .line 4
    invoke-virtual {p1}, Lcom/inmobi/media/core/config/models/CrashConfig;->getANRConfig()Lcom/inmobi/media/core/config/models/CrashConfig$ANRConfig;

    move-result-object p1

    .line 6
    iget-object v1, p0, Lcom/inmobi/media/rp;->c:Lcom/inmobi/media/dn;

    invoke-static {v1}, Lcom/inmobi/media/sg0;->a(Lcom/inmobi/media/dn;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 7
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 11
    :cond_3
    iget-object v1, p0, Lcom/inmobi/media/rp;->c:Lcom/inmobi/media/dn;

    instance-of v1, v1, Lcom/inmobi/media/k5;

    if-eqz v1, :cond_4

    .line 12
    sget-object v1, Lcom/inmobi/media/ud;->a:Lcom/inmobi/media/ud;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lcom/inmobi/media/ud;->t()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 13
    invoke-virtual {p1}, Lcom/inmobi/media/core/config/models/CrashConfig$ANRConfig;->getAppExitReason()Lcom/inmobi/media/core/config/models/CrashConfig$AppExitReasonConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/inmobi/media/core/config/models/CrashConfig$AppExitReasonConfig;->getUseForReporting()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 14
    iget-object v1, p0, Lcom/inmobi/media/rp;->b:Lcom/inmobi/media/sp;

    .line 15
    iget-object v1, v1, Lcom/inmobi/media/sp;->c:Lcom/inmobi/media/en;

    .line 16
    iget-object v1, v1, Lcom/inmobi/media/en;->d:Lcom/inmobi/media/g80;

    .line 17
    invoke-virtual {v1}, Lcom/inmobi/media/g80;->a()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 18
    iget-object p1, p0, Lcom/inmobi/media/rp;->c:Lcom/inmobi/media/dn;

    .line 19
    const-string v1, "ANREvent"

    iput-object v1, p1, Lcom/inmobi/media/b7;->a:Ljava/lang/String;

    .line 20
    iget-object v1, p0, Lcom/inmobi/media/rp;->b:Lcom/inmobi/media/sp;

    iput v4, p0, Lcom/inmobi/media/rp;->a:I

    invoke-static {v1, p1, p0}, Lcom/inmobi/media/sp;->a(Lcom/inmobi/media/sp;Lcom/inmobi/media/dn;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_6

    goto :goto_1

    .line 23
    :cond_4
    iget-object v1, p0, Lcom/inmobi/media/rp;->c:Lcom/inmobi/media/dn;

    instance-of v1, v1, Lcom/inmobi/media/im0;

    if-eqz v1, :cond_5

    .line 24
    invoke-virtual {p1}, Lcom/inmobi/media/core/config/models/CrashConfig$ANRConfig;->getWatchdog()Lcom/inmobi/media/core/config/models/CrashConfig$WatchDogConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/inmobi/media/core/config/models/CrashConfig$WatchDogConfig;->getUseForReporting()Z

    move-result p1

    if-eqz p1, :cond_5

    .line 25
    iget-object p1, p0, Lcom/inmobi/media/rp;->b:Lcom/inmobi/media/sp;

    .line 26
    iget-object p1, p1, Lcom/inmobi/media/sp;->c:Lcom/inmobi/media/en;

    .line 27
    iget-object p1, p1, Lcom/inmobi/media/en;->c:Lcom/inmobi/media/g80;

    .line 28
    invoke-virtual {p1}, Lcom/inmobi/media/g80;->a()Z

    move-result p1

    if-eqz p1, :cond_5

    .line 29
    iget-object p1, p0, Lcom/inmobi/media/rp;->b:Lcom/inmobi/media/sp;

    iget-object v1, p0, Lcom/inmobi/media/rp;->c:Lcom/inmobi/media/dn;

    iput v3, p0, Lcom/inmobi/media/rp;->a:I

    invoke-static {p1, v1, p0}, Lcom/inmobi/media/sp;->a(Lcom/inmobi/media/sp;Lcom/inmobi/media/dn;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_6

    goto :goto_1

    .line 32
    :cond_5
    iget-object p1, p0, Lcom/inmobi/media/rp;->c:Lcom/inmobi/media/dn;

    instance-of p1, p1, Lcom/inmobi/media/pc;

    if-eqz p1, :cond_7

    .line 33
    iget-object p1, p0, Lcom/inmobi/media/rp;->b:Lcom/inmobi/media/sp;

    .line 34
    iget-object p1, p1, Lcom/inmobi/media/sp;->a:Lcom/inmobi/media/core/config/models/CrashConfig;

    .line 35
    invoke-virtual {p1}, Lcom/inmobi/media/core/config/models/CrashConfig;->getCrashConfig()Lcom/inmobi/media/core/config/models/CrashConfig$CrashIncidentConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/inmobi/media/core/config/models/CrashConfig$CrashIncidentConfig;->getEnabled()Z

    move-result p1

    if-eqz p1, :cond_6

    .line 36
    iget-object p1, p0, Lcom/inmobi/media/rp;->b:Lcom/inmobi/media/sp;

    .line 37
    iget-object p1, p1, Lcom/inmobi/media/sp;->c:Lcom/inmobi/media/en;

    .line 38
    iget-object p1, p1, Lcom/inmobi/media/en;->a:Lcom/inmobi/media/g80;

    .line 39
    invoke-virtual {p1}, Lcom/inmobi/media/g80;->a()Z

    move-result p1

    if-eqz p1, :cond_6

    .line 40
    iget-object p1, p0, Lcom/inmobi/media/rp;->b:Lcom/inmobi/media/sp;

    iget-object v1, p0, Lcom/inmobi/media/rp;->c:Lcom/inmobi/media/dn;

    iput v2, p0, Lcom/inmobi/media/rp;->a:I

    invoke-static {p1, v1, p0}, Lcom/inmobi/media/sp;->a(Lcom/inmobi/media/sp;Lcom/inmobi/media/dn;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_6

    :goto_1
    return-object v0

    .line 48
    :cond_6
    :goto_2
    iget-object p1, p0, Lcom/inmobi/media/rp;->b:Lcom/inmobi/media/sp;

    .line 49
    invoke-virtual {p1}, Lcom/inmobi/media/sp;->a()V

    .line 50
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 51
    :cond_7
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
