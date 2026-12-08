.class public Lcom/bytedance/adsdk/ahm/gf;
.super Landroid/graphics/drawable/Drawable;
.source "SourceFile"

# interfaces
.implements Landroid/graphics/drawable/Animatable;
.implements Landroid/graphics/drawable/Drawable$Callback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/adsdk/ahm/gf$ahm;,
        Lcom/bytedance/adsdk/ahm/gf$kgy;
    }
.end annotation


# instance fields
.field ahm:Lcom/bytedance/adsdk/ahm/rz;

.field private at:Lcom/bytedance/adsdk/ahm/ahm/ahm;

.field private ay:Z

.field private bmz:Landroid/graphics/RectF;

.field private final ct:Lcom/bytedance/adsdk/ahm/noq/rz;

.field private dg:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/graphics/Typeface;",
            ">;"
        }
    .end annotation
.end field

.field private fi:Z

.field private fpp:Z

.field private fpz:Lcom/bytedance/adsdk/ahm/fpp;

.field private final ft:Landroid/graphics/Matrix;

.field private ftg:Landroid/graphics/Matrix;

.field private gbb:Z

.field private gf:Lcom/bytedance/adsdk/ahm/gf$ahm;

.field private gm:I

.field private ikw:Landroid/graphics/Paint;

.field private ioy:Z

.field private jpc:Z

.field kgy:Ljava/lang/String;

.field private kus:Lcom/bytedance/adsdk/ahm/uq;

.field private lqi:Z

.field private mca:Landroid/graphics/Matrix;

.field private muf:Landroid/graphics/Rect;

.field private mw:Landroid/graphics/RectF;

.field private noq:Z

.field private final nu:Landroid/animation/ValueAnimator$AnimatorUpdateListener;

.field private final ra:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/bytedance/adsdk/ahm/gf$kgy;",
            ">;"
        }
    .end annotation
.end field

.field rz:Lcom/bytedance/adsdk/ahm/sx;

.field private sx:Lcom/bytedance/adsdk/ahm/rz/rz/ahm;

.field private twf:Ljava/lang/String;

.field private uf:Landroid/graphics/Canvas;

.field private um:Z

.field private uq:Lcom/bytedance/adsdk/ahm/yo;

.field private uxe:Landroid/graphics/Rect;

.field private vg:Landroid/graphics/Rect;

.field private vrj:Landroid/graphics/RectF;

.field private vs:Lcom/bytedance/adsdk/ahm/ahm/kgy;

.field private wl:Landroid/view/View;

.field private wy:Landroid/graphics/Bitmap;

.field private xh:Z

.field private yo:Z


# direct methods
.method public constructor <init>()V
    .locals 4

    .line 182
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 81
    new-instance v0, Lcom/bytedance/adsdk/ahm/noq/rz;

    invoke-direct {v0}, Lcom/bytedance/adsdk/ahm/noq/rz;-><init>()V

    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->ct:Lcom/bytedance/adsdk/ahm/noq/rz;

    const/4 v1, 0x1

    .line 84
    iput-boolean v1, p0, Lcom/bytedance/adsdk/ahm/gf;->noq:Z

    const/4 v2, 0x0

    .line 85
    iput-boolean v2, p0, Lcom/bytedance/adsdk/ahm/gf;->yo:Z

    .line 87
    iput-boolean v2, p0, Lcom/bytedance/adsdk/ahm/gf;->fi:Z

    .line 88
    sget-object v3, Lcom/bytedance/adsdk/ahm/gf$ahm;->kgy:Lcom/bytedance/adsdk/ahm/gf$ahm;

    iput-object v3, p0, Lcom/bytedance/adsdk/ahm/gf;->gf:Lcom/bytedance/adsdk/ahm/gf$ahm;

    .line 90
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, p0, Lcom/bytedance/adsdk/ahm/gf;->ra:Ljava/util/ArrayList;

    .line 91
    new-instance v3, Lcom/bytedance/adsdk/ahm/gf$1;

    invoke-direct {v3, p0}, Lcom/bytedance/adsdk/ahm/gf$1;-><init>(Lcom/bytedance/adsdk/ahm/gf;)V

    iput-object v3, p0, Lcom/bytedance/adsdk/ahm/gf;->nu:Landroid/animation/ValueAnimator$AnimatorUpdateListener;

    .line 125
    iput-boolean v2, p0, Lcom/bytedance/adsdk/ahm/gf;->um:Z

    .line 126
    iput-boolean v1, p0, Lcom/bytedance/adsdk/ahm/gf;->fpp:Z

    const/16 v1, 0xff

    .line 129
    iput v1, p0, Lcom/bytedance/adsdk/ahm/gf;->gm:I

    .line 134
    sget-object v1, Lcom/bytedance/adsdk/ahm/fpp;->kgy:Lcom/bytedance/adsdk/ahm/fpp;

    iput-object v1, p0, Lcom/bytedance/adsdk/ahm/gf;->fpz:Lcom/bytedance/adsdk/ahm/fpp;

    .line 138
    iput-boolean v2, p0, Lcom/bytedance/adsdk/ahm/gf;->jpc:Z

    .line 139
    new-instance v1, Landroid/graphics/Matrix;

    invoke-direct {v1}, Landroid/graphics/Matrix;-><init>()V

    iput-object v1, p0, Lcom/bytedance/adsdk/ahm/gf;->ft:Landroid/graphics/Matrix;

    .line 159
    iput-boolean v2, p0, Lcom/bytedance/adsdk/ahm/gf;->gbb:Z

    .line 183
    invoke-virtual {v0, v3}, Lcom/bytedance/adsdk/ahm/noq/rz;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    return-void
.end method

.method static synthetic ahm(Lcom/bytedance/adsdk/ahm/gf;)Lcom/bytedance/adsdk/ahm/noq/rz;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/bytedance/adsdk/ahm/gf;->ct:Lcom/bytedance/adsdk/ahm/noq/rz;

    return-object p0
.end method

.method private ahm(II)V
    .locals 3

    .line 1629
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->wy:Landroid/graphics/Bitmap;

    const/4 v1, 0x1

    if-eqz v0, :cond_3

    .line 1630
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    if-lt v0, p1, :cond_3

    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->wy:Landroid/graphics/Bitmap;

    .line 1631
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    if-ge v0, p2, :cond_0

    goto :goto_1

    .line 1636
    :cond_0
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->wy:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    if-gt v0, p1, :cond_2

    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->wy:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    if-le v0, p2, :cond_1

    goto :goto_0

    :cond_1
    return-void

    .line 1638
    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->wy:Landroid/graphics/Bitmap;

    const/4 v2, 0x0

    invoke-static {v0, v2, v2, p1, p2}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/adsdk/ahm/gf;->wy:Landroid/graphics/Bitmap;

    .line 1639
    iget-object p2, p0, Lcom/bytedance/adsdk/ahm/gf;->uf:Landroid/graphics/Canvas;

    invoke-virtual {p2, p1}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 1640
    iput-boolean v1, p0, Lcom/bytedance/adsdk/ahm/gf;->gbb:Z

    return-void

    .line 1633
    :cond_3
    :goto_1
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p1, p2, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/adsdk/ahm/gf;->wy:Landroid/graphics/Bitmap;

    .line 1634
    iget-object p2, p0, Lcom/bytedance/adsdk/ahm/gf;->uf:Landroid/graphics/Canvas;

    invoke-virtual {p2, p1}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 1635
    iput-boolean v1, p0, Lcom/bytedance/adsdk/ahm/gf;->gbb:Z

    return-void
.end method

.method private bmz()V
    .locals 4

    .line 386
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->uq:Lcom/bytedance/adsdk/ahm/yo;

    if-nez v0, :cond_0

    return-void

    .line 390
    :cond_0
    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/gf;->fpz:Lcom/bytedance/adsdk/ahm/fpp;

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 391
    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/yo;->kgy()Z

    move-result v3

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/yo;->ahm()I

    move-result v0

    .line 390
    invoke-virtual {v1, v2, v3, v0}, Lcom/bytedance/adsdk/ahm/fpp;->kgy(IZI)Z

    move-result v0

    iput-boolean v0, p0, Lcom/bytedance/adsdk/ahm/gf;->jpc:Z

    return-void
.end method

.method private ikw()Z
    .locals 1

    .line 1077
    iget-boolean v0, p0, Lcom/bytedance/adsdk/ahm/gf;->noq:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/bytedance/adsdk/ahm/gf;->yo:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method static synthetic kgy(Lcom/bytedance/adsdk/ahm/gf;)Lcom/bytedance/adsdk/ahm/rz/rz/ahm;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/bytedance/adsdk/ahm/gf;->sx:Lcom/bytedance/adsdk/ahm/rz/rz/ahm;

    return-object p0
.end method

