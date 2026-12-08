.class public Lcom/bytedance/sdk/component/adexpress/noq/ra;
.super Lcom/bytedance/adsdk/ahm/noq;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/sdk/component/adexpress/noq/ra$kgy;
    }
.end annotation


# instance fields
.field private ahm:Ljava/lang/String;

.field private kgy:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 37
    invoke-direct {p0, p1}, Lcom/bytedance/adsdk/ahm/noq;-><init>(Landroid/content/Context;)V

    .line 32
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/bytedance/sdk/component/adexpress/noq/ra;->kgy:Ljava/util/Map;

    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/component/adexpress/noq/ra;)Ljava/util/Map;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/bytedance/sdk/component/adexpress/noq/ra;->kgy:Ljava/util/Map;

    return-object p0
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1
    .param p1, "me"    # Landroid/view/MotionEvent;

    const-string v0, "com.bytedance.sdk"

    invoke-static {v0, p0, p1}, Lcom/safedk/android/analytics/brandsafety/DetectTouchUtils;->viewOnTouch(Ljava/lang/String;Landroid/view/View;Landroid/view/MotionEvent;)V

    invoke-super {p0, p1}, Lcom/bytedance/adsdk/ahm/noq;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    return v0
.end method

.method public fi()V
    .locals 1

    .line 72
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/noq/ra;->ahm:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 76
    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/component/adexpress/noq/ra;->setProgress(F)V

    const/4 v0, 0x1

    .line 78
    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/component/adexpress/noq/ra;->kgy(Z)V

    .line 79
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/noq/ra;->ahm:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/component/adexpress/noq/ra;->setAnimationFromUrl(Ljava/lang/String;)V

    .line 80
    new-instance v0, Lcom/bytedance/sdk/component/adexpress/noq/ra$1;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/component/adexpress/noq/ra$1;-><init>(Lcom/bytedance/sdk/component/adexpress/noq/ra;)V

    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/component/adexpress/noq/ra;->setImageAssetDelegate(Lcom/bytedance/adsdk/ahm/uq;)V

    .line 121
    invoke-virtual {p0}, Lcom/bytedance/sdk/component/adexpress/noq/ra;->kgy()V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 1
    .param p1, "widthMeasureSpec"    # I
    .param p2, "heightMeasureSpec"    # I

    const-string v0, "com.bytedance.sdk"

    const/4 v0, 0x1

    if-nez v0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, v0, v0}, Lcom/bytedance/sdk/component/adexpress/noq/ra;->setMeasuredDimension(II)V

    return-void

    :cond_0
    invoke-super {p0, p1, p2}, Lcom/bytedance/adsdk/ahm/noq;->onMeasure(II)V

    const-string v0, "com.bytedance.sdk"

    invoke-static {v0, p0, p1, p2}, Lcom/safedk/android/analytics/brandsafety/creatives/CreativeInfoManager;->viewOnMeasure(Ljava/lang/String;Landroid/view/View;II)V

    return-void
.end method

.method public setAnimationsLoop(Z)V
    .locals 0

    return-void
.end method

.method public setData(Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    return-void
.end method

.method public setImageLottieTosPath(Ljava/lang/String;)V
    .locals 0

    .line 49
    iput-object p1, p0, Lcom/bytedance/sdk/component/adexpress/noq/ra;->ahm:Ljava/lang/String;

    return-void
.end method

.method public setLottieAdDescMaxLength(I)V
    .locals 0

    return-void
.end method

.method public setLottieAdTitleMaxLength(I)V
    .locals 0

    return-void
.end method

.method public setLottieAppNameMaxLength(I)V
    .locals 0

    return-void
.end method
