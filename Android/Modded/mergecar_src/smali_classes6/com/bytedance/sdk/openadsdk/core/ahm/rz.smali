.class public abstract Lcom/bytedance/sdk/openadsdk/core/ahm/rz;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/sdk/openadsdk/core/ahm/rz$kgy;
    }
.end annotation


# static fields
.field protected static uf:I = 0x8


# instance fields
.field private ahm:F

.field protected ay:F

.field protected bmz:Landroid/view/View;

.field private ct:J

.field protected fpz:J

.field protected ft:I

.field protected gm:F

.field public ikw:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/bytedance/sdk/openadsdk/core/ahm/rz$kgy;",
            ">;"
        }
    .end annotation
.end field

.field protected ioy:F

.field protected jpc:I

.field private kgy:F

.field protected lqi:J

.field private noq:I

.field private rz:F

.field protected sx:F

.field private uq:F

.field protected vg:Z

.field protected wy:I

.field private yo:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 35
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->kgy()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 36
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->ahm()I

    move-result v0

    sput v0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->uf:I

    :cond_0
    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, -0x40800000    # -1.0f

    .line 22
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->sx:F

    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->gm:F

    .line 23
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->ay:F

    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->ioy:F

    const-wide/16 v0, -0x1

    .line 24
    iput-wide v0, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->lqi:J

    .line 25
    iput-wide v0, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->fpz:J

    const/4 v0, -0x1

    .line 26
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->jpc:I

    const/16 v1, -0x400

    .line 27
    iput v1, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->ft:I

    .line 28
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->wy:I

    const/4 v0, 0x1

    .line 30
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->vg:Z

    .line 32
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->ikw:Landroid/util/SparseArray;

    const/4 v0, 0x0

    .line 41
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->kgy:F

    .line 42
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->ahm:F

    .line 43
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->rz:F

    .line 44
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->uq:F

    const-wide/16 v0, 0x0

    .line 45
    iput-wide v0, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->ct:J

    const/4 v0, 0x0

    .line 46
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->noq:I

    .line 47
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->yo:I

    return-void
.end method

.method private kgy(Landroid/view/View;Landroid/graphics/Point;)Z
    .locals 6

    .line 129
    instance-of v0, p1, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    .line 130
    move-object v0, p1

    check-cast v0, Landroid/view/ViewGroup;

    move v2, v1

    .line 131
    :goto_0
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v2, v3, :cond_3

    .line 132
    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 133
    invoke-static {v3}, Lcom/bytedance/sdk/openadsdk/core/ahm/ahm;->rz(Landroid/view/View;)Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_1

    const/4 v0, 0x2

    .line 134
    new-array v0, v0, [I

    .line 135
    invoke-virtual {v3, v0}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 136
    invoke-virtual {p1}, Landroid/view/View;->isShown()Z

    move-result p1

    if-eqz p1, :cond_0

    iget p1, p2, Landroid/graphics/Point;->x:I

    aget v2, v0, v1

    if-lt p1, v2, :cond_0

    iget p1, p2, Landroid/graphics/Point;->x:I

    aget v2, v0, v1

    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    move-result v4

    add-int/2addr v2, v4

    if-gt p1, v2, :cond_0

    iget p1, p2, Landroid/graphics/Point;->y:I

    aget v2, v0, v5

    if-lt p1, v2, :cond_0

    iget p1, p2, Landroid/graphics/Point;->y:I

    aget p2, v0, v5

    .line 137
    invoke-virtual {v3}, Landroid/view/View;->getHeight()I

    move-result v0

    add-int/2addr p2, v0

    if-gt p1, p2, :cond_0

    return v5

    :cond_0
    return v1

    .line 139
    :cond_1
    invoke-direct {p0, v3, p2}, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->kgy(Landroid/view/View;Landroid/graphics/Point;)Z

    move-result v3

    if-eqz v3, :cond_2

    return v5

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    return v1
.end method


# virtual methods
.method protected abstract kgy(Landroid/view/View;FFFFLandroid/util/SparseArray;Z)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "FFFF",
            "Landroid/util/SparseArray<",
            "Lcom/bytedance/sdk/openadsdk/core/ahm/rz$kgy;",
            ">;Z)V"
        }
    .end annotation
.end method

