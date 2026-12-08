.class public final Lcom/inmobi/media/r4;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# static fields
.field public static final a:Lcom/inmobi/media/r4;

.field public static final b:Ljava/util/concurrent/atomic/AtomicReference;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/inmobi/media/r4;

    invoke-direct {v0}, Lcom/inmobi/media/r4;-><init>()V

    sput-object v0, Lcom/inmobi/media/r4;->a:Lcom/inmobi/media/r4;

    .line 1
    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    new-instance v1, Lcom/inmobi/media/h4;

    const/16 v2, 0xf

    invoke-direct {v1, v2}, Lcom/inmobi/media/h4;-><init>(I)V

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/inmobi/media/r4;->b:Ljava/util/concurrent/atomic/AtomicReference;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a()Lcom/inmobi/media/g4;
    .locals 4

    .line 1
    sget-object v0, Lcom/inmobi/media/ua;->a:Lcom/inmobi/media/eb;

    const-class v1, Lcom/inmobi/media/core/config/models/SignalsConfig;

    invoke-virtual {v0, v1}, Lcom/inmobi/media/eb;->a(Ljava/lang/Class;)Lcom/inmobi/media/core/config/models/Config;

    move-result-object v0

    .line 2
    check-cast v0, Lcom/inmobi/media/core/config/models/SignalsConfig;

    .line 3
    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/SignalsConfig;->getAnon()Lcom/inmobi/media/core/config/models/SignalsConfig$AnonConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/SignalsConfig$AnonConfig;->getEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 4
    new-instance v0, Lcom/inmobi/media/g4;

    .line 6
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1

    .line 7
    invoke-static {}, Lkotlin/collections/SetsKt;->emptySet()Ljava/util/Set;

    move-result-object v2

    const/4 v3, 0x0

    .line 8
    invoke-direct {v0, v3, v1, v2}, Lcom/inmobi/media/g4;-><init>(ZLjava/util/List;Ljava/util/Set;)V

    return-object v0

    .line 14
    :cond_0
    sget-object v0, Lcom/inmobi/media/r4;->b:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/inmobi/media/h4;

    .line 15
    new-instance v1, Lcom/inmobi/media/g4;

    .line 16
    iget-boolean v2, v0, Lcom/inmobi/media/h4;->a:Z

    .line 17
    iget-object v3, v0, Lcom/inmobi/media/h4;->b:Ljava/util/List;

    .line 18
    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v3

    .line 19
    iget-object v0, v0, Lcom/inmobi/media/h4;->d:Ljava/util/Set;

    .line 20
    invoke-direct {v1, v2, v3, v0}, Lcom/inmobi/media/g4;-><init>(ZLjava/util/List;Ljava/util/Set;)V

    return-object v1
.end method

