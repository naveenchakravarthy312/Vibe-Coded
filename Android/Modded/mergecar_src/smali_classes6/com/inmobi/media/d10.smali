.class public final Lcom/inmobi/media/d10;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lcom/inmobi/media/e10;


# instance fields
.field public final a:Lcom/inmobi/media/a10;

.field public final b:Lcom/inmobi/media/l70;

.field public final c:Ljava/lang/String;

.field public final d:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/a10;Lcom/inmobi/media/l70;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/inmobi/media/d10;->a:Lcom/inmobi/media/a10;

    .line 3
    iput-object p2, p0, Lcom/inmobi/media/d10;->b:Lcom/inmobi/media/l70;

    .line 4
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    iput-object p1, p0, Lcom/inmobi/media/d10;->c:Ljava/lang/String;

    .line 6
    new-instance p2, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x0

    invoke-direct {p2, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p2, p0, Lcom/inmobi/media/d10;->d:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 7
    sget-object p2, Lcom/inmobi/media/p00;->c:Lkotlin/Lazy;

    invoke-interface {p2}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/inmobi/media/nk;

    .line 8
    iget-object v0, p2, Lcom/inmobi/media/i10;->b:Ljava/util/concurrent/ConcurrentHashMap;

    .line 9
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v0, p1, v1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 10
    invoke-virtual {p2}, Lcom/inmobi/media/i10;->a()V

    .line 11
    sget-object p2, Lcom/inmobi/media/p00;->d:Lkotlin/Lazy;

    invoke-interface {p2}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/inmobi/media/ld;

    .line 12
    iget-object v0, p2, Lcom/inmobi/media/i10;->b:Ljava/util/concurrent/ConcurrentHashMap;

    .line 13
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v0, p1, v1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 14
    invoke-virtual {p2}, Lcom/inmobi/media/i10;->a()V

    return-void
.end method

.method public static a(Lcom/inmobi/media/l00;Lcom/inmobi/media/c10;)Ljava/lang/Object;
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "resolvePing called with ping: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 2
    iget-object v0, p0, Lcom/inmobi/media/l00;->e:Ljava/lang/String;

    .line 3
    const-string v1, "high"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 4
    sget-object v0, Lcom/inmobi/media/p00;->c:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/inmobi/media/nk;

    .line 5
    invoke-virtual {v0, p0, p1}, Lcom/inmobi/media/nk;->c(Lcom/inmobi/media/l00;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_0

    goto :goto_0

    :cond_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 6
    :goto_0
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_1

    return-object p0

    :cond_1
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    .line 7
    :cond_2
    sget-object v0, Lcom/inmobi/media/p00;->d:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/inmobi/media/ld;

    .line 8
    invoke-virtual {v0, p0, p1}, Lcom/inmobi/media/ld;->b(Lcom/inmobi/media/l00;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_3

    goto :goto_1

    :cond_3
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 9
    :goto_1
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_4

    return-object p0

    :cond_4
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method


# virtual methods
.method public final a(Ljava/lang/String;)Ljava/util/List;
    .locals 24

    move-object/from16 v0, p0

    .line 10
    new-instance v1, Lorg/json/JSONArray;

    move-object/from16 v2, p1

    invoke-direct {v1, v2}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 12
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v2

    const-string v3, "unknown"

    const/4 v4, 0x0

    if-nez v2, :cond_2

    .line 13
    iget-object v1, v0, Lcom/inmobi/media/d10;->b:Lcom/inmobi/media/l70;

    if-eqz v1, :cond_0

    const/16 v2, 0x8cd

    invoke-virtual {v1, v4, v3, v2}, Lcom/inmobi/media/l70;->a(ILjava/lang/String;S)V

    .line 14
    :cond_0
    iget-object v1, v0, Lcom/inmobi/media/d10;->a:Lcom/inmobi/media/a10;

    if-eqz v1, :cond_1

    .line 16
    sget-object v2, Lcom/inmobi/media/ye;->a:[Lcom/inmobi/media/ye;

    .line 18
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    .line 19
    move-object v3, v1

    check-cast v3, Lcom/inmobi/media/x60;

    const-string v6, "Ping array is empty"

    const/4 v9, 0x0

    const-string v4, ""

    const/16 v5, -0x69

    invoke-virtual/range {v3 .. v9}, Lcom/inmobi/media/x60;->a(Ljava/lang/String;ILjava/lang/String;JI)V

    .line 20
    :cond_1
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1

    return-object v1

    .line 23
    :cond_2
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 24
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v5

    move v6, v4

    :goto_0
    if-ge v6, v5, :cond_d

    .line 25
    invoke-virtual {v1, v6}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    const/4 v8, 0x0

    if-nez v7, :cond_3

    .line 26
    iget-object v7, v0, Lcom/inmobi/media/d10;->b:Lcom/inmobi/media/l70;

    if-eqz v7, :cond_b

    const/16 v9, 0x8ce

    invoke-virtual {v7, v4, v3, v9}, Lcom/inmobi/media/l70;->a(ILjava/lang/String;S)V

    goto/16 :goto_4

    .line 27
    :cond_3
    const-string v9, "id"

    invoke-virtual {v7, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_9

    .line 28
    invoke-static {v11}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_4

    goto/16 :goto_3

    .line 33
    :cond_4
    const-string v9, "url"

    invoke-virtual {v7, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 34
    invoke-virtual {v0, v11, v9}, Lcom/inmobi/media/d10;->a(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_5

    goto/16 :goto_4

    .line 36
    :cond_5
    const-string v10, "headers"

    invoke-virtual {v7, v10}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v10

    .line 37
    new-instance v13, Ljava/util/LinkedHashMap;

    invoke-direct {v13}, Ljava/util/LinkedHashMap;-><init>()V

    if-eqz v10, :cond_6

    .line 39
    invoke-virtual {v10}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v12

    .line 40
    :goto_1
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_6

    .line 41
    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/String;

    .line 42
    const-string v15, ""

    invoke-virtual {v10, v14, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-interface {v13, v14, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 43
    :cond_6
    const-string v10, "allowRedirects"

    const/4 v12, 0x1

    invoke-virtual {v7, v10, v12}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v14

    .line 44
    const-string v10, "priority"

    const-string v12, "normal"

    invoke-virtual {v7, v10, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 45
    const-string v15, "ackRequired"

    invoke-virtual {v7, v15, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v16

    move-object v7, v10

    .line 47
    new-instance v10, Lcom/inmobi/media/l00;

    .line 48
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-nez v7, :cond_7

    move-object v15, v12

    goto :goto_2

    :cond_7
    move-object v15, v7

    .line 54
    :goto_2
    iget-object v7, v0, Lcom/inmobi/media/d10;->c:Ljava/lang/String;

    .line 55
    iget-object v12, v0, Lcom/inmobi/media/d10;->b:Lcom/inmobi/media/l70;

    if-eqz v12, :cond_8

    .line 56
    iget-object v8, v12, Lcom/inmobi/media/l70;->a:Lcom/inmobi/media/f70;

    :cond_8
    move-object/from16 v22, v8

    .line 57
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v19

    const/16 v17, 0x0

    .line 58
    const-string v23, "idle"

    const/16 v21, 0x0

    move-object/from16 v18, v7

    move-object v12, v11

    move-object v11, v9

    invoke-direct/range {v10 .. v23}, Lcom/inmobi/media/l00;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;ZLjava/lang/String;ZILjava/lang/String;JLjava/lang/Long;Lcom/inmobi/media/f70;Ljava/lang/String;)V

    move-object v8, v10

    goto :goto_4

    .line 59
    :cond_9
    :goto_3
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 60
    iget-object v7, v0, Lcom/inmobi/media/d10;->b:Lcom/inmobi/media/l70;

    if-eqz v7, :cond_a

    const/16 v9, 0x8cf

    invoke-virtual {v7, v4, v3, v9}, Lcom/inmobi/media/l70;->a(ILjava/lang/String;S)V

    .line 61
    :cond_a
    iget-object v7, v0, Lcom/inmobi/media/d10;->a:Lcom/inmobi/media/a10;

    if-eqz v7, :cond_b

    .line 63
    sget-object v9, Lcom/inmobi/media/ye;->a:[Lcom/inmobi/media/ye;

    .line 65
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    .line 66
    move-object v10, v7

    check-cast v10, Lcom/inmobi/media/x60;

    const-string v13, "Ping ID is missing"

    const/16 v16, 0x0

    const/16 v12, -0x65

    invoke-virtual/range {v10 .. v16}, Lcom/inmobi/media/x60;->a(Ljava/lang/String;ILjava/lang/String;JI)V

    :cond_b
    :goto_4
    if-eqz v8, :cond_c

    .line 67
    invoke-virtual {v2, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_c
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_0

    :cond_d
    return-object v2
.end method

.method public final a(Lcom/inmobi/media/l00;IJ)V
    .locals 8

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 99
    iget-object v0, p0, Lcom/inmobi/media/d10;->d:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 100
    :cond_0
    iget-object v0, p1, Lcom/inmobi/media/l00;->a:Ljava/lang/String;

    .line 101
    iget-object v1, p1, Lcom/inmobi/media/l00;->e:Ljava/lang/String;

    .line 102
    iget v2, p1, Lcom/inmobi/media/l00;->g:I

    .line 103
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Ping resolved: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", Status Code: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", Priority: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " Retry Count: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 104
    iget-object v0, p1, Lcom/inmobi/media/l00;->e:Ljava/lang/String;

    .line 105
    const-string v1, "high"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 106
    iget-boolean v0, p1, Lcom/inmobi/media/l00;->f:Z

    if-eqz v0, :cond_1

    .line 107
    iget-object v0, p1, Lcom/inmobi/media/l00;->b:Ljava/lang/String;

    .line 108
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Notifying pingAckListener about success for ping: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 109
    iget-object v0, p0, Lcom/inmobi/media/d10;->a:Lcom/inmobi/media/a10;

    if-eqz v0, :cond_1

    .line 110
    iget-object v2, p1, Lcom/inmobi/media/l00;->b:Ljava/lang/String;

    .line 111
    iget v7, p1, Lcom/inmobi/media/l00;->g:I

    .line 112
    move-object v1, v0

    check-cast v1, Lcom/inmobi/media/x60;

    const/4 v4, 0x0

    move v3, p2

    move-wide v5, p3

    invoke-virtual/range {v1 .. v7}, Lcom/inmobi/media/x60;->a(Ljava/lang/String;ILjava/lang/String;JI)V

    .line 113
    :cond_1
    iget-object p2, p1, Lcom/inmobi/media/l00;->e:Ljava/lang/String;

    .line 114
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p3

    .line 115
    iget-wide v0, p1, Lcom/inmobi/media/l00;->i:J

    sub-long/2addr p3, v0

    .line 116
    iget p1, p1, Lcom/inmobi/media/l00;->g:I

    .line 117
    iget-object v0, p0, Lcom/inmobi/media/d10;->b:Lcom/inmobi/media/l70;

    if-eqz v0, :cond_2

    invoke-virtual {v0, p1, p3, p4, p2}, Lcom/inmobi/media/l70;->a(IJLjava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public final a(Lcom/inmobi/media/l00;ILjava/lang/String;IJS)V
    .locals 8

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 118
    iget-object v0, p0, Lcom/inmobi/media/d10;->d:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_1

    .line 119
    :cond_0
    iget-object v0, p1, Lcom/inmobi/media/l00;->a:Ljava/lang/String;

    .line 120
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Ping resolution failed: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", Status Code: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", Error: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", Retry Count: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 121
    iget-object v0, p1, Lcom/inmobi/media/l00;->e:Ljava/lang/String;

    .line 122
    const-string v1, "high"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 123
    iget-boolean v0, p1, Lcom/inmobi/media/l00;->f:Z

    if-eqz v0, :cond_1

    .line 124
    iget v0, p1, Lcom/inmobi/media/l00;->g:I

    const/4 v1, 0x1

    if-ge v0, v1, :cond_1

    .line 125
    iget-object v0, p1, Lcom/inmobi/media/l00;->b:Ljava/lang/String;

    .line 126
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Notifying pingAckListener about failure for ping: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 127
    iget-object v0, p0, Lcom/inmobi/media/d10;->a:Lcom/inmobi/media/a10;

    if-eqz v0, :cond_2

    .line 128
    iget-object v2, p1, Lcom/inmobi/media/l00;->b:Ljava/lang/String;

    .line 129
    iget v7, p1, Lcom/inmobi/media/l00;->g:I

    .line 130
    move-object v1, v0

    check-cast v1, Lcom/inmobi/media/x60;

    move v3, p2

    move-object v4, p3

    move-wide v5, p5

    invoke-virtual/range {v1 .. v7}, Lcom/inmobi/media/x60;->a(Ljava/lang/String;ILjava/lang/String;JI)V

    goto :goto_0

    .line 131
    :cond_1
    iget-object p2, p1, Lcom/inmobi/media/l00;->b:Ljava/lang/String;

    .line 132
    iget p3, p1, Lcom/inmobi/media/l00;->g:I

    .line 133
    iget-boolean p5, p1, Lcom/inmobi/media/l00;->f:Z

    .line 134
    iget-object p6, p1, Lcom/inmobi/media/l00;->e:Ljava/lang/String;

    .line 135
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Not notifying pingAckListener about failure for ping: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 136
    :cond_2
    :goto_0
    iget-object p1, p1, Lcom/inmobi/media/l00;->e:Ljava/lang/String;

    .line 137
    iget-object p2, p0, Lcom/inmobi/media/d10;->b:Lcom/inmobi/media/l70;

    if-eqz p2, :cond_4

    if-nez p1, :cond_3

    .line 139
    const-string p1, "unknown"

    .line 140
    :cond_3
    invoke-virtual {p2, p4, p1, p7}, Lcom/inmobi/media/l70;->a(ILjava/lang/String;S)V

    :cond_4
    :goto_1
    return-void
.end method

.method public final a(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 8

    const-string v0, "unknown"

    const/4 v7, 0x0

    if-eqz p2, :cond_6

    .line 68
    invoke-static {p2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 69
    :cond_0
    :try_start_0
    new-instance v1, Ljava/net/URI;

    invoke-direct {v1, p2}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    .line 70
    invoke-virtual {v1}, Ljava/net/URI;->getScheme()Ljava/lang/String;

    move-result-object v2

    const-string v3, "http"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v1}, Ljava/net/URI;->getScheme()Ljava/lang/String;

    move-result-object v2

    const-string v3, "https"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    :cond_1
    invoke-virtual {v1}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_3

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v0, 0x1

    return v0

    .line 71
    :catch_0
    :cond_3
    :goto_0
    iget-object v1, p0, Lcom/inmobi/media/d10;->b:Lcom/inmobi/media/l70;

    if-eqz v1, :cond_4

    const/16 v2, 0x8d0

    invoke-virtual {v1, v7, v0, v2}, Lcom/inmobi/media/l70;->a(ILjava/lang/String;S)V

    .line 72
    :cond_4
    iget-object v0, p0, Lcom/inmobi/media/d10;->a:Lcom/inmobi/media/a10;

    if-eqz v0, :cond_5

    .line 74
    sget-object v1, Lcom/inmobi/media/ye;->a:[Lcom/inmobi/media/ye;

    .line 76
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 77
    check-cast v0, Lcom/inmobi/media/x60;

    const-string v3, "Ping url is invalid"

    const/4 v6, 0x0

    const/16 v2, -0x66

    move-object v1, p1

    invoke-virtual/range {v0 .. v6}, Lcom/inmobi/media/x60;->a(Ljava/lang/String;ILjava/lang/String;JI)V

    .line 84
    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Invalid URL: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " for ping ID: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    return v7

    .line 85
    :cond_6
    :goto_1
    iget-object v2, p0, Lcom/inmobi/media/d10;->b:Lcom/inmobi/media/l70;

    if-eqz v2, :cond_7

    const/16 v3, 0x8cc

    invoke-virtual {v2, v7, v0, v3}, Lcom/inmobi/media/l70;->a(ILjava/lang/String;S)V

    .line 86
    :cond_7
    iget-object v0, p0, Lcom/inmobi/media/d10;->a:Lcom/inmobi/media/a10;

    if-eqz v0, :cond_8

    .line 88
    sget-object v2, Lcom/inmobi/media/ye;->a:[Lcom/inmobi/media/ye;

    .line 90
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 91
    check-cast v0, Lcom/inmobi/media/x60;

    const-string v3, "Ping URL is missing"

    const/4 v6, 0x0

    const/16 v2, -0x67

    move-object v1, p1

    invoke-virtual/range {v0 .. v6}, Lcom/inmobi/media/x60;->a(Ljava/lang/String;ILjava/lang/String;JI)V

    .line 98
    :cond_8
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Ping URL is null or empty for ping ID: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    return v7
.end method

.method public final b(Ljava/lang/String;)V
    .locals 10

    const-string v1, "Error processing pings: "

    const-string v2, "unknown"

    const/4 v3, 0x0

    .line 1
    :try_start_0
    invoke-virtual {p0, p1}, Lcom/inmobi/media/d10;->a(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    .line 3
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/inmobi/media/l00;

    .line 4
    sget-object v4, Lcom/inmobi/media/nm;->e:Lkotlinx/coroutines/CoroutineScope;

    .line 5
    new-instance v7, Lcom/inmobi/media/c10;

    const/4 v5, 0x0

    invoke-direct {v7, p0, v0, v5}, Lcom/inmobi/media/c10;-><init>(Lcom/inmobi/media/d10;Lcom/inmobi/media/l00;Lkotlin/coroutines/Continuation;)V

    const/4 v8, 0x3

    const/4 v9, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/NoClassDefFoundError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    move-object p1, v0

    .line 6
    iget-object v0, p0, Lcom/inmobi/media/d10;->b:Lcom/inmobi/media/l70;

    if-eqz v0, :cond_0

    const/16 v4, 0x8c5

    invoke-virtual {v0, v3, v2, v4}, Lcom/inmobi/media/l70;->a(ILjava/lang/String;S)V

    .line 7
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 8
    sget-object v0, Lcom/inmobi/media/cn;->a:Lkotlin/Lazy;

    new-instance v0, Lcom/inmobi/media/e8;

    invoke-direct {v0, p1}, Lcom/inmobi/media/e8;-><init>(Ljava/lang/Throwable;)V

    invoke-static {v0}, Lcom/inmobi/media/cn;->a(Lcom/inmobi/media/e8;)V

    goto :goto_1

    :catch_1
    move-exception v0

    move-object p1, v0

    .line 9
    iget-object v0, p0, Lcom/inmobi/media/d10;->b:Lcom/inmobi/media/l70;

    if-eqz v0, :cond_1

    const/16 v1, 0x8c4

    invoke-virtual {v0, v3, v2, v1}, Lcom/inmobi/media/l70;->a(ILjava/lang/String;S)V

    .line 10
    :cond_1
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unexpected error processing pings: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 11
    sget-object v0, Lcom/inmobi/media/cn;->a:Lkotlin/Lazy;

    .line 12
    invoke-static {p1}, Lcom/inmobi/media/wl;->a(Ljava/lang/Exception;)V

    goto :goto_1

    :catch_2
    move-exception v0

    move-object p1, v0

    .line 13
    iget-object v0, p0, Lcom/inmobi/media/d10;->b:Lcom/inmobi/media/l70;

    if-eqz v0, :cond_2

    const/16 v4, 0x8c3

    invoke-virtual {v0, v3, v2, v4}, Lcom/inmobi/media/l70;->a(ILjava/lang/String;S)V

    .line 14
    :cond_2
    iget-object v0, p0, Lcom/inmobi/media/d10;->a:Lcom/inmobi/media/a10;

    if-eqz v0, :cond_3

    .line 16
    sget-object v2, Lcom/inmobi/media/ye;->a:[Lcom/inmobi/media/ye;

    .line 18
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    .line 19
    move-object v3, v0

    check-cast v3, Lcom/inmobi/media/x60;

    const-string v6, "Ping JSON is invalid"

    const/4 v9, 0x0

    const-string v4, ""

    const/16 v5, -0x68

    invoke-virtual/range {v3 .. v9}, Lcom/inmobi/media/x60;->a(Ljava/lang/String;ILjava/lang/String;JI)V

    .line 26
    :cond_3
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    :cond_4
    :goto_1
    return-void
.end method
