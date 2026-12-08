.class public Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;
.super Landroid/widget/ImageView;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/adsdk/ugeno/core/IAnimation;
.implements Lcom/bytedance/adsdk/ugeno/kgy/yo;


# static fields
.field static final synthetic ahm:Z = true

.field public static final kgy:Landroid/graphics/Shader$TileMode;

.field private static final uq:[Landroid/widget/ImageView$ScaleType;


# instance fields
.field private at:Z

.field private ay:Z

.field private final ct:[F

.field private dg:I

.field private fi:F

.field private fpp:Landroid/graphics/Shader$TileMode;

.field private fpz:Landroid/graphics/Paint;

.field private ft:F

.field private gf:Landroid/graphics/ColorFilter;

.field private gm:Lcom/bytedance/adsdk/ugeno/kgy/fi;

.field private ioy:F

.field private jpc:F

.field private kus:Z

.field private lqi:Landroid/graphics/Path;

.field private noq:Landroid/graphics/drawable/Drawable;

.field private nu:Landroid/graphics/drawable/Drawable;

.field private ra:Z

.field private rz:F

.field private sx:Lcom/bytedance/adsdk/ugeno/ct;

.field private twf:Z

.field private uf:Landroid/graphics/Bitmap;

.field private um:Landroid/graphics/Shader$TileMode;

.field private final vg:Landroid/graphics/RectF;

.field private vs:I

.field private wy:Landroid/graphics/Canvas;

.field private xh:Landroid/widget/ImageView$ScaleType;

.field private yo:Landroid/content/res/ColorStateList;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 61
    sget-object v0, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    sput-object v0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->kgy:Landroid/graphics/Shader$TileMode;

    const/16 v0, 0x8

    .line 62
    new-array v0, v0, [Landroid/widget/ImageView$ScaleType;

    const/4 v1, 0x0

    sget-object v2, Landroid/widget/ImageView$ScaleType;->MATRIX:Landroid/widget/ImageView$ScaleType;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Landroid/widget/ImageView$ScaleType;->FIT_START:Landroid/widget/ImageView$ScaleType;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    sget-object v2, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    aput-object v2, v0, v1

    const/4 v1, 0x4

    sget-object v2, Landroid/widget/ImageView$ScaleType;->FIT_END:Landroid/widget/ImageView$ScaleType;

    aput-object v2, v0, v1

    const/4 v1, 0x5

    sget-object v2, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;

    aput-object v2, v0, v1

    const/4 v1, 0x6

    sget-object v2, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    aput-object v2, v0, v1

    const/4 v1, 0x7

    sget-object v2, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;

    aput-object v2, v0, v1

    sput-object v0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->uq:[Landroid/widget/ImageView$ScaleType;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 106
    invoke-direct {p0, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x4

    .line 73
    new-array p1, p1, [F

    fill-array-data p1, :array_0

    iput-object p1, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->ct:[F

    const/high16 p1, -0x1000000

    .line 78
    invoke-static {p1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->yo:Landroid/content/res/ColorStateList;

    const/4 p1, 0x0

    .line 79
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->fi:F

    const/4 p1, 0x0

    .line 80
    iput-object p1, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->gf:Landroid/graphics/ColorFilter;

    const/4 p1, 0x0

    .line 81
    iput-boolean p1, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->ra:Z

    .line 83
    iput-boolean p1, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->at:Z

    .line 84
    iput-boolean p1, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->twf:Z

    .line 85
    iput-boolean p1, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->kus:Z

    .line 89
    sget-object v0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->kgy:Landroid/graphics/Shader$TileMode;

    iput-object v0, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->um:Landroid/graphics/Shader$TileMode;

    .line 90
    iput-object v0, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->fpp:Landroid/graphics/Shader$TileMode;

    .line 96
    iput-boolean p1, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->ay:Z

    const/high16 p1, 0x42480000    # 50.0f

    .line 97
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->ioy:F

    .line 103
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->vg:Landroid/graphics/RectF;

    .line 107
    new-instance p1, Lcom/bytedance/adsdk/ugeno/kgy/fi;

    invoke-direct {p1, p0}, Lcom/bytedance/adsdk/ugeno/kgy/fi;-><init>(Landroid/view/View;)V

    iput-object p1, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->gm:Lcom/bytedance/adsdk/ugeno/kgy/fi;

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x0
        0x0
        0x0
    .end array-data
.end method

.method private ahm()Landroid/graphics/drawable/Drawable;
    .locals 4

    .line 238
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 245
    :cond_0
    iget v2, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->dg:I

    if-eqz v2, :cond_1

    .line 247
    :try_start_0
    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 249
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Unable to find resource: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->dg:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "RoundedImageView"

    invoke-static {v3, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    .line 251
    iput v0, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->dg:I

    .line 254
    :cond_1
    :goto_0
    invoke-static {v1}, Lcom/bytedance/adsdk/ugeno/ra/uq/ahm;->kgy(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    return-object v0
.end method

.method private kgy()Landroid/graphics/drawable/Drawable;
    .locals 4

    .line 198
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 205
    :cond_0
    iget v2, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->vs:I

    if-eqz v2, :cond_1

    .line 207
    :try_start_0
    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 209
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Unable to find resource: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->vs:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "RoundedImageView"

    invoke-static {v3, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    .line 211
    iput v0, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->vs:I

    .line 214
    :cond_1
    :goto_0
    invoke-static {v1}, Lcom/bytedance/adsdk/ugeno/ra/uq/ahm;->kgy(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    return-object v0
.end method

.method private kgy(Landroid/graphics/drawable/Drawable;Landroid/widget/ImageView$ScaleType;)V
    .locals 4

    if-nez p1, :cond_0

    goto :goto_1

    .line 301
    :cond_0
    instance-of v0, p1, Lcom/bytedance/adsdk/ugeno/ra/uq/ahm;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 302
    check-cast p1, Lcom/bytedance/adsdk/ugeno/ra/uq/ahm;

    .line 303
    invoke-virtual {p1, p2}, Lcom/bytedance/adsdk/ugeno/ra/uq/ahm;->kgy(Landroid/widget/ImageView$ScaleType;)Lcom/bytedance/adsdk/ugeno/ra/uq/ahm;

    move-result-object p2

    iget v0, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->fi:F

    .line 304
    invoke-virtual {p2, v0}, Lcom/bytedance/adsdk/ugeno/ra/uq/ahm;->kgy(F)Lcom/bytedance/adsdk/ugeno/ra/uq/ahm;

    move-result-object p2

    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->yo:Landroid/content/res/ColorStateList;

    .line 305
    invoke-virtual {p2, v0}, Lcom/bytedance/adsdk/ugeno/ra/uq/ahm;->kgy(Landroid/content/res/ColorStateList;)Lcom/bytedance/adsdk/ugeno/ra/uq/ahm;

    move-result-object p2

    iget-boolean v0, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->twf:Z

    .line 306
    invoke-virtual {p2, v0}, Lcom/bytedance/adsdk/ugeno/ra/uq/ahm;->kgy(Z)Lcom/bytedance/adsdk/ugeno/ra/uq/ahm;

    move-result-object p2

    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->um:Landroid/graphics/Shader$TileMode;

    .line 307
    invoke-virtual {p2, v0}, Lcom/bytedance/adsdk/ugeno/ra/uq/ahm;->kgy(Landroid/graphics/Shader$TileMode;)Lcom/bytedance/adsdk/ugeno/ra/uq/ahm;

    move-result-object p2

    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->fpp:Landroid/graphics/Shader$TileMode;

    .line 308
    invoke-virtual {p2, v0}, Lcom/bytedance/adsdk/ugeno/ra/uq/ahm;->ahm(Landroid/graphics/Shader$TileMode;)Lcom/bytedance/adsdk/ugeno/ra/uq/ahm;

    .line 310
    iget-object p2, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->ct:[F

    if-eqz p2, :cond_1

    .line 311
    aget v0, p2, v1

    const/4 v1, 0x1

    aget v1, p2, v1

    const/4 v2, 0x2

    aget v2, p2, v2

    const/4 v3, 0x3

    aget p2, p2, v3

    invoke-virtual {p1, v0, v1, v2, p2}, Lcom/bytedance/adsdk/ugeno/ra/uq/ahm;->kgy(FFFF)Lcom/bytedance/adsdk/ugeno/ra/uq/ahm;

    .line 318
    :cond_1
    invoke-direct {p0}, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->uq()V

    return-void

    .line 319
    :cond_2
    instance-of v0, p1, Landroid/graphics/drawable/LayerDrawable;

    if-eqz v0, :cond_3

    .line 321
    check-cast p1, Landroid/graphics/drawable/LayerDrawable;

    .line 322
    invoke-virtual {p1}, Landroid/graphics/drawable/LayerDrawable;->getNumberOfLayers()I

    move-result v0

    :goto_0
    if-ge v1, v0, :cond_3

    .line 323
    invoke-virtual {p1, v1}, Landroid/graphics/drawable/LayerDrawable;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-direct {p0, v2, p2}, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->kgy(Landroid/graphics/drawable/Drawable;Landroid/widget/ImageView$ScaleType;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    :goto_1
    return-void
.end method

.method private kgy(Z)V
    .locals 1

    .line 262
    iget-boolean v0, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->kus:Z

    if-eqz v0, :cond_1

    if-eqz p1, :cond_0

    .line 264
    iget-object p1, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->noq:Landroid/graphics/drawable/Drawable;

    invoke-static {p1}, Lcom/bytedance/adsdk/ugeno/ra/uq/ahm;->kgy(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->noq:Landroid/graphics/drawable/Drawable;

    .line 266
    :cond_0
    iget-object p1, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->noq:Landroid/graphics/drawable/Drawable;

    sget-object v0, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    invoke-direct {p0, p1, v0}, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->kgy(Landroid/graphics/drawable/Drawable;Landroid/widget/ImageView$ScaleType;)V

    :cond_1
    return-void
.end method

.method private rz()V
    .locals 2

    .line 258
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->nu:Landroid/graphics/drawable/Drawable;

    iget-object v1, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->xh:Landroid/widget/ImageView$ScaleType;

    invoke-direct {p0, v0, v1}, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->kgy(Landroid/graphics/drawable/Drawable;Landroid/widget/ImageView$ScaleType;)V

    return-void
.end method

.method private uq()V
    .locals 2

    .line 285
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->nu:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_0

    iget-boolean v1, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->ra:Z

    if-eqz v1, :cond_0

    .line 286
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->nu:Landroid/graphics/drawable/Drawable;

    .line 287
    iget-boolean v1, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->at:Z

    if-eqz v1, :cond_0

    .line 288
    iget-object v1, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->gf:Landroid/graphics/ColorFilter;

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    :cond_0
    return-void
.end method


# virtual methods
.method protected dispatchDraw(Landroid/graphics/Canvas;)V
    .locals 1

    .line 613
    :try_start_0
    invoke-super {p0, p1}, Landroid/widget/ImageView;->dispatchDraw(Landroid/graphics/Canvas;)V

    .line 614
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->sx:Lcom/bytedance/adsdk/ugeno/ct;

    if-eqz v0, :cond_0

    .line 615
    invoke-interface {v0, p1}, Lcom/bytedance/adsdk/ugeno/ct;->ahm(Landroid/graphics/Canvas;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method protected drawableStateChanged()V
    .locals 0

    .line 125
    invoke-super {p0}, Landroid/widget/ImageView;->drawableStateChanged()V

    .line 126
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->invalidate()V

    return-void
.end method

.method public getBorderColor()I
    .locals 1

    .line 458
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->yo:Landroid/content/res/ColorStateList;

    invoke-virtual {v0}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    move-result v0

    return v0
.end method

.method public getBorderColors()Landroid/content/res/ColorStateList;
    .locals 1

    .line 466
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->yo:Landroid/content/res/ColorStateList;

    return-object v0
.end method

.method public getBorderRadius()F
    .locals 1

    .line 772
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->gm:Lcom/bytedance/adsdk/ugeno/kgy/fi;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ugeno/kgy/fi;->kgy()F

    move-result v0

    return v0
.end method

.method public getBorderWidth()F
    .locals 1

    .line 439
    iget v0, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->fi:F

    return v0
.end method

.method public getCornerRadius()F
    .locals 1

    .line 341
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->getMaxCornerRadius()F

    move-result v0

    return v0
.end method

.method public getMaxCornerRadius()F
    .locals 5

    .line 349
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->ct:[F

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_0

    aget v4, v0, v3

    .line 350
    invoke-static {v4, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    return v2
.end method

.method public getRipple()F
    .locals 1

    .line 707
    iget v0, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->rz:F

    return v0
.end method

.method public getRubIn()F
    .locals 1

    .line 743
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->gm:Lcom/bytedance/adsdk/ugeno/kgy/fi;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ugeno/kgy/fi;->getRubIn()F

    move-result v0

    return v0
.end method

.method public getScaleType()Landroid/widget/ImageView$ScaleType;
    .locals 1

    .line 131
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->xh:Landroid/widget/ImageView$ScaleType;

    return-object v0
.end method

.method public getShine()F
    .locals 1

    .line 719
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->gm:Lcom/bytedance/adsdk/ugeno/kgy/fi;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ugeno/kgy/fi;->getShine()F

    move-result v0

    return v0
.end method

.method public getStretch()F
    .locals 1

    .line 731
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->gm:Lcom/bytedance/adsdk/ugeno/kgy/fi;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ugeno/kgy/fi;->getStretch()F

    move-result v0

    return v0
.end method

.method public getTileModeX()Landroid/graphics/Shader$TileMode;
    .locals 1

    .line 507
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->um:Landroid/graphics/Shader$TileMode;

    return-object v0
.end method

.method public getTileModeY()Landroid/graphics/Shader$TileMode;
    .locals 1

    .line 522
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->fpp:Landroid/graphics/Shader$TileMode;

    return-object v0
.end method

.method public kgy(FFFF)V
    .locals 6

    .line 421
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->ct:[F

    const/4 v1, 0x0

    aget v2, v0, v1

    cmpl-float v2, v2, p1

    const/4 v3, 0x2

    const/4 v4, 0x3

    const/4 v5, 0x1

    if-nez v2, :cond_0

    aget v2, v0, v5

    cmpl-float v2, v2, p2

    if-nez v2, :cond_0

    aget v2, v0, v3

    cmpl-float v2, v2, p4

    if-nez v2, :cond_0

    aget v2, v0, v4

    cmpl-float v2, v2, p3

    if-nez v2, :cond_0

    return-void

    .line 428
    :cond_0
    aput p1, v0, v1

    .line 429
    aput p2, v0, v5

    .line 430
    aput p3, v0, v4

    .line 431
    aput p4, v0, v3

    .line 433
    invoke-direct {p0}, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->rz()V

    .line 434
    invoke-direct {p0, v1}, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->kgy(Z)V

    .line 435
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->invalidate()V

    return-void
.end method

.method public kgy(Lcom/bytedance/adsdk/ugeno/ct;)V
    .locals 0

    .line 563
    iput-object p1, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->sx:Lcom/bytedance/adsdk/ugeno/ct;

    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 1

    .line 636
    invoke-super {p0}, Landroid/widget/ImageView;->onAttachedToWindow()V

    .line 637
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->sx:Lcom/bytedance/adsdk/ugeno/ct;

    if-eqz v0, :cond_0

    .line 638
    invoke-interface {v0}, Lcom/bytedance/adsdk/ugeno/ct;->yo()V

    :cond_0
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .line 644
    invoke-super {p0}, Landroid/widget/ImageView;->onDetachedFromWindow()V

    .line 645
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->sx:Lcom/bytedance/adsdk/ugeno/ct;

    if-eqz v0, :cond_0

    .line 646
    invoke-interface {v0}, Lcom/bytedance/adsdk/ugeno/ct;->fi()V

    .line 648
    :cond_0
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->wy:Landroid/graphics/Canvas;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 649
    invoke-virtual {v0, v1}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 651
    :cond_1
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->uf:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_2

    .line 652
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 653
    iput-object v1, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->wy:Landroid/graphics/Canvas;

    :cond_2
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 3

    .line 592
    :try_start_0
    iget-boolean v0, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->ay:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->wy:Landroid/graphics/Canvas;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->uf:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_0

    .line 593
    invoke-super {p0, v0}, Landroid/widget/ImageView;->onDraw(Landroid/graphics/Canvas;)V

    .line 594
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->wy:Landroid/graphics/Canvas;

    iget-object v1, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->lqi:Landroid/graphics/Path;

    iget-object v2, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->fpz:Landroid/graphics/Paint;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 595
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->uf:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v2, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    goto :goto_0

    .line 597
    :cond_0
    invoke-super {p0, p1}, Landroid/widget/ImageView;->onDraw(Landroid/graphics/Canvas;)V

    .line 600
    :goto_0
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->sx:Lcom/bytedance/adsdk/ugeno/ct;

    if-eqz v0, :cond_1

    .line 601
    invoke-interface {v0, p1, p0}, Lcom/bytedance/adsdk/ugeno/ct;->kgy(Landroid/graphics/Canvas;Lcom/bytedance/adsdk/ugeno/core/IAnimation;)V

    .line 602
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->sx:Lcom/bytedance/adsdk/ugeno/ct;

    invoke-interface {v0, p1}, Lcom/bytedance/adsdk/ugeno/ct;->kgy(Landroid/graphics/Canvas;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 1

    .line 580
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->sx:Lcom/bytedance/adsdk/ugeno/ct;

    if-eqz v0, :cond_0

    .line 581
    invoke-interface {v0, p2, p3, p4, p5}, Lcom/bytedance/adsdk/ugeno/ct;->kgy(IIII)V

    .line 583
    :cond_0
    invoke-super/range {p0 .. p5}, Landroid/widget/ImageView;->onLayout(ZIIII)V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 1

    .line 568
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->sx:Lcom/bytedance/adsdk/ugeno/ct;

    if-eqz v0, :cond_0

    .line 569
    invoke-interface {v0, p1, p2}, Lcom/bytedance/adsdk/ugeno/ct;->kgy(II)[I

    move-result-object p1

    const/4 p2, 0x0

    .line 571
    aget p2, p1, p2

    const/4 v0, 0x1

    aget p1, p1, v0

    invoke-super {p0, p2, p1}, Landroid/widget/ImageView;->onMeasure(II)V

    return-void

    .line 573
    :cond_0
    invoke-super {p0, p1, p2}, Landroid/widget/ImageView;->onMeasure(II)V

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 624
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/ImageView;->onSizeChanged(IIII)V

    .line 625
    iget-object p4, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->sx:Lcom/bytedance/adsdk/ugeno/ct;

    if-eqz p4, :cond_0

    .line 626
    invoke-interface {p4, p1, p2, p3, p3}, Lcom/bytedance/adsdk/ugeno/ct;->ahm(IIII)V

    :cond_0
    if-lez p1, :cond_1

    if-lez p2, :cond_1

    .line 628
    iget-boolean p3, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->ay:Z

    if-eqz p3, :cond_1

    .line 629
    sget-object p3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p1, p2, p3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->uf:Landroid/graphics/Bitmap;

    .line 630
    new-instance p1, Landroid/graphics/Canvas;

    iget-object p2, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->uf:Landroid/graphics/Bitmap;

    invoke-direct {p1, p2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    iput-object p1, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->wy:Landroid/graphics/Canvas;

    :cond_1
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 7

    .line 660
    iget-boolean v0, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->ay:Z

    if-eqz v0, :cond_4

    .line 661
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->sx:Lcom/bytedance/adsdk/ugeno/ct;

    invoke-interface {v0}, Lcom/bytedance/adsdk/ugeno/ct;->yo()V

    .line 662
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    .line 663
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    .line 665
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const-string v2, "eraseState"

    const-string v3, "state"

    const/4 v4, 0x1

    if-eqz p1, :cond_2

    const/4 v5, 0x2

    if-eq p1, v4, :cond_1

    if-eq p1, v5, :cond_0

    goto/16 :goto_1

    :cond_0
    const/4 p1, 0x0

    cmpl-float v2, v0, p1

    if-lez v2, :cond_3

    .line 676
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->getWidth()I

    move-result v2

    int-to-float v2, v2

    cmpg-float v2, v0, v2

    if-gez v2, :cond_3

    cmpl-float p1, v1, p1

    if-lez p1, :cond_3

    invoke-virtual {p0}, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->getHeight()I

    move-result p1

    int-to-float p1, p1

    cmpg-float p1, v1, p1

    if-gez p1, :cond_3

    .line 677
    iget p1, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->jpc:F

    add-float v2, p1, v0

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    .line 678
    iget v5, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->ft:F

    add-float v6, v5, v1

    div-float/2addr v6, v3

    .line 679
    iget-object v3, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->lqi:Landroid/graphics/Path;

    invoke-virtual {v3, p1, v5, v2, v6}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 680
    iput v0, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->jpc:F

    .line 681
    iput v1, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->ft:F

    goto :goto_1

    .line 685
    :cond_1
    iget-object p1, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->lqi:Landroid/graphics/Path;

    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->vg:Landroid/graphics/RectF;

    invoke-virtual {p1, v0, v4}, Landroid/graphics/Path;->computeBounds(Landroid/graphics/RectF;Z)V

    .line 688
    :try_start_0
    iget-object p1, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->vg:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result p1

    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->vg:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    mul-float/2addr p1, v0

    invoke-virtual {p0}, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->getHeight()I

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    mul-int/2addr v0, v1

    int-to-float v0, v0

    div-float/2addr p1, v0

    const/high16 v0, 0x42c80000    # 100.0f

    mul-float/2addr p1, v0

    float-to-int p1, p1

    goto :goto_0

    :catch_0
    const/4 p1, 0x0

    .line 692
    :goto_0
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 693
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 694
    const-string v1, "percent"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 695
    iget-object p1, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->sx:Lcom/bytedance/adsdk/ugeno/ct;

    invoke-interface {p1, v2, v0}, Lcom/bytedance/adsdk/ugeno/ct;->kgy(Ljava/lang/String;Ljava/util/Map;)V

    goto :goto_1

    .line 667
    :cond_2
    iget-object p1, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->lqi:Landroid/graphics/Path;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Path;->moveTo(FF)V

    .line 668
    iput v0, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->jpc:F

    .line 669
    iput v1, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->ft:F

    .line 671
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    .line 672
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 673
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->sx:Lcom/bytedance/adsdk/ugeno/ct;

    invoke-interface {v0, v2, p1}, Lcom/bytedance/adsdk/ugeno/ct;->kgy(Ljava/lang/String;Ljava/util/Map;)V

    .line 698
    :cond_3
    :goto_1
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->postInvalidate()V

    return v4

    .line 702
    :cond_4
    invoke-super {p0, p1}, Landroid/widget/ImageView;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public onWindowFocusChanged(Z)V
    .locals 1

    .line 757
    invoke-super {p0, p1}, Landroid/widget/ImageView;->onWindowFocusChanged(Z)V

    .line 758
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->sx:Lcom/bytedance/adsdk/ugeno/ct;

    if-eqz v0, :cond_0

    .line 759
    invoke-interface {v0, p1}, Lcom/bytedance/adsdk/ugeno/ct;->kgy(Z)V

    :cond_0
    return-void
.end method

.method public setBackground(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    .line 219
    invoke-virtual {p0, p1}, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public setBackgroundColor(I)V
    .locals 1

    .line 233
    new-instance v0, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v0, p1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    iput-object v0, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->noq:Landroid/graphics/drawable/Drawable;

    .line 234
    invoke-virtual {p0, v0}, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 331
    iput-object p1, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->noq:Landroid/graphics/drawable/Drawable;

    const/4 p1, 0x1

    .line 332
    invoke-direct {p0, p1}, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->kgy(Z)V

    .line 334
    iget-object p1, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->noq:Landroid/graphics/drawable/Drawable;

    invoke-super {p0, p1}, Landroid/widget/ImageView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public setBackgroundResource(I)V
    .locals 1

    .line 224
    iget v0, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->dg:I

    if-eq v0, p1, :cond_0

    .line 225
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->dg:I

    .line 226
    invoke-direct {p0}, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->ahm()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->noq:Landroid/graphics/drawable/Drawable;

    .line 227
    invoke-virtual {p0, p1}, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_0
    return-void
.end method

.method public setBorderColor(I)V
    .locals 0

    .line 462
    invoke-static {p1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->setBorderColor(Landroid/content/res/ColorStateList;)V

    return-void
.end method

.method public setBorderColor(Landroid/content/res/ColorStateList;)V
    .locals 1

    .line 470
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->yo:Landroid/content/res/ColorStateList;

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    const/high16 p1, -0x1000000

    .line 475
    invoke-static {p1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p1

    :goto_0
    iput-object p1, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->yo:Landroid/content/res/ColorStateList;

    .line 476
    invoke-direct {p0}, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->rz()V

    const/4 p1, 0x0

    .line 477
    invoke-direct {p0, p1}, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->kgy(Z)V

    .line 478
    iget p1, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->fi:F

    const/4 v0, 0x0

    cmpl-float p1, p1, v0

    if-lez p1, :cond_2

    .line 479
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->invalidate()V

    :cond_2
    :goto_1
    return-void
.end method

.method public setBorderRadius(F)V
    .locals 1

    .line 765
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->gm:Lcom/bytedance/adsdk/ugeno/kgy/fi;

    if-eqz v0, :cond_0

    .line 766
    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ugeno/kgy/fi;->kgy(F)V

    :cond_0
    return-void
.end method

.method public setBorderWidth(F)V
    .locals 1

    .line 447
    iget v0, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->fi:F

    cmpl-float v0, v0, p1

    if-nez v0, :cond_0

    return-void

    .line 451
    :cond_0
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->fi:F

    .line 452
    invoke-direct {p0}, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->rz()V

    const/4 p1, 0x0

    .line 453
    invoke-direct {p0, p1}, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->kgy(Z)V

    .line 454
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->invalidate()V

    return-void
.end method

.method public setBorderWidth(I)V
    .locals 1

    .line 443
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p1

    invoke-virtual {p0, p1}, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->setBorderWidth(F)V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 272
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->gf:Landroid/graphics/ColorFilter;

    if-eq v0, p1, :cond_0

    .line 273
    iput-object p1, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->gf:Landroid/graphics/ColorFilter;

    const/4 p1, 0x1

    .line 274
    iput-boolean p1, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->at:Z

    .line 275
    iput-boolean p1, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->ra:Z

    .line 276
    invoke-direct {p0}, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->uq()V

    .line 277
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->invalidate()V

    :cond_0
    return-void
.end method

.method public setCornerRadius(F)V
    .locals 0

    .line 391
    invoke-virtual {p0, p1, p1, p1, p1}, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->kgy(FFFF)V

    return-void
.end method

.method public setCornerRadiusDimen(I)V
    .locals 1

    .line 371
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p1

    .line 372
    invoke-virtual {p0, p1, p1, p1, p1}, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->kgy(FFFF)V

    return-void
.end method

.method public setEraseEnabled(Z)V
    .locals 4

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 777
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->lqi:Landroid/graphics/Path;

    .line 778
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->fpz:Landroid/graphics/Paint;

    const/4 v1, 0x1

    .line 779
    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 780
    iget-object p1, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->fpz:Landroid/graphics/Paint;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setDither(Z)V

    .line 781
    iget-object p1, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->fpz:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 782
    iget-object p1, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->fpz:Landroid/graphics/Paint;

    iget v2, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->ioy:F

    const/high16 v3, 0x40000000    # 2.0f

    mul-float/2addr v2, v3

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 783
    iget-object p1, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->fpz:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 784
    iget-object p1, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->fpz:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 785
    iget-object p1, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->fpz:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/PorterDuffXfermode;

    sget-object v3, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v2, v3}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 786
    iget-object p1, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->fpz:Landroid/graphics/Paint;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 787
    iput-boolean v1, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->ay:Z

    goto :goto_0

    .line 789
    :cond_0
    iput-boolean v0, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->ay:Z

    .line 791
    :goto_0
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->postInvalidate()V

    return-void
.end method

.method public setEraseRadius(F)V
    .locals 2

    .line 795
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->ioy:F

    .line 796
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->fpz:Landroid/graphics/Paint;

    if-eqz v0, :cond_0

    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr p1, v1

    .line 797
    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    :cond_0
    return-void
.end method

.method public setImageBitmap(Landroid/graphics/Bitmap;)V
    .locals 1

    const/4 v0, 0x0

    .line 175
    iput v0, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->vs:I

    .line 176
    invoke-static {p1}, Lcom/bytedance/adsdk/ugeno/ra/uq/ahm;->kgy(Landroid/graphics/Bitmap;)Lcom/bytedance/adsdk/ugeno/ra/uq/ahm;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->nu:Landroid/graphics/drawable/Drawable;

    .line 177
    invoke-direct {p0}, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->rz()V

    .line 178
    iget-object p1, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->nu:Landroid/graphics/drawable/Drawable;

    invoke-super {p0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 1

    const/4 v0, 0x0

    .line 167
    iput v0, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->vs:I

    .line 168
    invoke-static {p1}, Lcom/bytedance/adsdk/ugeno/ra/uq/ahm;->kgy(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->nu:Landroid/graphics/drawable/Drawable;

    .line 169
    invoke-direct {p0}, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->rz()V

    .line 170
    invoke-super {p0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public setImageResource(I)V
    .locals 1

    .line 183
    iget v0, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->vs:I

    if-eq v0, p1, :cond_0

    .line 184
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->vs:I

    .line 185
    invoke-direct {p0}, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->kgy()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->nu:Landroid/graphics/drawable/Drawable;

    .line 186
    invoke-direct {p0}, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->rz()V

    .line 187
    iget-object p1, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->nu:Landroid/graphics/drawable/Drawable;

    invoke-super {p0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_0
    return-void
.end method

.method public setImageURI(Landroid/net/Uri;)V
    .locals 0

    .line 193
    invoke-super {p0, p1}, Landroid/widget/ImageView;->setImageURI(Landroid/net/Uri;)V

    .line 194
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public setOval(Z)V
    .locals 0

    .line 500
    iput-boolean p1, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->twf:Z

    .line 501
    invoke-direct {p0}, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->rz()V

    const/4 p1, 0x0

    .line 502
    invoke-direct {p0, p1}, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->kgy(Z)V

    .line 503
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->invalidate()V

    return-void
.end method

.method public setRipple(F)V
    .locals 1

    .line 748
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->rz:F

    .line 749
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->gm:Lcom/bytedance/adsdk/ugeno/kgy/fi;

    if-eqz v0, :cond_0

    .line 750
    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ugeno/kgy/fi;->ahm(F)V

    .line 752
    :cond_0
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->postInvalidate()V

    return-void
.end method

.method public setRubIn(F)V
    .locals 1

    .line 736
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->gm:Lcom/bytedance/adsdk/ugeno/kgy/fi;

    if-eqz v0, :cond_0

    .line 737
    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ugeno/kgy/fi;->ct(F)V

    :cond_0
    return-void
.end method

.method public setScaleType(Landroid/widget/ImageView$ScaleType;)V
    .locals 2

    .line 136
    sget-boolean v0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->ahm:Z

    if-nez v0, :cond_1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/AssertionError;

    invoke-direct {p1}, Ljava/lang/AssertionError;-><init>()V

    throw p1

    .line 138
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->xh:Landroid/widget/ImageView$ScaleType;

    if-eq v0, p1, :cond_3

    .line 139
    iput-object p1, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->xh:Landroid/widget/ImageView$ScaleType;

    .line 144
    sget-object v0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy$1;->kgy:[I

    invoke-virtual {p1}, Landroid/widget/ImageView$ScaleType;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/4 v1, 0x2

    if-eq v0, v1, :cond_2

    const/4 v1, 0x3

    if-eq v0, v1, :cond_2

    const/4 v1, 0x4

    if-eq v0, v1, :cond_2

    .line 155
    sget-object p1, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    invoke-super {p0, p1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    goto :goto_1

    .line 149
    :cond_2
    invoke-super {p0, p1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 159
    :goto_1
    invoke-direct {p0}, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->rz()V

    const/4 p1, 0x0

    .line 160
    invoke-direct {p0, p1}, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->kgy(Z)V

    .line 161
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->invalidate()V

    :cond_3
    return-void
.end method

.method public setShine(F)V
    .locals 1

    .line 712
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->gm:Lcom/bytedance/adsdk/ugeno/kgy/fi;

    if-eqz v0, :cond_0

    .line 713
    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ugeno/kgy/fi;->rz(F)V

    :cond_0
    return-void
.end method

.method public setStretch(F)V
    .locals 1

    .line 724
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->gm:Lcom/bytedance/adsdk/ugeno/kgy/fi;

    if-eqz v0, :cond_0

    .line 725
    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ugeno/kgy/fi;->uq(F)V

    :cond_0
    return-void
.end method

.method public setTileModeX(Landroid/graphics/Shader$TileMode;)V
    .locals 1

    .line 511
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->um:Landroid/graphics/Shader$TileMode;

    if-ne v0, p1, :cond_0

    return-void

    .line 515
    :cond_0
    iput-object p1, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->um:Landroid/graphics/Shader$TileMode;

    .line 516
    invoke-direct {p0}, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->rz()V

    const/4 p1, 0x0

    .line 517
    invoke-direct {p0, p1}, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->kgy(Z)V

    .line 518
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->invalidate()V

    return-void
.end method

.method public setTileModeY(Landroid/graphics/Shader$TileMode;)V
    .locals 1

    .line 526
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->fpp:Landroid/graphics/Shader$TileMode;

    if-ne v0, p1, :cond_0

    return-void

    .line 530
    :cond_0
    iput-object p1, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->fpp:Landroid/graphics/Shader$TileMode;

    .line 531
    invoke-direct {p0}, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->rz()V

    const/4 p1, 0x0

    .line 532
    invoke-direct {p0, p1}, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->kgy(Z)V

    .line 533
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ugeno/ra/uq/kgy;->invalidate()V

    return-void
.end method
