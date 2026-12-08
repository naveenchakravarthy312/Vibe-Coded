.class public final Lcom/inmobi/media/wj;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public synthetic a:Ljava/lang/Object;

.field public final synthetic b:Lcom/inmobi/media/yj;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/yj;Lkotlin/coroutines/Continuation;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/wj;->b:Lcom/inmobi/media/yj;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    .line 1
    new-instance v0, Lcom/inmobi/media/wj;

    iget-object v1, p0, Lcom/inmobi/media/wj;->b:Lcom/inmobi/media/yj;

    invoke-direct {v0, v1, p2}, Lcom/inmobi/media/wj;-><init>(Lcom/inmobi/media/yj;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/inmobi/media/wj;->a:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    check-cast p1, Lcom/inmobi/media/bi0;

    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 1
    new-instance v0, Lcom/inmobi/media/wj;

    iget-object v1, p0, Lcom/inmobi/media/wj;->b:Lcom/inmobi/media/yj;

    invoke-direct {v0, v1, p2}, Lcom/inmobi/media/wj;-><init>(Lcom/inmobi/media/yj;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/inmobi/media/wj;->a:Ljava/lang/Object;

    .line 2
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, p1}, Lcom/inmobi/media/wj;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/inmobi/media/wj;->a:Ljava/lang/Object;

    check-cast p1, Lcom/inmobi/media/bi0;

    .line 2
    iget-object v0, p0, Lcom/inmobi/media/wj;->b:Lcom/inmobi/media/yj;

    .line 3
    invoke-virtual {v0, p1}, Lcom/inmobi/media/yj;->a(Lcom/inmobi/media/bi0;)V

    .line 4
    iget-object v0, p0, Lcom/inmobi/media/wj;->b:Lcom/inmobi/media/yj;

    .line 5
    iget-object v0, v0, Lcom/inmobi/media/yj;->b:Lcom/inmobi/media/l70;

    if-eqz v0, :cond_8

    .line 6
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 267
    instance-of v1, p1, Lcom/inmobi/media/hj;

    const-string v2, "videoUrls"

    const-string v3, "payload"

    if-eqz v1, :cond_0

    check-cast p1, Lcom/inmobi/media/hj;

    .line 268
    iget-object p1, p1, Lcom/inmobi/media/hj;->a:Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerRequest;

    .line 269
    invoke-virtual {v0}, Lcom/inmobi/media/l70;->a()Ljava/util/Map;

    move-result-object v0

    .line 270
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 271
    invoke-virtual {p1}, Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerRequest;->getVideoFiles()Ljava/util/List;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 272
    invoke-virtual {p1}, Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerRequest;->getConfig()Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerConfig;->getAutoplay()Z

    move-result v2

    const-string v4, "autoplay"

    invoke-virtual {v1, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 273
    invoke-virtual {p1}, Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerRequest;->getConfig()Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerConfig;->getMuted()Z

    move-result p1

    const-string v2, "muted"

    invoke-virtual {v1, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 275
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v3, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 276
    const-string p1, "VideoLoadStarted"

    invoke-static {p1, v0}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    goto/16 :goto_1

    .line 277
    :cond_0
    instance-of v1, p1, Lcom/inmobi/media/kj;

    if-eqz v1, :cond_2

    check-cast p1, Lcom/inmobi/media/kj;

    .line 278
    invoke-virtual {v0}, Lcom/inmobi/media/l70;->a()Ljava/util/Map;

    move-result-object v0

    .line 280
    iget-object v1, p1, Lcom/inmobi/media/kj;->a:Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlaybackState;

    .line 281
    invoke-virtual {v1}, Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlaybackState;->getLatency()Ljava/lang/Long;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    goto :goto_0

    :cond_1
    const-wide/16 v1, -0x1

    :goto_0
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "latency"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 282
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 283
    iget-object v2, p1, Lcom/inmobi/media/kj;->a:Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlaybackState;

    .line 284
    invoke-virtual {v2}, Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlaybackState;->getVideoUrl()Ljava/lang/String;

    move-result-object v2

    const-string v4, "videoUrl"

    invoke-virtual {v1, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 285
    iget p1, p1, Lcom/inmobi/media/kj;->b:I

    .line 286
    const-string v2, "cacheProgress"

    invoke-virtual {v1, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 288
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v3, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 289
    const-string p1, "VideoLoadSuccess"

    invoke-static {p1, v0}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    goto/16 :goto_1

    .line 290
    :cond_2
    instance-of v1, p1, Lcom/inmobi/media/vk0;

    if-eqz v1, :cond_3

    .line 291
    invoke-virtual {v0}, Lcom/inmobi/media/l70;->a()Ljava/util/Map;

    move-result-object p1

    .line 292
    const-string v0, "VideoStart"

    invoke-static {v0, p1}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    goto :goto_1

    .line 293
    :cond_3
    instance-of v1, p1, Lcom/inmobi/media/hj0;

    if-eqz v1, :cond_4

    .line 294
    invoke-virtual {v0}, Lcom/inmobi/media/l70;->a()Ljava/util/Map;

    move-result-object p1

    .line 295
    const-string v0, "VideoFirstQuartile"

    invoke-static {v0, p1}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    goto :goto_1

    .line 296
    :cond_4
    instance-of v1, p1, Lcom/inmobi/media/tk0;

    if-eqz v1, :cond_5

    .line 297
    invoke-virtual {v0}, Lcom/inmobi/media/l70;->a()Ljava/util/Map;

    move-result-object p1

    .line 298
    const-string v0, "VideoSecondQuartile"

    invoke-static {v0, p1}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    goto :goto_1

    .line 299
    :cond_5
    instance-of v1, p1, Lcom/inmobi/media/cl0;

    if-eqz v1, :cond_6

    .line 300
    invoke-virtual {v0}, Lcom/inmobi/media/l70;->a()Ljava/util/Map;

    move-result-object p1

    .line 301
    const-string v0, "VideoThirdQuartile"

    invoke-static {v0, p1}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    goto :goto_1

    .line 302
    :cond_6
    instance-of v1, p1, Lcom/inmobi/media/zh0;

    if-eqz v1, :cond_7

    .line 303
    invoke-virtual {v0}, Lcom/inmobi/media/l70;->a()Ljava/util/Map;

    move-result-object p1

    .line 304
    const-string v0, "VideoComplete"

    invoke-static {v0, p1}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    goto :goto_1

    .line 305
    :cond_7
    instance-of v1, p1, Lcom/inmobi/media/fj;

    if-eqz v1, :cond_8

    .line 306
    check-cast p1, Lcom/inmobi/media/fj;

    .line 307
    invoke-virtual {v0}, Lcom/inmobi/media/l70;->a()Ljava/util/Map;

    move-result-object v0

    .line 308
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 309
    iget-object v4, p1, Lcom/inmobi/media/fj;->a:Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerRequest;

    .line 310
    invoke-virtual {v4}, Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerRequest;->getVideoFiles()Ljava/util/List;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 313
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 314
    iget-short p1, p1, Lcom/inmobi/media/fj;->b:S

    .line 315
    invoke-static {p1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object p1

    const-string v1, "errorCode"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 316
    const-string p1, "VideoLoadFailure"

    invoke-static {p1, v0}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    .line 317
    :cond_8
    :goto_1
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
