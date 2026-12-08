.class public final Lcom/inmobi/media/bp;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic a:Lcom/inmobi/media/cp;

.field public final synthetic b:Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;

.field public final synthetic c:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/cp;Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/bp;->a:Lcom/inmobi/media/cp;

    iput-object p2, p0, Lcom/inmobi/media/bp;->b:Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;

    iput-object p3, p0, Lcom/inmobi/media/bp;->c:Ljava/lang/String;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 3

    .line 1
    new-instance p1, Lcom/inmobi/media/bp;

    iget-object v0, p0, Lcom/inmobi/media/bp;->a:Lcom/inmobi/media/cp;

    iget-object v1, p0, Lcom/inmobi/media/bp;->b:Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;

    iget-object v2, p0, Lcom/inmobi/media/bp;->c:Ljava/lang/String;

    invoke-direct {p1, v0, v1, v2, p2}, Lcom/inmobi/media/bp;-><init>(Lcom/inmobi/media/cp;Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 1
    invoke-virtual {p0, p1, p2}, Lcom/inmobi/media/bp;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/inmobi/media/bp;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/inmobi/media/bp;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 2
    iget-object p1, p0, Lcom/inmobi/media/bp;->a:Lcom/inmobi/media/cp;

    .line 3
    iget-object p1, p1, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    .line 4
    iget-object v0, p0, Lcom/inmobi/media/bp;->b:Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;

    .line 5
    iget-object v5, p0, Lcom/inmobi/media/bp;->c:Ljava/lang/String;

    .line 6
    iget-object v6, p1, Lcom/inmobi/media/b70;->b1:Lcom/inmobi/media/yj;

    if-eqz v6, :cond_1

    const/4 v1, 0x4

    .line 7
    new-array v7, v1, [Lcom/inmobi/media/vj;

    sget-object v1, Lcom/inmobi/media/vj;->c:Lcom/inmobi/media/vj;

    const/4 v2, 0x0

    aput-object v1, v7, v2

    sget-object v1, Lcom/inmobi/media/vj;->e:Lcom/inmobi/media/vj;

    const/4 v2, 0x1

    aput-object v1, v7, v2

    sget-object v1, Lcom/inmobi/media/vj;->f:Lcom/inmobi/media/vj;

    const/4 v2, 0x2

    aput-object v1, v7, v2

    sget-object v1, Lcom/inmobi/media/vj;->g:Lcom/inmobi/media/vj;

    const/4 v2, 0x3

    aput-object v1, v7, v2

    .line 8
    sget-object v1, Lcom/inmobi/media/ej;->a:[Lcom/inmobi/media/ej;

    const/4 v10, 0x0

    const/16 v11, 0x8

    .line 9
    const-string v8, "updateVideoPlayerPosition"

    const-string v9, "updateVideoPosition"

    invoke-static/range {v6 .. v11}, Lcom/inmobi/media/yj;->a(Lcom/inmobi/media/yj;[Lcom/inmobi/media/vj;Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/vj;I)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 20
    :cond_0
    iget-object v1, v6, Lcom/inmobi/media/yj;->j:Lcom/inmobi/media/qi;

    invoke-virtual {v1, v0}, Lcom/inmobi/media/qi;->a(Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;)V

    .line 21
    sget-object v0, Lcom/inmobi/media/sj;->h:Lcom/inmobi/media/sj;

    invoke-virtual {p1, v0, v5}, Lcom/inmobi/media/b70;->a(Lcom/inmobi/media/sj;Ljava/lang/Object;)V

    goto :goto_0

    .line 26
    :cond_1
    sget-object v0, Lcom/inmobi/media/ej;->a:[Lcom/inmobi/media/ej;

    .line 27
    new-instance v1, Lcom/inmobi/media/ads/common/models/HtmlVideoCommandError;

    const/4 v6, 0x1

    const/4 v7, 0x0

    const/4 v2, 0x0

    const-string v3, "Invalid command for Hybrid Video Player."

    const-string v4, "updateVideoPlayerPosition"

    invoke-direct/range {v1 .. v7}, Lcom/inmobi/media/ads/common/models/HtmlVideoCommandError;-><init>(Ljava/lang/Short;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 28
    const-class v0, Lcom/inmobi/media/ads/common/models/HtmlVideoCommandError;

    invoke-static {v1, v0}, Lcom/inmobi/media/to;->a(Ljava/lang/Object;Ljava/lang/Class;)Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_2

    .line 29
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 30
    :cond_2
    sget-object v1, Lcom/inmobi/media/sj;->b:Lcom/inmobi/media/sj;

    .line 31
    const-string v1, "VideoCommandError"

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/b70;->a(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 32
    :goto_0
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