.method private kgy(Landroid/content/Context;)V
    .locals 6

    .line 458
    iget-object v4, p0, Lcom/bytedance/adsdk/ahm/gf;->uq:Lcom/bytedance/adsdk/ahm/yo;

    if-nez v4, :cond_0

    return-void

    .line 462
    :cond_0
    new-instance v0, Lcom/bytedance/adsdk/ahm/rz/rz/ahm;

    .line 463
    invoke-static {v4}, Lcom/bytedance/adsdk/ahm/ct/ay;->kgy(Lcom/bytedance/adsdk/ahm/yo;)Lcom/bytedance/adsdk/ahm/rz/rz/ct;

    move-result-object v2

    invoke-virtual {v4}, Lcom/bytedance/adsdk/ahm/yo;->twf()Ljava/util/List;

    move-result-object v3

    move-object v1, p0

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lcom/bytedance/adsdk/ahm/rz/rz/ahm;-><init>(Lcom/bytedance/adsdk/ahm/gf;Lcom/bytedance/adsdk/ahm/rz/rz/ct;Ljava/util/List;Lcom/bytedance/adsdk/ahm/yo;Landroid/content/Context;)V

    iput-object v0, v1, Lcom/bytedance/adsdk/ahm/gf;->sx:Lcom/bytedance/adsdk/ahm/rz/rz/ahm;

    .line 464
    iget-boolean p1, v1, Lcom/bytedance/adsdk/ahm/gf;->ioy:Z

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    .line 465
    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ahm/rz/rz/ahm;->kgy(Z)V

    .line 467
    :cond_1
    iget-object p1, v1, Lcom/bytedance/adsdk/ahm/gf;->sx:Lcom/bytedance/adsdk/ahm/rz/rz/ahm;

    iget-boolean v0, v1, Lcom/bytedance/adsdk/ahm/gf;->fpp:Z

    invoke-virtual {p1, v0}, Lcom/bytedance/adsdk/ahm/rz/rz/ahm;->ahm(Z)V

    return-void
.end method

.method private kgy(Landroid/graphics/Canvas;)V
    .locals 5

    .line 1512
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->sx:Lcom/bytedance/adsdk/ahm/rz/rz/ahm;

    .line 1513
    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/gf;->uq:Lcom/bytedance/adsdk/ahm/yo;

    if-eqz v0, :cond_2

    if-nez v1, :cond_0

    goto :goto_0

    .line 1518
    :cond_0
    iget-object v2, p0, Lcom/bytedance/adsdk/ahm/gf;->ft:Landroid/graphics/Matrix;

    invoke-virtual {v2}, Landroid/graphics/Matrix;->reset()V

    .line 1519
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/gf;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    .line 1520
    invoke-virtual {v2}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    .line 1522
    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v1}, Lcom/bytedance/adsdk/ahm/yo;->uq()Landroid/graphics/Rect;

    move-result-object v4

    invoke-virtual {v4}, Landroid/graphics/Rect;->width()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v3, v4

    .line 1523
    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v1}, Lcom/bytedance/adsdk/ahm/yo;->uq()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v4, v1

    .line 1525
    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/gf;->ft:Landroid/graphics/Matrix;

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Matrix;->preScale(FF)Z

    .line 1526
    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/gf;->ft:Landroid/graphics/Matrix;

    iget v3, v2, Landroid/graphics/Rect;->left:I

    int-to-float v3, v3

    iget v2, v2, Landroid/graphics/Rect;->top:I

    int-to-float v2, v2

    invoke-virtual {v1, v3, v2}, Landroid/graphics/Matrix;->preTranslate(FF)Z

    .line 1528
    :cond_1
    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/gf;->ft:Landroid/graphics/Matrix;

    iget v2, p0, Lcom/bytedance/adsdk/ahm/gf;->gm:I

    invoke-virtual {v0, p1, v1, v2}, Lcom/bytedance/adsdk/ahm/rz/rz/ahm;->kgy(Landroid/graphics/Canvas;Landroid/graphics/Matrix;I)V

    :cond_2
    :goto_0
    return-void
.end method

.method private kgy(Landroid/graphics/Canvas;Lcom/bytedance/adsdk/ahm/rz/rz/ahm;)V
    .locals 8

    .line 1543
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->uq:Lcom/bytedance/adsdk/ahm/yo;

    if-eqz v0, :cond_5

    if-nez p2, :cond_0

    goto/16 :goto_1

    .line 1546
    :cond_0
    invoke-direct {p0}, Lcom/bytedance/adsdk/ahm/gf;->mw()V

    .line 1549
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->mca:Landroid/graphics/Matrix;

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->getMatrix(Landroid/graphics/Matrix;)V

    .line 1552
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->vg:Landroid/graphics/Rect;

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->getClipBounds(Landroid/graphics/Rect;)Z

    .line 1553
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->vg:Landroid/graphics/Rect;

    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/gf;->bmz:Landroid/graphics/RectF;

    invoke-direct {p0, v0, v1}, Lcom/bytedance/adsdk/ahm/gf;->kgy(Landroid/graphics/Rect;Landroid/graphics/RectF;)V

    .line 1554
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->mca:Landroid/graphics/Matrix;

    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/gf;->bmz:Landroid/graphics/RectF;

    invoke-virtual {v0, v1}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    .line 1555
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->bmz:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/gf;->vg:Landroid/graphics/Rect;

    invoke-direct {p0, v0, v1}, Lcom/bytedance/adsdk/ahm/gf;->kgy(Landroid/graphics/RectF;Landroid/graphics/Rect;)V

    .line 1557
    iget-boolean v0, p0, Lcom/bytedance/adsdk/ahm/gf;->fpp:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 1560
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->mw:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/gf;->getIntrinsicWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/gf;->getIntrinsicHeight()I

    move-result v3

    int-to-float v3, v3

    const/4 v4, 0x0

    invoke-virtual {v0, v4, v4, v2, v3}, Landroid/graphics/RectF;->set(FFFF)V

    goto :goto_0

    .line 1563
    :cond_1
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->mw:Landroid/graphics/RectF;

    const/4 v2, 0x0

    invoke-virtual {p2, v0, v2, v1}, Lcom/bytedance/adsdk/ahm/rz/rz/ahm;->kgy(Landroid/graphics/RectF;Landroid/graphics/Matrix;Z)V

    .line 1566
    :goto_0
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->mca:Landroid/graphics/Matrix;

    iget-object v2, p0, Lcom/bytedance/adsdk/ahm/gf;->mw:Landroid/graphics/RectF;

    invoke-virtual {v0, v2}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    .line 1570
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/gf;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 1571
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/gf;->getIntrinsicWidth()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v2, v3

    .line 1572
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/gf;->getIntrinsicHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v0, v3

    .line 1573
    iget-object v3, p0, Lcom/bytedance/adsdk/ahm/gf;->mw:Landroid/graphics/RectF;

    invoke-direct {p0, v3, v2, v0}, Lcom/bytedance/adsdk/ahm/gf;->kgy(Landroid/graphics/RectF;FF)V

    .line 1575
    invoke-direct {p0}, Lcom/bytedance/adsdk/ahm/gf;->mca()Z

    move-result v3

    if-nez v3, :cond_2

    .line 1576
    iget-object v3, p0, Lcom/bytedance/adsdk/ahm/gf;->mw:Landroid/graphics/RectF;

    iget-object v4, p0, Lcom/bytedance/adsdk/ahm/gf;->vg:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->left:I

    int-to-float v4, v4

    iget-object v5, p0, Lcom/bytedance/adsdk/ahm/gf;->vg:Landroid/graphics/Rect;

    iget v5, v5, Landroid/graphics/Rect;->top:I

    int-to-float v5, v5

    iget-object v6, p0, Lcom/bytedance/adsdk/ahm/gf;->vg:Landroid/graphics/Rect;

    iget v6, v6, Landroid/graphics/Rect;->right:I

    int-to-float v6, v6

    iget-object v7, p0, Lcom/bytedance/adsdk/ahm/gf;->vg:Landroid/graphics/Rect;

    iget v7, v7, Landroid/graphics/Rect;->bottom:I

    int-to-float v7, v7

    invoke-virtual {v3, v4, v5, v6, v7}, Landroid/graphics/RectF;->intersect(FFFF)Z

    .line 1579
    :cond_2
    iget-object v3, p0, Lcom/bytedance/adsdk/ahm/gf;->mw:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v3

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v3

    double-to-int v3, v3

    .line 1580
    iget-object v4, p0, Lcom/bytedance/adsdk/ahm/gf;->mw:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->height()F

    move-result v4

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v4

    double-to-int v4, v4

    if-eqz v3, :cond_5

    if-nez v4, :cond_3

    goto :goto_1

    .line 1586
    :cond_3
    invoke-direct {p0, v3, v4}, Lcom/bytedance/adsdk/ahm/gf;->ahm(II)V

    .line 1588
    iget-boolean v5, p0, Lcom/bytedance/adsdk/ahm/gf;->gbb:Z

    if-eqz v5, :cond_4

    .line 1589
    iget-object v5, p0, Lcom/bytedance/adsdk/ahm/gf;->ft:Landroid/graphics/Matrix;

    iget-object v6, p0, Lcom/bytedance/adsdk/ahm/gf;->mca:Landroid/graphics/Matrix;

    invoke-virtual {v5, v6}, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V

    .line 1590
    iget-object v5, p0, Lcom/bytedance/adsdk/ahm/gf;->ft:Landroid/graphics/Matrix;

    invoke-virtual {v5, v2, v0}, Landroid/graphics/Matrix;->preScale(FF)Z

    .line 1593
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->ft:Landroid/graphics/Matrix;

    iget-object v2, p0, Lcom/bytedance/adsdk/ahm/gf;->mw:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    neg-float v2, v2

    iget-object v5, p0, Lcom/bytedance/adsdk/ahm/gf;->mw:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->top:F

    neg-float v5, v5

    invoke-virtual {v0, v2, v5}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 1595
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->wy:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Landroid/graphics/Bitmap;->eraseColor(I)V

    .line 1596
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->uf:Landroid/graphics/Canvas;

    iget-object v2, p0, Lcom/bytedance/adsdk/ahm/gf;->ft:Landroid/graphics/Matrix;

    iget v5, p0, Lcom/bytedance/adsdk/ahm/gf;->gm:I

    invoke-virtual {p2, v0, v2, v5}, Lcom/bytedance/adsdk/ahm/rz/rz/ahm;->kgy(Landroid/graphics/Canvas;Landroid/graphics/Matrix;I)V

    .line 1603
    iget-object p2, p0, Lcom/bytedance/adsdk/ahm/gf;->mca:Landroid/graphics/Matrix;

    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->ftg:Landroid/graphics/Matrix;

    invoke-virtual {p2, v0}, Landroid/graphics/Matrix;->invert(Landroid/graphics/Matrix;)Z

    .line 1604
    iget-object p2, p0, Lcom/bytedance/adsdk/ahm/gf;->ftg:Landroid/graphics/Matrix;

    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->vrj:Landroid/graphics/RectF;

    iget-object v2, p0, Lcom/bytedance/adsdk/ahm/gf;->mw:Landroid/graphics/RectF;

    invoke-virtual {p2, v0, v2}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    .line 1605
    iget-object p2, p0, Lcom/bytedance/adsdk/ahm/gf;->vrj:Landroid/graphics/RectF;

    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->muf:Landroid/graphics/Rect;

    invoke-direct {p0, p2, v0}, Lcom/bytedance/adsdk/ahm/gf;->kgy(Landroid/graphics/RectF;Landroid/graphics/Rect;)V

    .line 1608
    :cond_4
    iget-object p2, p0, Lcom/bytedance/adsdk/ahm/gf;->uxe:Landroid/graphics/Rect;

    invoke-virtual {p2, v1, v1, v3, v4}, Landroid/graphics/Rect;->set(IIII)V

    .line 1609
    iget-object p2, p0, Lcom/bytedance/adsdk/ahm/gf;->wy:Landroid/graphics/Bitmap;

    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->uxe:Landroid/graphics/Rect;

    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/gf;->muf:Landroid/graphics/Rect;

    iget-object v2, p0, Lcom/bytedance/adsdk/ahm/gf;->ikw:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v0, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    :cond_5
    :goto_1
    return-void
