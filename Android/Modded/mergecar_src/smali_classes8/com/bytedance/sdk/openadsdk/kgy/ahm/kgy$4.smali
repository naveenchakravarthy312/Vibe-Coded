.class Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy$4;
.super Lcom/bytedance/sdk/openadsdk/core/widget/PAGLogoView;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy;->ra()Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field ahm:I

.field kgy:I

.field final synthetic rz:Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy;Landroid/content/Context;)V
    .locals 0

    .line 404
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy$4;->rz:Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy;

    invoke-direct {p0, p2}, Lcom/bytedance/sdk/openadsdk/core/widget/PAGLogoView;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 405
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy$4;->kgy:I

    .line 406
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy$4;->ahm:I

    return-void
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1
    .param p1, "me"    # Landroid/view/MotionEvent;

    const-string v0, "com.bytedance.sdk"

    invoke-static {v0, p0, p1}, Lcom/safedk/android/analytics/brandsafety/DetectTouchUtils;->viewOnTouch(Ljava/lang/String;Landroid/view/View;Landroid/view/MotionEvent;)V

    invoke-super {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/widget/PAGLogoView;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    return v0
.end method

.method protected onLayout(ZIIII)V
    .locals 1

    .line 420
    invoke-super/range {p0 .. p5}, Lcom/bytedance/sdk/openadsdk/core/widget/PAGLogoView;->onLayout(ZIIII)V

    move-object p1, p0

    .line 422
    :try_start_0
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy$4;->getParent()Landroid/view/ViewParent;

    move-result-object p2

    if-eqz p2, :cond_1

    .line 423
    iget p3, p1, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy$4;->kgy:I

    if-eqz p3, :cond_1

    iget p3, p1, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy$4;->ahm:I

    if-eqz p3, :cond_1

    .line 424
    move-object p3, p2

    check-cast p3, Landroid/view/View;

    invoke-virtual {p3}, Landroid/view/View;->getWidth()I

    move-result p3

    .line 425
    check-cast p2, Landroid/view/View;

    invoke-virtual {p2}, Landroid/view/View;->getHeight()I

    move-result p2

    .line 426
    iget p4, p1, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy$4;->kgy:I

    if-lt p3, p4, :cond_0

    iget p5, p1, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy$4;->ahm:I

    if-lt p2, p5, :cond_0

    goto :goto_0

    :cond_0
    int-to-float p2, p2

    .line 429
    iget p5, p1, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy$4;->ahm:I

    int-to-float p5, p5

    div-float/2addr p2, p5

    int-to-float p5, p3

    int-to-float p4, p4

    div-float/2addr p5, p4

    .line 431
    invoke-static {p2, p5}, Ljava/lang/Math;->min(FF)F

    move-result p2

    .line 432
    iget p4, p1, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy$4;->kgy:I

    sub-int/2addr p3, p4

    div-int/lit8 p3, p3, 0x2

    const/high16 p4, 0x3f800000    # 1.0f

    cmpl-float p4, p2, p4

    if-eqz p4, :cond_1

    .line 434
    invoke-virtual {p0, p2}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy$4;->setScaleX(F)V

    .line 435
    invoke-virtual {p0, p2}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy$4;->setScaleY(F)V

    int-to-float p2, p3

    .line 436
    invoke-virtual {p0, p2}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy$4;->setTranslationX(F)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    :goto_0
    return-void

    :catchall_0
    move-exception v0

    move-object p2, v0

    .line 439
    const-string p3, "VOABlBqzfNM="

    const/16 p4, 0x1b7

    const-string p5, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE40BqQFW/iHbBblsww=="

    const-string v0, "a88KsBuoe8amX9lejQWpJ1XGKJkTuXuD1A=="

    invoke-static {p2, p5, v0, p3, p4}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 440
    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    return-void
.end method

.method protected onMeasure(II)V
    .locals 1

    .line 410
    iget p1, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy$4;->kgy:I

    if-nez p1, :cond_0

    const p1, 0x3fffffff    # 1.9999999f

    const/high16 v0, -0x80000000

    .line 411
    invoke-static {p1, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p1

    invoke-super {p0, p1, p2}, Lcom/bytedance/sdk/openadsdk/core/widget/PAGLogoView;->onMeasure(II)V

    .line 412
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy$4;->getMeasuredWidth()I

    move-result p1

    iput p1, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy$4;->kgy:I

    .line 413
    iget p1, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy$4;->containerHeight:I

    iput p1, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy$4;->ahm:I

    .line 415
    :cond_0
    iget p1, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy$4;->kgy:I

    iget p2, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy$4;->ahm:I

    invoke-virtual {p0, p1, p2}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy$4;->setMeasuredDimension(II)V

    return-void
.end method
