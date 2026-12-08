.class public final Lcom/inmobi/media/ia0;
.super Lcom/inmobi/media/c7;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final b:Lkotlinx/coroutines/CoroutineScope;

.field public final c:Lcom/inmobi/media/ja0;

.field public final d:Lkotlinx/coroutines/flow/MutableSharedFlow;

.field public final e:Lcom/inmobi/media/am;

.field public final f:Ljava/lang/String;

.field public final g:Lcom/inmobi/media/oa0;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lcom/inmobi/media/ja0;Lkotlinx/coroutines/flow/MutableSharedFlow;Lcom/inmobi/media/am;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0, p1}, Lcom/inmobi/media/c7;-><init>(Landroid/content/Context;)V

    .line 2
    iput-object p2, p0, Lcom/inmobi/media/ia0;->b:Lkotlinx/coroutines/CoroutineScope;

    .line 3
    iput-object p3, p0, Lcom/inmobi/media/ia0;->c:Lcom/inmobi/media/ja0;

    .line 4
    iput-object p4, p0, Lcom/inmobi/media/ia0;->d:Lkotlinx/coroutines/flow/MutableSharedFlow;

    .line 5
    iput-object p5, p0, Lcom/inmobi/media/ia0;->e:Lcom/inmobi/media/am;

    .line 6
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 7
    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "Static-Image-"

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/inmobi/media/ia0;->f:Ljava/lang/String;

    .line 8
    new-instance p2, Lcom/inmobi/media/oa0;

    invoke-direct {p2, p1}, Lcom/inmobi/media/oa0;-><init>(Landroid/content/Context;)V

    .line 9
    iput-object p2, p0, Lcom/inmobi/media/ia0;->g:Lcom/inmobi/media/oa0;

    return-void
.end method