.end method

.method private kgy(Landroid/graphics/Rect;Landroid/graphics/RectF;)V
    .locals 3

    .line 1660
    iget v0, p1, Landroid/graphics/Rect;->left:I

    int-to-float v0, v0

    iget v1, p1, Landroid/graphics/Rect;->top:I

    int-to-float v1, v1

    iget v2, p1, Landroid/graphics/Rect;->right:I

    int-to-float v2, v2

    iget p1, p1, Landroid/graphics/Rect;->bottom:I

    int-to-float p1, p1

    invoke-virtual {p2, v0, v1, v2, p1}, Landroid/graphics/RectF;->set(FFFF)V

    return-void
.end method

.method private kgy(Landroid/graphics/RectF;FF)V
    .locals 3

    .line 1668
    iget v0, p1, Landroid/graphics/RectF;->left:F

    mul-float/2addr v0, p2

    iget v1, p1, Landroid/graphics/RectF;->top:F

    mul-float/2addr v1, p3

    iget v2, p1, Landroid/graphics/RectF;->right:F

    mul-float/2addr v2, p2

    iget p2, p1, Landroid/graphics/RectF;->bottom:F

    mul-float/2addr p2, p3

    invoke-virtual {p1, v0, v1, v2, p2}, Landroid/graphics/RectF;->set(FFFF)V

    return-void
.end method

.method private kgy(Landroid/graphics/RectF;Landroid/graphics/Rect;)V
    .locals 5

    .line 1648
    iget v0, p1, Landroid/graphics/RectF;->left:F

    float-to-double v0, v0

    .line 1649
    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    double-to-int v0, v0

    iget v1, p1, Landroid/graphics/RectF;->top:F

    float-to-double v1, v1

    .line 1650
    invoke-static {v1, v2}, Ljava/lang/Math;->floor(D)D

    move-result-wide v1

    double-to-int v1, v1

    iget v2, p1, Landroid/graphics/RectF;->right:F

    float-to-double v2, v2

    .line 1651
    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2

    double-to-int v2, v2

    iget p1, p1, Landroid/graphics/RectF;->bottom:F

    float-to-double v3, p1

    .line 1652
    invoke-static {v3, v4}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v3

    double-to-int p1, v3

    .line 1648
    invoke-virtual {p2, v0, v1, v2, p1}, Landroid/graphics/Rect;->set(IIII)V

    return-void
.end method

.method private mca()Z
    .locals 3

    .line 1682
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/gf;->getCallback()Landroid/graphics/drawable/Drawable$Callback;

    move-result-object v0

    .line 1683
    instance-of v1, v0, Landroid/view/View;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return v2

    .line 1687
    :cond_0
    check-cast v0, Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 1688
    instance-of v1, v0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_1

    .line 1689
    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getClipChildren()Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x1

    return v0

    :cond_1
    return v2
.end method

.method private muf()Lcom/bytedance/adsdk/ahm/ahm/kgy;
    .locals 3

    .line 1405
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/gf;->getCallback()Landroid/graphics/drawable/Drawable$Callback;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 1410
    :cond_0
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->vs:Lcom/bytedance/adsdk/ahm/ahm/kgy;

    if-nez v0, :cond_1

    .line 1411
    new-instance v0, Lcom/bytedance/adsdk/ahm/ahm/kgy;

    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/gf;->getCallback()Landroid/graphics/drawable/Drawable$Callback;

    move-result-object v1

    iget-object v2, p0, Lcom/bytedance/adsdk/ahm/gf;->ahm:Lcom/bytedance/adsdk/ahm/rz;

    invoke-direct {v0, v1, v2}, Lcom/bytedance/adsdk/ahm/ahm/kgy;-><init>(Landroid/graphics/drawable/Drawable$Callback;Lcom/bytedance/adsdk/ahm/rz;)V

    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->vs:Lcom/bytedance/adsdk/ahm/ahm/kgy;

    .line 1412
    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/gf;->kgy:Ljava/lang/String;

    if-eqz v1, :cond_1

    .line 1414
    invoke-virtual {v0, v1}, Lcom/bytedance/adsdk/ahm/ahm/kgy;->kgy(Ljava/lang/String;)V

    .line 1418
    :cond_1
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->vs:Lcom/bytedance/adsdk/ahm/ahm/kgy;

    return-object v0
.end method

.method private mw()V
    .locals 1

    .line 1613
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->uf:Landroid/graphics/Canvas;

    if-eqz v0, :cond_0

    return-void

    .line 1616
    :cond_0
    new-instance v0, Landroid/graphics/Canvas;

    invoke-direct {v0}, Landroid/graphics/Canvas;-><init>()V

    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->uf:Landroid/graphics/Canvas;

    .line 1617
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->mw:Landroid/graphics/RectF;

    .line 1618
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->mca:Landroid/graphics/Matrix;

    .line 1619
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->ftg:Landroid/graphics/Matrix;

    .line 1620
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->vg:Landroid/graphics/Rect;

    .line 1621
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->bmz:Landroid/graphics/RectF;

    .line 1622
    new-instance v0, Lcom/bytedance/adsdk/ahm/kgy/kgy;

    invoke-direct {v0}, Lcom/bytedance/adsdk/ahm/kgy/kgy;-><init>()V

    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->ikw:Landroid/graphics/Paint;

    .line 1623
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->uxe:Landroid/graphics/Rect;

    .line 1624
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->muf:Landroid/graphics/Rect;

    .line 1625
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->vrj:Landroid/graphics/RectF;

    return-void
.end method