.method public static final a(Ljava/util/Set;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lcom/inmobi/media/k4;)Ljava/lang/Object;
    .locals 0

    .line 130
    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    invoke-interface {p2, p3}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_0

    return-object p0

    :cond_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    .line 131
    :cond_1
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static a(Ljava/util/List;Lkotlin/jvm/functions/Function0;)Z
    .locals 3

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 21
    invoke-static {}, Lcom/inmobi/media/r4;->a()Lcom/inmobi/media/g4;

    move-result-object v0

    .line 104
    invoke-interface {p0}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 105
    :cond_0
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 106
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 115
    iget-object v2, v0, Lcom/inmobi/media/g4;->c:Ljava/util/Set;

    invoke-interface {v2, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 p0, 0x0

    return p0

    .line 116
    :cond_2
    :goto_0
    invoke-interface {p1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public final a(Lcom/inmobi/media/i4;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;
    .locals 4

    instance-of v0, p2, Lcom/inmobi/media/j4;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lcom/inmobi/media/j4;

    iget v1, v0, Lcom/inmobi/media/j4;->d:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/inmobi/media/j4;->d:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/inmobi/media/j4;

    invoke-direct {v0, p0, p2}, Lcom/inmobi/media/j4;-><init>(Lcom/inmobi/media/r4;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)V

    :goto_0
    iget-object p2, v0, Lcom/inmobi/media/j4;->b:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 117
    iget v2, v0, Lcom/inmobi/media/j4;->d:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p1, v0, Lcom/inmobi/media/j4;->a:Lcom/inmobi/media/i4;

    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 118
    iput-object p1, v0, Lcom/inmobi/media/j4;->a:Lcom/inmobi/media/i4;

    iput v3, v0, Lcom/inmobi/media/j4;->d:I

    invoke-virtual {p0, p1, v0}, Lcom/inmobi/media/r4;->b(Lcom/inmobi/media/i4;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v1, :cond_3

    return-object v1

    .line 119
    :cond_3
    :goto_1
    sget-object p2, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-eqz p2, :cond_4

    .line 120
    iget-object p1, p1, Lcom/inmobi/media/i4;->b:Lcom/inmobi/media/f4;

    if-eqz p1, :cond_4

    .line 121
    sget-object v0, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    const-string v0, "client_anonymisation_store"

    invoke-static {p2, v0}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object p2

    .line 122
    iget-boolean v0, p1, Lcom/inmobi/media/f4;->a:Z

    .line 123
    const-string v1, "anonymisation"

    invoke-static {p2, v1, v0}, Lcom/inmobi/media/lp;->a(Lcom/inmobi/media/lp;Ljava/lang/String;Z)V

    .line 124
    new-instance v0, Lorg/json/JSONArray;

    .line 125
    iget-object p1, p1, Lcom/inmobi/media/f4;->b:Ljava/util/List;

    .line 126
    invoke-direct {v0, p1}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object p1

    .line 127
    const-string v0, "reason"

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p1, v1}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 128
    const-string p1, "has_response"

    invoke-static {p2, p1, v3}, Lcom/inmobi/media/lp;->a(Lcom/inmobi/media/lp;Ljava/lang/String;Z)V

    .line 129
    :cond_4
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final b(Lcom/inmobi/media/i4;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;
    .locals 7

    instance-of v0, p2, Lcom/inmobi/media/k4;

    const/high16 v1, -0x80000000

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lcom/inmobi/media/k4;

    iget v2, v0, Lcom/inmobi/media/k4;->d:I

    and-int v3, v2, v1

    if-eqz v3, :cond_0

    sub-int/2addr v2, v1

    iput v2, v0, Lcom/inmobi/media/k4;->d:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/inmobi/media/k4;

    invoke-direct {v0, p0, p2}, Lcom/inmobi/media/k4;-><init>(Lcom/inmobi/media/r4;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)V

    :goto_0
    iget-object p2, v0, Lcom/inmobi/media/k4;->b:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v2

    .line 1
    iget v3, v0, Lcom/inmobi/media/k4;->d:I

    const/4 v4, 0x0

    packed-switch v3, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_0
    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_d

    :pswitch_1
    iget-object p1, v0, Lcom/inmobi/media/k4;->a:Ljava/util/Set;

    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_b

    :pswitch_2
    iget-object p1, v0, Lcom/inmobi/media/k4;->a:Ljava/util/Set;

    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_a

    :pswitch_3
    iget-object p1, v0, Lcom/inmobi/media/k4;->a:Ljava/util/Set;

    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_9

    :pswitch_4
    iget-object p1, v0, Lcom/inmobi/media/k4;->a:Ljava/util/Set;

    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_8

    :pswitch_5
    iget-object p1, v0, Lcom/inmobi/media/k4;->a:Ljava/util/Set;

    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_3

    :pswitch_6
    iget-object p1, v0, Lcom/inmobi/media/k4;->a:Ljava/util/Set;

    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_2

    :pswitch_7
    iget-object p1, v0, Lcom/inmobi/media/k4;->a:Ljava/util/Set;

    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    :pswitch_8
    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 2
    iget-object p1, p1, Lcom/inmobi/media/i4;->a:Ljava/util/Set;

    .line 3
    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_1

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 9
    :cond_1
    new-instance p2, Lcom/inmobi/media/l4;

    invoke-direct {p2, v4}, Lcom/inmobi/media/l4;-><init>(Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/inmobi/media/k4;->a:Ljava/util/Set;

    const/4 v3, 0x1

    iput v3, v0, Lcom/inmobi/media/k4;->d:I

    const-string v3, "cip"

    invoke-static {p1, v3, p2, v0}, Lcom/inmobi/media/r4;->a(Ljava/util/Set;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lcom/inmobi/media/k4;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v2, :cond_2

    goto/16 :goto_c

    .line 12
    :cond_2
    :goto_1
    new-instance p2, Lcom/inmobi/media/m4;

    invoke-direct {p2, v4}, Lcom/inmobi/media/m4;-><init>(Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/inmobi/media/k4;->a:Ljava/util/Set;

    const/4 v3, 0x2

    iput v3, v0, Lcom/inmobi/media/k4;->d:I

    const-string v3, "cip6"

    invoke-static {p1, v3, p2, v0}, Lcom/inmobi/media/r4;->a(Ljava/util/Set;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lcom/inmobi/media/k4;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v2, :cond_3

    goto/16 :goto_c

    .line 15
    :cond_3
    :goto_2
    new-instance p2, Lcom/inmobi/media/n4;

    invoke-direct {p2, v4}, Lcom/inmobi/media/n4;-><init>(Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/inmobi/media/k4;->a:Ljava/util/Set;

    const/4 v3, 0x3

    iput v3, v0, Lcom/inmobi/media/k4;->d:I

    const-string v3, "ufid"

    invoke-static {p1, v3, p2, v0}, Lcom/inmobi/media/r4;->a(Ljava/util/Set;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lcom/inmobi/media/k4;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v2, :cond_4

    goto/16 :goto_c

    .line 19
    :cond_4
    :goto_3
    const-string p2, "email"

    invoke-interface {p1, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    const-string v5, "phone"

    if-nez v3, :cond_5

    .line 20
    invoke-interface {p1, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_b

    .line 22
    :cond_5
    iput-object p1, v0, Lcom/inmobi/media/k4;->a:Ljava/util/Set;

    const/4 v3, 0x4

    iput v3, v0, Lcom/inmobi/media/k4;->d:I

    .line 23
    sget-object v3, Lcom/inmobi/media/ch;->b:Lcom/inmobi/unifiedId/InMobiUserDataModel;

    if-nez v3, :cond_6

    .line 24
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_7

    .line 27
    :cond_6
    invoke-virtual {v3}, Lcom/inmobi/unifiedId/InMobiUserDataModel;->getPhoneNumber()Lcom/inmobi/unifiedId/InMobiUserDataTypes;

    move-result-object v6

    .line 28
    invoke-interface {p1, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_7

    goto :goto_4

    :cond_7
    move-object v6, v4

    .line 30
    :goto_4
    invoke-virtual {v3}, Lcom/inmobi/unifiedId/InMobiUserDataModel;->getEmailId()Lcom/inmobi/unifiedId/InMobiUserDataTypes;

    move-result-object v5

    .line 31
    invoke-interface {p1, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_8

    goto :goto_5

    :cond_8
    move-object v5, v4

    .line 33
    :goto_5
    invoke-virtual {v3}, Lcom/inmobi/unifiedId/InMobiUserDataModel;->getExtras()Ljava/util/HashMap;

    move-result-object p2

    if-eqz p2, :cond_9

    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3, p2}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    goto :goto_6

    :cond_9
    move-object v3, v4

    .line 34
    :goto_6
    new-instance p2, Lcom/inmobi/unifiedId/InMobiUserDataModel;

    invoke-direct {p2, v6, v5, v3}, Lcom/inmobi/unifiedId/InMobiUserDataModel;-><init>(Lcom/inmobi/unifiedId/InMobiUserDataTypes;Lcom/inmobi/unifiedId/InMobiUserDataTypes;Ljava/util/HashMap;)V

    .line 35
    invoke-static {p2, v0}, Lcom/inmobi/media/ch;->a(Lcom/inmobi/unifiedId/InMobiUserDataModel;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p2

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v3

    if-ne p2, v3, :cond_a

    goto :goto_7

    :cond_a
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    :goto_7
    if-ne p2, v2, :cond_b

    goto/16 :goto_c

    .line 36
    :cond_b
    :goto_8
    new-instance p2, Lcom/inmobi/media/o4;

    invoke-direct {p2, v4}, Lcom/inmobi/media/o4;-><init>(Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/inmobi/media/k4;->a:Ljava/util/Set;

    const/4 v3, 0x5

    iput v3, v0, Lcom/inmobi/media/k4;->d:I

    const-string v3, "d-t1"

    invoke-static {p1, v3, p2, v0}, Lcom/inmobi/media/r4;->a(Ljava/util/Set;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lcom/inmobi/media/k4;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v2, :cond_c

    goto/16 :goto_c

    .line 39
    :cond_c
    :goto_9
    new-instance p2, Lcom/inmobi/media/p4;

    invoke-direct {p2, v4}, Lcom/inmobi/media/p4;-><init>(Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/inmobi/media/k4;->a:Ljava/util/Set;

    const/4 v3, 0x6

    iput v3, v0, Lcom/inmobi/media/k4;->d:I

    const-string v3, "d-app-set-id"

    invoke-static {p1, v3, p2, v0}, Lcom/inmobi/media/r4;->a(Ljava/util/Set;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lcom/inmobi/media/k4;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v2, :cond_d

    goto/16 :goto_c

    .line 42
    :cond_d
    :goto_a
    new-instance p2, Lcom/inmobi/media/q4;

    invoke-direct {p2, v4}, Lcom/inmobi/media/q4;-><init>(Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/inmobi/media/k4;->a:Ljava/util/Set;

    const/4 v3, 0x7

    iput v3, v0, Lcom/inmobi/media/k4;->d:I

    const-string v3, "u-id-map"

    invoke-static {p1, v3, p2, v0}, Lcom/inmobi/media/r4;->a(Ljava/util/Set;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lcom/inmobi/media/k4;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v2, :cond_e

    goto/16 :goto_c

    .line 43
    :cond_e
    :goto_b
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 676
    const-string p2, "u-age"

    invoke-interface {p1, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p2

    const-string v3, "user_info_store"

    if-eqz p2, :cond_f

    .line 677
    sput v1, Lcom/inmobi/media/j30;->a:I

    .line 678
    sget-object p2, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-eqz p2, :cond_f

    .line 679
    sget-object v5, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p2, v3}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object p2

    const-string v5, "user_age"

    invoke-virtual {p2, v5}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;)Z

    .line 680
    :cond_f
    const-string p2, "u-agegroup"

    invoke-interface {p1, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_10

    .line 681
    sput-object v4, Lcom/inmobi/media/j30;->c:Ljava/lang/String;

    .line 682
    sget-object p2, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-eqz p2, :cond_10

    .line 683
    sget-object v5, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p2, v3}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object p2

    const-string v5, "user_age_group"

    invoke-virtual {p2, v5}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;)Z

    .line 684
    :cond_10
    const-string p2, "u-areacode"

    invoke-interface {p1, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_11

    .line 685
    sput-object v4, Lcom/inmobi/media/j30;->d:Ljava/lang/String;

    .line 686
    sget-object p2, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-eqz p2, :cond_11

    .line 687
    sget-object v5, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p2, v3}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object p2

    const-string v5, "user_area_code"

    invoke-virtual {p2, v5}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;)Z

    .line 688
    :cond_11
    const-string p2, "u-postalcode"

    invoke-interface {p1, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_12

    .line 689
    sput-object v4, Lcom/inmobi/media/j30;->e:Ljava/lang/String;

    .line 690
    sget-object p2, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-eqz p2, :cond_12

    .line 691
    sget-object v5, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p2, v3}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object p2

    const-string v5, "user_post_code"

    invoke-virtual {p2, v5}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;)Z

    .line 692
    :cond_12
    const-string p2, "u-location"

    invoke-interface {p1, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_13

    invoke-static {}, Lcom/inmobi/media/j30;->a()V

    .line 693
    :cond_13
    const-string p2, "u-yearofbirth"

    invoke-interface {p1, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_14

    .line 694
    sput v1, Lcom/inmobi/media/j30;->i:I

    .line 695
    sget-object p2, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-eqz p2, :cond_14

    .line 696
    sget-object v1, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p2, v3}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object p2

    const-string v1, "user_yob"

    invoke-virtual {p2, v1}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;)Z

    .line 697
    :cond_14
    const-string p2, "u-gender"

    invoke-interface {p1, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_15

    .line 698
    sput-object v4, Lcom/inmobi/media/j30;->j:Ljava/lang/String;

    .line 699
    sget-object p2, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-eqz p2, :cond_15

    .line 700
    sget-object v1, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p2, v3}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object p2

    const-string v1, "user_gender"

    invoke-virtual {p2, v1}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;)Z

    .line 701
    :cond_15
    const-string p2, "u-education"

    invoke-interface {p1, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_16

    .line 702
    sput-object v4, Lcom/inmobi/media/j30;->k:Ljava/lang/String;

    .line 703
    sget-object p2, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-eqz p2, :cond_16

    .line 704
    sget-object v1, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p2, v3}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object p2

    const-string v1, "user_education"

    invoke-virtual {p2, v1}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;)Z

    .line 705
    :cond_16
    const-string p2, "u-language"

    invoke-interface {p1, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_17

    .line 706
    sput-object v4, Lcom/inmobi/media/j30;->l:Ljava/lang/String;

    .line 707
    sget-object p2, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-eqz p2, :cond_17

    .line 708
    sget-object v1, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p2, v3}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object p2

    const-string v1, "user_language"

    invoke-virtual {p2, v1}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;)Z

    .line 709
    :cond_17
    const-string p2, "u-interests"

    invoke-interface {p1, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_18

    .line 710
    sput-object v4, Lcom/inmobi/media/j30;->m:Ljava/lang/String;

    .line 711
    sget-object p2, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-eqz p2, :cond_18

    .line 712
    sget-object v1, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p2, v3}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object p2

    const-string v1, "user_interest"

    invoke-virtual {p2, v1}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;)Z

    .line 713
    :cond_18
    const-string p2, "u-latlong-accu"

    invoke-interface {p1, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_19

    .line 714
    const-string p2, "u-latlong-accu-fine"

    invoke-interface {p1, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_19

    .line 715
    const-string p2, "u-ll-ts"

    invoke-interface {p1, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_19

    .line 716
    const-string p2, "u-ll-ts-fine"

    invoke-interface {p1, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1a

    .line 717
    :cond_19
    sput-object v4, Lcom/inmobi/media/j30;->n:Landroid/location/Location;

    .line 718
    sget-object p2, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-eqz p2, :cond_1a

    .line 719
    sget-object v1, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p2, v3}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object p2

    const-string v1, "user_location"

    invoke-virtual {p2, v1}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;)Z

    .line 720
    :cond_1a
    sget-object p2, Lcom/inmobi/media/d40;->a:Lcom/inmobi/media/d40;

    iput-object v4, v0, Lcom/inmobi/media/k4;->a:Ljava/util/Set;

    const/16 v1, 0x8

    iput v1, v0, Lcom/inmobi/media/k4;->d:I

    invoke-virtual {p2, p1, v0}, Lcom/inmobi/media/d40;->a(Ljava/util/Set;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v2, :cond_1b

    :goto_c
    return-object v2

    .line 721
    :cond_1b
    :goto_d
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
