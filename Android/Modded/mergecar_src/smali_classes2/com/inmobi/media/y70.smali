.class public final Lcom/inmobi/media/y70;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lokhttp3/Interceptor;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Lokhttp3/Response;Lcom/inmobi/media/z70;)Z
    .locals 0

    .line 1
    iget-object p1, p1, Lcom/inmobi/media/z70;->c:Ljava/util/Set;

    if-eqz p1, :cond_0

    .line 2
    invoke-virtual {p0}, Lokhttp3/Response;->code()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {p1, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 3
    :cond_0
    sget-object p1, Lcom/inmobi/media/ze;->b:Lcom/inmobi/media/xe;

    invoke-virtual {p0}, Lokhttp3/Response;->code()I

    move-result p0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p0}, Lcom/inmobi/media/xe;->a(I)Lcom/inmobi/media/ze;

    move-result-object p0

    .line 4
    sget-object p1, Lcom/inmobi/media/ze;->d:Lcom/inmobi/media/ze;

    if-eq p0, p1, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public final intercept(Lokhttp3/Interceptor$Chain;)Lokhttp3/Response;
    .locals 21

    move-object/from16 v1, p1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-interface {v1}, Lokhttp3/Interceptor$Chain;->request()Lokhttp3/Request;

    move-result-object v2

    .line 2
    invoke-virtual {v2}, Lokhttp3/Request;->tag()Ljava/lang/Object;

    move-result-object v0

    instance-of v3, v0, Lcom/inmobi/media/z70;

    const/4 v4, 0x0

    if-eqz v3, :cond_0

    check-cast v0, Lcom/inmobi/media/z70;

    move-object v3, v0

    goto :goto_0

    :cond_0
    move-object v3, v4

    :goto_0
    const-string v5, "Proxy configuration error"

    const-string v6, ""

    const-string v7, "port out of range"

    const/4 v8, 0x1

    if-nez v3, :cond_3

    .line 3
    :try_start_0
    invoke-interface {v1, v2}, Lokhttp3/Interceptor$Chain;->proceed(Lokhttp3/Request;)Lokhttp3/Response;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/util/NoSuchElementException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 25
    sget-object v1, Lcom/inmobi/media/cn;->a:Lkotlin/Lazy;

    new-instance v1, Lcom/inmobi/media/e8;

    invoke-direct {v1, v0}, Lcom/inmobi/media/e8;-><init>(Ljava/lang/Throwable;)V

    invoke-static {v1}, Lcom/inmobi/media/cn;->a(Lcom/inmobi/media/e8;)V

    .line 26
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Connection state error"

    invoke-direct {v1, v2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :catch_1
    move-exception v0

    .line 27
    sget-object v1, Lcom/inmobi/media/cn;->a:Lkotlin/Lazy;

    new-instance v1, Lcom/inmobi/media/e8;

    invoke-direct {v1, v0}, Lcom/inmobi/media/e8;-><init>(Ljava/lang/Throwable;)V

    invoke-static {v1}, Lcom/inmobi/media/cn;->a(Lcom/inmobi/media/e8;)V

    .line 28
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Connection pool error"

    invoke-direct {v1, v2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :catch_2
    move-exception v0

    .line 29
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    move-object v6, v1

    .line 30
    :goto_1
    invoke-static {v6, v7, v8}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 31
    sget-object v1, Lcom/inmobi/media/cn;->a:Lkotlin/Lazy;

    new-instance v1, Lcom/inmobi/media/e8;

    invoke-direct {v1, v0}, Lcom/inmobi/media/e8;-><init>(Ljava/lang/Throwable;)V

    invoke-static {v1}, Lcom/inmobi/media/cn;->a(Lcom/inmobi/media/e8;)V

    .line 32
    new-instance v1, Ljava/io/IOException;

    invoke-direct {v1, v5, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 34
    :cond_2
    throw v0

    .line 35
    :cond_3
    iget v9, v3, Lcom/inmobi/media/z70;->a:I

    add-int/lit8 v10, v9, 0x1

    const/4 v0, 0x0

    move-object v11, v4

    move v4, v0

    move-object v0, v11

    :goto_2
    if-ge v4, v10, :cond_e

    const-string v12, "Retry delay interrupted"

    const-wide/16 v15, 0x0

    if-eqz v11, :cond_4

    .line 36
    :try_start_1
    invoke-static {v11}, Lcom/safedk/android/internal/partials/InMobiNetworkBridge;->okhttp3Response_body(Lokhttp3/Response;)Lokhttp3/ResponseBody;

    move-result-object v17

    if-eqz v17, :cond_4

    invoke-virtual/range {v17 .. v17}, Lokhttp3/ResponseBody;->close()V

    .line 38
    :cond_4
    invoke-interface {v1, v2}, Lokhttp3/Interceptor$Chain;->proceed(Lokhttp3/Request;)Lokhttp3/Response;

    move-result-object v11
    :try_end_1
    .catch Ljava/util/concurrent/CancellationException; {:try_start_1 .. :try_end_1} :catch_14
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_12
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_10
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_f
    .catch Ljava/util/NoSuchElementException; {:try_start_1 .. :try_end_1} :catch_d

    .line 41
    :try_start_2
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    :try_end_2
    .catch Ljava/util/concurrent/CancellationException; {:try_start_2 .. :try_end_2} :catch_14
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_c
    .catch Ljava/lang/IllegalStateException; {:try_start_2 .. :try_end_2} :catch_b
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_2} :catch_f
    .catch Ljava/util/NoSuchElementException; {:try_start_2 .. :try_end_2} :catch_a

    move-wide/from16 v17, v15

    .line 42
    :try_start_3
    invoke-virtual {v11}, Lokhttp3/Response;->code()I

    move-result v15

    const/16 v8, 0x190

    if-gt v8, v15, :cond_6

    const/16 v8, 0x258

    if-ge v15, v8, :cond_6

    .line 43
    invoke-static {v11, v3}, Lcom/inmobi/media/y70;->a(Lokhttp3/Response;Lcom/inmobi/media/z70;)Z

    move-result v8

    if-nez v8, :cond_5

    goto :goto_3

    :cond_5
    if-ge v4, v9, :cond_6

    .line 44
    iget-wide v13, v3, Lcom/inmobi/media/z70;->b:J
    :try_end_3
    .catch Ljava/util/concurrent/CancellationException; {:try_start_3 .. :try_end_3} :catch_14
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_9
    .catch Ljava/lang/IllegalStateException; {:try_start_3 .. :try_end_3} :catch_8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_3 .. :try_end_3} :catch_f
    .catch Ljava/util/NoSuchElementException; {:try_start_3 .. :try_end_3} :catch_7

    long-to-double v13, v13

    move-object v8, v0

    int-to-double v0, v4

    move v15, v10

    move-object/from16 v19, v11

    const-wide/high16 v10, 0x3ff0000000000000L    # 1.0

    .line 45
    :try_start_4
    invoke-static {v10, v11, v0, v1}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0
    :try_end_4
    .catch Ljava/util/concurrent/CancellationException; {:try_start_4 .. :try_end_4} :catch_14
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_6
    .catch Ljava/lang/IllegalStateException; {:try_start_4 .. :try_end_4} :catch_5
    .catch Ljava/lang/IllegalArgumentException; {:try_start_4 .. :try_end_4} :catch_f
    .catch Ljava/util/NoSuchElementException; {:try_start_4 .. :try_end_4} :catch_4

    mul-double/2addr v0, v13

    double-to-long v0, v0

    cmp-long v10, v0, v17

    if-lez v10, :cond_8

    .line 46
    :try_start_5
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_5
    .catch Ljava/lang/InterruptedException; {:try_start_5 .. :try_end_5} :catch_3
    .catch Ljava/util/concurrent/CancellationException; {:try_start_5 .. :try_end_5} :catch_14
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_6
    .catch Ljava/lang/IllegalStateException; {:try_start_5 .. :try_end_5} :catch_5
    .catch Ljava/lang/IllegalArgumentException; {:try_start_5 .. :try_end_5} :catch_f
    .catch Ljava/util/NoSuchElementException; {:try_start_5 .. :try_end_5} :catch_4

    goto/16 :goto_9

    :catch_3
    move-exception v0

    .line 49
    :try_start_6
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    .line 51
    new-instance v1, Ljava/io/IOException;

    invoke-direct {v1, v12, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
    :try_end_6
    .catch Ljava/util/concurrent/CancellationException; {:try_start_6 .. :try_end_6} :catch_14
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_6
    .catch Ljava/lang/IllegalStateException; {:try_start_6 .. :try_end_6} :catch_5
    .catch Ljava/lang/IllegalArgumentException; {:try_start_6 .. :try_end_6} :catch_f
    .catch Ljava/util/NoSuchElementException; {:try_start_6 .. :try_end_6} :catch_4

    :catch_4
    move-exception v0

    move-object/from16 v11, v19

    goto :goto_8

    :catch_5
    move-exception v0

    move-object/from16 v11, v19

    goto :goto_4

    :catch_6
    move-exception v0

    move-object v10, v2

    move-object/from16 v20, v6

    move-object/from16 v11, v19

    goto :goto_6

    :cond_6
    :goto_3
    move-object/from16 v19, v11

    return-object v19

    :catch_7
    move-exception v0

    move v15, v10

    move-object/from16 v19, v11

    goto :goto_8

    :catch_8
    move-exception v0

    move v15, v10

    move-object/from16 v19, v11

    goto :goto_4

    :catch_9
    move-exception v0

    move v15, v10

    move-object/from16 v19, v11

    goto :goto_5

    :catch_a
    move-exception v0

    move-object/from16 v19, v11

    goto :goto_7

    :catch_b
    move-exception v0

    move-object/from16 v19, v11

    move-wide/from16 v17, v15

    move v15, v10

    :goto_4
    const/4 v1, 0x1

    goto/16 :goto_b

    :catch_c
    move-exception v0

    move-object/from16 v19, v11

    move-wide/from16 v17, v15

    move v15, v10

    :goto_5
    move-object v10, v2

    move-object/from16 v20, v6

    :goto_6
    move-object/from16 v19, v5

    goto/16 :goto_c

    :catch_d
    move-exception v0

    :goto_7
    move-wide/from16 v17, v15

    move v15, v10

    :goto_8
    if-ne v4, v9, :cond_7

    .line 52
    sget-object v1, Lcom/inmobi/media/cn;->a:Lkotlin/Lazy;

    new-instance v1, Lcom/inmobi/media/e8;

    invoke-direct {v1, v0}, Lcom/inmobi/media/e8;-><init>(Ljava/lang/Throwable;)V

    invoke-static {v1}, Lcom/inmobi/media/cn;->a(Lcom/inmobi/media/e8;)V

    goto/16 :goto_e

    .line 53
    :cond_7
    iget-wide v13, v3, Lcom/inmobi/media/z70;->b:J

    long-to-double v13, v13

    move-object v8, v0

    int-to-double v0, v4

    move-object/from16 v19, v11

    const-wide/high16 v10, 0x3ff0000000000000L    # 1.0

    .line 54
    invoke-static {v10, v11, v0, v1}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    mul-double/2addr v0, v13

    double-to-long v0, v0

    cmp-long v10, v0, v17

    if-lez v10, :cond_8

    .line 55
    :try_start_7
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_7
    .catch Ljava/lang/InterruptedException; {:try_start_7 .. :try_end_7} :catch_e

    goto :goto_9

    :catch_e
    move-exception v0

    .line 58
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    .line 60
    new-instance v1, Ljava/io/IOException;

    invoke-direct {v1, v12, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :cond_8
    :goto_9
    move-object v10, v2

    move-object/from16 v20, v6

    move-object v0, v8

    move-object/from16 v11, v19

    move-object/from16 v19, v5

    goto/16 :goto_d

    :catch_f
    move-exception v0

    .line 61
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_9

    goto :goto_a

    :cond_9
    move-object v6, v1

    :goto_a
    const/4 v1, 0x1

    .line 62
    invoke-static {v6, v7, v1}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v1

    if-eqz v1, :cond_a

    .line 63
    sget-object v1, Lcom/inmobi/media/cn;->a:Lkotlin/Lazy;

    new-instance v1, Lcom/inmobi/media/e8;

    invoke-direct {v1, v0}, Lcom/inmobi/media/e8;-><init>(Ljava/lang/Throwable;)V

    invoke-static {v1}, Lcom/inmobi/media/cn;->a(Lcom/inmobi/media/e8;)V

    .line 64
    new-instance v1, Ljava/io/IOException;

    invoke-direct {v1, v5, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 66
    :cond_a
    throw v0

    :catch_10
    move-exception v0

    move v1, v8

    move-wide/from16 v17, v15

    move v15, v10

    :goto_b
    if-ne v4, v9, :cond_b

    goto/16 :goto_e

    .line 67
    :cond_b
    iget-wide v13, v3, Lcom/inmobi/media/z70;->b:J

    long-to-double v13, v13

    move-object v10, v2

    int-to-double v1, v4

    move-object/from16 v19, v5

    move-object/from16 v20, v6

    const-wide/high16 v5, 0x3ff0000000000000L    # 1.0

    .line 68
    invoke-static {v5, v6, v1, v2}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v1

    mul-double/2addr v1, v13

    double-to-long v1, v1

    cmp-long v5, v1, v17

    if-lez v5, :cond_d

    .line 69
    :try_start_8
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_8
    .catch Ljava/lang/InterruptedException; {:try_start_8 .. :try_end_8} :catch_11

    goto :goto_d

    :catch_11
    move-exception v0

    .line 72
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    .line 74
    new-instance v1, Ljava/io/IOException;

    invoke-direct {v1, v12, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :catch_12
    move-exception v0

    move-object/from16 v19, v5

    move-object/from16 v20, v6

    move-wide/from16 v17, v15

    move v15, v10

    move-object v10, v2

    :goto_c
    if-ne v4, v9, :cond_c

    goto :goto_e

    .line 75
    :cond_c
    iget-wide v1, v3, Lcom/inmobi/media/z70;->b:J

    long-to-double v1, v1

    int-to-double v5, v4

    const-wide/high16 v13, 0x3ff0000000000000L    # 1.0

    .line 76
    invoke-static {v13, v14, v5, v6}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v5

    mul-double/2addr v5, v1

    double-to-long v1, v5

    cmp-long v5, v1, v17

    if-lez v5, :cond_d

    .line 77
    :try_start_9
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_9
    .catch Ljava/lang/InterruptedException; {:try_start_9 .. :try_end_9} :catch_13

    goto :goto_d

    :catch_13
    move-exception v0

    .line 80
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    .line 82
    new-instance v1, Ljava/io/IOException;

    invoke-direct {v1, v12, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :cond_d
    :goto_d
    add-int/lit8 v4, v4, 0x1

    move-object/from16 v1, p1

    move-object v2, v10

    move v10, v15

    move-object/from16 v5, v19

    move-object/from16 v6, v20

    const/4 v8, 0x1

    goto/16 :goto_2

    :catch_14
    move-exception v0

    .line 83
    throw v0

    :cond_e
    move-object v8, v0

    :goto_e
    const-string v1, "Retry policy exhausted"

    if-nez v0, :cond_10

    if-eqz v11, :cond_f

    return-object v11

    .line 138
    :cond_f
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 139
    :cond_10
    new-instance v2, Ljava/io/IOException;

    invoke-direct {v2, v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2
.end method