.method protected abstract kgy(Landroid/view/View;Z)V
.end method

.method public onClick(Landroid/view/View;)V
    .locals 5

    const-string v0, "Pangle|SafeDK: Execution> Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->onClick(Landroid/view/View;)V"

    invoke-static {v0}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;)I

    const-string v0, "com.bytedance.sdk"

    const-string v0, "com.bytedance.sdk"

    invoke-static {v0, p1}, Lcom/safedk/android/analytics/brandsafety/creatives/CreativeInfoManager;->onViewClicked(Ljava/lang/String;Landroid/view/View;)V

    invoke-virtual/range {p0 .. p1}, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->safedk_rz_onClick_91a2d3ea846b9e9c367e36e4aa632d18(Landroid/view/View;)V

    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 5

    const-string v0, "Pangle|SafeDK: Execution> Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z"

    invoke-static {v0}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;)I

    const-string v0, "com.bytedance.sdk"

    const-string v0, "com.bytedance.sdk"

    invoke-static {v0, p1, p2}, Lcom/safedk/android/analytics/brandsafety/creatives/CreativeInfoManager;->onViewTouched(Ljava/lang/String;Landroid/view/View;Landroid/view/MotionEvent;)Z

    invoke-virtual/range {p0 .. p2}, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->safedk_rz_onTouch_3b9cd4374e0dd02299213c5f42b8db1e(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result v2

    return v2
.end method

.method public safedk_rz_onClick_91a2d3ea846b9e9c367e36e4aa632d18(Landroid/view/View;)V
    .locals 9
    .param p1, "p0"    # Landroid/view/View;

    .line 51
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/settings/yo;->kgy()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 54
    :cond_0
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->vg:Z

    invoke-virtual {p0, p1, v0}, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->kgy(Landroid/view/View;Z)V

    .line 55
    iget v3, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->sx:F

    iget v4, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->gm:F

    iget v5, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->ay:F

    iget v6, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->ioy:F

    iget-object v7, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->ikw:Landroid/util/SparseArray;

    iget-boolean v8, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->vg:Z

    move-object v1, p0

    move-object v2, p1

    invoke-virtual/range {v1 .. v8}, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->kgy(Landroid/view/View;FFFFLandroid/util/SparseArray;Z)V

    return-void
.end method

.method public safedk_rz_onTouch_3b9cd4374e0dd02299213c5f42b8db1e(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 10
    .param p1, "p0"    # Landroid/view/View;
    .param p2, "p1"    # Landroid/view/MotionEvent;

    .line 61
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getDeviceId()I

    move-result v0

    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->ft:I

    const/4 v0, 0x0

    .line 62
    invoke-virtual {p2, v0}, Landroid/view/MotionEvent;->getToolType(I)I

    move-result v1

    iput v1, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->jpc:I

    .line 63
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getSource()I

    move-result v1

    iput v1, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->wy:I

    .line 64
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_9

    const/4 v3, 0x3

    if-eq v1, v2, :cond_6

    const/4 p1, 0x2

    if-eq v1, p1, :cond_2

    if-eq v1, v3, :cond_1

    const/4 v3, -0x1

    :cond_0
    :goto_0
    move v2, v3

    goto/16 :goto_2

    :cond_1
    const/4 v3, 0x4

    goto :goto_0

    .line 85
    :cond_2
    iget v1, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->rz:F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    iget v4, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->kgy:F

    sub-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    add-float/2addr v1, v3

    iput v1, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->rz:F

    .line 86
    iget v1, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->uq:F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    iget v4, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->ahm:F

    sub-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    add-float/2addr v1, v3

    iput v1, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->uq:F

    .line 87
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    iput v1, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->kgy:F

    .line 88
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    iput v1, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->ahm:F

    .line 89
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iget-wide v5, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->ct:J

    sub-long/2addr v3, v5

    const-wide/16 v5, 0xc8

    cmp-long v1, v3, v5

    if-lez v1, :cond_3

    .line 90
    iget v1, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->rz:F

    sget v3, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->uf:I

    int-to-float v4, v3

    cmpl-float v1, v1, v4

    if-gtz v1, :cond_4

    iget v1, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->uq:F

    int-to-float v3, v3

    cmpl-float v1, v1, v3

    if-lez v1, :cond_3

    goto :goto_1

    :cond_3
    move v2, p1

    .line 96
    :cond_4
    :goto_1
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iput p1, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->ay:F

    .line 97
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->ioy:F

    .line 98
    iget p1, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->ay:F

    iget v1, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->noq:I

    int-to-float v1, v1

    sub-float/2addr p1, v1

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    sget v1, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->uf:I

    int-to-float v1, v1

    cmpl-float p1, p1, v1

    if-gez p1, :cond_5

    iget p1, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->ioy:F

    iget v1, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->yo:I

    int-to-float v1, v1

    sub-float/2addr p1, v1

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    sget v1, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->uf:I

    int-to-float v1, v1

    cmpl-float p1, p1, v1

    if-ltz p1, :cond_a

    .line 99
    :cond_5
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->vg:Z

    goto/16 :goto_2

    .line 103
    :cond_6
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    iput v1, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->ay:F

    .line 104
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v1

    iput v1, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->ioy:F

    .line 105
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    iput-wide v4, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->fpz:J

    .line 107
    iget v1, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->ay:F

    iget v4, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->noq:I

    int-to-float v4, v4

    sub-float/2addr v1, v4

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    sget v4, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->uf:I

    int-to-float v4, v4

    cmpl-float v1, v1, v4

    if-gez v1, :cond_7

    iget v1, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->ioy:F

    iget v4, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->yo:I

    int-to-float v4, v4

    sub-float/2addr v1, v4

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    sget v4, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->uf:I

    int-to-float v4, v4

    cmpl-float v1, v1, v4

    if-ltz v1, :cond_8

    .line 108
    :cond_7
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->vg:Z

    .line 110
    :cond_8
    new-instance v1, Landroid/graphics/Point;

    iget v4, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->ay:F

    float-to-int v4, v4

    iget v5, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->ioy:F

    float-to-int v5, v5

    invoke-direct {v1, v4, v5}, Landroid/graphics/Point;-><init>(II)V

    if-eqz p1, :cond_0

    .line 111
    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/ahm/ahm;->rz(Landroid/view/View;)Z

    move-result v4

    if-nez v4, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    move-object v4, p1

    check-cast v4, Landroid/view/View;

    invoke-direct {p0, p1, v1}, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->kgy(Landroid/view/View;Landroid/graphics/Point;)Z

    move-result p1

    if-eqz p1, :cond_0

    return v2

    .line 66
    :cond_9
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    float-to-int v1, v1

    iput v1, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->noq:I

    .line 67
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v1

    float-to-int v1, v1

    iput v1, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->yo:I

    .line 68
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    iput v1, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->sx:F

    .line 69
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v1

    iput v1, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->gm:F

    .line 70
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iput-wide v3, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->lqi:J

    .line 71
    invoke-virtual {p2, v0}, Landroid/view/MotionEvent;->getToolType(I)I

    move-result v1

    iput v1, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->jpc:I

    .line 72
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getDeviceId()I

    move-result v1

    iput v1, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->ft:I

    .line 73
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getSource()I

    move-result v1

    iput v1, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->wy:I

    const/4 v1, 0x0

    .line 75
    iput v1, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->rz:F

    .line 76
    iput v1, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->uq:F

    .line 77
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iput-wide v3, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->ct:J

    .line 78
    iput-boolean v2, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->vg:Z

    .line 79
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->bmz:Landroid/view/View;

    .line 80
    invoke-static {p2}, Lcom/bytedance/sdk/openadsdk/core/nu/rz;->kgy(Landroid/view/MotionEvent;)V

    .line 81
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iput p1, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->kgy:F

    .line 82
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->ahm:F

    move v2, v0

    .line 122
    :cond_a
    :goto_2
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->ikw:Landroid/util/SparseArray;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v9

    new-instance v1, Lcom/bytedance/sdk/openadsdk/core/ahm/rz$kgy;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getSize()F

    move-result v3

    float-to-double v3, v3

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getPressure()F

    move-result p2

    float-to-double v5, p2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    invoke-direct/range {v1 .. v8}, Lcom/bytedance/sdk/openadsdk/core/ahm/rz$kgy;-><init>(IDDJ)V

    invoke-virtual {p1, v9, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return v0
.end method

.method public yo()Z
    .locals 1

    .line 166
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;->vg:Z

    return v0
.end method
