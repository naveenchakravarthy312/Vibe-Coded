.class public final Lcom/inmobi/media/tb;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final a:[Lokhttp3/Interceptor;

.field public final b:Lokhttp3/OkHttpClient;

.field public final c:J


# direct methods
.method public constructor <init>([Lokhttp3/Interceptor;[Lokhttp3/Interceptor;Lokhttp3/Dispatcher;Lcom/inmobi/media/ze0;)V
    .locals 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    iput-object p2, p0, Lcom/inmobi/media/tb;->a:[Lokhttp3/Interceptor;

    .line 4
    iget-wide v0, p4, Lcom/inmobi/media/ze0;->c:J

    .line 5
    iput-wide v0, p0, Lcom/inmobi/media/tb;->c:J

    .line 8
    new-instance p2, Lokhttp3/OkHttpClient$Builder;

    invoke-direct {p2}, Lokhttp3/OkHttpClient$Builder;-><init>()V

    .line 258
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_0

    aget-object v3, p1, v2

    .line 259
    invoke-virtual {p2, v3}, Lokhttp3/OkHttpClient$Builder;->addInterceptor(Lokhttp3/Interceptor;)Lokhttp3/OkHttpClient$Builder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 260
    :cond_0
    iget-object p1, p0, Lcom/inmobi/media/tb;->a:[Lokhttp3/Interceptor;

    .line 506
    array-length v0, p1

    move v2, v1

    :goto_1
    if-ge v2, v0, :cond_1

    aget-object v3, p1, v2

    .line 507
    invoke-virtual {p2, v3}, Lokhttp3/OkHttpClient$Builder;->addNetworkInterceptor(Lokhttp3/Interceptor;)Lokhttp3/OkHttpClient$Builder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 508
    :cond_1
    new-instance p1, Lcom/inmobi/media/y70;

    invoke-direct {p1}, Lcom/inmobi/media/y70;-><init>()V

    invoke-virtual {p2, p1}, Lokhttp3/OkHttpClient$Builder;->addInterceptor(Lokhttp3/Interceptor;)Lokhttp3/OkHttpClient$Builder;

    .line 509
    new-instance p1, Lcom/inmobi/media/is;

    invoke-direct {p1}, Lcom/inmobi/media/is;-><init>()V

    invoke-virtual {p2, p1}, Lokhttp3/OkHttpClient$Builder;->addNetworkInterceptor(Lokhttp3/Interceptor;)Lokhttp3/OkHttpClient$Builder;

    const/4 p1, 0x2

    .line 510
    new-array p1, p1, [Lokhttp3/Protocol;

    sget-object v0, Lokhttp3/Protocol;->HTTP_2:Lokhttp3/Protocol;

    aput-object v0, p1, v1

    sget-object v0, Lokhttp3/Protocol;->HTTP_1_1:Lokhttp3/Protocol;

    const/4 v2, 0x1

    aput-object v0, p1, v2

    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->mutableListOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {p2, p1}, Lokhttp3/OkHttpClient$Builder;->protocols(Ljava/util/List;)Lokhttp3/OkHttpClient$Builder;

    .line 511
    invoke-virtual {p2, v1}, Lokhttp3/OkHttpClient$Builder;->retryOnConnectionFailure(Z)Lokhttp3/OkHttpClient$Builder;

    .line 512
    invoke-virtual {p2, p3}, Lokhttp3/OkHttpClient$Builder;->dispatcher(Lokhttp3/Dispatcher;)Lokhttp3/OkHttpClient$Builder;

    .line 513
    iget-wide v0, p4, Lcom/inmobi/media/ze0;->a:J

    .line 514
    sget-object p1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 515
    invoke-virtual {p2, v0, v1, p1}, Lokhttp3/OkHttpClient$Builder;->connectTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    .line 516
    iget-wide p3, p4, Lcom/inmobi/media/ze0;->b:J

    .line 517
    invoke-virtual {p2, p3, p4, p1}, Lokhttp3/OkHttpClient$Builder;->readTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    .line 525
    invoke-virtual {p2}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 526
    iput-object p1, p0, Lcom/inmobi/media/tb;->b:Lokhttp3/OkHttpClient;

    return-void
.end method

.method public static a(Lcom/inmobi/media/cy;)Lkotlin/Pair;
    .locals 5

    .line 1
    invoke-virtual {p0}, Lcom/inmobi/media/cy;->c()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lokhttp3/HttpUrl;->parse(Ljava/lang/String;)Lokhttp3/HttpUrl;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 3
    invoke-virtual {p0}, Lcom/inmobi/media/cy;->c()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Invalid URL: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 4
    new-instance v0, Lkotlin/Pair;

    new-instance v2, Lcom/inmobi/media/af;

    invoke-virtual {p0}, Lcom/inmobi/media/cy;->c()Ljava/lang/String;

    move-result-object p0

    sget-object v3, Lcom/inmobi/media/ze;->s:Lcom/inmobi/media/ze;

    invoke-direct {v2, p0, v3}, Lcom/inmobi/media/af;-><init>(Ljava/lang/String;Lcom/inmobi/media/ze;)V

    invoke-direct {v0, v1, v2}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0

    .line 6
    :cond_0
    new-instance v2, Lokhttp3/Request$Builder;

    invoke-direct {v2}, Lokhttp3/Request$Builder;-><init>()V

    invoke-virtual {v2, v0}, Lokhttp3/Request$Builder;->url(Lokhttp3/HttpUrl;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 8
    invoke-virtual {p0}, Lcom/inmobi/media/cy;->a()Ljava/util/Map;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 203
    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 204
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 205
    :try_start_0
    invoke-virtual {v0, v4, v3}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v3

    .line 207
    sget-object v4, Lcom/inmobi/media/cn;->a:Lkotlin/Lazy;

    .line 208
    invoke-static {v3}, Lcom/inmobi/media/wl;->a(Ljava/lang/Exception;)V

    goto :goto_0

    .line 209
    :cond_1
    invoke-virtual {p0}, Lcom/inmobi/media/cy;->a()Ljava/util/Map;

    move-result-object v2

    const-string v3, "User-Agent"

    if-eqz v2, :cond_4

    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    if-eqz v2, :cond_4

    .line 401
    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_1

    .line 402
    :cond_2
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 403
    invoke-static {v4, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    goto :goto_2

    .line 404
    :cond_4
    :goto_1
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lcom/inmobi/media/k80;->b()Ljava/lang/String;

    move-result-object v2

    .line 405
    :try_start_1
    invoke-virtual {v0, v3, v2}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    :catch_1
    move-exception v2

    .line 407
    sget-object v3, Lcom/inmobi/media/cn;->a:Lkotlin/Lazy;

    .line 408
    invoke-static {v2}, Lcom/inmobi/media/wl;->a(Ljava/lang/Exception;)V

    .line 409
    :goto_2
    invoke-virtual {p0}, Lcom/inmobi/media/cy;->b()Lcom/inmobi/media/z70;

    move-result-object v2

    if-eqz v2, :cond_5

    .line 410
    invoke-virtual {v0, v2}, Lokhttp3/Request$Builder;->tag(Ljava/lang/Object;)Lokhttp3/Request$Builder;

    .line 414
    :cond_5
    instance-of v2, p0, Lcom/inmobi/media/yx;

    if-eqz v2, :cond_6

    .line 415
    invoke-virtual {v0}, Lokhttp3/Request$Builder;->get()Lokhttp3/Request$Builder;

    goto/16 :goto_4

    .line 418
    :cond_6
    instance-of v2, p0, Lcom/inmobi/media/ay;

    if-eqz v2, :cond_8

    .line 420
    :try_start_2
    move-object v2, p0

    check-cast v2, Lcom/inmobi/media/ay;

    .line 421
    iget-object v2, v2, Lcom/inmobi/media/ay;->d:Lcom/inmobi/media/t70;

    if-nez v2, :cond_7

    const/4 v2, 0x0

    .line 422
    new-array v2, v2, [B

    invoke-static {v1, v2}, Lokhttp3/RequestBody;->create(Lokhttp3/MediaType;[B)Lokhttp3/RequestBody;

    move-result-object v2

    .line 423
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_3

    .line 424
    :cond_7
    new-instance v3, Lcom/inmobi/media/qb;

    invoke-direct {v3, v2}, Lcom/inmobi/media/qb;-><init>(Lcom/inmobi/media/t70;)V

    move-object v2, v3

    .line 425
    :goto_3
    invoke-virtual {v0, v2}, Lokhttp3/Request$Builder;->post(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;
    :try_end_2
    .catch Ljava/io/FileNotFoundException; {:try_start_2 .. :try_end_2} :catch_4
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_3
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto/16 :goto_4

    :catch_2
    move-exception v1

    .line 441
    invoke-virtual {v1}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Exception "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 442
    new-instance v1, Lkotlin/Pair;

    .line 443
    invoke-virtual {v0}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v0

    .line 444
    new-instance v2, Lcom/inmobi/media/af;

    check-cast p0, Lcom/inmobi/media/ay;

    .line 445
    iget-object p0, p0, Lcom/inmobi/media/ay;->a:Ljava/lang/String;

    .line 446
    sget-object v3, Lcom/inmobi/media/ze;->d:Lcom/inmobi/media/ze;

    invoke-direct {v2, p0, v3}, Lcom/inmobi/media/af;-><init>(Ljava/lang/String;Lcom/inmobi/media/ze;)V

    .line 447
    invoke-direct {v1, v0, v2}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v1

    :catch_3
    move-exception v1

    .line 448
    invoke-virtual {v1}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "IO Exception "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 449
    new-instance v1, Lkotlin/Pair;

    .line 450
    invoke-virtual {v0}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v0

    .line 451
    new-instance v2, Lcom/inmobi/media/af;

    check-cast p0, Lcom/inmobi/media/ay;

    .line 452
    iget-object p0, p0, Lcom/inmobi/media/ay;->a:Ljava/lang/String;

    .line 453
    sget-object v3, Lcom/inmobi/media/ze;->e:Lcom/inmobi/media/ze;

    invoke-direct {v2, p0, v3}, Lcom/inmobi/media/af;-><init>(Ljava/lang/String;Lcom/inmobi/media/ze;)V

    .line 454
    invoke-direct {v1, v0, v2}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v1

    :catch_4
    move-exception v1

    .line 455
    invoke-virtual {v1}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "File not found. "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 456
    new-instance v1, Lkotlin/Pair;

    .line 457
    invoke-virtual {v0}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v0

    .line 458
    new-instance v2, Lcom/inmobi/media/af;

    check-cast p0, Lcom/inmobi/media/ay;

    .line 459
    iget-object p0, p0, Lcom/inmobi/media/ay;->a:Ljava/lang/String;

    .line 460
    sget-object v3, Lcom/inmobi/media/ze;->m:Lcom/inmobi/media/ze;

    invoke-direct {v2, p0, v3}, Lcom/inmobi/media/af;-><init>(Ljava/lang/String;Lcom/inmobi/media/ze;)V

    .line 461
    invoke-direct {v1, v0, v2}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v1

    .line 480
    :cond_8
    instance-of p0, p0, Lcom/inmobi/media/zx;

    if-eqz p0, :cond_9

    .line 481
    invoke-virtual {v0}, Lokhttp3/Request$Builder;->head()Lokhttp3/Request$Builder;

    .line 484
    :goto_4
    new-instance p0, Lkotlin/Pair;

    invoke-virtual {v0}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v0

    invoke-direct {p0, v0, v1}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0

    .line 485
    :cond_9
    new-instance p0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p0
.end method


# virtual methods
.method public final a(Lcom/inmobi/media/cy;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;
    .locals 3

    .line 652
    iget-object v0, p0, Lcom/inmobi/media/tb;->b:Lokhttp3/OkHttpClient;

    .line 654
    invoke-static {p1}, Lcom/inmobi/media/tb;->a(Lcom/inmobi/media/cy;)Lkotlin/Pair;

    move-result-object v1

    invoke-virtual {v1}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lokhttp3/Request;

    invoke-virtual {v1}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/inmobi/media/af;

    if-nez v1, :cond_1

    if-nez v2, :cond_0

    goto :goto_0

    .line 661
    :cond_0
    invoke-virtual {p1}, Lcom/inmobi/media/cy;->c()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, v2, p1, p2}, Lcom/inmobi/media/tb;->a(Lokhttp3/OkHttpClient;Lokhttp3/Request;Ljava/lang/String;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_1
    :goto_0
    if-eqz v1, :cond_2

    return-object v1

    .line 662
    :cond_2
    new-instance p2, Lcom/inmobi/media/af;

    invoke-virtual {p1}, Lcom/inmobi/media/cy;->c()Ljava/lang/String;

    move-result-object p1

    sget-object v0, Lcom/inmobi/media/ze;->d:Lcom/inmobi/media/ze;

    invoke-direct {p2, p1, v0}, Lcom/inmobi/media/af;-><init>(Ljava/lang/String;Lcom/inmobi/media/ze;)V

    return-object p2
.end method

.method public final a(Lokhttp3/OkHttpClient;Lokhttp3/Request;Ljava/lang/String;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;
    .locals 22

    move-object/from16 v1, p0

    move-object/from16 v0, p4

    const-string v2, "Unknown error during request execution "

    const-string v3, "Network IO error "

    const-string v4, "No routes available during request execution "

    const-string v5, "Socket timeout during request execution "

    const-string v6, "Malformed URL "

    const-string v7, "CancellationException "

    const-string v8, "Coroutine timeout during request execution "

    instance-of v9, v0, Lcom/inmobi/media/rb;

    if-eqz v9, :cond_0

    move-object v9, v0

    check-cast v9, Lcom/inmobi/media/rb;

    iget v10, v9, Lcom/inmobi/media/rb;->d:I

    const/high16 v11, -0x80000000

    and-int v12, v10, v11

    if-eqz v12, :cond_0

    sub-int/2addr v10, v11

    iput v10, v9, Lcom/inmobi/media/rb;->d:I

    goto :goto_0

    :cond_0
    new-instance v9, Lcom/inmobi/media/rb;

    invoke-direct {v9, v1, v0}, Lcom/inmobi/media/rb;-><init>(Lcom/inmobi/media/tb;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)V

    :goto_0
    iget-object v0, v9, Lcom/inmobi/media/rb;->b:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v10

    .line 486
    iget v11, v9, Lcom/inmobi/media/rb;->d:I

    const/4 v12, 0x1

    const/4 v13, 0x0

    if-eqz v11, :cond_2

    if-ne v11, v12, :cond_1

    iget-object v9, v9, Lcom/inmobi/media/rb;->a:Ljava/lang/String;

    :try_start_0
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Lkotlinx/coroutines/TimeoutCancellationException; {:try_start_0 .. :try_end_0} :catch_6
    .catch Ljava/util/concurrent/CancellationException; {:try_start_0 .. :try_end_0} :catch_5
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/net/SocketTimeoutException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/util/NoSuchElementException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v11, v9

    goto :goto_1

    :catchall_0
    move-exception v0

    goto/16 :goto_1c

    :catch_0
    move-exception v0

    move-object v11, v9

    goto/16 :goto_f

    :catch_1
    move-exception v0

    move-object v11, v9

    goto/16 :goto_11

    :catch_2
    move-exception v0

    move-object v11, v9

    goto/16 :goto_13

    :catch_3
    move-exception v0

    move-object v11, v9

    goto/16 :goto_15

    :catch_4
    move-exception v0

    move-object v11, v9

    goto/16 :goto_17

    :catch_5
    move-exception v0

    goto/16 :goto_19

    :catch_6
    move-exception v0

    move-object v11, v9

    goto/16 :goto_1b

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 498
    :try_start_1
    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    iget-wide v14, v1, Lcom/inmobi/media/tb;->c:J

    invoke-virtual {v0, v14, v15}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v14

    new-instance v0, Lcom/inmobi/media/sb;

    move-object/from16 v11, p1

    move-object/from16 v12, p2

    invoke-direct {v0, v11, v12, v13}, Lcom/inmobi/media/sb;-><init>(Lokhttp3/OkHttpClient;Lokhttp3/Request;Lkotlin/coroutines/Continuation;)V
    :try_end_1
    .catch Lkotlinx/coroutines/TimeoutCancellationException; {:try_start_1 .. :try_end_1} :catch_1a
    .catch Ljava/util/concurrent/CancellationException; {:try_start_1 .. :try_end_1} :catch_13
    .catch Ljava/net/MalformedURLException; {:try_start_1 .. :try_end_1} :catch_19
    .catch Ljava/net/SocketTimeoutException; {:try_start_1 .. :try_end_1} :catch_18
    .catch Ljava/util/NoSuchElementException; {:try_start_1 .. :try_end_1} :catch_17
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_16
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_15
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    move-object/from16 v11, p3

    :try_start_2
    iput-object v11, v9, Lcom/inmobi/media/rb;->a:Ljava/lang/String;

    const/4 v12, 0x1

    iput v12, v9, Lcom/inmobi/media/rb;->d:I

    invoke-static {v14, v15, v0, v9}, Lkotlinx/coroutines/TimeoutKt;->withTimeout(JLkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v10, :cond_3

    return-object v10

    .line 499
    :cond_3
    :goto_1
    move-object v9, v0

    check-cast v9, Lokhttp3/Response;
    :try_end_2
    .catch Lkotlinx/coroutines/TimeoutCancellationException; {:try_start_2 .. :try_end_2} :catch_14
    .catch Ljava/util/concurrent/CancellationException; {:try_start_2 .. :try_end_2} :catch_13
    .catch Ljava/net/MalformedURLException; {:try_start_2 .. :try_end_2} :catch_12
    .catch Ljava/net/SocketTimeoutException; {:try_start_2 .. :try_end_2} :catch_11
    .catch Ljava/util/NoSuchElementException; {:try_start_2 .. :try_end_2} :catch_10
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_f
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_e
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 515
    :try_start_3
    invoke-virtual {v9}, Lokhttp3/Response;->code()I

    move-result v0

    .line 516
    invoke-static {v9}, Lcom/safedk/android/internal/partials/InMobiNetworkBridge;->okhttp3Response_body(Lokhttp3/Response;)Lokhttp3/ResponseBody;

    move-result-object v10

    if-eqz v10, :cond_4

    invoke-static {v10}, Lcom/safedk/android/internal/partials/InMobiNetworkBridge;->retrofitExceptionCatchingRequestBody_source(Lokhttp3/ResponseBody;)Lokio/BufferedSource;

    move-result-object v10

    if-eqz v10, :cond_4

    invoke-interface {v10}, Lokio/BufferedSource;->readByteString()Lokio/ByteString;

    move-result-object v10

    if-nez v10, :cond_5

    :cond_4
    sget-object v10, Lokio/ByteString;->EMPTY:Lokio/ByteString;

    .line 517
    :cond_5
    invoke-virtual {v9}, Lokhttp3/Response;->headers()Lokhttp3/Headers;

    move-result-object v12

    invoke-virtual {v12}, Lokhttp3/Headers;->toMultimap()Ljava/util/Map;

    move-result-object v17

    .line 518
    invoke-static {v9}, Lcom/safedk/android/internal/partials/InMobiNetworkBridge;->okhttp3Response_body(Lokhttp3/Response;)Lokhttp3/ResponseBody;

    move-result-object v12

    if-eqz v12, :cond_6

    invoke-virtual {v12}, Lokhttp3/ResponseBody;->contentLength()J

    move-result-wide v18

    move-wide/from16 v13, v18

    goto :goto_2

    :cond_6
    const-wide/16 v13, 0x0

    :goto_2
    const-wide/16 p1, 0x0

    .line 519
    invoke-static {v9}, Lcom/safedk/android/internal/partials/InMobiNetworkBridge;->okhttp3Response_body(Lokhttp3/Response;)Lokhttp3/ResponseBody;

    move-result-object v12

    if-eqz v12, :cond_7

    invoke-virtual {v12}, Lokhttp3/ResponseBody;->contentType()Lokhttp3/MediaType;

    move-result-object v12

    if-eqz v12, :cond_7

    invoke-virtual {v12}, Lokhttp3/MediaType;->toString()Ljava/lang/String;

    move-result-object v12

    move-object/from16 v19, v12

    goto :goto_3

    :cond_7
    const/16 v19, 0x0

    .line 521
    :goto_3
    invoke-virtual {v9}, Lokhttp3/Response;->receivedResponseAtMillis()J

    move-result-wide v15

    invoke-virtual {v9}, Lokhttp3/Response;->sentRequestAtMillis()J

    move-result-wide v20

    sub-long v15, v15, v20

    .line 523
    new-instance v12, Lcom/inmobi/media/xx;

    cmp-long v18, v15, p1

    if-gez v18, :cond_8

    move-wide/from16 v15, p1

    .line 525
    :cond_8
    invoke-virtual/range {v17 .. v17}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    long-to-int v13, v13

    move-object v14, v12

    move/from16 v18, v13

    .line 526
    invoke-direct/range {v14 .. v19}, Lcom/inmobi/media/xx;-><init>(JLjava/util/Map;ILjava/lang/String;)V

    .line 527
    invoke-virtual {v9}, Lokhttp3/Response;->code()I

    move-result v12

    const/16 v13, 0x190

    if-gt v13, v12, :cond_9

    const/16 v13, 0x258

    if-ge v12, v13, :cond_9

    .line 536
    new-instance v10, Lcom/inmobi/media/af;

    sget-object v12, Lcom/inmobi/media/ze;->b:Lcom/inmobi/media/xe;

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0}, Lcom/inmobi/media/xe;->a(I)Lcom/inmobi/media/ze;

    move-result-object v0

    invoke-direct {v10, v11, v0}, Lcom/inmobi/media/af;-><init>(Ljava/lang/String;Lcom/inmobi/media/ze;)V

    goto :goto_c

    :goto_4
    move-object v13, v9

    goto/16 :goto_1c

    :goto_5
    move-object v13, v9

    goto :goto_f

    :goto_6
    move-object v13, v9

    goto/16 :goto_11

    :goto_7
    move-object v13, v9

    goto/16 :goto_13

    :goto_8
    move-object v13, v9

    goto/16 :goto_15

    :goto_9
    move-object v13, v9

    goto/16 :goto_17

    :goto_a
    move-object v13, v9

    goto/16 :goto_19

    :goto_b
    move-object v13, v9

    goto/16 :goto_1b

    .line 528
    :cond_9
    new-instance v12, Lcom/inmobi/media/ey;

    invoke-direct {v12, v11, v0, v10, v14}, Lcom/inmobi/media/ey;-><init>(Ljava/lang/String;ILokio/ByteString;Lcom/inmobi/media/xx;)V
    :try_end_3
    .catch Lkotlinx/coroutines/TimeoutCancellationException; {:try_start_3 .. :try_end_3} :catch_d
    .catch Ljava/util/concurrent/CancellationException; {:try_start_3 .. :try_end_3} :catch_c
    .catch Ljava/net/MalformedURLException; {:try_start_3 .. :try_end_3} :catch_b
    .catch Ljava/net/SocketTimeoutException; {:try_start_3 .. :try_end_3} :catch_a
    .catch Ljava/util/NoSuchElementException; {:try_start_3 .. :try_end_3} :catch_9
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_8
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_7
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    move-object v10, v12

    .line 566
    :goto_c
    invoke-virtual {v9}, Lokhttp3/Response;->close()V

    return-object v10

    :catchall_1
    move-exception v0

    goto :goto_4

    :catch_7
    move-exception v0

    goto :goto_5

    :catch_8
    move-exception v0

    goto :goto_6

    :catch_9
    move-exception v0

    goto :goto_7

    :catch_a
    move-exception v0

    goto :goto_8

    :catch_b
    move-exception v0

    goto :goto_9

    :catch_c
    move-exception v0

    goto :goto_a

    :catch_d
    move-exception v0

    goto :goto_b

    :catchall_2
    move-exception v0

    goto :goto_d

    :catch_e
    move-exception v0

    goto :goto_e

    :catch_f
    move-exception v0

    goto :goto_10

    :catch_10
    move-exception v0

    goto :goto_12

    :catch_11
    move-exception v0

    goto/16 :goto_14

    :catch_12
    move-exception v0

    goto/16 :goto_16

    :catch_13
    move-exception v0

    goto/16 :goto_18

    :catch_14
    move-exception v0

    goto/16 :goto_1a

    :goto_d
    const/4 v13, 0x0

    goto/16 :goto_1c

    :catch_15
    move-exception v0

    move-object/from16 v11, p3

    :goto_e
    const/4 v13, 0x0

    .line 567
    :goto_f
    :try_start_4
    invoke-virtual {v0}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 568
    new-instance v0, Lcom/inmobi/media/af;

    sget-object v2, Lcom/inmobi/media/ze;->d:Lcom/inmobi/media/ze;

    invoke-direct {v0, v11, v2}, Lcom/inmobi/media/af;-><init>(Ljava/lang/String;Lcom/inmobi/media/ze;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-eqz v13, :cond_a

    .line 570
    invoke-virtual {v13}, Lokhttp3/Response;->close()V

    :cond_a
    return-object v0

    :catch_16
    move-exception v0

    move-object/from16 v11, p3

    :goto_10
    const/4 v13, 0x0

    .line 571
    :goto_11
    :try_start_5
    invoke-virtual {v0}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 572
    new-instance v0, Lcom/inmobi/media/af;

    sget-object v2, Lcom/inmobi/media/ze;->e:Lcom/inmobi/media/ze;

    invoke-direct {v0, v11, v2}, Lcom/inmobi/media/af;-><init>(Ljava/lang/String;Lcom/inmobi/media/ze;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    if-eqz v13, :cond_b

    .line 579
    invoke-virtual {v13}, Lokhttp3/Response;->close()V

    :cond_b
    return-object v0

    :catch_17
    move-exception v0

    move-object/from16 v11, p3

    :goto_12
    const/4 v13, 0x0

    .line 580
    :goto_13
    :try_start_6
    invoke-virtual {v0}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 581
    new-instance v0, Lcom/inmobi/media/af;

    sget-object v2, Lcom/inmobi/media/ze;->q:Lcom/inmobi/media/ze;

    invoke-direct {v0, v11, v2}, Lcom/inmobi/media/af;-><init>(Ljava/lang/String;Lcom/inmobi/media/ze;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    if-eqz v13, :cond_c

    .line 591
    invoke-virtual {v13}, Lokhttp3/Response;->close()V

    :cond_c
    return-object v0

    :catch_18
    move-exception v0

    move-object/from16 v11, p3

    :goto_14
    const/4 v13, 0x0

    .line 592
    :goto_15
    :try_start_7
    invoke-virtual {v0}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 593
    new-instance v0, Lcom/inmobi/media/af;

    sget-object v2, Lcom/inmobi/media/ze;->t:Lcom/inmobi/media/ze;

    invoke-direct {v0, v11, v2}, Lcom/inmobi/media/af;-><init>(Ljava/lang/String;Lcom/inmobi/media/ze;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    if-eqz v13, :cond_d

    .line 606
    invoke-virtual {v13}, Lokhttp3/Response;->close()V

    :cond_d
    return-object v0

    :catch_19
    move-exception v0

    move-object/from16 v11, p3

    :goto_16
    const/4 v13, 0x0

    .line 607
    :goto_17
    :try_start_8
    invoke-virtual {v0}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 608
    new-instance v0, Lcom/inmobi/media/af;

    sget-object v2, Lcom/inmobi/media/ze;->p:Lcom/inmobi/media/ze;

    invoke-direct {v0, v11, v2}, Lcom/inmobi/media/af;-><init>(Ljava/lang/String;Lcom/inmobi/media/ze;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    if-eqz v13, :cond_e

    .line 624
    invoke-virtual {v13}, Lokhttp3/Response;->close()V

    :cond_e
    return-object v0

    :goto_18
    const/4 v13, 0x0

    .line 625
    :goto_19
    :try_start_9
    invoke-virtual {v0}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 626
    throw v0

    :catch_1a
    move-exception v0

    move-object/from16 v11, p3

    :goto_1a
    const/4 v13, 0x0

    .line 627
    :goto_1b
    invoke-virtual {v0}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 628
    new-instance v0, Lcom/inmobi/media/af;

    sget-object v2, Lcom/inmobi/media/ze;->r:Lcom/inmobi/media/ze;

    invoke-direct {v0, v11, v2}, Lcom/inmobi/media/af;-><init>(Ljava/lang/String;Lcom/inmobi/media/ze;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    if-eqz v13, :cond_f

    .line 651
    invoke-virtual {v13}, Lokhttp3/Response;->close()V

    :cond_f
    return-object v0

    :goto_1c
    if-eqz v13, :cond_10

    invoke-virtual {v13}, Lokhttp3/Response;->close()V

    :cond_10
    throw v0
.end method
