.class public final Lcom/inmobi/media/ee0;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public a:Ljava/lang/Object;

.field public b:Lkotlinx/coroutines/sync/Mutex;

.field public c:I

.field public final synthetic d:Ljava/lang/String;

.field public final synthetic e:Ljava/util/Map;

.field public final synthetic f:Lcom/inmobi/media/ke0;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/util/Map;Lcom/inmobi/media/ke0;Lkotlin/coroutines/Continuation;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/ee0;->d:Ljava/lang/String;

    iput-object p2, p0, Lcom/inmobi/media/ee0;->e:Ljava/util/Map;

    iput-object p3, p0, Lcom/inmobi/media/ee0;->f:Lcom/inmobi/media/ke0;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 3

    .line 1
    new-instance p1, Lcom/inmobi/media/ee0;

    iget-object v0, p0, Lcom/inmobi/media/ee0;->d:Ljava/lang/String;

    iget-object v1, p0, Lcom/inmobi/media/ee0;->e:Ljava/util/Map;

    iget-object v2, p0, Lcom/inmobi/media/ee0;->f:Lcom/inmobi/media/ke0;

    invoke-direct {p1, v0, v1, v2, p2}, Lcom/inmobi/media/ee0;-><init>(Ljava/lang/String;Ljava/util/Map;Lcom/inmobi/media/ke0;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 1
    invoke-virtual {p0, p1, p2}, Lcom/inmobi/media/ee0;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/inmobi/media/ee0;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/inmobi/media/ee0;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    const-string v0, "skipping Event "

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 1
    iget v2, p0, Lcom/inmobi/media/ee0;->c:I

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v2, :cond_2

    if-eq v2, v4, :cond_1

    if-ne v2, v3, :cond_0

    iget-object v0, p0, Lcom/inmobi/media/ee0;->a:Ljava/lang/Object;

    check-cast v0, Lkotlinx/coroutines/sync/Mutex;

    :try_start_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto/16 :goto_6

    :catchall_0
    move-exception p1

    goto/16 :goto_7

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    iget-object v0, p0, Lcom/inmobi/media/ee0;->b:Lkotlinx/coroutines/sync/Mutex;

    iget-object v2, p0, Lcom/inmobi/media/ee0;->a:Ljava/lang/Object;

    check-cast v2, Lcom/inmobi/media/oe0;

    :try_start_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto/16 :goto_4

    :cond_2
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 2
    sget-object p1, Lcom/inmobi/media/ge0;->a:Lcom/inmobi/media/ge0;

    iget-object p1, p0, Lcom/inmobi/media/ee0;->d:Ljava/lang/String;

    iget-object v2, p0, Lcom/inmobi/media/ee0;->e:Ljava/util/Map;

    iget-object v6, p0, Lcom/inmobi/media/ee0;->f:Lcom/inmobi/media/ke0;

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "Telemetry event submitting: "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v7, " "

    invoke-virtual {p1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, ", evenType: "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 3
    :try_start_2
    sget-object p1, Lcom/inmobi/media/ge0;->h:Lcom/inmobi/media/te0;

    if-nez p1, :cond_3

    .line 4
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 7
    :cond_3
    iget-object p1, p0, Lcom/inmobi/media/ee0;->d:Ljava/lang/String;

    iget-object v2, p0, Lcom/inmobi/media/ee0;->e:Ljava/util/Map;

    iget-object v6, p0, Lcom/inmobi/media/ee0;->f:Lcom/inmobi/media/ke0;

    .line 8
    invoke-static {p1, v2, v6}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;Lcom/inmobi/media/ke0;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 9
    iget-object p1, p0, Lcom/inmobi/media/ee0;->d:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 10
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 11
    :cond_4
    sget-object p1, Lcom/inmobi/media/ge0;->h:Lcom/inmobi/media/te0;

    if-nez p1, :cond_5

    .line 12
    const-string p1, "mTelemetryValidator"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v5

    .line 13
    :cond_5
    iget-object v0, p0, Lcom/inmobi/media/ee0;->f:Lcom/inmobi/media/ke0;

    .line 14
    iget-object v2, p0, Lcom/inmobi/media/ee0;->d:Ljava/lang/String;

    .line 15
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 16
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 78
    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    if-eqz v0, :cond_7

    if-ne v0, v4, :cond_6

    .line 83
    iget-object p1, p1, Lcom/inmobi/media/te0;->c:Lcom/inmobi/media/ue0;

    invoke-virtual {p1, v2}, Lcom/inmobi/media/ue0;->a(Ljava/lang/String;)I

    move-result p1

    goto :goto_0

    .line 84
    :cond_6
    new-instance p1, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p1}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p1

    .line 85
    :cond_7
    iget-object p1, p1, Lcom/inmobi/media/te0;->b:Lcom/inmobi/media/e80;

    invoke-virtual {p1, v2}, Lcom/inmobi/media/e80;->a(Ljava/lang/String;)I

    move-result p1
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :goto_0
    const-string v0, "samplingRate"

    if-eqz p1, :cond_9

    if-eq p1, v4, :cond_8

    .line 86
    :try_start_3
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 87
    :cond_8
    iget-object p1, p0, Lcom/inmobi/media/ee0;->e:Ljava/util/Map;

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_a

    .line 88
    iget-object p1, p0, Lcom/inmobi/media/ee0;->e:Ljava/util/Map;

    const/16 v2, 0x64

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 89
    :cond_9
    iget-object p1, p0, Lcom/inmobi/media/ee0;->e:Ljava/util/Map;

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_a

    .line 90
    iget-object p1, p0, Lcom/inmobi/media/ee0;->e:Ljava/util/Map;

    .line 91
    invoke-static {}, Lcom/inmobi/media/ge0;->b()Lcom/inmobi/media/core/config/models/TelemetryConfig;

    move-result-object v2

    .line 92
    invoke-virtual {v2}, Lcom/inmobi/media/core/config/models/TelemetryConfig;->getSamplingFactor()D

    move-result-wide v6

    const-wide/high16 v8, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v8, v6

    const-wide/high16 v6, 0x4059000000000000L    # 100.0

    mul-double/2addr v8, v6

    invoke-static {v8, v9}, Lkotlin/math/MathKt;->roundToInt(D)I

    move-result v2

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v2

    .line 93
    invoke-interface {p1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 107
    :cond_a
    :goto_1
    new-instance v2, Lcom/inmobi/media/oe0;

    .line 108
    iget-object p1, p0, Lcom/inmobi/media/ee0;->d:Ljava/lang/String;

    .line 109
    iget-object v0, p0, Lcom/inmobi/media/ee0;->f:Lcom/inmobi/media/ke0;

    .line 110
    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    if-eqz v0, :cond_c

    if-ne v0, v4, :cond_b

    .line 112
    const-string v0, "template"

    goto :goto_2

    .line 113
    :cond_b
    new-instance p1, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p1}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p1

    .line 114
    :cond_c
    const-string v0, "sdk"

    .line 115
    :goto_2
    invoke-direct {v2, p1, v0}, Lcom/inmobi/media/oe0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 119
    iget-object p1, p0, Lcom/inmobi/media/ee0;->e:Ljava/util/Map;

    const-string v0, "eventType"

    .line 120
    iget-object v6, v2, Lcom/inmobi/media/b7;->a:Ljava/lang/String;

    .line 121
    invoke-interface {p1, v0, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 122
    iget-object p1, p0, Lcom/inmobi/media/ee0;->e:Ljava/util/Map;

    const-string v0, "eventId"

    .line 123
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 124
    invoke-interface {p1, v0, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 125
    iget-object p1, p0, Lcom/inmobi/media/ee0;->e:Ljava/util/Map;

    const-string v0, "isTemplateEvent"

    .line 126
    iget-object v6, p0, Lcom/inmobi/media/ee0;->f:Lcom/inmobi/media/ke0;

    sget-object v7, Lcom/inmobi/media/ke0;->b:Lcom/inmobi/media/ke0;

    if-ne v6, v7, :cond_d

    move v6, v4

    goto :goto_3

    :cond_d
    const/4 v6, 0x0

    :goto_3
    invoke-static {v6}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v6

    .line 127
    invoke-interface {p1, v0, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 129
    new-instance p1, Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/inmobi/media/ee0;->e:Ljava/util/Map;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {p1, v0}, Lorg/json/JSONObject;-><init>(Ljava/util/Map;)V

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 130
    iput-object p1, v2, Lcom/inmobi/media/b7;->b:Ljava/lang/String;

    .line 131
    sget-object v0, Lcom/inmobi/media/ge0;->b:Lkotlinx/coroutines/sync/Mutex;

    .line 132
    iput-object v2, p0, Lcom/inmobi/media/ee0;->a:Ljava/lang/Object;

    iput-object v0, p0, Lcom/inmobi/media/ee0;->b:Lkotlinx/coroutines/sync/Mutex;

    iput v4, p0, Lcom/inmobi/media/ee0;->c:I

    invoke-interface {v0, v5, p0}, Lkotlinx/coroutines/sync/Mutex;->lock(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    if-ne p1, v1, :cond_e

    goto :goto_5

    .line 133
    :cond_e
    :goto_4
    :try_start_4
    sget-object p1, Lcom/inmobi/media/ge0;->a:Lcom/inmobi/media/ge0;

    iput-object v0, p0, Lcom/inmobi/media/ee0;->a:Ljava/lang/Object;

    iput-object v5, p0, Lcom/inmobi/media/ee0;->b:Lkotlinx/coroutines/sync/Mutex;

    iput v3, p0, Lcom/inmobi/media/ee0;->c:I

    .line 134
    invoke-virtual {p1, v2, p0}, Lcom/inmobi/media/ge0;->a(Lcom/inmobi/media/oe0;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_f

    :goto_5
    return-object v1

    .line 135
    :cond_f
    :goto_6
    sget-object p1, Lcom/inmobi/media/ge0;->a:Lcom/inmobi/media/ge0;

    .line 136
    invoke-virtual {p1}, Lcom/inmobi/media/ge0;->a()V

    .line 137
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 335
    :try_start_5
    invoke-interface {v0, v5}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    goto :goto_8

    :goto_7
    invoke-interface {v0, v5}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    throw p1
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    :catch_0
    move-exception p1

    .line 336
    sget-object v0, Lcom/inmobi/media/ge0;->a:Lcom/inmobi/media/ge0;

    .line 337
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Error in submitting telemetry event : ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ")"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 340
    :goto_8
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
