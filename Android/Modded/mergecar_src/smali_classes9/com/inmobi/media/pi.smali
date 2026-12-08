.class public final Lcom/inmobi/media/pi;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic a:Lcom/inmobi/media/qi;

.field public final synthetic b:Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;


# direct methods
.method public constructor <init>(Lkotlin/coroutines/Continuation;Lcom/inmobi/media/qi;Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;)V
    .locals 0

    .line 1
    iput-object p2, p0, Lcom/inmobi/media/pi;->a:Lcom/inmobi/media/qi;

    iput-object p3, p0, Lcom/inmobi/media/pi;->b:Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;

    const/4 p2, 0x2

    invoke-direct {p0, p2, p1}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    .line 1
    new-instance p1, Lcom/inmobi/media/pi;

    iget-object v0, p0, Lcom/inmobi/media/pi;->a:Lcom/inmobi/media/qi;

    iget-object v1, p0, Lcom/inmobi/media/pi;->b:Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;

    invoke-direct {p1, p2, v0, v1}, Lcom/inmobi/media/pi;-><init>(Lkotlin/coroutines/Continuation;Lcom/inmobi/media/qi;Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 1
    new-instance p1, Lcom/inmobi/media/pi;

    iget-object v0, p0, Lcom/inmobi/media/pi;->a:Lcom/inmobi/media/qi;

    iget-object v1, p0, Lcom/inmobi/media/pi;->b:Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;

    invoke-direct {p1, p2, v0, v1}, Lcom/inmobi/media/pi;-><init>(Lkotlin/coroutines/Continuation;Lcom/inmobi/media/qi;Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;)V

    .line 2
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/inmobi/media/pi;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 232
    iget-object p1, p0, Lcom/inmobi/media/pi;->a:Lcom/inmobi/media/qi;

    .line 233
    iget-object p1, p1, Lcom/inmobi/media/qi;->l:Lcom/inmobi/media/aj;

    .line 234
    invoke-static {p1}, Landroid/transition/TransitionManager;->beginDelayedTransition(Landroid/view/ViewGroup;)V

    .line 235
    iget-object p1, p0, Lcom/inmobi/media/pi;->a:Lcom/inmobi/media/qi;

    .line 236
    iget-object p1, p1, Lcom/inmobi/media/qi;->e:Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerConfig;

    .line 237
    iget-object v0, p0, Lcom/inmobi/media/pi;->b:Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;

    invoke-virtual {p1, v0}, Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerConfig;->setVideoViewPosition(Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;)V

    .line 238
    iget-object p1, p0, Lcom/inmobi/media/pi;->b:Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;

    invoke-virtual {p1}, Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;->getWidth()I

    move-result p1

    int-to-float p1, p1

    .line 239
    invoke-static {}, Lcom/inmobi/media/ie;->b()F

    move-result v0

    mul-float/2addr v0, p1

    float-to-int p1, v0

    .line 240
    iget-object v0, p0, Lcom/inmobi/media/pi;->b:Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;

    invoke-virtual {v0}, Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;->getHeight()I

    move-result v0

    int-to-float v0, v0

    .line 241
    invoke-static {}, Lcom/inmobi/media/ie;->b()F

    move-result v1

    mul-float/2addr v1, v0

    float-to-int v0, v1

    .line 242
    iget-object v1, p0, Lcom/inmobi/media/pi;->a:Lcom/inmobi/media/qi;

    .line 243
    iget-object v1, v1, Lcom/inmobi/media/qi;->l:Lcom/inmobi/media/aj;

    .line 244
    new-instance v2, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v2, p1, v0}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 245
    iget-object p1, p0, Lcom/inmobi/media/pi;->a:Lcom/inmobi/media/qi;

    .line 246
    iget-object p1, p1, Lcom/inmobi/media/qi;->e:Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerConfig;

    .line 247
    invoke-virtual {p1}, Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerConfig;->getVideoViewPosition()Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 249
    iget-object p1, p0, Lcom/inmobi/media/pi;->b:Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;

    invoke-virtual {p1}, Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;->getX()I

    move-result p1

    int-to-float p1, p1

    .line 250
    invoke-static {}, Lcom/inmobi/media/ie;->b()F

    move-result v0

    mul-float/2addr v0, p1

    float-to-int p1, v0

    .line 251
    iget-object v0, p0, Lcom/inmobi/media/pi;->b:Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;

    invoke-virtual {v0}, Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;->getY()I

    move-result v0

    int-to-float v0, v0

    .line 252
    invoke-static {}, Lcom/inmobi/media/ie;->b()F

    move-result v3

    mul-float/2addr v3, v0

    float-to-int v0, v3

    const/4 v3, 0x0

    .line 253
    invoke-virtual {v2, p1, v0, v3, v3}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 254
    :cond_0
    invoke-virtual {v1, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 264
    iget-object p1, p0, Lcom/inmobi/media/pi;->a:Lcom/inmobi/media/qi;

    .line 265
    iget-object p1, p1, Lcom/inmobi/media/qi;->l:Lcom/inmobi/media/aj;

    .line 266
    invoke-virtual {p1}, Landroid/view/View;->requestLayout()V

    .line 267
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
