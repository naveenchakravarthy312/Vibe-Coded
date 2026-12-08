.class public Lcom/bytedance/sdk/openadsdk/core/rz/rz;
.super Lcom/bytedance/sdk/openadsdk/core/rz/uq;
.source "SourceFile"


# instance fields
.field private fi:Lcom/bytedance/sdk/openadsdk/kgy/kgy/ahm;

.field private gf:I

.field private ra:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/AdSlot;Z)V
    .locals 0

    .line 32
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/bytedance/sdk/openadsdk/core/rz/uq;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/AdSlot;Z)V

    const/4 p1, 0x1

    .line 29
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/rz;->gf:I

    const/4 p1, -0x1

    .line 30
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/rz;->ra:I

    return-void
.end method

.method static synthetic ahm(Lcom/bytedance/sdk/openadsdk/core/rz/rz;)Lcom/bytedance/sdk/openadsdk/kgy/kgy/ahm;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/rz;->fi:Lcom/bytedance/sdk/openadsdk/kgy/kgy/ahm;

    return-object p0
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/rz/rz;)I
    .locals 0

    .line 27
    iget p0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/rz;->ra:I

    return p0
.end method


# virtual methods
.method public ahm()V
    .locals 1

    .line 51
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    if-eqz v0, :cond_0

    .line 52
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    check-cast v0, Lcom/bytedance/sdk/openadsdk/core/gf/xh;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/xh;->um()V

    :cond_0
    return-void
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1
    .param p1, "me"    # Landroid/view/MotionEvent;

    const-string v0, "com.bytedance.sdk"

    invoke-static {v0, p0, p1}, Lcom/safedk/android/analytics/brandsafety/DetectTouchUtils;->viewOnTouch(Ljava/lang/String;Landroid/view/View;Landroid/view/MotionEvent;)V

    invoke-super {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/rz/uq;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    return v0
.end method

.method public getVideoModel()Lcom/bytedance/sdk/openadsdk/fpp/rz/kgy;
    .locals 1

    .line 120
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    check-cast v0, Lcom/bytedance/sdk/openadsdk/core/gf/xh;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/xh;->getVideoModel()Lcom/bytedance/sdk/openadsdk/fpp/rz/kgy;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public kgy()V
    .locals 1

    .line 44
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    if-eqz v0, :cond_0

    .line 45
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    check-cast v0, Lcom/bytedance/sdk/openadsdk/core/gf/xh;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/xh;->dg()V

    const/4 v0, 0x2

    .line 46
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/rz;->ra:I

    :cond_0
    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/kgy/kgy/ahm;)V
    .locals 1

    .line 36
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    if-eqz v0, :cond_0

    .line 37
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    check-cast v0, Lcom/bytedance/sdk/openadsdk/core/gf/xh;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/xh;->xh()V

    .line 38
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/rz;->fi:Lcom/bytedance/sdk/openadsdk/kgy/kgy/ahm;

    const/4 p1, 0x3

    .line 39
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/rz;->ra:I

    :cond_0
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

    invoke-virtual {p0, v0, v0}, Lcom/bytedance/sdk/openadsdk/core/rz/rz;->setMeasuredDimension(II)V

    return-void

    :cond_0
    invoke-super {p0, p1, p2}, Lcom/bytedance/sdk/openadsdk/core/rz/uq;->onMeasure(II)V

    const-string v0, "com.bytedance.sdk"

    invoke-static {v0, p0, p1, p2}, Lcom/safedk/android/analytics/brandsafety/creatives/CreativeInfoManager;->viewOnMeasure(Ljava/lang/String;Landroid/view/View;II)V

    return-void
.end method

.method protected rz()V
    .locals 7

    .line 60
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/rz/rz$1;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/rz/rz;->kgy:Landroid/content/Context;

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/rz/rz;->rz:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/core/rz/rz;->uq:Lcom/bytedance/sdk/openadsdk/AdSlot;

    iget-object v5, p0, Lcom/bytedance/sdk/openadsdk/core/rz/rz;->noq:Ljava/lang/String;

    iget-boolean v6, p0, Lcom/bytedance/sdk/openadsdk/core/rz/rz;->yo:Z

    move-object v1, p0

    invoke-direct/range {v0 .. v6}, Lcom/bytedance/sdk/openadsdk/core/rz/rz$1;-><init>(Lcom/bytedance/sdk/openadsdk/core/rz/rz;Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/AdSlot;Ljava/lang/String;Z)V

    iput-object v0, v1, Lcom/bytedance/sdk/openadsdk/core/rz/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    .line 66
    iget-object v0, v1, Lcom/bytedance/sdk/openadsdk/core/rz/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    check-cast v0, Lcom/bytedance/sdk/openadsdk/core/gf/xh;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/xh;->getVideoController()Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 69
    iget v2, v1, Lcom/bytedance/sdk/openadsdk/core/rz/rz;->gf:I

    invoke-virtual {v0, v2}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->uq(I)V

    .line 71
    :cond_0
    iget-object v0, v1, Lcom/bytedance/sdk/openadsdk/core/rz/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v2}, Lcom/bytedance/sdk/openadsdk/core/rz/rz;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 72
    iget-object v0, v1, Lcom/bytedance/sdk/openadsdk/core/rz/rz;->ct:Lcom/bytedance/sdk/openadsdk/api/banner/PAGBannerAdWrapperListener;

    if-eqz v0, :cond_1

    .line 73
    iget-object v0, v1, Lcom/bytedance/sdk/openadsdk/core/rz/rz;->ct:Lcom/bytedance/sdk/openadsdk/api/banner/PAGBannerAdWrapperListener;

    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/core/rz/rz;->setExpressInteractionListener(Lcom/bytedance/sdk/openadsdk/api/banner/PAGBannerAdWrapperListener;)V

    .line 75
    :cond_1
    iget-object v0, v1, Lcom/bytedance/sdk/openadsdk/core/rz/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    if-eqz v0, :cond_2

    .line 76
    iget-object v0, v1, Lcom/bytedance/sdk/openadsdk/core/rz/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    check-cast v0, Lcom/bytedance/sdk/openadsdk/core/gf/xh;

    new-instance v2, Lcom/bytedance/sdk/openadsdk/core/rz/rz$2;

    invoke-direct {v2, p0}, Lcom/bytedance/sdk/openadsdk/core/rz/rz$2;-><init>(Lcom/bytedance/sdk/openadsdk/core/rz/rz;)V

    invoke-virtual {v0, v2}, Lcom/bytedance/sdk/openadsdk/core/gf/xh;->setVideoAdListener(Lcom/bytedance/sdk/openadsdk/kgy/ahm/rz;)V

    :cond_2
    return-void
.end method

.method public uq()V
    .locals 1

    .line 125
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    instance-of v0, v0, Lcom/bytedance/sdk/openadsdk/core/gf/xh;

    if-eqz v0, :cond_0

    .line 127
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    check-cast v0, Lcom/bytedance/sdk/openadsdk/core/gf/xh;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/xh;->getVideoController()Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 129
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->mca()I

    move-result v0

    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/rz;->gf:I

    .line 132
    :cond_0
    invoke-super {p0}, Lcom/bytedance/sdk/openadsdk/core/rz/uq;->uq()V

    return-void
.end method