.method public static final a(Lcom/inmobi/media/ia0;Lcom/inmobi/media/ads/network/inmobiJson/model/Image;Landroid/view/View;)V
    .locals 8

    .line 306
    iget-object p2, p0, Lcom/inmobi/media/ia0;->e:Lcom/inmobi/media/am;

    if-eqz p2, :cond_0

    check-cast p2, Lcom/inmobi/media/bm;

    const-string v0, "StaticExperienceManager"

    const-string v1, "Static Click Event"

    invoke-virtual {p2, v0, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 307
    :cond_0
    iget-object v2, p0, Lcom/inmobi/media/ia0;->b:Lkotlinx/coroutines/CoroutineScope;

    new-instance v5, Lcom/inmobi/media/ha0;

    const/4 p2, 0x0

    invoke-direct {v5, p1, p0, p2}, Lcom/inmobi/media/ha0;-><init>(Lcom/inmobi/media/ads/network/inmobiJson/model/Image;Lcom/inmobi/media/ia0;Lkotlin/coroutines/Continuation;)V

    const/4 v6, 0x3

    const/4 v7, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method


# virtual methods
.method public final a(Landroid/widget/FrameLayout;Lcom/inmobi/media/ws;)Ljava/lang/Object;
    .locals 3

    .line 261
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v0

    new-instance v1, Lcom/inmobi/media/ca0;

    const/4 v2, 0x0

    invoke-direct {v1, p0, p1, v2}, Lcom/inmobi/media/ca0;-><init>(Lcom/inmobi/media/ia0;Landroid/widget/FrameLayout;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v1, p2}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p2

    if-ne p1, p2, :cond_0

    return-object p1

    :cond_0
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final a(Ljava/util/List;Landroid/widget/ImageView;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;
    .locals 13

    move-object/from16 v0, p3

    instance-of v1, v0, Lcom/inmobi/media/ea0;

    if-eqz v1, :cond_0

    move-object v1, v0

    check-cast v1, Lcom/inmobi/media/ea0;

    iget v3, v1, Lcom/inmobi/media/ea0;->f:I

    const/high16 v4, -0x80000000

    and-int v5, v3, v4

    if-eqz v5, :cond_0

    sub-int/2addr v3, v4

    iput v3, v1, Lcom/inmobi/media/ea0;->f:I

    goto :goto_0

    :cond_0
    new-instance v1, Lcom/inmobi/media/ea0;

    invoke-direct {v1, p0, v0}, Lcom/inmobi/media/ea0;-><init>(Lcom/inmobi/media/ia0;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)V

    :goto_0
    move-object v7, v1

    iget-object v0, v7, Lcom/inmobi/media/ea0;->d:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v8

    .line 266
    iget v1, v7, Lcom/inmobi/media/ea0;->f:I

    const/4 v9, 0x2

    const/4 v3, 0x1

    const/4 v10, 0x0

    if-eqz v1, :cond_3

    if-eq v1, v3, :cond_2

    if-ne v1, v9, :cond_1

    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_3

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget-object v1, v7, Lcom/inmobi/media/ea0;->c:Lkotlin/jvm/internal/Ref$BooleanRef;

    iget-object v3, v7, Lcom/inmobi/media/ea0;->b:Landroid/widget/ImageView;

    iget-object v4, v7, Lcom/inmobi/media/ea0;->a:Ljava/util/List;

    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v12, v3

    move-object v3, v1

    move-object v1, v4

    move-object v4, v12

    goto :goto_1

    :cond_3
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 267
    iget-object v0, p0, Lcom/inmobi/media/ia0;->e:Lcom/inmobi/media/am;

    if-eqz v0, :cond_4

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "loadImagesIntoImageView - attempting to load "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " images"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v4, "StaticExperienceManager"

    invoke-virtual {v0, v4, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 268
    :cond_4
    new-instance v1, Lkotlin/jvm/internal/Ref$BooleanRef;

    invoke-direct {v1}, Lkotlin/jvm/internal/Ref$BooleanRef;-><init>()V

    .line 269
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v0

    new-instance v4, Lcom/inmobi/media/ga0;

    invoke-direct {v4, p0, v10}, Lcom/inmobi/media/ga0;-><init>(Lcom/inmobi/media/ia0;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v7, Lcom/inmobi/media/ea0;->a:Ljava/util/List;

    iput-object p2, v7, Lcom/inmobi/media/ea0;->b:Landroid/widget/ImageView;

    iput-object v1, v7, Lcom/inmobi/media/ea0;->c:Lkotlin/jvm/internal/Ref$BooleanRef;

    iput v3, v7, Lcom/inmobi/media/ea0;->f:I

    invoke-static {v0, v4, v7}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v8, :cond_5

    goto :goto_2

    :cond_5
    move-object v4, p2

    move-object v3, v1

    move-object v1, p1

    .line 270
    :goto_1
    move-object v5, v0

    check-cast v5, Landroid/graphics/Bitmap$Config;

    .line 275
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v11

    new-instance v0, Lcom/inmobi/media/fa0;

    const/4 v6, 0x0

    move-object v2, p0

    invoke-direct/range {v0 .. v6}, Lcom/inmobi/media/fa0;-><init>(Ljava/util/List;Lcom/inmobi/media/ia0;Lkotlin/jvm/internal/Ref$BooleanRef;Landroid/widget/ImageView;Landroid/graphics/Bitmap$Config;Lkotlin/coroutines/Continuation;)V

    iput-object v10, v7, Lcom/inmobi/media/ea0;->a:Ljava/util/List;

    iput-object v10, v7, Lcom/inmobi/media/ea0;->b:Landroid/widget/ImageView;

    iput-object v10, v7, Lcom/inmobi/media/ea0;->c:Lkotlin/jvm/internal/Ref$BooleanRef;

    iput v9, v7, Lcom/inmobi/media/ea0;->f:I

    invoke-static {v11, v0, v7}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v8, :cond_6

    :goto_2
    return-object v8

    .line 304
    :cond_6
    :goto_3
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final a(Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;
    .locals 9

    instance-of v0, p1, Lcom/inmobi/media/da0;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lcom/inmobi/media/da0;

    iget v1, v0, Lcom/inmobi/media/da0;->c:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/inmobi/media/da0;->c:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/inmobi/media/da0;

    invoke-direct {v0, p0, p1}, Lcom/inmobi/media/da0;-><init>(Lcom/inmobi/media/ia0;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)V

    :goto_0
    iget-object p1, v0, Lcom/inmobi/media/da0;->a:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 2
    iget v2, v0, Lcom/inmobi/media/da0;->c:I

    const-string v3, "StaticExperienceManager"

    const/4 v4, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v4, :cond_1

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_5

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 4
    iget-object p1, p0, Lcom/inmobi/media/ia0;->e:Lcom/inmobi/media/am;

    if-eqz p1, :cond_3

    iget-object v2, p0, Lcom/inmobi/media/ia0;->c:Lcom/inmobi/media/ja0;

    .line 5
    iget-object v2, v2, Lcom/inmobi/media/ja0;->a:Ljava/util/List;

    .line 6
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "load Called - imageAssets count: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast p1, Lcom/inmobi/media/bm;

    invoke-virtual {p1, v3, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 7
    :cond_3
    iget-object p1, p0, Lcom/inmobi/media/ia0;->c:Lcom/inmobi/media/ja0;

    .line 8
    iget-object p1, p1, Lcom/inmobi/media/ja0;->b:Lcom/inmobi/media/pa0;

    .line 9
    iget-object p1, p1, Lcom/inmobi/media/pa0;->a:Lcom/inmobi/media/n0;

    .line 10
    invoke-static {p1}, Lcom/inmobi/media/se0;->a(Lcom/inmobi/media/n0;)Ljava/util/Map;

    move-result-object p1

    .line 11
    const-string v2, "MainImageLoadStarted"

    invoke-static {v2, p1}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    .line 12
    iget-object p1, p0, Lcom/inmobi/media/ia0;->c:Lcom/inmobi/media/ja0;

    .line 13
    iget-object p1, p1, Lcom/inmobi/media/ja0;->a:Ljava/util/List;

    .line 14
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 87
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 88
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_4
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Lcom/inmobi/media/ads/network/inmobiJson/model/Image;

    .line 89
    invoke-virtual {v6}, Lcom/inmobi/media/ads/network/inmobiJson/model/Image;->getUrl()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Landroid/webkit/URLUtil;->isHttpUrl(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_5

    invoke-virtual {v6}, Lcom/inmobi/media/ads/network/inmobiJson/model/Image;->getUrl()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Landroid/webkit/URLUtil;->isHttpsUrl(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_4

    .line 143
    :cond_5
    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 144
    :cond_6
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_8

    .line 145
    iget-object p1, p0, Lcom/inmobi/media/ia0;->e:Lcom/inmobi/media/am;

    if-eqz p1, :cond_7

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v0, "Sanitized Images Empty - no valid images to load"

    invoke-virtual {p1, v3, v0}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 146
    :cond_7
    iget-object p1, p0, Lcom/inmobi/media/ia0;->c:Lcom/inmobi/media/ja0;

    .line 147
    iget-object p1, p1, Lcom/inmobi/media/ja0;->b:Lcom/inmobi/media/pa0;

    .line 148
    iget-object p1, p1, Lcom/inmobi/media/pa0;->a:Lcom/inmobi/media/n0;

    invoke-static {p1}, Lcom/inmobi/media/se0;->a(Lcom/inmobi/media/n0;)Ljava/util/Map;

    move-result-object p1

    .line 149
    invoke-static {p1}, Lkotlin/collections/MapsKt;->toMutableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p1

    const/16 v0, 0x92f

    .line 150
    invoke-static {v0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v0

    const-string v1, "errorCode"

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 151
    const-string v0, "MainImageLoadFailure"

    invoke-static {v0, p1}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    .line 152
    new-instance p1, Lcom/inmobi/media/ps;

    invoke-direct {p1}, Lcom/inmobi/media/ps;-><init>()V

    throw p1

    .line 153
    :cond_8
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-gt p1, v4, :cond_9

    goto/16 :goto_4

    .line 154
    :cond_9
    invoke-static {}, Lcom/inmobi/media/xd;->a()I

    move-result p1

    .line 155
    sget-object v5, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    const/4 v6, 0x2

    if-nez v5, :cond_a

    .line 156
    sget-object v5, Lcom/inmobi/media/fy;->a:Lcom/inmobi/media/fy;

    goto/16 :goto_3

    .line 160
    :cond_a
    :try_start_0
    const-string v7, "connectivity"

    invoke-virtual {v5, v7}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v7, Landroid/net/ConnectivityManager;

    .line 161
    invoke-virtual {v7}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v7

    if-eqz v7, :cond_13

    .line 163
    invoke-virtual {v7}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v8

    if-nez v8, :cond_b

    goto/16 :goto_2

    .line 167
    :cond_b
    invoke-virtual {v7}, Landroid/net/NetworkInfo;->getType()I

    move-result v7

    if-eqz v7, :cond_f

    if-eq v7, v4, :cond_c

    .line 176
    sget-object v5, Lcom/inmobi/media/fy;->b:Lcom/inmobi/media/fy;

    goto/16 :goto_3

    .line 177
    :cond_c
    invoke-virtual {v5}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    const-string v7, "wifi"

    invoke-virtual {v5, v7}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v5, Landroid/net/wifi/WifiManager;

    .line 178
    invoke-virtual {v5}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v5

    invoke-virtual {v5}, Landroid/net/wifi/WifiInfo;->getLinkSpeed()I

    move-result v5

    const/16 v7, 0xa

    if-lt v5, v7, :cond_d

    .line 181
    sget-object v5, Lcom/inmobi/media/fy;->d:Lcom/inmobi/media/fy;

    goto :goto_3

    :cond_d
    if-lt v5, v6, :cond_e

    .line 182
    sget-object v5, Lcom/inmobi/media/fy;->c:Lcom/inmobi/media/fy;

    goto :goto_3

    .line 183
    :cond_e
    sget-object v5, Lcom/inmobi/media/fy;->b:Lcom/inmobi/media/fy;

    goto :goto_3

    .line 184
    :cond_f
    const-string v7, "android.permission.READ_PHONE_STATE"

    invoke-static {v5, v7}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v7

    if-nez v7, :cond_12

    .line 185
    const-string v7, "phone"

    invoke-virtual {v5, v7}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v5, Landroid/telephony/TelephonyManager;

    .line 186
    invoke-virtual {v5}, Landroid/telephony/TelephonyManager;->getNetworkType()I

    move-result v5

    if-eq v5, v4, :cond_11

    if-eq v5, v6, :cond_11

    const/4 v7, 0x4

    if-eq v5, v7, :cond_11

    const/4 v7, 0x7

    if-eq v5, v7, :cond_11

    const/16 v7, 0xb

    if-eq v5, v7, :cond_11

    const/16 v7, 0x10

    if-eq v5, v7, :cond_11

    const/16 v7, 0x12

    if-eq v5, v7, :cond_10

    const/16 v7, 0x14

    if-eq v5, v7, :cond_10

    .line 197
    sget-object v5, Lcom/inmobi/media/fy;->c:Lcom/inmobi/media/fy;

    goto :goto_3

    .line 198
    :cond_10
    sget-object v5, Lcom/inmobi/media/fy;->d:Lcom/inmobi/media/fy;

    goto :goto_3

    .line 205
    :cond_11
    sget-object v5, Lcom/inmobi/media/fy;->b:Lcom/inmobi/media/fy;

    goto :goto_3

    .line 206
    :cond_12
    sget-object v5, Lcom/inmobi/media/fy;->a:Lcom/inmobi/media/fy;

    goto :goto_3

    .line 207
    :cond_13
    :goto_2
    sget-object v5, Lcom/inmobi/media/fy;->a:Lcom/inmobi/media/fy;
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    .line 222
    :catch_0
    sget-object v5, Lcom/inmobi/media/fy;->a:Lcom/inmobi/media/fy;

    .line 223
    :goto_3
    invoke-virtual {v5}, Ljava/lang/Enum;->ordinal()I

    move-result v5

    if-eq v5, v6, :cond_16

    const/4 v6, 0x3

    if-eq v5, v6, :cond_14

    .line 248
    new-instance p1, Lcom/inmobi/media/ma0;

    invoke-direct {p1}, Lcom/inmobi/media/ma0;-><init>()V

    invoke-static {v2, p1}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v2

    goto :goto_4

    :cond_14
    const/16 v5, 0x2d0

    if-le p1, v5, :cond_15

    .line 249
    new-instance p1, Lcom/inmobi/media/na0;

    invoke-direct {p1}, Lcom/inmobi/media/na0;-><init>()V

    invoke-static {v2, p1}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v2

    goto :goto_4

    .line 250
    :cond_15
    new-instance v5, Lcom/inmobi/media/ka0;

    invoke-direct {v5, p1}, Lcom/inmobi/media/ka0;-><init>(I)V

    invoke-static {v2, v5}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v2

    goto :goto_4

    .line 251
    :cond_16
    new-instance v5, Lcom/inmobi/media/la0;

    invoke-direct {v5, p1}, Lcom/inmobi/media/la0;-><init>(I)V

    invoke-static {v2, v5}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v2

    .line 252
    :goto_4
    iget-object p1, p0, Lcom/inmobi/media/ia0;->g:Lcom/inmobi/media/oa0;

    iput v4, v0, Lcom/inmobi/media/da0;->c:I

    invoke-virtual {p0, v2, p1, v0}, Lcom/inmobi/media/ia0;->a(Ljava/util/List;Landroid/widget/ImageView;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_17

    return-object v1

    .line 254
    :cond_17
    :goto_5
    iget-object p1, p0, Lcom/inmobi/media/ia0;->e:Lcom/inmobi/media/am;

    if-eqz p1, :cond_18

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v0, "Static Load Success"

    invoke-virtual {p1, v3, v0}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 255
    :cond_18
    iget-object p1, p0, Lcom/inmobi/media/ia0;->c:Lcom/inmobi/media/ja0;

    .line 256
    iget-object p1, p1, Lcom/inmobi/media/ja0;->b:Lcom/inmobi/media/pa0;

    .line 257
    iget-object p1, p1, Lcom/inmobi/media/pa0;->a:Lcom/inmobi/media/n0;

    .line 258
    invoke-static {p1}, Lcom/inmobi/media/se0;->a(Lcom/inmobi/media/n0;)Ljava/util/Map;

    move-result-object p1

    .line 259
    const-string v0, "MainImageLoadSuccess"

    invoke-static {v0, p1}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    .line 260
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final a()V
    .locals 2

    .line 262
    iget-object v0, p0, Lcom/inmobi/media/ia0;->g:Lcom/inmobi/media/oa0;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v1, v0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_0

    check-cast v0, Landroid/view/ViewGroup;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 263
    :cond_1
    sget-object v0, Lcom/inmobi/media/k00;->a:Lcom/squareup/picasso/Picasso;

    .line 264
    iget-object v0, p0, Lcom/inmobi/media/c7;->a:Landroid/content/Context;

    .line 265
    invoke-static {v0}, Lcom/inmobi/media/k00;->b(Landroid/content/Context;)Lcom/squareup/picasso/Picasso;

    move-result-object v0

    iget-object v1, p0, Lcom/inmobi/media/ia0;->f:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/squareup/picasso/Picasso;->cancelTag(Ljava/lang/Object;)V

    return-void
.end method

.method public final a(Landroid/widget/ImageView;Lcom/inmobi/media/ads/network/inmobiJson/model/Image;)V
    .locals 1

    .line 305
    new-instance v0, Lcom/inmobi/media/ia0$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p2}, Lcom/inmobi/media/ia0$$ExternalSyntheticLambda0;-><init>(Lcom/inmobi/media/ia0;Lcom/inmobi/media/ads/network/inmobiJson/model/Image;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public final a(Lkotlinx/coroutines/flow/MutableStateFlow;)V
    .locals 0

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void
.end method

.method public final b()V
    .locals 0

    return-void
.end method
