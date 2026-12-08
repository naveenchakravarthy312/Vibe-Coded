.class public final Lcom/inmobi/media/e2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public a:Lcom/inmobi/media/core/config/models/AdConfig;

.field public b:Lcom/inmobi/media/g2;

.field public c:Ljava/util/Iterator;

.field public d:Lcom/inmobi/adquality/models/AdQualityResult;

.field public e:I

.field public final synthetic f:Lcom/inmobi/media/g2;

.field public final synthetic g:Lcom/inmobi/media/core/config/models/AdConfig;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/g2;Lcom/inmobi/media/core/config/models/AdConfig;Lkotlin/coroutines/Continuation;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/e2;->f:Lcom/inmobi/media/g2;

    iput-object p2, p0, Lcom/inmobi/media/e2;->g:Lcom/inmobi/media/core/config/models/AdConfig;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    .line 1
    new-instance p1, Lcom/inmobi/media/e2;

    iget-object v0, p0, Lcom/inmobi/media/e2;->f:Lcom/inmobi/media/g2;

    iget-object v1, p0, Lcom/inmobi/media/e2;->g:Lcom/inmobi/media/core/config/models/AdConfig;

    invoke-direct {p1, v0, v1, p2}, Lcom/inmobi/media/e2;-><init>(Lcom/inmobi/media/g2;Lcom/inmobi/media/core/config/models/AdConfig;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 1
    new-instance p1, Lcom/inmobi/media/e2;

    iget-object v0, p0, Lcom/inmobi/media/e2;->f:Lcom/inmobi/media/g2;

    iget-object v1, p0, Lcom/inmobi/media/e2;->g:Lcom/inmobi/media/core/config/models/AdConfig;

    invoke-direct {p1, v0, v1, p2}, Lcom/inmobi/media/e2;-><init>(Lcom/inmobi/media/g2;Lcom/inmobi/media/core/config/models/AdConfig;Lkotlin/coroutines/Continuation;)V

    .line 2
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/inmobi/media/e2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 25

    move-object/from16 v1, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 1
    iget v2, v1, Lcom/inmobi/media/e2;->e:I

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v2, :cond_2

    if-eq v2, v4, :cond_1

    if-ne v2, v3, :cond_0

    iget-object v2, v1, Lcom/inmobi/media/e2;->d:Lcom/inmobi/adquality/models/AdQualityResult;

    iget-object v5, v1, Lcom/inmobi/media/e2;->c:Ljava/util/Iterator;

    iget-object v6, v1, Lcom/inmobi/media/e2;->b:Lcom/inmobi/media/g2;

    iget-object v7, v1, Lcom/inmobi/media/e2;->a:Lcom/inmobi/media/core/config/models/AdConfig;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v4, p1

    goto/16 :goto_5

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p1

    goto :goto_0

    :cond_2
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 2
    sget-object v2, Lcom/inmobi/media/k2;->a:Lkotlin/Lazy;

    invoke-interface {v2}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/inmobi/media/n2;

    .line 3
    iput v4, v1, Lcom/inmobi/media/e2;->e:I

    invoke-virtual {v2, v1}, Lcom/inmobi/media/n2;->a(Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v0, :cond_3

    goto/16 :goto_4

    .line 4
    :cond_3
    :goto_0
    check-cast v2, Ljava/util/List;

    .line 6
    iget-object v5, v1, Lcom/inmobi/media/e2;->g:Lcom/inmobi/media/core/config/models/AdConfig;

    iget-object v6, v1, Lcom/inmobi/media/e2;->f:Lcom/inmobi/media/g2;

    .line 85
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move-object v7, v5

    move-object v5, v2

    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_e

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/inmobi/adquality/models/AdQualityResult;

    .line 86
    sget-object v8, Lcom/inmobi/media/wx;->e:Lkotlin/Lazy;

    invoke-interface {v8}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/inmobi/media/hm;

    .line 87
    invoke-virtual {v7}, Lcom/inmobi/media/core/config/models/AdConfig;->getAdQuality()Lcom/inmobi/media/core/config/models/AdConfig$AdQualityConfig;

    move-result-object v9

    .line 88
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 122
    invoke-virtual {v2}, Lcom/inmobi/adquality/models/AdQualityResult;->getBeaconUrl()Ljava/lang/String;

    move-result-object v10

    .line 123
    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 124
    invoke-virtual {v2}, Lcom/inmobi/adquality/models/AdQualityResult;->getBeaconUrl()Ljava/lang/String;

    move-result-object v12

    .line 125
    new-instance v10, Lorg/json/JSONObject;

    invoke-direct {v10}, Lorg/json/JSONObject;-><init>()V

    invoke-static {v10}, Lcom/inmobi/media/h50;->a(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v10

    .line 126
    invoke-virtual {v2}, Lcom/inmobi/adquality/models/AdQualityResult;->getImageLocation()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v11

    if-lez v11, :cond_8

    .line 129
    new-instance v11, Lokio/Buffer;

    invoke-direct {v11}, Lokio/Buffer;-><init>()V

    .line 131
    :try_start_0
    invoke-virtual {v2}, Lcom/inmobi/adquality/models/AdQualityResult;->getImageLocation()Ljava/lang/String;

    move-result-object v14

    invoke-static {v14}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v14
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v14, :cond_4

    .line 132
    :try_start_1
    sget-object v15, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    invoke-virtual {v11}, Lokio/Buffer;->outputStream()Ljava/io/OutputStream;

    move-result-object v13

    const/16 v4, 0x64

    invoke-virtual {v14, v15, v4, v13}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 133
    :cond_4
    invoke-virtual {v11}, Lokio/Buffer;->exhausted()Z

    move-result v4

    if-nez v4, :cond_5

    .line 135
    const-string v4, "screenshotImageByte"

    .line 136
    invoke-static {v11}, Lcom/inmobi/media/ba;->a(Lokio/Buffer;)Ljava/lang/String;

    move-result-object v13

    .line 137
    invoke-virtual {v10, v4, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 142
    :cond_5
    new-instance v4, Lcom/inmobi/media/ip;

    invoke-direct {v4, v10}, Lcom/inmobi/media/ip;-><init>(Lorg/json/JSONObject;)V
    :try_end_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_3
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 143
    :try_start_2
    invoke-virtual {v11}, Lokio/Buffer;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    if-eqz v14, :cond_6

    .line 144
    invoke-virtual {v14}, Landroid/graphics/Bitmap;->recycle()V

    :cond_6
    move-object v15, v4

    goto :goto_3

    :catchall_0
    move-exception v0

    move-object v13, v14

    goto :goto_2

    :catchall_1
    move-exception v0

    const/4 v13, 0x0

    .line 145
    :goto_2
    :try_start_3
    invoke-virtual {v11}, Lokio/Buffer;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1

    :catch_1
    if-eqz v13, :cond_7

    .line 146
    invoke-virtual {v13}, Landroid/graphics/Bitmap;->recycle()V

    :cond_7
    throw v0

    :catch_2
    const/4 v14, 0x0

    .line 147
    :catch_3
    :try_start_4
    invoke-virtual {v11}, Lokio/Buffer;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_4

    :catch_4
    if-eqz v14, :cond_8

    .line 148
    invoke-virtual {v14}, Landroid/graphics/Bitmap;->recycle()V

    .line 152
    :cond_8
    invoke-virtual {v10}, Lorg/json/JSONObject;->length()I

    move-result v4

    if-lez v4, :cond_9

    new-instance v13, Lcom/inmobi/media/ip;

    invoke-direct {v13, v10}, Lcom/inmobi/media/ip;-><init>(Lorg/json/JSONObject;)V

    move-object v15, v13

    goto :goto_3

    :cond_9
    const/4 v15, 0x0

    .line 153
    :goto_3
    new-instance v4, Lcom/inmobi/media/z70;

    .line 154
    invoke-virtual {v9}, Lcom/inmobi/media/core/config/models/AdConfig$AdQualityConfig;->getMaxRetries()I

    move-result v10

    .line 155
    invoke-virtual {v9}, Lcom/inmobi/media/core/config/models/AdConfig$AdQualityConfig;->getRetryInterval()J

    move-result-wide v13

    .line 156
    invoke-direct {v4, v13, v14, v10}, Lcom/inmobi/media/z70;-><init>(JI)V

    .line 161
    new-instance v14, Lcom/inmobi/media/ze0;

    const-wide/16 v21, 0x7d0

    const-wide/16 v23, 0x1388

    const-wide/16 v19, 0x7d0

    move-object/from16 v18, v14

    invoke-direct/range {v18 .. v24}, Lcom/inmobi/media/ze0;-><init>(JJJ)V

    .line 162
    new-instance v11, Lcom/inmobi/media/ay;

    const/4 v13, 0x0

    const/16 v17, 0x2

    move-object/from16 v16, v4

    invoke-direct/range {v11 .. v17}, Lcom/inmobi/media/ay;-><init>(Ljava/lang/String;Ljava/util/Map;Lcom/inmobi/media/ze0;Lcom/inmobi/media/t70;Lcom/inmobi/media/z70;I)V

    .line 163
    iput-object v7, v1, Lcom/inmobi/media/e2;->a:Lcom/inmobi/media/core/config/models/AdConfig;

    iput-object v6, v1, Lcom/inmobi/media/e2;->b:Lcom/inmobi/media/g2;

    iput-object v5, v1, Lcom/inmobi/media/e2;->c:Ljava/util/Iterator;

    iput-object v2, v1, Lcom/inmobi/media/e2;->d:Lcom/inmobi/adquality/models/AdQualityResult;

    iput v3, v1, Lcom/inmobi/media/e2;->e:I

    .line 164
    iget-object v4, v8, Lcom/inmobi/media/hm;->a:Lcom/inmobi/media/tb;

    .line 165
    invoke-virtual {v4, v11, v1}, Lcom/inmobi/media/tb;->a(Lcom/inmobi/media/cy;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v0, :cond_a

    :goto_4
    return-object v0

    .line 166
    :cond_a
    :goto_5
    check-cast v4, Lcom/inmobi/media/dy;

    .line 176
    sget-object v8, Lcom/inmobi/media/ze;->b:Lcom/inmobi/media/xe;

    invoke-interface {v4}, Lcom/inmobi/media/dy;->a()I

    move-result v8

    if-nez v8, :cond_b

    .line 178
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    .line 179
    :cond_b
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 180
    invoke-static {v4}, Lcom/inmobi/media/qg0;->a(Lcom/inmobi/media/dy;)Z

    move-result v4

    .line 181
    iget-object v8, v6, Lcom/inmobi/media/g2;->c:Ljava/util/HashMap;

    if-eqz v4, :cond_c

    .line 182
    invoke-virtual {v2}, Lcom/inmobi/adquality/models/AdQualityResult;->getBeaconUrl()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v8, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/ref/WeakReference;

    if-eqz v4, :cond_d

    invoke-virtual {v4}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/inmobi/media/l60;

    if-eqz v4, :cond_d

    .line 183
    iget-object v4, v4, Lcom/inmobi/media/l60;->a:Lcom/inmobi/media/b70;

    const-string v8, "window.mraidview.broadcastEvent(\'AdReportSuccess\')"

    invoke-virtual {v4, v8}, Lcom/inmobi/media/b70;->h(Ljava/lang/String;)V

    goto :goto_6

    .line 184
    :cond_c
    invoke-virtual {v2}, Lcom/inmobi/adquality/models/AdQualityResult;->getBeaconUrl()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v8, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/ref/WeakReference;

    if-eqz v4, :cond_d

    invoke-virtual {v4}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/inmobi/media/l60;

    if-eqz v4, :cond_d

    .line 185
    iget-object v4, v4, Lcom/inmobi/media/l60;->a:Lcom/inmobi/media/b70;

    const-string v8, "window.mraidview.broadcastEvent(\'AdReportFailed\')"

    invoke-virtual {v4, v8}, Lcom/inmobi/media/b70;->h(Ljava/lang/String;)V

    .line 186
    :cond_d
    :goto_6
    invoke-static {v2}, Lcom/inmobi/media/g2;->a(Lcom/inmobi/adquality/models/AdQualityResult;)V

    const/4 v4, 0x1

    goto/16 :goto_1

    .line 189
    :cond_e
    iget-object v0, v1, Lcom/inmobi/media/e2;->f:Lcom/inmobi/media/g2;

    .line 190
    iget-object v0, v0, Lcom/inmobi/media/g2;->b:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x1

    .line 191
    invoke-virtual {v0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 192
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method
