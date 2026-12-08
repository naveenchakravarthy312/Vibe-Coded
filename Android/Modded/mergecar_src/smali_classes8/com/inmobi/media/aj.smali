.class public final Lcom/inmobi/media/aj;
.super Landroid/widget/FrameLayout;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public a:I

.field public b:I

.field public c:I

.field public d:I

.field public e:Lcom/inmobi/media/rz;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, 0x0

    .line 12
    invoke-direct {p0, p1, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, -0x1

    .line 14
    iput p1, p0, Lcom/inmobi/media/aj;->a:I

    .line 15
    iput p1, p0, Lcom/inmobi/media/aj;->b:I

    .line 16
    iput p1, p0, Lcom/inmobi/media/aj;->c:I

    .line 17
    iput p1, p0, Lcom/inmobi/media/aj;->d:I

    return-void
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1
    .param p1, "me"    # Landroid/view/MotionEvent;

    const-string v0, "com.inmobi"

    invoke-static {v0, p0, p1}, Lcom/safedk/android/analytics/brandsafety/DetectTouchUtils;->viewOnTouch(Ljava/lang/String;Landroid/view/View;Landroid/view/MotionEvent;)V

    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    return v0
.end method

.method public final onLayout(ZIIII)V
    .locals 1

    .line 1
    invoke-super/range {p0 .. p5}, Landroid/widget/FrameLayout;->onLayout(ZIIII)V

    move-object p1, p0

    sub-int/2addr p4, p2

    sub-int/2addr p5, p3

    .line 5
    iget v0, p1, Lcom/inmobi/media/aj;->a:I

    if-ne p2, v0, :cond_0

    iget v0, p1, Lcom/inmobi/media/aj;->b:I

    if-ne p3, v0, :cond_0

    iget v0, p1, Lcom/inmobi/media/aj;->c:I

    if-ne p4, v0, :cond_0

    iget v0, p1, Lcom/inmobi/media/aj;->d:I

    if-eq p5, v0, :cond_1

    .line 6
    :cond_0
    iput p2, p1, Lcom/inmobi/media/aj;->a:I

    .line 7
    iput p3, p1, Lcom/inmobi/media/aj;->b:I

    .line 8
    iput p4, p1, Lcom/inmobi/media/aj;->c:I

    .line 9
    iput p5, p1, Lcom/inmobi/media/aj;->d:I

    .line 10
    iget-object v0, p1, Lcom/inmobi/media/aj;->e:Lcom/inmobi/media/rz;

    if-eqz v0, :cond_1

    invoke-interface {v0, p2, p3, p4, p5}, Lcom/inmobi/media/rz;->a(IIII)V

    :cond_1
    return-void
.end method

.method protected onMeasure(II)V
    .locals 1
    .param p1, "widthMeasureSpec"    # I
    .param p2, "heightMeasureSpec"    # I

    const-string v0, "com.inmobi"

    const/4 v0, 0x1

    if-nez v0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, v0, v0}, Lcom/inmobi/media/aj;->setMeasuredDimension(II)V

    return-void

    :cond_0
    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->onMeasure(II)V

    return-void
.end method

.method public final setOnPositionChangeListener(Lcom/inmobi/media/rz;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/aj;->e:Lcom/inmobi/media/rz;

    return-void
.end method
