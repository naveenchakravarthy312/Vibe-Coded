.class public final Lcom/inmobi/media/yo;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic a:Lcom/inmobi/media/cp;

.field public final synthetic b:Lcom/inmobi/media/ak0;

.field public final synthetic c:Lorg/json/JSONObject;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/cp;Lcom/inmobi/media/ak0;Lorg/json/JSONObject;Lkotlin/coroutines/Continuation;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/yo;->a:Lcom/inmobi/media/cp;

    iput-object p2, p0, Lcom/inmobi/media/yo;->b:Lcom/inmobi/media/ak0;

    iput-object p3, p0, Lcom/inmobi/media/yo;->c:Lorg/json/JSONObject;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 3

    .line 1
    new-instance p1, Lcom/inmobi/media/yo;

    iget-object v0, p0, Lcom/inmobi/media/yo;->a:Lcom/inmobi/media/cp;

    iget-object v1, p0, Lcom/inmobi/media/yo;->b:Lcom/inmobi/media/ak0;

    iget-object v2, p0, Lcom/inmobi/media/yo;->c:Lorg/json/JSONObject;

    invoke-direct {p1, v0, v1, v2, p2}, Lcom/inmobi/media/yo;-><init>(Lcom/inmobi/media/cp;Lcom/inmobi/media/ak0;Lorg/json/JSONObject;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 1
    invoke-virtual {p0, p1, p2}, Lcom/inmobi/media/yo;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/inmobi/media/yo;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/inmobi/media/yo;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 2
    iget-object p1, p0, Lcom/inmobi/media/yo;->a:Lcom/inmobi/media/cp;

    .line 3
    iget-object p1, p1, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    .line 4
    iget-object v0, p0, Lcom/inmobi/media/yo;->b:Lcom/inmobi/media/ak0;

    iget-object v5, p0, Lcom/inmobi/media/yo;->c:Lorg/json/JSONObject;

    .line 5
    iget-object v1, p1, Lcom/inmobi/media/b70;->b1:Lcom/inmobi/media/yj;

    if-eqz v1, :cond_4

    .line 6
    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    const-string v2, "pause"

    const-string v3, "executeVideoPlayerActions"

    const/4 v4, 0x2

    const/4 v6, 0x3

    const/4 v7, 0x0

    const/4 v8, 0x1

    packed-switch v0, :pswitch_data_0

    new-instance p1, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p1}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p1

    .line 7
    :pswitch_0
    new-array v0, v6, [Lcom/inmobi/media/vj;

    sget-object v6, Lcom/inmobi/media/vj;->c:Lcom/inmobi/media/vj;

    aput-object v6, v0, v7

    sget-object v6, Lcom/inmobi/media/vj;->g:Lcom/inmobi/media/vj;

    aput-object v6, v0, v8

    sget-object v6, Lcom/inmobi/media/vj;->e:Lcom/inmobi/media/vj;

    aput-object v6, v0, v4

    .line 8
    sget-object v4, Lcom/inmobi/media/ej;->a:[Lcom/inmobi/media/ej;

    .line 10
    sget-object v4, Lcom/inmobi/media/vj;->f:Lcom/inmobi/media/vj;

    .line 11
    invoke-virtual {v1, v0, v3, v2, v4}, Lcom/inmobi/media/yj;->a([Lcom/inmobi/media/vj;Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/vj;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 22
    :cond_0
    iget-object v0, v1, Lcom/inmobi/media/yj;->j:Lcom/inmobi/media/qi;

    invoke-virtual {v0}, Lcom/inmobi/media/qi;->c()V

    move v7, v8

    .line 23
    :goto_0
    iget-object v0, v1, Lcom/inmobi/media/yj;->o:Lcom/inmobi/media/pz;

    if-eqz v0, :cond_3

    .line 24
    new-instance v2, Lcom/inmobi/media/uk0;

    .line 25
    iget-object v1, v1, Lcom/inmobi/media/yj;->j:Lcom/inmobi/media/qi;

    invoke-virtual {v1}, Lcom/inmobi/media/qi;->b()Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlaybackState;

    move-result-object v1

    invoke-virtual {v1}, Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlaybackState;->getTime()F

    move-result v1

    float-to-long v3, v1

    .line 26
    invoke-direct {v2, v3, v4}, Lcom/inmobi/media/uk0;-><init>(J)V

    .line 27
    iget-object v0, v0, Lcom/inmobi/media/pz;->e:Lcom/inmobi/media/px;

    if-eqz v0, :cond_3

    invoke-virtual {v0, v2}, Lcom/inmobi/media/q7;->a(Lcom/inmobi/media/bi0;)V

    goto :goto_2

    .line 28
    :pswitch_1
    invoke-virtual {v1, v7}, Lcom/inmobi/media/yj;->a(Z)Z

    move-result v7

    goto :goto_2

    .line 29
    :pswitch_2
    invoke-virtual {v1, v8}, Lcom/inmobi/media/yj;->a(Z)Z

    move-result v7

    goto :goto_2

    .line 30
    :pswitch_3
    new-array v0, v6, [Lcom/inmobi/media/vj;

    sget-object v6, Lcom/inmobi/media/vj;->c:Lcom/inmobi/media/vj;

    aput-object v6, v0, v7

    sget-object v6, Lcom/inmobi/media/vj;->g:Lcom/inmobi/media/vj;

    aput-object v6, v0, v8

    sget-object v6, Lcom/inmobi/media/vj;->e:Lcom/inmobi/media/vj;

    aput-object v6, v0, v4

    .line 31
    sget-object v4, Lcom/inmobi/media/ej;->a:[Lcom/inmobi/media/ej;

    .line 33
    sget-object v4, Lcom/inmobi/media/vj;->f:Lcom/inmobi/media/vj;

    .line 34
    invoke-virtual {v1, v0, v3, v2, v4}, Lcom/inmobi/media/yj;->a([Lcom/inmobi/media/vj;Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/vj;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_2

    .line 45
    :cond_1
    iget-object v0, v1, Lcom/inmobi/media/yj;->j:Lcom/inmobi/media/qi;

    invoke-virtual {v0}, Lcom/inmobi/media/qi;->c()V

    goto :goto_1

    .line 46
    :pswitch_4
    new-array v0, v6, [Lcom/inmobi/media/vj;

    sget-object v2, Lcom/inmobi/media/vj;->c:Lcom/inmobi/media/vj;

    aput-object v2, v0, v7

    sget-object v2, Lcom/inmobi/media/vj;->f:Lcom/inmobi/media/vj;

    aput-object v2, v0, v8

    sget-object v2, Lcom/inmobi/media/vj;->g:Lcom/inmobi/media/vj;

    aput-object v2, v0, v4

    .line 47
    sget-object v2, Lcom/inmobi/media/ej;->a:[Lcom/inmobi/media/ej;

    .line 49
    sget-object v2, Lcom/inmobi/media/vj;->e:Lcom/inmobi/media/vj;

    .line 50
    const-string v4, "play"

    invoke-virtual {v1, v0, v3, v4, v2}, Lcom/inmobi/media/yj;->a([Lcom/inmobi/media/vj;Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/vj;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_2

    .line 61
    :cond_2
    iget-object v0, v1, Lcom/inmobi/media/yj;->j:Lcom/inmobi/media/qi;

    invoke-virtual {v0}, Lcom/inmobi/media/qi;->d()V

    :goto_1
    move v7, v8

    goto :goto_2

    .line 62
    :pswitch_5
    invoke-virtual {v1, v7}, Lcom/inmobi/media/yj;->b(Z)Z

    move-result v7

    goto :goto_2

    .line 63
    :pswitch_6
    invoke-virtual {v1, v8}, Lcom/inmobi/media/yj;->b(Z)Z

    move-result v7

    :cond_3
    :goto_2
    if-eqz v7, :cond_6

    .line 64
    sget-object v0, Lcom/inmobi/media/sj;->j:Lcom/inmobi/media/sj;

    invoke-virtual {p1, v0, v5}, Lcom/inmobi/media/b70;->a(Lcom/inmobi/media/sj;Ljava/lang/Object;)V

    goto :goto_3

    .line 69
    :cond_4
    sget-object v0, Lcom/inmobi/media/ej;->a:[Lcom/inmobi/media/ej;

    .line 70
    new-instance v1, Lcom/inmobi/media/ads/common/models/HtmlVideoCommandError;

    const/4 v6, 0x1

    const/4 v7, 0x0

    const/4 v2, 0x0

    const-string v3, "Invalid command for Hybrid Video Player."

    const-string v4, "executeVideoPlayerActions"

    invoke-direct/range {v1 .. v7}, Lcom/inmobi/media/ads/common/models/HtmlVideoCommandError;-><init>(Ljava/lang/Short;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 71
    const-class v0, Lcom/inmobi/media/ads/common/models/HtmlVideoCommandError;

    invoke-static {v1, v0}, Lcom/inmobi/media/to;->a(Ljava/lang/Object;Ljava/lang/Class;)Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_5

    .line 72
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 73
    :cond_5
    sget-object v1, Lcom/inmobi/media/sj;->b:Lcom/inmobi/media/sj;

    .line 74
    const-string v1, "VideoCommandError"

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/b70;->a(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 75
    :cond_6
    :goto_3
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
