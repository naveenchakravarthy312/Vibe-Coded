.class public final Lcom/inmobi/media/pn;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lcom/inmobi/media/mn;


# instance fields
.field public final a:Lcom/inmobi/media/jn;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/jn;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/inmobi/media/pn;->a:Lcom/inmobi/media/jn;

    return-void
.end method

.method public static final a(Lcom/inmobi/media/pn;)Lkotlin/Unit;
    .locals 2

    .line 52
    iget-object v0, p0, Lcom/inmobi/media/pn;->a:Lcom/inmobi/media/jn;

    .line 53
    iget-object v0, v0, Lcom/inmobi/media/jn;->c:Lcom/inmobi/media/br;

    .line 54
    iget-object v0, v0, Lcom/inmobi/media/br;->a:Ljava/lang/String;

    .line 55
    invoke-static {v0}, Lcom/inmobi/media/es;->a(Ljava/lang/String;)V

    .line 56
    new-instance v0, Lcom/inmobi/media/nn;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/inmobi/media/nn;-><init>(Lcom/inmobi/media/pn;Lkotlin/coroutines/Continuation;)V

    const/4 p0, 0x1

    invoke-static {v1, v0, p0, v1}, Lkotlinx/coroutines/BuildersKt;->runBlocking$default(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Ljava/lang/Object;

    .line 59
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final a(Lcom/inmobi/media/pn;Ljava/lang/String;)Lkotlin/Unit;
    .locals 11

    .line 12
    iget-object v0, p0, Lcom/inmobi/media/pn;->a:Lcom/inmobi/media/jn;

    .line 13
    iget-object v1, v0, Lcom/inmobi/media/jn;->a:Lorg/json/JSONObject;

    .line 14
    iget-object v0, v0, Lcom/inmobi/media/jn;->b:Lorg/json/JSONArray;

    .line 15
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 16
    const-string v3, "vitals"

    invoke-virtual {v2, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 17
    const-string v1, "log"

    invoke-virtual {v2, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 18
    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 19
    iget-object v1, p0, Lcom/inmobi/media/pn;->a:Lcom/inmobi/media/jn;

    .line 20
    iget-object v1, v1, Lcom/inmobi/media/jn;->c:Lcom/inmobi/media/br;

    .line 21
    iget-object v1, v1, Lcom/inmobi/media/br;->a:Ljava/lang/String;

    .line 22
    invoke-static {p1, v0, v1}, Lcom/inmobi/media/es;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    .line 23
    new-instance v2, Lcom/inmobi/media/br;

    .line 24
    iget-object p1, p0, Lcom/inmobi/media/pn;->a:Lcom/inmobi/media/jn;

    .line 25
    iget-object p1, p1, Lcom/inmobi/media/jn;->c:Lcom/inmobi/media/br;

    .line 26
    iget-object v3, p1, Lcom/inmobi/media/br;->a:Ljava/lang/String;

    .line 27
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v4

    .line 28
    iget-object p0, p0, Lcom/inmobi/media/pn;->a:Lcom/inmobi/media/jn;

    .line 29
    iget-object p0, p0, Lcom/inmobi/media/jn;->c:Lcom/inmobi/media/br;

    .line 30
    iget-wide v7, p0, Lcom/inmobi/media/br;->d:J

    .line 31
    iget v10, p0, Lcom/inmobi/media/br;->f:I

    const/4 v6, 0x0

    const/4 v9, 0x1

    .line 32
    invoke-direct/range {v2 .. v10}, Lcom/inmobi/media/br;-><init>(Ljava/lang/String;JIJZI)V

    .line 40
    new-instance p0, Lcom/inmobi/media/on;

    const/4 p1, 0x0

    invoke-direct {p0, v2, p1}, Lcom/inmobi/media/on;-><init>(Lcom/inmobi/media/br;Lkotlin/coroutines/Continuation;)V

    const/4 v0, 0x1

    invoke-static {p1, p0, v0, p1}, Lkotlinx/coroutines/BuildersKt;->runBlocking$default(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Ljava/lang/Object;

    .line 43
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method


# virtual methods
.method public final a()Ljava/lang/Object;
    .locals 2

    .line 44
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 45
    sget-object v0, Lcom/inmobi/media/ds;->a:Lkotlinx/coroutines/CoroutineScope;

    new-instance v0, Lcom/inmobi/media/pn$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/inmobi/media/pn$$ExternalSyntheticLambda0;-><init>(Lcom/inmobi/media/pn;)V

    invoke-static {v0}, Lcom/inmobi/media/cs;->a(Lkotlin/jvm/functions/Function0;)Ljava/lang/Object;

    move-result-object v0

    .line 50
    invoke-static {v0}, Lkotlin/Result;->box-impl(Ljava/lang/Object;)Lkotlin/Result;

    move-result-object v0

    .line 51
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final a(Ljava/lang/String;)V
    .locals 6

    const-string v0, "IncompleteLogFinalizer"

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    :try_start_0
    iget-object v1, p0, Lcom/inmobi/media/pn;->a:Lcom/inmobi/media/jn;

    .line 2
    iget-object v1, v1, Lcom/inmobi/media/jn;->b:Lorg/json/JSONArray;

    .line 3
    sget-object v2, Lcom/inmobi/media/lr;->a:Lcom/inmobi/media/lr;

    sget-object v2, Lcom/inmobi/media/or;->a:Ljava/text/SimpleDateFormat;

    .line 4
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 5
    const-string v3, "scope"

    const-string v4, "ERROR"

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 6
    const-string v3, "timestamp"

    sget-object v4, Lcom/inmobi/media/or;->a:Ljava/text/SimpleDateFormat;

    new-instance v5, Ljava/util/Date;

    invoke-direct {v5}, Ljava/util/Date;-><init>()V

    invoke-virtual {v4, v5}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 7
    const-string v3, "tag"

    invoke-virtual {v2, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 8
    const-string v0, "data"

    invoke-virtual {v2, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 9
    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 11
    :catch_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "failed to add - "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    return-void
.end method

.method public final b()Ljava/lang/Object;
    .locals 3

    const-string v0, "IncompleteLogFinalizer"

    .line 6
    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 7
    iget-object v1, p0, Lcom/inmobi/media/pn;->a:Lcom/inmobi/media/jn;

    .line 8
    iget-object v1, v1, Lcom/inmobi/media/jn;->a:Lorg/json/JSONObject;

    .line 9
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 121
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "{}"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 122
    iget-object v1, p0, Lcom/inmobi/media/pn;->a:Lcom/inmobi/media/jn;

    .line 123
    iget-object v1, v1, Lcom/inmobi/media/jn;->b:Lorg/json/JSONArray;

    .line 124
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 228
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 229
    :cond_0
    sget-object v1, Lcom/inmobi/media/ds;->a:Lkotlinx/coroutines/CoroutineScope;

    new-instance v1, Lcom/inmobi/media/pn$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, v0}, Lcom/inmobi/media/pn$$ExternalSyntheticLambda1;-><init>(Lcom/inmobi/media/pn;Ljava/lang/String;)V

    invoke-static {v1}, Lcom/inmobi/media/cs;->a(Lkotlin/jvm/functions/Function0;)Ljava/lang/Object;

    .line 244
    :cond_1
    :goto_0
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 245
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final b(Ljava/lang/String;)V
    .locals 2

    const-string v0, "exitReason"

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    :try_start_0
    iget-object v1, p0, Lcom/inmobi/media/pn;->a:Lcom/inmobi/media/jn;

    .line 2
    iget-object v1, v1, Lcom/inmobi/media/jn;->a:Lorg/json/JSONObject;

    .line 3
    invoke-virtual {v1, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 5
    :catch_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "failed to add vital - exitReason = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    return-void
.end method