.method private uxe()Lcom/bytedance/adsdk/ahm/ahm/ahm;
    .locals 5

    .line 1366
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->at:Lcom/bytedance/adsdk/ahm/ahm/ahm;

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/bytedance/adsdk/ahm/gf;->vrj()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/adsdk/ahm/ahm/ahm;->kgy(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 1367
    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->at:Lcom/bytedance/adsdk/ahm/ahm/ahm;

    .line 1370
    :cond_0
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->at:Lcom/bytedance/adsdk/ahm/ahm/ahm;

    if-nez v0, :cond_1

    .line 1371
    new-instance v0, Lcom/bytedance/adsdk/ahm/ahm/ahm;

    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/gf;->getCallback()Landroid/graphics/drawable/Drawable$Callback;

    move-result-object v1

    iget-object v2, p0, Lcom/bytedance/adsdk/ahm/gf;->twf:Ljava/lang/String;

    iget-object v3, p0, Lcom/bytedance/adsdk/ahm/gf;->kus:Lcom/bytedance/adsdk/ahm/uq;

    iget-object v4, p0, Lcom/bytedance/adsdk/ahm/gf;->uq:Lcom/bytedance/adsdk/ahm/yo;

    .line 1372
    invoke-virtual {v4}, Lcom/bytedance/adsdk/ahm/yo;->dg()Ljava/util/Map;

    move-result-object v4

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/bytedance/adsdk/ahm/ahm/ahm;-><init>(Landroid/graphics/drawable/Drawable$Callback;Ljava/lang/String;Lcom/bytedance/adsdk/ahm/uq;Ljava/util/Map;)V

    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->at:Lcom/bytedance/adsdk/ahm/ahm/ahm;

    .line 1375
    :cond_1
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->at:Lcom/bytedance/adsdk/ahm/ahm/ahm;

    return-object v0
.end method

.method private vrj()Landroid/content/Context;
    .locals 3

    .line 1442
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/gf;->getCallback()Landroid/graphics/drawable/Drawable$Callback;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 1447
    :cond_0
    instance-of v2, v0, Landroid/view/View;

    if-eqz v2, :cond_1

    .line 1448
    check-cast v0, Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    return-object v0

    :cond_1
    return-object v1
.end method


# virtual methods
.method public ahm()Lcom/bytedance/adsdk/ahm/rz/rz/ahm;
    .locals 1

    .line 255
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->sx:Lcom/bytedance/adsdk/ahm/rz/rz/ahm;

    return-object v0
.end method

.method public ahm(F)V
    .locals 3

    .line 747
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->uq:Lcom/bytedance/adsdk/ahm/yo;

    if-nez v0, :cond_0

    .line 748
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->ra:Ljava/util/ArrayList;

    new-instance v1, Lcom/bytedance/adsdk/ahm/gf$11;

    invoke-direct {v1, p0, p1}, Lcom/bytedance/adsdk/ahm/gf$11;-><init>(Lcom/bytedance/adsdk/ahm/gf;F)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    .line 756
    :cond_0
    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/gf;->ct:Lcom/bytedance/adsdk/ahm/noq/rz;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/yo;->noq()F

    move-result v0

    iget-object v2, p0, Lcom/bytedance/adsdk/ahm/gf;->uq:Lcom/bytedance/adsdk/ahm/yo;

    invoke-virtual {v2}, Lcom/bytedance/adsdk/ahm/yo;->yo()F

    move-result v2

    invoke-static {v0, v2, p1}, Lcom/bytedance/adsdk/ahm/noq/ct;->kgy(FFF)F

    move-result p1

    invoke-virtual {v1, p1}, Lcom/bytedance/adsdk/ahm/noq/rz;->ahm(F)V

    return-void
.end method

.method public ahm(I)V
    .locals 2

    .line 724
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->uq:Lcom/bytedance/adsdk/ahm/yo;

    if-nez v0, :cond_0

    .line 725
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->ra:Ljava/util/ArrayList;

    new-instance v1, Lcom/bytedance/adsdk/ahm/gf$10;

    invoke-direct {v1, p0, p1}, Lcom/bytedance/adsdk/ahm/gf$10;-><init>(Lcom/bytedance/adsdk/ahm/gf;I)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    .line 733
    :cond_0
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->ct:Lcom/bytedance/adsdk/ahm/noq/rz;

    int-to-float p1, p1

    const v1, 0x3f7d70a4    # 0.99f

    add-float/2addr p1, v1

    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ahm/noq/rz;->ahm(F)V

    return-void
.end method

.method public ahm(Landroid/animation/Animator$AnimatorListener;)V
    .locals 1

    .line 942
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->ct:Lcom/bytedance/adsdk/ahm/noq/rz;

    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ahm/noq/rz;->removeListener(Landroid/animation/Animator$AnimatorListener;)V

    return-void
.end method

.method public ahm(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
    .locals 1

    .line 929
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->ct:Lcom/bytedance/adsdk/ahm/noq/rz;

    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ahm/noq/rz;->removeUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    return-void
.end method

.method public ahm(Ljava/lang/String;)V
    .locals 3

    .line 765
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->uq:Lcom/bytedance/adsdk/ahm/yo;

    if-nez v0, :cond_0

    .line 766
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->ra:Ljava/util/ArrayList;

    new-instance v1, Lcom/bytedance/adsdk/ahm/gf$12;

    invoke-direct {v1, p0, p1}, Lcom/bytedance/adsdk/ahm/gf$12;-><init>(Lcom/bytedance/adsdk/ahm/gf;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    .line 774
    :cond_0
    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ahm/yo;->rz(Ljava/lang/String;)Lcom/bytedance/adsdk/ahm/rz/noq;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 778
    iget p1, v0, Lcom/bytedance/adsdk/ahm/rz/noq;->kgy:F

    float-to-int p1, p1

    invoke-virtual {p0, p1}, Lcom/bytedance/adsdk/ahm/gf;->kgy(I)V

    return-void

    .line 776
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Cannot find marker with name "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "."

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public ahm(Z)V
    .locals 0

    .line 298
    iput-boolean p1, p0, Lcom/bytedance/adsdk/ahm/gf;->um:Z

    return-void
.end method

.method public at()V
    .locals 1

    .line 637
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->ra:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 638
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->ct:Lcom/bytedance/adsdk/ahm/noq/rz;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/noq/rz;->at()V

    .line 639
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/gf;->isVisible()Z

    move-result v0

    if-nez v0, :cond_0

    .line 640
    sget-object v0, Lcom/bytedance/adsdk/ahm/gf$ahm;->kgy:Lcom/bytedance/adsdk/ahm/gf$ahm;

    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->gf:Lcom/bytedance/adsdk/ahm/gf$ahm;

    :cond_0
    return-void
.end method

.method public ay()Z
    .locals 1

    .line 1062
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->ct:Lcom/bytedance/adsdk/ahm/noq/rz;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 1065
    :cond_0
    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/noq/rz;->isRunning()Z

    move-result v0

    return v0
.end method

.method public ct(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 1

    .line 1338
    invoke-direct {p0}, Lcom/bytedance/adsdk/ahm/gf;->uxe()Lcom/bytedance/adsdk/ahm/ahm/ahm;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1340
    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ahm/ahm/ahm;->kgy(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public ct(I)V
    .locals 1

    .line 1039
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->ct:Lcom/bytedance/adsdk/ahm/noq/rz;

    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ahm/noq/rz;->setRepeatCount(I)V

    return-void
.end method

.method public ct(Z)V
    .locals 0

    .line 443
    iput-boolean p1, p0, Lcom/bytedance/adsdk/ahm/gf;->lqi:Z

    return-void
.end method

.method public ct()Z
    .locals 1

    .line 308
    iget-boolean v0, p0, Lcom/bytedance/adsdk/ahm/gf;->um:Z

    return v0
.end method

.method public dg()F
    .locals 1

    .line 921
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->ct:Lcom/bytedance/adsdk/ahm/noq/rz;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/noq/rz;->ra()F

    move-result v0

    return v0
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .locals 2

    .line 531
    const-string v0, "Drawable#draw"

    invoke-static {v0}, Lcom/bytedance/adsdk/ahm/ct;->kgy(Ljava/lang/String;)V

    .line 535
    :try_start_0
    iget-boolean v1, p0, Lcom/bytedance/adsdk/ahm/gf;->jpc:Z

    if-eqz v1, :cond_0

    .line 536
    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/gf;->sx:Lcom/bytedance/adsdk/ahm/rz/rz/ahm;

    invoke-direct {p0, p1, v1}, Lcom/bytedance/adsdk/ahm/gf;->kgy(Landroid/graphics/Canvas;Lcom/bytedance/adsdk/ahm/rz/rz/ahm;)V

    goto :goto_0

    .line 538
    :cond_0
    invoke-direct {p0, p1}, Lcom/bytedance/adsdk/ahm/gf;->kgy(Landroid/graphics/Canvas;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_0
    const/4 p1, 0x0

    .line 551
    iput-boolean p1, p0, Lcom/bytedance/adsdk/ahm/gf;->gbb:Z

    .line 552
    invoke-static {v0}, Lcom/bytedance/adsdk/ahm/ct;->ahm(Ljava/lang/String;)F

    return-void
.end method

.method public fi()Lcom/bytedance/adsdk/ahm/um;
    .locals 1

    .line 423
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->uq:Lcom/bytedance/adsdk/ahm/yo;

    if-eqz v0, :cond_0

    .line 424
    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/yo;->rz()Lcom/bytedance/adsdk/ahm/um;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public fi(Z)V
    .locals 1

    .line 1112
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->ct:Lcom/bytedance/adsdk/ahm/noq/rz;

    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ahm/noq/rz;->rz(Z)V

    return-void
.end method

.method public fpp()I
    .locals 1

    .line 982
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->ct:Lcom/bytedance/adsdk/ahm/noq/rz;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/noq/rz;->yo()F

    move-result v0

    float-to-int v0, v0

    return v0
.end method

.method public fpz()Z
    .locals 1

    .line 1172
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->dg:Ljava/util/Map;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->rz:Lcom/bytedance/adsdk/ahm/sx;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->uq:Lcom/bytedance/adsdk/ahm/yo;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/yo;->kus()Landroid/util/SparseArray;

    move-result-object v0

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public ft()V
    .locals 1

    .line 1180
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->ra:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 1181
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->ct:Lcom/bytedance/adsdk/ahm/noq/rz;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/noq/rz;->cancel()V

    .line 1182
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/gf;->isVisible()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1183
    sget-object v0, Lcom/bytedance/adsdk/ahm/gf$ahm;->kgy:Lcom/bytedance/adsdk/ahm/gf$ahm;

    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->gf:Lcom/bytedance/adsdk/ahm/gf$ahm;

    :cond_0
    return-void
.end method

.method public getAlpha()I
    .locals 1

    .line 516
    iget v0, p0, Lcom/bytedance/adsdk/ahm/gf;->gm:I

    return v0
.end method

.method public getIntrinsicHeight()I
    .locals 1

    .line 1207
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->uq:Lcom/bytedance/adsdk/ahm/yo;

    if-nez v0, :cond_0

    const/4 v0, -0x1

    return v0

    :cond_0
    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/yo;->uq()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    return v0
.end method

.method public getIntrinsicWidth()I
    .locals 1

    .line 1202
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->uq:Lcom/bytedance/adsdk/ahm/yo;

    if-nez v0, :cond_0

    const/4 v0, -0x1

    return v0

    :cond_0
    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/yo;->uq()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    return v0
.end method

.method public getOpacity()I
    .locals 1

    const/4 v0, -0x3

    return v0
.end method

.method public gf()Z
    .locals 1

    .line 454
    iget-boolean v0, p0, Lcom/bytedance/adsdk/ahm/gf;->lqi:Z

    return v0
.end method

.method public gm()I
    .locals 1

    .line 1049
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->ct:Lcom/bytedance/adsdk/ahm/noq/rz;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/noq/rz;->getRepeatCount()I

    move-result v0

    return v0
.end method

.method public invalidateDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    .line 1483
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/gf;->getCallback()Landroid/graphics/drawable/Drawable$Callback;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 1487
    :cond_0
    invoke-interface {p1, p0}, Landroid/graphics/drawable/Drawable$Callback;->invalidateDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public invalidateSelf()V
    .locals 1

    .line 498
    iget-boolean v0, p0, Lcom/bytedance/adsdk/ahm/gf;->gbb:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 501
    iput-boolean v0, p0, Lcom/bytedance/adsdk/ahm/gf;->gbb:Z

    .line 502
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/gf;->getCallback()Landroid/graphics/drawable/Drawable$Callback;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 504
    invoke-interface {v0, p0}, Landroid/graphics/drawable/Drawable$Callback;->invalidateDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method ioy()Z
    .locals 2

    .line 1069
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/gf;->isVisible()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1070
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->ct:Lcom/bytedance/adsdk/ahm/noq/rz;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/noq/rz;->isRunning()Z

    move-result v0

    return v0

    .line 1072
    :cond_0
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->gf:Lcom/bytedance/adsdk/ahm/gf$ahm;

    sget-object v1, Lcom/bytedance/adsdk/ahm/gf$ahm;->ahm:Lcom/bytedance/adsdk/ahm/gf$ahm;

    if-eq v0, v1, :cond_2

    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->gf:Lcom/bytedance/adsdk/ahm/gf$ahm;

    sget-object v1, Lcom/bytedance/adsdk/ahm/gf$ahm;->rz:Lcom/bytedance/adsdk/ahm/gf$ahm;

    if-ne v0, v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    return v0

    :cond_2
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method public isRunning()Z
    .locals 1

    .line 598
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/gf;->ay()Z

    move-result v0

    return v0
.end method

.method public jpc()Lcom/bytedance/adsdk/ahm/yo;
    .locals 1

    .line 1176
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->uq:Lcom/bytedance/adsdk/ahm/yo;

    return-object v0
.end method

.method public kgy(Ljava/lang/String;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 1

    .line 1297
    invoke-direct {p0}, Lcom/bytedance/adsdk/ahm/gf;->uxe()Lcom/bytedance/adsdk/ahm/ahm/ahm;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 1303
    :cond_0
    invoke-virtual {v0, p1, p2}, Lcom/bytedance/adsdk/ahm/ahm/ahm;->kgy(Ljava/lang/String;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 1304
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/gf;->invalidateSelf()V

    return-object p1
.end method

.method public kgy(Lcom/bytedance/adsdk/ahm/rz/rz;)Landroid/graphics/Typeface;
    .locals 3

    .line 1381
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->dg:Ljava/util/Map;

    if-eqz v0, :cond_2

    .line 1383
    invoke-virtual {p1}, Lcom/bytedance/adsdk/ahm/rz/rz;->kgy()Ljava/lang/String;

    move-result-object v1

    .line 1384
    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1385
    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Typeface;

    return-object p1

    .line 1387
    :cond_0
    invoke-virtual {p1}, Lcom/bytedance/adsdk/ahm/rz/rz;->ahm()Ljava/lang/String;

    move-result-object v1

    .line 1388
    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 1389
    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Typeface;

    return-object p1

    .line 1391
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lcom/bytedance/adsdk/ahm/rz/rz;->kgy()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "-"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Lcom/bytedance/adsdk/ahm/rz/rz;->rz()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1392
    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 1393
    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Typeface;

    return-object p1

    .line 1397
    :cond_2
    invoke-direct {p0}, Lcom/bytedance/adsdk/ahm/gf;->muf()Lcom/bytedance/adsdk/ahm/ahm/kgy;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 1399
    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ahm/ahm/kgy;->kgy(Lcom/bytedance/adsdk/ahm/rz/rz;)Landroid/graphics/Typeface;

    move-result-object p1

    return-object p1

    :cond_3
    const/4 p1, 0x0

    return-object p1
.end method

.method public kgy()Landroid/view/View;
    .locals 1

    .line 191
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->wl:Landroid/view/View;

    return-object v0
.end method

.method public kgy(F)V
    .locals 2

    .line 705
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->uq:Lcom/bytedance/adsdk/ahm/yo;

    if-nez v0, :cond_0

    .line 706
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->ra:Ljava/util/ArrayList;

    new-instance v1, Lcom/bytedance/adsdk/ahm/gf$9;

    invoke-direct {v1, p0, p1}, Lcom/bytedance/adsdk/ahm/gf$9;-><init>(Lcom/bytedance/adsdk/ahm/gf;F)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    .line 714
    :cond_0
    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/yo;->noq()F

    move-result v0

    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/gf;->uq:Lcom/bytedance/adsdk/ahm/yo;

    invoke-virtual {v1}, Lcom/bytedance/adsdk/ahm/yo;->yo()F

    move-result v1

    invoke-static {v0, v1, p1}, Lcom/bytedance/adsdk/ahm/noq/ct;->kgy(FFF)F

    move-result p1

    float-to-int p1, p1

    invoke-virtual {p0, p1}, Lcom/bytedance/adsdk/ahm/gf;->kgy(I)V

    return-void
.end method

.method public kgy(I)V
    .locals 2

    .line 682
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->uq:Lcom/bytedance/adsdk/ahm/yo;

    if-nez v0, :cond_0

    .line 683
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->ra:Ljava/util/ArrayList;

    new-instance v1, Lcom/bytedance/adsdk/ahm/gf$8;

    invoke-direct {v1, p0, p1}, Lcom/bytedance/adsdk/ahm/gf$8;-><init>(Lcom/bytedance/adsdk/ahm/gf;I)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    .line 691
    :cond_0
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->ct:Lcom/bytedance/adsdk/ahm/noq/rz;

    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ahm/noq/rz;->kgy(I)V

    return-void
.end method

.method public kgy(II)V
    .locals 2

    .line 865
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->uq:Lcom/bytedance/adsdk/ahm/yo;

    if-nez v0, :cond_0

    .line 866
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->ra:Ljava/util/ArrayList;

    new-instance v1, Lcom/bytedance/adsdk/ahm/gf$3;

    invoke-direct {v1, p0, p1, p2}, Lcom/bytedance/adsdk/ahm/gf$3;-><init>(Lcom/bytedance/adsdk/ahm/gf;II)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    .line 875
    :cond_0
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->ct:Lcom/bytedance/adsdk/ahm/noq/rz;

    int-to-float p1, p1

    int-to-float p2, p2

    const v1, 0x3f7d70a4    # 0.99f

    add-float/2addr p2, v1

    invoke-virtual {v0, p1, p2}, Lcom/bytedance/adsdk/ahm/noq/rz;->kgy(FF)V

    return-void
.end method

.method public kgy(Landroid/animation/Animator$AnimatorListener;)V
    .locals 1

    .line 938
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->ct:Lcom/bytedance/adsdk/ahm/noq/rz;

    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ahm/noq/rz;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    return-void
.end method

.method public kgy(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
    .locals 1

    .line 925
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->ct:Lcom/bytedance/adsdk/ahm/noq/rz;

    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ahm/noq/rz;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    return-void
.end method

.method public kgy(Landroid/view/View;)V
    .locals 0

    .line 187
    iput-object p1, p0, Lcom/bytedance/adsdk/ahm/gf;->wl:Landroid/view/View;

    return-void
.end method

.method public kgy(Lcom/bytedance/adsdk/ahm/fpp;)V
    .locals 0

    .line 373
    iput-object p1, p0, Lcom/bytedance/adsdk/ahm/gf;->fpz:Lcom/bytedance/adsdk/ahm/fpp;

    .line 374
    invoke-direct {p0}, Lcom/bytedance/adsdk/ahm/gf;->bmz()V

    return-void
.end method

.method public kgy(Lcom/bytedance/adsdk/ahm/rz;)V
    .locals 1

    .line 1137
    iput-object p1, p0, Lcom/bytedance/adsdk/ahm/gf;->ahm:Lcom/bytedance/adsdk/ahm/rz;

    .line 1138
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->vs:Lcom/bytedance/adsdk/ahm/ahm/kgy;

    if-eqz v0, :cond_0

    .line 1139
    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ahm/ahm/kgy;->kgy(Lcom/bytedance/adsdk/ahm/rz;)V

    :cond_0
    return-void
.end method

.method public kgy(Lcom/bytedance/adsdk/ahm/sx;)V
    .locals 0

    .line 1163
    iput-object p1, p0, Lcom/bytedance/adsdk/ahm/gf;->rz:Lcom/bytedance/adsdk/ahm/sx;

    return-void
.end method

.method public kgy(Lcom/bytedance/adsdk/ahm/uq;)V
    .locals 1

    .line 1127
    iput-object p1, p0, Lcom/bytedance/adsdk/ahm/gf;->kus:Lcom/bytedance/adsdk/ahm/uq;

    .line 1128
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->at:Lcom/bytedance/adsdk/ahm/ahm/ahm;

    if-eqz v0, :cond_0

    .line 1129
    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ahm/ahm/ahm;->kgy(Lcom/bytedance/adsdk/ahm/uq;)V

    :cond_0
    return-void
.end method

.method public kgy(Ljava/lang/Boolean;)V
    .locals 0

    .line 1086
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    iput-boolean p1, p0, Lcom/bytedance/adsdk/ahm/gf;->noq:Z

    return-void
.end method

.method public kgy(Ljava/lang/String;)V
    .locals 0

    .line 283
    iput-object p1, p0, Lcom/bytedance/adsdk/ahm/gf;->twf:Ljava/lang/String;

    return-void
.end method

.method public kgy(Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/graphics/Typeface;",
            ">;)V"
        }
    .end annotation

    .line 1155
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->dg:Ljava/util/Map;

    if-ne p1, v0, :cond_0

    return-void

    .line 1158
    :cond_0
    iput-object p1, p0, Lcom/bytedance/adsdk/ahm/gf;->dg:Ljava/util/Map;

    .line 1159
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/gf;->invalidateSelf()V

    return-void
.end method

.method public kgy(Z)V
    .locals 1

    .line 244
    iget-boolean v0, p0, Lcom/bytedance/adsdk/ahm/gf;->fpp:Z

    if-eq p1, v0, :cond_1

    .line 245
    iput-boolean p1, p0, Lcom/bytedance/adsdk/ahm/gf;->fpp:Z

    .line 246
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->sx:Lcom/bytedance/adsdk/ahm/rz/rz/ahm;

    if-eqz v0, :cond_0

    .line 248
    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ahm/rz/rz/ahm;->ahm(Z)V

    .line 250
    :cond_0
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/gf;->invalidateSelf()V

    :cond_1
    return-void
.end method

.method public kgy(ZLandroid/content/Context;)V
    .locals 1

    .line 220
    iget-boolean v0, p0, Lcom/bytedance/adsdk/ahm/gf;->xh:Z

    if-ne v0, p1, :cond_0

    goto :goto_0

    .line 228
    :cond_0
    iput-boolean p1, p0, Lcom/bytedance/adsdk/ahm/gf;->xh:Z

    .line 229
    iget-object p1, p0, Lcom/bytedance/adsdk/ahm/gf;->uq:Lcom/bytedance/adsdk/ahm/yo;

    if-eqz p1, :cond_1

    .line 230
    invoke-direct {p0, p2}, Lcom/bytedance/adsdk/ahm/gf;->kgy(Landroid/content/Context;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public kgy(Lcom/bytedance/adsdk/ahm/yo;Landroid/content/Context;)Z
    .locals 2

    .line 317
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->uq:Lcom/bytedance/adsdk/ahm/yo;

    if-ne v0, p1, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    const/4 v0, 0x1

    .line 321
    iput-boolean v0, p0, Lcom/bytedance/adsdk/ahm/gf;->gbb:Z

    .line 322
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/gf;->ra()V

    .line 323
    iput-object p1, p0, Lcom/bytedance/adsdk/ahm/gf;->uq:Lcom/bytedance/adsdk/ahm/yo;

    .line 324
    invoke-direct {p0, p2}, Lcom/bytedance/adsdk/ahm/gf;->kgy(Landroid/content/Context;)V

    .line 325
    iget-object p2, p0, Lcom/bytedance/adsdk/ahm/gf;->ct:Lcom/bytedance/adsdk/ahm/noq/rz;

    invoke-virtual {p2, p1}, Lcom/bytedance/adsdk/ahm/noq/rz;->kgy(Lcom/bytedance/adsdk/ahm/yo;)V

    .line 326
    iget-object p2, p0, Lcom/bytedance/adsdk/ahm/gf;->ct:Lcom/bytedance/adsdk/ahm/noq/rz;

    invoke-virtual {p2}, Lcom/bytedance/adsdk/ahm/noq/rz;->getAnimatedFraction()F

    move-result p2

    invoke-virtual {p0, p2}, Lcom/bytedance/adsdk/ahm/gf;->uq(F)V

    .line 330
    new-instance p2, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/gf;->ra:Ljava/util/ArrayList;

    invoke-direct {p2, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p2

    .line 331
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 332
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/adsdk/ahm/gf$kgy;

    if-eqz v1, :cond_1

    .line 336
    invoke-interface {v1, p1}, Lcom/bytedance/adsdk/ahm/gf$kgy;->kgy(Lcom/bytedance/adsdk/ahm/yo;)V

    .line 338
    :cond_1
    invoke-interface {p2}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    .line 340
    :cond_2
    iget-object p2, p0, Lcom/bytedance/adsdk/ahm/gf;->ra:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->clear()V

    .line 342
    iget-boolean p2, p0, Lcom/bytedance/adsdk/ahm/gf;->ay:Z

    invoke-virtual {p1, p2}, Lcom/bytedance/adsdk/ahm/yo;->ahm(Z)V

    .line 343
    invoke-direct {p0}, Lcom/bytedance/adsdk/ahm/gf;->bmz()V

    .line 347
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/gf;->getCallback()Landroid/graphics/drawable/Drawable$Callback;

    move-result-object p1

    .line 348
    instance-of p2, p1, Landroid/widget/ImageView;

    if-eqz p2, :cond_3

    .line 349
    check-cast p1, Landroid/widget/ImageView;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 350
    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_3
    return v0
.end method

.method public kus()F
    .locals 1

    .line 698
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->ct:Lcom/bytedance/adsdk/ahm/noq/rz;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/noq/rz;->vs()F

    move-result v0

    return v0
.end method

.method public lqi()Lcom/bytedance/adsdk/ahm/sx;
    .locals 1

    .line 1168
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->rz:Lcom/bytedance/adsdk/ahm/sx;

    return-object v0
.end method

.method public noq()Lcom/bytedance/adsdk/ahm/fpp;
    .locals 1

    .line 382
    iget-boolean v0, p0, Lcom/bytedance/adsdk/ahm/gf;->jpc:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/bytedance/adsdk/ahm/fpp;->rz:Lcom/bytedance/adsdk/ahm/fpp;

    return-object v0

    :cond_0
    sget-object v0, Lcom/bytedance/adsdk/ahm/fpp;->ahm:Lcom/bytedance/adsdk/ahm/fpp;

    return-object v0
.end method

.method public noq(Ljava/lang/String;)Lcom/bytedance/adsdk/ahm/ra;
    .locals 1

    .line 1358
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->uq:Lcom/bytedance/adsdk/ahm/yo;

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 1362
    :cond_0
    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/yo;->dg()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/bytedance/adsdk/ahm/ra;

    return-object p1
.end method

.method public noq(Z)V
    .locals 0

    .line 493
    iput-boolean p1, p0, Lcom/bytedance/adsdk/ahm/gf;->fi:Z

    return-void
.end method

.method public nu()V
    .locals 2

    .line 607
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->sx:Lcom/bytedance/adsdk/ahm/rz/rz/ahm;

    if-nez v0, :cond_0

    .line 608
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->ra:Ljava/util/ArrayList;

    new-instance v1, Lcom/bytedance/adsdk/ahm/gf$6;

    invoke-direct {v1, p0}, Lcom/bytedance/adsdk/ahm/gf$6;-><init>(Lcom/bytedance/adsdk/ahm/gf;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    .line 617
    :cond_0
    invoke-direct {p0}, Lcom/bytedance/adsdk/ahm/gf;->bmz()V

    .line 618
    invoke-direct {p0}, Lcom/bytedance/adsdk/ahm/gf;->ikw()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/gf;->gm()I

    move-result v0

    if-nez v0, :cond_3

    .line 619
    :cond_1
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/gf;->isVisible()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 620
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->ct:Lcom/bytedance/adsdk/ahm/noq/rz;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/noq/rz;->nu()V

    .line 621
    sget-object v0, Lcom/bytedance/adsdk/ahm/gf$ahm;->kgy:Lcom/bytedance/adsdk/ahm/gf$ahm;

    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->gf:Lcom/bytedance/adsdk/ahm/gf$ahm;

    goto :goto_0

    .line 623
    :cond_2
    sget-object v0, Lcom/bytedance/adsdk/ahm/gf$ahm;->ahm:Lcom/bytedance/adsdk/ahm/gf$ahm;

    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->gf:Lcom/bytedance/adsdk/ahm/gf$ahm;

    .line 626
    :cond_3
    :goto_0
    invoke-direct {p0}, Lcom/bytedance/adsdk/ahm/gf;->ikw()Z

    move-result v0

    if-nez v0, :cond_5

    .line 627
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/gf;->dg()F

    move-result v0

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gez v0, :cond_4

    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/gf;->kus()F

    move-result v0

    goto :goto_1

    :cond_4
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/gf;->vs()F

    move-result v0

    :goto_1
    float-to-int v0, v0

    invoke-virtual {p0, v0}, Lcom/bytedance/adsdk/ahm/gf;->rz(I)V

    .line 628
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->ct:Lcom/bytedance/adsdk/ahm/noq/rz;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/noq/rz;->at()V

    .line 629
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/gf;->isVisible()Z

    move-result v0

    if-nez v0, :cond_5

    .line 630
    sget-object v0, Lcom/bytedance/adsdk/ahm/gf$ahm;->kgy:Lcom/bytedance/adsdk/ahm/gf$ahm;

    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->gf:Lcom/bytedance/adsdk/ahm/gf$ahm;

    :cond_5
    return-void
.end method

.method public ra()V
    .locals 1

    .line 471
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->ct:Lcom/bytedance/adsdk/ahm/noq/rz;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/noq/rz;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 472
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->ct:Lcom/bytedance/adsdk/ahm/noq/rz;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/noq/rz;->cancel()V

    .line 473
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/gf;->isVisible()Z

    move-result v0

    if-nez v0, :cond_0

    .line 474
    sget-object v0, Lcom/bytedance/adsdk/ahm/gf$ahm;->kgy:Lcom/bytedance/adsdk/ahm/gf$ahm;

    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->gf:Lcom/bytedance/adsdk/ahm/gf$ahm;

    :cond_0
    const/4 v0, 0x0

    .line 477
    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->uq:Lcom/bytedance/adsdk/ahm/yo;

    .line 478
    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->sx:Lcom/bytedance/adsdk/ahm/rz/rz/ahm;

    .line 479
    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->at:Lcom/bytedance/adsdk/ahm/ahm/ahm;

    .line 480
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->ct:Lcom/bytedance/adsdk/ahm/noq/rz;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/noq/rz;->fi()V

    .line 481
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/gf;->invalidateSelf()V

    return-void
.end method

.method public rz(F)V
    .locals 1

    .line 914
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->ct:Lcom/bytedance/adsdk/ahm/noq/rz;

    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ahm/noq/rz;->rz(F)V

    return-void
.end method

.method public rz(I)V
    .locals 2

    .line 965
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->uq:Lcom/bytedance/adsdk/ahm/yo;

    if-nez v0, :cond_0

    .line 966
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->ra:Ljava/util/ArrayList;

    new-instance v1, Lcom/bytedance/adsdk/ahm/gf$4;

    invoke-direct {v1, p0, p1}, Lcom/bytedance/adsdk/ahm/gf$4;-><init>(Lcom/bytedance/adsdk/ahm/gf;I)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    .line 975
    :cond_0
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->ct:Lcom/bytedance/adsdk/ahm/noq/rz;

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ahm/noq/rz;->kgy(F)V

    return-void
.end method

.method public rz(Ljava/lang/String;)V
    .locals 3

    .line 787
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->uq:Lcom/bytedance/adsdk/ahm/yo;

    if-nez v0, :cond_0

    .line 788
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->ra:Ljava/util/ArrayList;

    new-instance v1, Lcom/bytedance/adsdk/ahm/gf$13;

    invoke-direct {v1, p0, p1}, Lcom/bytedance/adsdk/ahm/gf$13;-><init>(Lcom/bytedance/adsdk/ahm/gf;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    .line 796
    :cond_0
    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ahm/yo;->rz(Ljava/lang/String;)Lcom/bytedance/adsdk/ahm/rz/noq;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 800
    iget p1, v0, Lcom/bytedance/adsdk/ahm/rz/noq;->kgy:F

    iget v0, v0, Lcom/bytedance/adsdk/ahm/rz/noq;->ahm:F

    add-float/2addr p1, v0

    float-to-int p1, p1

    invoke-virtual {p0, p1}, Lcom/bytedance/adsdk/ahm/gf;->ahm(I)V

    return-void

    .line 798
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Cannot find marker with name "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "."

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public rz(Z)V
    .locals 1

    .line 399
    iput-boolean p1, p0, Lcom/bytedance/adsdk/ahm/gf;->ay:Z

    .line 400
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->uq:Lcom/bytedance/adsdk/ahm/yo;

    if-eqz v0, :cond_0

    .line 401
    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ahm/yo;->ahm(Z)V

    :cond_0
    return-void
.end method

.method public rz()Z
    .locals 1

    .line 264
    iget-boolean v0, p0, Lcom/bytedance/adsdk/ahm/gf;->fpp:Z

    return v0
.end method

.method public scheduleDrawable(Landroid/graphics/drawable/Drawable;Ljava/lang/Runnable;J)V
    .locals 0

    .line 1492
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/gf;->getCallback()Landroid/graphics/drawable/Drawable$Callback;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 1496
    :cond_0
    invoke-interface {p1, p0, p2, p3, p4}, Landroid/graphics/drawable/Drawable$Callback;->scheduleDrawable(Landroid/graphics/drawable/Drawable;Ljava/lang/Runnable;J)V

    return-void
.end method

.method public setAlpha(I)V
    .locals 0

    .line 510
    iput p1, p0, Lcom/bytedance/adsdk/ahm/gf;->gm:I

    .line 511
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/gf;->invalidateSelf()V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 0

    return-void
.end method

.method public setVisible(ZZ)Z
    .locals 1

    .line 1457
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/gf;->isVisible()Z

    move-result v0

    .line 1458
    invoke-super {p0, p1, p2}, Landroid/graphics/drawable/Drawable;->setVisible(ZZ)Z

    move-result p2

    if-eqz p1, :cond_1

    .line 1461
    iget-object p1, p0, Lcom/bytedance/adsdk/ahm/gf;->gf:Lcom/bytedance/adsdk/ahm/gf$ahm;

    sget-object v0, Lcom/bytedance/adsdk/ahm/gf$ahm;->ahm:Lcom/bytedance/adsdk/ahm/gf$ahm;

    if-ne p1, v0, :cond_0

    .line 1462
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/gf;->nu()V

    return p2

    .line 1463
    :cond_0
    iget-object p1, p0, Lcom/bytedance/adsdk/ahm/gf;->gf:Lcom/bytedance/adsdk/ahm/gf$ahm;

    sget-object v0, Lcom/bytedance/adsdk/ahm/gf$ahm;->rz:Lcom/bytedance/adsdk/ahm/gf$ahm;

    if-ne p1, v0, :cond_3

    .line 1464
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/gf;->twf()V

    return p2

    .line 1467
    :cond_1
    iget-object p1, p0, Lcom/bytedance/adsdk/ahm/gf;->ct:Lcom/bytedance/adsdk/ahm/noq/rz;

    invoke-virtual {p1}, Lcom/bytedance/adsdk/ahm/noq/rz;->isRunning()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 1468
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/gf;->wy()V

    .line 1469
    sget-object p1, Lcom/bytedance/adsdk/ahm/gf$ahm;->rz:Lcom/bytedance/adsdk/ahm/gf$ahm;

    iput-object p1, p0, Lcom/bytedance/adsdk/ahm/gf;->gf:Lcom/bytedance/adsdk/ahm/gf$ahm;

    return p2

    :cond_2
    if-eqz v0, :cond_3

    .line 1471
    sget-object p1, Lcom/bytedance/adsdk/ahm/gf$ahm;->kgy:Lcom/bytedance/adsdk/ahm/gf$ahm;

    iput-object p1, p0, Lcom/bytedance/adsdk/ahm/gf;->gf:Lcom/bytedance/adsdk/ahm/gf$ahm;

    :cond_3
    return p2
.end method

.method public start()V
    .locals 2

    .line 582
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/gf;->getCallback()Landroid/graphics/drawable/Drawable$Callback;

    move-result-object v0

    .line 583
    instance-of v1, v0, Landroid/view/View;

    if-eqz v1, :cond_0

    check-cast v0, Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->isInEditMode()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 587
    :cond_0
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/gf;->nu()V

    return-void
.end method

.method public stop()V
    .locals 0

    .line 593
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/gf;->at()V

    return-void
.end method

.method public sx()I
    .locals 1

    .line 1027
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->ct:Lcom/bytedance/adsdk/ahm/noq/rz;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/noq/rz;->getRepeatMode()I

    move-result v0

    return v0
.end method

.method public twf()V
    .locals 2

    .line 650
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->sx:Lcom/bytedance/adsdk/ahm/rz/rz/ahm;

    if-nez v0, :cond_0

    .line 651
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->ra:Ljava/util/ArrayList;

    new-instance v1, Lcom/bytedance/adsdk/ahm/gf$7;

    invoke-direct {v1, p0}, Lcom/bytedance/adsdk/ahm/gf$7;-><init>(Lcom/bytedance/adsdk/ahm/gf;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    .line 660
    :cond_0
    invoke-direct {p0}, Lcom/bytedance/adsdk/ahm/gf;->bmz()V

    .line 661
    invoke-direct {p0}, Lcom/bytedance/adsdk/ahm/gf;->ikw()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/gf;->gm()I

    move-result v0

    if-nez v0, :cond_3

    .line 662
    :cond_1
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/gf;->isVisible()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 663
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->ct:Lcom/bytedance/adsdk/ahm/noq/rz;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/noq/rz;->kus()V

    .line 664
    sget-object v0, Lcom/bytedance/adsdk/ahm/gf$ahm;->kgy:Lcom/bytedance/adsdk/ahm/gf$ahm;

    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->gf:Lcom/bytedance/adsdk/ahm/gf$ahm;

    goto :goto_0

    .line 666
    :cond_2
    sget-object v0, Lcom/bytedance/adsdk/ahm/gf$ahm;->rz:Lcom/bytedance/adsdk/ahm/gf$ahm;

    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->gf:Lcom/bytedance/adsdk/ahm/gf$ahm;

    .line 669
    :cond_3
    :goto_0
    invoke-direct {p0}, Lcom/bytedance/adsdk/ahm/gf;->ikw()Z

    move-result v0

    if-nez v0, :cond_5

    .line 670
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/gf;->dg()F

    move-result v0

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gez v0, :cond_4

    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/gf;->kus()F

    move-result v0

    goto :goto_1

    :cond_4
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/gf;->vs()F

    move-result v0

    :goto_1
    float-to-int v0, v0

    invoke-virtual {p0, v0}, Lcom/bytedance/adsdk/ahm/gf;->rz(I)V

    .line 671
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->ct:Lcom/bytedance/adsdk/ahm/noq/rz;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/noq/rz;->at()V

    .line 672
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/gf;->isVisible()Z

    move-result v0

    if-nez v0, :cond_5

    .line 673
    sget-object v0, Lcom/bytedance/adsdk/ahm/gf$ahm;->kgy:Lcom/bytedance/adsdk/ahm/gf$ahm;

    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->gf:Lcom/bytedance/adsdk/ahm/gf$ahm;

    :cond_5
    return-void
.end method

.method public uf()F
    .locals 1

    .line 1197
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->ct:Lcom/bytedance/adsdk/ahm/noq/rz;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/noq/rz;->noq()F

    move-result v0

    return v0
.end method

.method public um()V
    .locals 1

    .line 946
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->ct:Lcom/bytedance/adsdk/ahm/noq/rz;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/noq/rz;->removeAllListeners()V

    return-void
.end method

.method public unscheduleDrawable(Landroid/graphics/drawable/Drawable;Ljava/lang/Runnable;)V
    .locals 0

    .line 1501
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/gf;->getCallback()Landroid/graphics/drawable/Drawable$Callback;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 1505
    :cond_0
    invoke-interface {p1, p0, p2}, Landroid/graphics/drawable/Drawable$Callback;->unscheduleDrawable(Landroid/graphics/drawable/Drawable;Ljava/lang/Runnable;)V

    return-void
.end method

.method public uq()Ljava/lang/String;
    .locals 1

    .line 288
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->twf:Ljava/lang/String;

    return-object v0
.end method

.method public uq(F)V
    .locals 3

    .line 986
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->uq:Lcom/bytedance/adsdk/ahm/yo;

    if-nez v0, :cond_0

    .line 987
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->ra:Ljava/util/ArrayList;

    new-instance v1, Lcom/bytedance/adsdk/ahm/gf$5;

    invoke-direct {v1, p0, p1}, Lcom/bytedance/adsdk/ahm/gf$5;-><init>(Lcom/bytedance/adsdk/ahm/gf;F)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    .line 995
    :cond_0
    const-string v0, "Drawable#setProgress"

    invoke-static {v0}, Lcom/bytedance/adsdk/ahm/ct;->kgy(Ljava/lang/String;)V

    .line 996
    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/gf;->ct:Lcom/bytedance/adsdk/ahm/noq/rz;

    iget-object v2, p0, Lcom/bytedance/adsdk/ahm/gf;->uq:Lcom/bytedance/adsdk/ahm/yo;

    invoke-virtual {v2, p1}, Lcom/bytedance/adsdk/ahm/yo;->kgy(F)F

    move-result p1

    invoke-virtual {v1, p1}, Lcom/bytedance/adsdk/ahm/noq/rz;->kgy(F)V

    .line 997
    invoke-static {v0}, Lcom/bytedance/adsdk/ahm/ct;->ahm(Ljava/lang/String;)F

    return-void
.end method

.method public uq(I)V
    .locals 1

    .line 1016
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->ct:Lcom/bytedance/adsdk/ahm/noq/rz;

    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ahm/noq/rz;->setRepeatMode(I)V

    return-void
.end method

.method public uq(Ljava/lang/String;)V
    .locals 3

    .line 810
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->uq:Lcom/bytedance/adsdk/ahm/yo;

    if-nez v0, :cond_0

    .line 811
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->ra:Ljava/util/ArrayList;

    new-instance v1, Lcom/bytedance/adsdk/ahm/gf$2;

    invoke-direct {v1, p0, p1}, Lcom/bytedance/adsdk/ahm/gf$2;-><init>(Lcom/bytedance/adsdk/ahm/gf;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    .line 819
    :cond_0
    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ahm/yo;->rz(Ljava/lang/String;)Lcom/bytedance/adsdk/ahm/rz/noq;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 823
    iget p1, v0, Lcom/bytedance/adsdk/ahm/rz/noq;->kgy:F

    float-to-int p1, p1

    .line 824
    iget v0, v0, Lcom/bytedance/adsdk/ahm/rz/noq;->ahm:F

    float-to-int v0, v0

    add-int/2addr v0, p1

    invoke-virtual {p0, p1, v0}, Lcom/bytedance/adsdk/ahm/gf;->kgy(II)V

    return-void

    .line 821
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Cannot find marker with name "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "."

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public uq(Z)V
    .locals 1

    .line 412
    iget-boolean v0, p0, Lcom/bytedance/adsdk/ahm/gf;->ioy:Z

    if-ne v0, p1, :cond_0

    goto :goto_0

    .line 415
    :cond_0
    iput-boolean p1, p0, Lcom/bytedance/adsdk/ahm/gf;->ioy:Z

    .line 416
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->sx:Lcom/bytedance/adsdk/ahm/rz/rz/ahm;

    if-eqz v0, :cond_1

    .line 417
    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ahm/rz/rz/ahm;->kgy(Z)V

    :cond_1
    :goto_0
    return-void
.end method

.method public vg()Landroid/graphics/RectF;
    .locals 1

    .line 1532
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->mw:Landroid/graphics/RectF;

    return-object v0
.end method

.method public vs()F
    .locals 1

    .line 740
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->ct:Lcom/bytedance/adsdk/ahm/noq/rz;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/noq/rz;->dg()F

    move-result v0

    return v0
.end method

.method public wy()V
    .locals 1

    .line 1188
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->ra:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 1189
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->ct:Lcom/bytedance/adsdk/ahm/noq/rz;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/noq/rz;->twf()V

    .line 1190
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/gf;->isVisible()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1191
    sget-object v0, Lcom/bytedance/adsdk/ahm/gf$ahm;->kgy:Lcom/bytedance/adsdk/ahm/gf$ahm;

    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->gf:Lcom/bytedance/adsdk/ahm/gf$ahm;

    :cond_0
    return-void
.end method

.method public xh()V
    .locals 2

    .line 933
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->ct:Lcom/bytedance/adsdk/ahm/noq/rz;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/noq/rz;->removeAllUpdateListeners()V

    .line 934
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf;->ct:Lcom/bytedance/adsdk/ahm/noq/rz;

    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/gf;->nu:Landroid/animation/ValueAnimator$AnimatorUpdateListener;

    invoke-virtual {v0, v1}, Lcom/bytedance/adsdk/ahm/noq/rz;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    return-void
.end method

.method public yo(Ljava/lang/String;)V
    .locals 1

    .line 1433
    iput-object p1, p0, Lcom/bytedance/adsdk/ahm/gf;->kgy:Ljava/lang/String;

    .line 1434
    invoke-direct {p0}, Lcom/bytedance/adsdk/ahm/gf;->muf()Lcom/bytedance/adsdk/ahm/ahm/kgy;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1436
    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ahm/ahm/kgy;->kgy(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public yo(Z)V
    .locals 0

    .line 1099
    iput-boolean p1, p0, Lcom/bytedance/adsdk/ahm/gf;->yo:Z

    return-void
.end method

.method public yo()Z
    .locals 1

    .line 395
    iget-boolean v0, p0, Lcom/bytedance/adsdk/ahm/gf;->jpc:Z

    return v0
.end method
