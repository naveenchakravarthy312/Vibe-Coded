.class public final Lcom/inmobi/media/c9;
.super Landroid/os/Handler;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# static fields
.field public static final synthetic a:I


# direct methods
.method public constructor <init>(Landroid/os/Looper;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public final a(Lcom/inmobi/media/n8;)V
    .locals 3

    .line 1
    sget-object v0, Lcom/inmobi/media/s9;->a:Lcom/inmobi/media/s9;

    .line 2
    iget-object v0, p1, Lcom/inmobi/media/n8;->b:Ljava/lang/String;

    .line 3
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Retry attemps exhausted for click ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 4
    invoke-virtual {p0, p1}, Lcom/inmobi/media/c9;->b(Lcom/inmobi/media/n8;)V

    .line 5
    sget-object v0, Lcom/inmobi/media/s9;->a:Lcom/inmobi/media/s9;

    const-string v0, "RETRY_EXHAUSTED"

    invoke-static {p1, v0}, Lcom/inmobi/media/s9;->a(Lcom/inmobi/media/n8;Ljava/lang/String;)V

    .line 9
    new-instance v0, Lcom/inmobi/media/a9;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lcom/inmobi/media/a9;-><init>(Lcom/inmobi/media/n8;Lkotlin/coroutines/Continuation;)V

    const/4 v2, 0x1

    invoke-static {v1, v0, v2, v1}, Lkotlinx/coroutines/BuildersKt;->runBlocking$default(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Ljava/lang/Object;

    .line 10
    sget-object v0, Lcom/inmobi/media/s9;->f:Ljava/util/List;

    .line 11
    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 12
    sget-object p1, Lcom/inmobi/media/s9;->f:Ljava/util/List;

    .line 13
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 14
    new-instance p1, Lcom/inmobi/media/b9;

    invoke-direct {p1, p0, v1}, Lcom/inmobi/media/b9;-><init>(Lcom/inmobi/media/c9;Lkotlin/coroutines/Continuation;)V

    invoke-static {v1, p1, v2, v1}, Lkotlinx/coroutines/BuildersKt;->runBlocking$default(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public final b(Lcom/inmobi/media/n8;)V
    .locals 6

    .line 1
    sget-object v0, Lcom/inmobi/media/s9;->f:Ljava/util/List;

    .line 2
    invoke-static {v0, p1}, Lkotlin/collections/CollectionsKt;->indexOf(Ljava/util/List;Ljava/lang/Object;)I

    move-result p1

    const/4 v0, -0x1

    if-eq v0, p1, :cond_3

    .line 3
    sget-object v0, Lcom/inmobi/media/s9;->f:Ljava/util/List;

    .line 4
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    if-ne p1, v0, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    add-int/lit8 p1, p1, 0x1

    .line 5
    :goto_0
    sget-object v0, Lcom/inmobi/media/s9;->f:Ljava/util/List;

    .line 6
    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/inmobi/media/n8;

    .line 7
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    .line 8
    iget-boolean v1, p1, Lcom/inmobi/media/n8;->e:Z

    if-eqz v1, :cond_1

    const/4 v1, 0x3

    goto :goto_1

    :cond_1
    const/4 v1, 0x2

    .line 9
    :goto_1
    iput v1, v0, Landroid/os/Message;->what:I

    .line 14
    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 15
    sget-object v1, Lcom/inmobi/media/s9;->a:Lcom/inmobi/media/s9;

    .line 16
    invoke-static {}, Lcom/inmobi/media/s9;->c()Lcom/inmobi/media/core/config/models/AdConfig$ImaiConfig;

    move-result-object v1

    .line 17
    invoke-virtual {v1}, Lcom/inmobi/media/core/config/models/AdConfig$ImaiConfig;->getPingInterval()I

    move-result v1

    .line 18
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 19
    iget-wide v4, p1, Lcom/inmobi/media/n8;->g:J

    sub-long/2addr v2, v4

    mul-int/lit16 v1, v1, 0x3e8

    int-to-long v4, v1

    cmp-long p1, v2, v4

    if-gez p1, :cond_2

    .line 20
    invoke-virtual {p0, v0, v4, v5}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void

    .line 25
    :cond_2
    invoke-virtual {p0, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_3
    return-void
.end method

.method public final handleMessage(Landroid/os/Message;)V
    .locals 17

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    const-string v2, "Processing click ("

    const-string v3, "Unhandled message ( "

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    sget-object v4, Lcom/inmobi/media/s9;->h:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 2
    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v4

    if-nez v4, :cond_0

    goto/16 :goto_4

    .line 6
    :cond_0
    :try_start_0
    iget v4, v0, Landroid/os/Message;->what:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v5, 0x3

    const/4 v6, 0x2

    const/4 v7, 0x0

    const/4 v8, 0x1

    const/4 v9, 0x0

    if-eq v4, v8, :cond_f

    const-string v10, " for click ("

    const-string v13, "Pinging click ("

    const-string v14, "Retry attempt #"

    if-eq v4, v6, :cond_9

    if-eq v4, v5, :cond_3

    const/4 v5, 0x4

    if-eq v4, v5, :cond_1

    .line 180
    :try_start_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " ) in pingHandler"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 181
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-void

    .line 182
    :cond_1
    iget-object v0, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v0, Lcom/inmobi/media/n8;

    .line 183
    iget-object v3, v0, Lcom/inmobi/media/n8;->b:Ljava/lang/String;

    .line 184
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ") completed"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 185
    sget-object v2, Lcom/inmobi/media/s9;->a:Lcom/inmobi/media/s9;

    .line 186
    sget-object v2, Lcom/inmobi/media/s9;->j:Ljava/util/LinkedHashMap;

    .line 187
    iget v3, v0, Lcom/inmobi/media/n8;->a:I

    .line 188
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/inmobi/media/g1;

    if-eqz v3, :cond_2

    .line 189
    iget-object v4, v3, Lcom/inmobi/media/g1;->a:Lcom/inmobi/media/h1;

    iget-object v3, v3, Lcom/inmobi/media/g1;->b:Lcom/inmobi/media/qe0;

    invoke-virtual {v4, v3}, Lcom/inmobi/media/h1;->a(Lcom/inmobi/media/qe0;)V

    .line 190
    :cond_2
    iget v3, v0, Lcom/inmobi/media/n8;->a:I

    .line 191
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 192
    new-instance v2, Lcom/inmobi/media/z8;

    invoke-direct {v2, v0, v1, v9}, Lcom/inmobi/media/z8;-><init>(Lcom/inmobi/media/n8;Lcom/inmobi/media/c9;Lkotlin/coroutines/Continuation;)V

    invoke-static {v9, v2, v8, v9}, Lkotlinx/coroutines/BuildersKt;->runBlocking$default(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 193
    :cond_3
    invoke-static {}, Lcom/inmobi/media/hy;->a()Lcom/inmobi/media/ze;

    move-result-object v2

    if-eqz v2, :cond_4

    .line 194
    sget-object v0, Lcom/inmobi/media/s9;->g:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 195
    invoke-virtual {v0, v7}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 196
    sget-object v0, Lcom/inmobi/media/s9;->a:Lcom/inmobi/media/s9;

    .line 197
    invoke-static {}, Lcom/inmobi/media/s9;->f()V

    return-void

    .line 198
    :cond_4
    iget-object v0, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 199
    sget-object v2, Lcom/inmobi/media/s9;->a:Lcom/inmobi/media/s9;

    .line 200
    invoke-static {}, Lcom/inmobi/media/s9;->c()Lcom/inmobi/media/core/config/models/AdConfig$ImaiConfig;

    move-result-object v2

    .line 201
    instance-of v3, v0, Lcom/inmobi/media/n8;

    if-nez v3, :cond_5

    goto/16 :goto_4

    .line 208
    :cond_5
    move-object v3, v0

    check-cast v3, Lcom/inmobi/media/n8;

    .line 209
    iget v3, v3, Lcom/inmobi/media/n8;->f:I

    if-eqz v3, :cond_8

    .line 210
    move-object v3, v0

    check-cast v3, Lcom/inmobi/media/n8;

    invoke-virtual {v2}, Lcom/inmobi/media/core/config/models/AdConfig$ImaiConfig;->getPingCacheExpiry()J

    move-result-wide v4

    .line 211
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    const-wide/16 v15, 0x3e8

    iget-wide v11, v3, Lcom/inmobi/media/n8;->h:J

    sub-long/2addr v6, v11

    mul-long/2addr v4, v15

    cmp-long v3, v6, v4

    if-lez v3, :cond_6

    goto :goto_1

    .line 212
    :cond_6
    invoke-virtual {v2}, Lcom/inmobi/media/core/config/models/AdConfig$ImaiConfig;->getMaxRetries()I

    move-result v2

    move-object v3, v0

    check-cast v3, Lcom/inmobi/media/n8;

    .line 213
    iget v3, v3, Lcom/inmobi/media/n8;->f:I

    sub-int/2addr v2, v3

    add-int/2addr v2, v8

    if-nez v2, :cond_7

    .line 214
    move-object v2, v0

    check-cast v2, Lcom/inmobi/media/n8;

    .line 215
    iget-object v2, v2, Lcom/inmobi/media/n8;->b:Ljava/lang/String;

    .line 216
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ") in WebView"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    goto :goto_0

    .line 220
    :cond_7
    move-object v3, v0

    check-cast v3, Lcom/inmobi/media/n8;

    .line 221
    iget-object v3, v3, Lcom/inmobi/media/n8;->b:Ljava/lang/String;

    .line 222
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ") using WebView"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 225
    :goto_0
    new-instance v2, Lcom/inmobi/media/e9;

    new-instance v3, Lcom/inmobi/media/y8;

    invoke-direct {v3, v1}, Lcom/inmobi/media/y8;-><init>(Lcom/inmobi/media/c9;)V

    invoke-direct {v2, v3}, Lcom/inmobi/media/e9;-><init>(Lcom/inmobi/media/h9;)V

    .line 242
    check-cast v0, Lcom/inmobi/media/n8;

    invoke-virtual {v2, v0}, Lcom/inmobi/media/e9;->a(Lcom/inmobi/media/n8;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-void

    .line 243
    :cond_8
    :goto_1
    check-cast v0, Lcom/inmobi/media/n8;

    invoke-virtual {v1, v0}, Lcom/inmobi/media/c9;->a(Lcom/inmobi/media/n8;)V

    return-void

    :cond_9
    const-wide/16 v15, 0x3e8

    .line 244
    invoke-static {}, Lcom/inmobi/media/hy;->a()Lcom/inmobi/media/ze;

    move-result-object v2

    if-eqz v2, :cond_a

    .line 245
    sget-object v0, Lcom/inmobi/media/s9;->g:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 246
    invoke-virtual {v0, v7}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 247
    sget-object v0, Lcom/inmobi/media/s9;->a:Lcom/inmobi/media/s9;

    .line 248
    invoke-static {}, Lcom/inmobi/media/s9;->f()V

    return-void

    .line 249
    :cond_a
    iget-object v0, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 250
    sget-object v2, Lcom/inmobi/media/s9;->a:Lcom/inmobi/media/s9;

    .line 251
    invoke-static {}, Lcom/inmobi/media/s9;->c()Lcom/inmobi/media/core/config/models/AdConfig$ImaiConfig;

    move-result-object v2

    .line 252
    instance-of v3, v0, Lcom/inmobi/media/n8;

    if-nez v3, :cond_b

    goto/16 :goto_4

    .line 260
    :cond_b
    move-object v3, v0

    check-cast v3, Lcom/inmobi/media/n8;

    .line 261
    iget v3, v3, Lcom/inmobi/media/n8;->f:I

    if-eqz v3, :cond_e

    .line 262
    move-object v3, v0

    check-cast v3, Lcom/inmobi/media/n8;

    invoke-virtual {v2}, Lcom/inmobi/media/core/config/models/AdConfig$ImaiConfig;->getPingCacheExpiry()J

    move-result-wide v4

    .line 263
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    iget-wide v11, v3, Lcom/inmobi/media/n8;->h:J

    sub-long/2addr v6, v11

    mul-long/2addr v4, v15

    cmp-long v3, v6, v4

    if-lez v3, :cond_c

    goto :goto_3

    .line 264
    :cond_c
    invoke-virtual {v2}, Lcom/inmobi/media/core/config/models/AdConfig$ImaiConfig;->getMaxRetries()I

    move-result v2

    move-object v3, v0

    check-cast v3, Lcom/inmobi/media/n8;

    .line 265
    iget v3, v3, Lcom/inmobi/media/n8;->f:I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    sub-int/2addr v2, v3

    add-int/2addr v2, v8

    const-string v3, ") over HTTP"

    if-nez v2, :cond_d

    .line 266
    :try_start_2
    move-object v2, v0

    check-cast v2, Lcom/inmobi/media/n8;

    .line 267
    iget-object v2, v2, Lcom/inmobi/media/n8;->b:Ljava/lang/String;

    .line 268
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    goto :goto_2

    .line 272
    :cond_d
    move-object v4, v0

    check-cast v4, Lcom/inmobi/media/n8;

    .line 273
    iget-object v4, v4, Lcom/inmobi/media/n8;->b:Ljava/lang/String;

    .line 274
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 277
    :goto_2
    new-instance v2, Lcom/inmobi/media/x8;

    check-cast v0, Lcom/inmobi/media/n8;

    invoke-direct {v2, v0, v1, v9}, Lcom/inmobi/media/x8;-><init>(Lcom/inmobi/media/n8;Lcom/inmobi/media/c9;Lkotlin/coroutines/Continuation;)V

    invoke-static {v9, v2, v8, v9}, Lkotlinx/coroutines/BuildersKt;->runBlocking$default(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 278
    :cond_e
    :goto_3
    check-cast v0, Lcom/inmobi/media/n8;

    invoke-virtual {v1, v0}, Lcom/inmobi/media/c9;->a(Lcom/inmobi/media/n8;)V

    return-void

    .line 279
    :cond_f
    sget-object v0, Lcom/inmobi/media/s9;->a:Lcom/inmobi/media/s9;

    .line 280
    const-class v0, Lcom/inmobi/media/core/config/models/RootConfig;

    .line 281
    sget-object v2, Lcom/inmobi/media/ua;->a:Lcom/inmobi/media/eb;

    invoke-virtual {v2, v0}, Lcom/inmobi/media/eb;->a(Ljava/lang/Class;)Lcom/inmobi/media/core/config/models/Config;

    move-result-object v0

    .line 282
    check-cast v0, Lcom/inmobi/media/core/config/models/RootConfig;

    .line 283
    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/RootConfig;->isMonetizationDisabled()Z

    move-result v0

    if-eqz v0, :cond_10

    :goto_4
    return-void

    .line 284
    :cond_10
    invoke-static {}, Lcom/inmobi/media/s9;->c()Lcom/inmobi/media/core/config/models/AdConfig$ImaiConfig;

    move-result-object v0

    .line 285
    sget-object v2, Lcom/inmobi/media/s9;->b:Lkotlin/Lazy;

    invoke-interface {v2}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/inmobi/media/r8;

    .line 286
    new-instance v3, Lcom/inmobi/media/v8;

    invoke-direct {v3, v2, v0, v9}, Lcom/inmobi/media/v8;-><init>(Lcom/inmobi/media/r8;Lcom/inmobi/media/core/config/models/AdConfig$ImaiConfig;Lkotlin/coroutines/Continuation;)V

    invoke-static {v9, v3, v8, v9}, Lkotlinx/coroutines/BuildersKt;->runBlocking$default(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 287
    sput-object v3, Lcom/inmobi/media/s9;->f:Ljava/util/List;

    .line 288
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_11

    .line 289
    new-instance v3, Lcom/inmobi/media/w8;

    invoke-direct {v3, v2, v1, v0, v9}, Lcom/inmobi/media/w8;-><init>(Lcom/inmobi/media/r8;Lcom/inmobi/media/c9;Lcom/inmobi/media/core/config/models/AdConfig$ImaiConfig;Lkotlin/coroutines/Continuation;)V

    invoke-static {v9, v3, v8, v9}, Lkotlinx/coroutines/BuildersKt;->runBlocking$default(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 290
    :cond_11
    sget-object v2, Lcom/inmobi/media/s9;->f:Ljava/util/List;

    .line 291
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_5
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_12

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/inmobi/media/n8;

    .line 292
    sget-object v4, Lcom/inmobi/media/s9;->a:Lcom/inmobi/media/s9;

    .line 293
    iget-object v3, v3, Lcom/inmobi/media/n8;->b:Ljava/lang/String;

    goto :goto_5

    .line 294
    :cond_12
    sget-object v2, Lcom/inmobi/media/s9;->f:Ljava/util/List;

    .line 295
    invoke-interface {v2, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/inmobi/media/n8;

    .line 296
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v3

    .line 297
    iget-boolean v4, v2, Lcom/inmobi/media/n8;->e:Z

    if-eqz v4, :cond_13

    goto :goto_6

    :cond_13
    move v5, v6

    .line 298
    :goto_6
    iput v5, v3, Landroid/os/Message;->what:I

    .line 303
    iput-object v2, v3, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 304
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 305
    iget-wide v6, v2, Lcom/inmobi/media/n8;->g:J

    sub-long/2addr v4, v6

    .line 306
    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig$ImaiConfig;->getPingInterval()I

    move-result v2

    mul-int/lit16 v2, v2, 0x3e8

    int-to-long v6, v2

    cmp-long v2, v4, v6

    if-gez v2, :cond_14

    .line 309
    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig$ImaiConfig;->getPingInterval()I

    move-result v0

    mul-int/lit16 v0, v0, 0x3e8

    int-to-long v6, v0

    sub-long/2addr v6, v4

    .line 310
    invoke-virtual {v1, v3, v6, v7}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void

    .line 315
    :cond_14
    invoke-virtual {v1, v3}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 447
    sget-object v2, Lcom/inmobi/media/s9;->a:Lcom/inmobi/media/s9;

    .line 448
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "SDK encountered unexpected error in processing ping; "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    return-void
.end method
