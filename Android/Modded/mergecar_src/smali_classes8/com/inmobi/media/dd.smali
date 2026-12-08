.class public final Lcom/inmobi/media/dd;
.super Landroid/view/TextureView;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public a:F

.field public b:I

.field public c:I

.field public d:I

.field public e:I

.field public f:Lcom/inmobi/media/rz;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0, p1}, Landroid/view/TextureView;-><init>(Landroid/content/Context;)V

    const/high16 p1, 0x3f800000    # 1.0f

    .line 3
    iput p1, p0, Lcom/inmobi/media/dd;->a:F

    const/4 p1, -0x1

    .line 4
    iput p1, p0, Lcom/inmobi/media/dd;->b:I

    .line 5
    iput p1, p0, Lcom/inmobi/media/dd;->c:I

    .line 6
    iput p1, p0, Lcom/inmobi/media/dd;->d:I

    .line 7
    iput p1, p0, Lcom/inmobi/media/dd;->e:I

    const/4 p1, 0x1

    .line 11
    invoke-virtual {p0, p1}, Landroid/view/TextureView;->setFocusable(Z)V

    .line 12
    invoke-virtual {p0, p1}, Landroid/view/TextureView;->setFocusableInTouchMode(Z)V

    return-void
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1
    .param p1, "me"    # Landroid/view/MotionEvent;

    const-string v0, "com.inmobi"

    invoke-static {v0, p0, p1}, Lcom/safedk/android/analytics/brandsafety/DetectTouchUtils;->viewOnTouch(Ljava/lang/String;Landroid/view/View;Landroid/view/MotionEvent;)V

    invoke-super {p0, p1}, Landroid/view/TextureView;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    return v0
.end method

.method public final onLayout(ZIIII)V
    .locals 1

    .line 1
    invoke-super/range {p0 .. p5}, Landroid/view/TextureView;->onLayout(ZIIII)V

    move-object p1, p0

    sub-int/2addr p4, p2

    sub-int/2addr p5, p3

    .line 4
    iget v0, p1, Lcom/inmobi/media/dd;->b:I

    if-ne p2, v0, :cond_0

    iget v0, p1, Lcom/inmobi/media/dd;->c:I

    if-ne p3, v0, :cond_0

    iget v0, p1, Lcom/inmobi/media/dd;->d:I

    if-ne p4, v0, :cond_0

    iget v0, p1, Lcom/inmobi/media/dd;->e:I

    if-eq p5, v0, :cond_1

    .line 5
    :cond_0
    iput p2, p1, Lcom/inmobi/media/dd;->b:I

    .line 6
    iput p3, p1, Lcom/inmobi/media/dd;->c:I

    .line 7
    iput p4, p1, Lcom/inmobi/media/dd;->d:I

    .line 8
    iput p5, p1, Lcom/inmobi/media/dd;->e:I

    .line 9
    iget-object v0, p1, Lcom/inmobi/media/dd;->f:Lcom/inmobi/media/rz;

    if-eqz v0, :cond_1

    invoke-interface {v0, p2, p3, p4, p5}, Lcom/inmobi/media/rz;->a(IIII)V

    :cond_1
    return-void
.end method

.method public final onMeasure(II)V
    .locals 4

    .line 1
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v0

    .line 2
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v1

    if-eqz v0, :cond_2

    if-eqz v1, :cond_2

    .line 3
    iget v2, p0, Lcom/inmobi/media/dd;->a:F

    const/4 v3, 0x0

    cmpg-float v3, v2, v3

    if-gtz v3, :cond_0

    goto :goto_0

    :cond_0
    int-to-float p1, v0

    div-float/2addr p1, v2

    float-to-int p1, p1

    if-gt p1, v1, :cond_1

    .line 4
    invoke-virtual {p0, v0, p1}, Landroid/view/TextureView;->setMeasuredDimension(II)V

    return-void

    :cond_1
    int-to-float p1, v1

    mul-float/2addr p1, v2

    float-to-int p1, p1

    .line 8
    invoke-virtual {p0, p1, v1}, Landroid/view/TextureView;->setMeasuredDimension(II)V

    return-void

    .line 9
    :cond_2
    :goto_0
    invoke-super {p0, p1, p2}, Landroid/view/TextureView;->onMeasure(II)V

    return-void
.end method

.method public final setAspectRatio(F)V
    .locals 1

    const/4 v0, 0x0

    cmpg-float v0, p1, v0

    if-gtz v0, :cond_0

    return-void

    .line 1
    :cond_0
    iput p1, p0, Lcom/inmobi/media/dd;->a:F

    .line 2
    invoke-virtual {p0}, Landroid/view/TextureView;->requestLayout()V

    return-void
.end method

.method public final setOnPositionChangeListener(Lcom/inmobi/media/rz;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/dd;->f:Lcom/inmobi/media/rz;

    return-void
.end method
