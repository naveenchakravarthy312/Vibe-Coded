.class public final Lcom/inmobi/media/wo;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic a:Lcom/inmobi/media/cp;

.field public final synthetic b:Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerRequest;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/cp;Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerRequest;Lkotlin/coroutines/Continuation;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/wo;->a:Lcom/inmobi/media/cp;

    iput-object p2, p0, Lcom/inmobi/media/wo;->b:Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerRequest;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    .line 1
    new-instance p1, Lcom/inmobi/media/wo;

    iget-object v0, p0, Lcom/inmobi/media/wo;->a:Lcom/inmobi/media/cp;

    iget-object v1, p0, Lcom/inmobi/media/wo;->b:Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerRequest;

    invoke-direct {p1, v0, v1, p2}, Lcom/inmobi/media/wo;-><init>(Lcom/inmobi/media/cp;Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerRequest;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 1
    new-instance p1, Lcom/inmobi/media/wo;

    iget-object v0, p0, Lcom/inmobi/media/wo;->a:Lcom/inmobi/media/cp;

    iget-object v1, p0, Lcom/inmobi/media/wo;->b:Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerRequest;

    invoke-direct {p1, v0, v1, p2}, Lcom/inmobi/media/wo;-><init>(Lcom/inmobi/media/cp;Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerRequest;Lkotlin/coroutines/Continuation;)V

    .line 2
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/inmobi/media/wo;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 2
    iget-object p1, p0, Lcom/inmobi/media/wo;->a:Lcom/inmobi/media/cp;

    .line 3
    iget-object v1, p1, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    .line 4
    iget-object v3, p0, Lcom/inmobi/media/wo;->b:Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerRequest;

    .line 5
    iget-object p1, v1, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    const-string v2, "HtmlVideoPlayer"

    if-eqz p1, :cond_0

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v0, "loadVideoPlayer"

    invoke-virtual {p1, v2, v0}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 6
    :cond_0
    invoke-virtual {v1}, Lcom/inmobi/media/b70;->getAdConfig()Lcom/inmobi/media/core/config/models/AdConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/inmobi/media/core/config/models/AdConfig;->getHybridNative()Lcom/inmobi/media/core/config/models/AdConfig$HybridNativeConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/inmobi/media/core/config/models/AdConfig$HybridNativeConfig;->isEnabled()Z

    move-result p1

    const-string v4, "VideoCommandError"

    const-string v5, "command"

    const-string v6, "errorMsg"

    const-string v7, "createVideoPlayer"

    if-eqz p1, :cond_a

    .line 8
    invoke-virtual {v1}, Lcom/inmobi/media/b70;->getAdConfig()Lcom/inmobi/media/core/config/models/AdConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/inmobi/media/core/config/models/AdConfig;->getHybridNative()Lcom/inmobi/media/core/config/models/AdConfig$HybridNativeConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/inmobi/media/core/config/models/AdConfig$HybridNativeConfig;->getMaxSupportedPlayerVersion()Ljava/lang/String;

    move-result-object p1

    .line 9
    iget-object v8, v1, Lcom/inmobi/media/b70;->f0:Lcom/inmobi/media/l70;

    .line 10
    :try_start_0
    invoke-static {p1}, Lcom/inmobi/media/dk0;->a(Ljava/lang/String;)V
    :try_end_0
    .catch Lcom/inmobi/media/y10; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x1

    .line 11
    iput-boolean p1, v1, Lcom/inmobi/media/b70;->c1:Z

    .line 12
    iget-object v0, v1, Lcom/inmobi/media/b70;->b1:Lcom/inmobi/media/yj;

    if-nez v0, :cond_9

    .line 13
    new-instance v0, Lcom/inmobi/media/yj;

    .line 15
    invoke-virtual {v1}, Lcom/inmobi/media/b70;->getAdConfig()Lcom/inmobi/media/core/config/models/AdConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/inmobi/media/core/config/models/AdConfig;->getHybridNative()Lcom/inmobi/media/core/config/models/AdConfig$HybridNativeConfig;

    move-result-object v2

    .line 17
    iget-object v4, v1, Lcom/inmobi/media/b70;->d1:Lcom/inmobi/media/z60;

    .line 18
    iget-object v5, v1, Lcom/inmobi/media/b70;->f0:Lcom/inmobi/media/l70;

    .line 19
    iget-object v6, v1, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    .line 20
    invoke-direct/range {v0 .. v6}, Lcom/inmobi/media/yj;-><init>(Lcom/inmobi/media/b70;Lcom/inmobi/media/core/config/models/AdConfig$HybridNativeConfig;Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerRequest;Lcom/inmobi/media/z60;Lcom/inmobi/media/l70;Lcom/inmobi/media/am;)V

    iput-object v0, v1, Lcom/inmobi/media/b70;->b1:Lcom/inmobi/media/yj;

    .line 28
    new-instance v2, Lcom/inmobi/media/t60;

    invoke-direct {v2, v1}, Lcom/inmobi/media/t60;-><init>(Lcom/inmobi/media/b70;)V

    .line 29
    const-class v4, Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerRequest;

    invoke-static {v3, v4}, Lcom/inmobi/media/to;->a(Ljava/lang/Object;Ljava/lang/Class;)Lorg/json/JSONObject;

    move-result-object v4

    .line 30
    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 32
    new-array v5, p1, [Lcom/inmobi/media/vj;

    sget-object v8, Lcom/inmobi/media/vj;->a:Lcom/inmobi/media/vj;

    const/4 v9, 0x0

    aput-object v8, v5, v9

    .line 33
    sget-object v8, Lcom/inmobi/media/ej;->a:[Lcom/inmobi/media/ej;

    .line 35
    sget-object v8, Lcom/inmobi/media/vj;->b:Lcom/inmobi/media/vj;

    .line 36
    invoke-virtual {v0, v5, v7, v4, v8}, Lcom/inmobi/media/yj;->a([Lcom/inmobi/media/vj;Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/vj;)Z

    move-result v4

    if-nez v4, :cond_1

    move p1, v9

    goto/16 :goto_2

    :cond_1
    if-eqz v6, :cond_2

    .line 45
    check-cast v6, Lcom/inmobi/media/bm;

    const-string v4, "HybridVideoPlayerHandler"

    const-string v5, "load called with video files"

    invoke-virtual {v6, v4, v5}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 46
    :cond_2
    iput-object v2, v0, Lcom/inmobi/media/yj;->l:Lcom/inmobi/media/t60;

    .line 47
    iget-object v2, v0, Lcom/inmobi/media/yj;->f:Lkotlinx/coroutines/Job;

    const/4 v4, 0x0

    if-eqz v2, :cond_3

    goto :goto_0

    .line 50
    :cond_3
    iget-object v2, v0, Lcom/inmobi/media/yj;->j:Lcom/inmobi/media/qi;

    .line 51
    iget-object v2, v2, Lcom/inmobi/media/qi;->C:Lkotlinx/coroutines/flow/MutableSharedFlow;

    .line 52
    new-instance v5, Lcom/inmobi/media/wj;

    invoke-direct {v5, v0, v4}, Lcom/inmobi/media/wj;-><init>(Lcom/inmobi/media/yj;Lkotlin/coroutines/Continuation;)V

    invoke-static {v2, v5}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lkotlin/jvm/functions/Function2;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v2

    .line 56
    iget-object v5, v0, Lcom/inmobi/media/yj;->e:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {v2, v5}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    move-result-object v2

    .line 57
    iput-object v2, v0, Lcom/inmobi/media/yj;->f:Lkotlinx/coroutines/Job;

    .line 58
    :goto_0
    iget-object v0, v0, Lcom/inmobi/media/yj;->j:Lcom/inmobi/media/qi;

    .line 59
    iget-object v2, v0, Lcom/inmobi/media/qi;->h:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 60
    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v2

    if-eqz v2, :cond_4

    goto/16 :goto_2

    .line 61
    :cond_4
    new-instance v2, Lcom/inmobi/media/hj;

    iget-object v5, v0, Lcom/inmobi/media/qi;->a:Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerRequest;

    invoke-direct {v2, v5}, Lcom/inmobi/media/hj;-><init>(Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerRequest;)V

    invoke-virtual {v0, v2}, Lcom/inmobi/media/qi;->a(Lcom/inmobi/media/bi0;)V

    .line 62
    iget-object v2, v0, Lcom/inmobi/media/qi;->j:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v2, Lcom/inmobi/media/z10;

    .line 63
    sget-object v5, Lcom/inmobi/media/z10;->a:Lcom/inmobi/media/z10;

    if-ne v2, v5, :cond_7

    .line 64
    sget-object v2, Lcom/inmobi/media/z10;->b:Lcom/inmobi/media/z10;

    .line 65
    iget-object v5, v0, Lcom/inmobi/media/qi;->j:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v5, v2}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 66
    iget-object v2, v0, Lcom/inmobi/media/qi;->q:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 67
    iget-object v2, v0, Lcom/inmobi/media/qi;->q:Ljava/util/List;

    iget-object v5, v0, Lcom/inmobi/media/qi;->a:Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerRequest;

    invoke-virtual {v5}, Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerRequest;->getVideoFiles()Ljava/util/List;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 68
    iget-object v2, v0, Lcom/inmobi/media/qi;->q:Ljava/util/List;

    .line 69
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 210
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/inmobi/media/videoPlayer/model/HtmlVideoFile;

    .line 211
    invoke-virtual {v6}, Lcom/inmobi/media/videoPlayer/model/HtmlVideoFile;->getUrl()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 212
    :cond_5
    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_6

    .line 213
    new-instance v2, Lcom/inmobi/media/gj;

    sget-object v4, Lcom/inmobi/media/lj0;->e:Lcom/inmobi/media/lj0;

    invoke-direct {v2, v4}, Lcom/inmobi/media/gj;-><init>(Lcom/inmobi/media/lj0;)V

    invoke-virtual {v0, v2}, Lcom/inmobi/media/qi;->a(Lcom/inmobi/media/ij;)V

    goto :goto_2

    :cond_6
    move-object v2, v5

    .line 216
    iget-object v5, v0, Lcom/inmobi/media/qi;->c:Lkotlinx/coroutines/CoroutineScope;

    new-instance v8, Lcom/inmobi/media/fi;

    invoke-direct {v8, v0, v2, v4}, Lcom/inmobi/media/fi;-><init>(Lcom/inmobi/media/qi;Ljava/util/ArrayList;Lkotlin/coroutines/Continuation;)V

    const/4 v9, 0x3

    const/4 v10, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v5 .. v10}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v2

    iput-object v2, v0, Lcom/inmobi/media/qi;->t:Lkotlinx/coroutines/Job;

    goto :goto_2

    .line 217
    :cond_7
    new-instance v2, Lcom/inmobi/media/gj;

    sget-object v4, Lcom/inmobi/media/lj0;->f:Lcom/inmobi/media/lj0;

    invoke-direct {v2, v4}, Lcom/inmobi/media/gj;-><init>(Lcom/inmobi/media/lj0;)V

    invoke-virtual {v0, v2}, Lcom/inmobi/media/qi;->a(Lcom/inmobi/media/ij;)V

    .line 218
    :goto_2
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    .line 238
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8

    .line 240
    sget-object p1, Lcom/inmobi/media/sj;->g:Lcom/inmobi/media/sj;

    .line 241
    const-class v0, Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerRequest;

    invoke-static {v3, v0}, Lcom/inmobi/media/to;->a(Ljava/lang/Object;Ljava/lang/Class;)Lorg/json/JSONObject;

    move-result-object v0

    .line 242
    invoke-virtual {v1, p1, v0}, Lcom/inmobi/media/b70;->a(Lcom/inmobi/media/sj;Ljava/lang/Object;)V

    .line 249
    :cond_8
    invoke-virtual {v1}, Lcom/inmobi/media/b70;->getViewableAd()Lcom/inmobi/media/ql0;

    goto :goto_3

    .line 251
    :cond_9
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    .line 252
    const-string v0, "Hybrid video player is already created."

    invoke-virtual {p1, v6, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 253
    sget-object v0, Lcom/inmobi/media/ej;->a:[Lcom/inmobi/media/ej;

    invoke-virtual {p1, v5, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 255
    sget-object v0, Lcom/inmobi/media/sj;->b:Lcom/inmobi/media/sj;

    invoke-virtual {v1, p1, v4}, Lcom/inmobi/media/b70;->a(Lorg/json/JSONObject;Ljava/lang/String;)V

    goto :goto_3

    :catch_0
    move-exception v0

    move-object p1, v0

    if-eqz v8, :cond_a

    .line 256
    iget p1, p1, Lcom/inmobi/media/y10;->a:I

    .line 257
    invoke-virtual {v8, p1}, Lcom/inmobi/media/l70;->a(I)V

    .line 258
    :cond_a
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    .line 259
    const-string v0, "Hybrid video is not supported on this device."

    invoke-virtual {p1, v6, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 260
    sget-object v0, Lcom/inmobi/media/ej;->a:[Lcom/inmobi/media/ej;

    invoke-virtual {p1, v5, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 262
    sget-object v0, Lcom/inmobi/media/sj;->b:Lcom/inmobi/media/sj;

    invoke-virtual {v1, p1, v4}, Lcom/inmobi/media/b70;->a(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 263
    iget-object p1, v1, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz p1, :cond_b

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v0, "Cannot play hybrid video"

    invoke-virtual {p1, v2, v0}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 264
    :cond_b
    :goto_3
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
