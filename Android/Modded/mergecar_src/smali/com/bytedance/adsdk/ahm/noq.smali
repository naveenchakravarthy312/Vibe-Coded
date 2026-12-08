.class public Lcom/bytedance/adsdk/ahm/noq;
.super Landroid/widget/ImageView;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/adsdk/ahm/noq$kgy;,
        Lcom/bytedance/adsdk/ahm/noq$ahm;,
        Lcom/bytedance/adsdk/ahm/noq$uq;,
        Lcom/bytedance/adsdk/ahm/noq$rz;,
        Lcom/bytedance/adsdk/ahm/noq$ct;,
        Lcom/bytedance/adsdk/ahm/noq$noq;
    }
.end annotation


# static fields
.field private static final ahm:Lcom/bytedance/adsdk/ahm/nu;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/bytedance/adsdk/ahm/nu<",
            "Ljava/lang/Throwable;",
            ">;"
        }
    .end annotation
.end field

.field private static final kgy:Ljava/lang/String; = "noq"


# instance fields
.field private at:Z

.field private ay:I

.field private ct:Lcom/bytedance/adsdk/ahm/nu;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/bytedance/adsdk/ahm/nu<",
            "Ljava/lang/Throwable;",
            ">;"
        }
    .end annotation
.end field

.field private dg:Lcom/bytedance/adsdk/ahm/yo;

.field private fi:Ljava/lang/String;

.field private fpp:Landroid/os/Handler;

.field private fpz:I

.field private ft:Lorg/json/JSONArray;

.field private gf:I

.field private gm:Lcom/bytedance/adsdk/ahm/rz/rz/rz;

.field private ioy:I

.field private jpc:Ljava/lang/String;

.field private final kus:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private lqi:I

.field private noq:I

.field private nu:Z

.field private ra:Z

.field private final rz:Lcom/bytedance/adsdk/ahm/nu;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/bytedance/adsdk/ahm/nu<",
            "Lcom/bytedance/adsdk/ahm/yo;",
            ">;"
        }
    .end annotation
.end field

.field private sx:J

.field private final twf:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/bytedance/adsdk/ahm/noq$uq;",
            ">;"
        }
    .end annotation
.end field

.field private uf:Lcom/bytedance/adsdk/ahm/noq$ahm;

.field private um:I

.field private final uq:Lcom/bytedance/adsdk/ahm/nu;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/bytedance/adsdk/ahm/nu<",
            "Ljava/lang/Throwable;",
            ">;"
        }
    .end annotation
.end field

.field private vg:Lcom/bytedance/adsdk/ahm/noq$kgy;

.field private vs:Lcom/bytedance/adsdk/ahm/twf;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/bytedance/adsdk/ahm/twf<",
            "Lcom/bytedance/adsdk/ahm/yo;",
            ">;"
        }
    .end annotation
.end field

.field private final wy:Ljava/lang/Runnable;

.field private final xh:Landroid/os/Handler;

.field private final yo:Lcom/bytedance/adsdk/ahm/gf;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 80
    new-instance v0, Lcom/bytedance/adsdk/ahm/noq$1;

    invoke-direct {v0}, Lcom/bytedance/adsdk/ahm/noq$1;-><init>()V

    sput-object v0, Lcom/bytedance/adsdk/ahm/noq;->ahm:Lcom/bytedance/adsdk/ahm/nu;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 167
    invoke-direct {p0, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 92
    new-instance p1, Lcom/bytedance/adsdk/ahm/noq$noq;

    invoke-direct {p1, p0}, Lcom/bytedance/adsdk/ahm/noq$noq;-><init>(Lcom/bytedance/adsdk/ahm/noq;)V

    iput-object p1, p0, Lcom/bytedance/adsdk/ahm/noq;->rz:Lcom/bytedance/adsdk/ahm/nu;

    .line 111
    new-instance p1, Lcom/bytedance/adsdk/ahm/noq$ct;

    invoke-direct {p1, p0}, Lcom/bytedance/adsdk/ahm/noq$ct;-><init>(Lcom/bytedance/adsdk/ahm/noq;)V

    iput-object p1, p0, Lcom/bytedance/adsdk/ahm/noq;->uq:Lcom/bytedance/adsdk/ahm/nu;

    const/4 p1, 0x0

    .line 135
    iput p1, p0, Lcom/bytedance/adsdk/ahm/noq;->noq:I

    .line 137
    new-instance v0, Lcom/bytedance/adsdk/ahm/gf;

    invoke-direct {v0}, Lcom/bytedance/adsdk/ahm/gf;-><init>()V

    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    .line 146
    iput-boolean p1, p0, Lcom/bytedance/adsdk/ahm/noq;->ra:Z

    .line 148
    iput-boolean p1, p0, Lcom/bytedance/adsdk/ahm/noq;->nu:Z

    const/4 v0, 0x1

    .line 149
    iput-boolean v0, p0, Lcom/bytedance/adsdk/ahm/noq;->at:Z

    .line 153
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->twf:Ljava/util/Set;

    .line 154
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->kus:Ljava/util/Set;

    .line 164
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->xh:Landroid/os/Handler;

    .line 218
    iput p1, p0, Lcom/bytedance/adsdk/ahm/noq;->um:I

    const-wide/16 v0, 0x0

    .line 405
    iput-wide v0, p0, Lcom/bytedance/adsdk/ahm/noq;->sx:J

    .line 1208
    new-instance p1, Lcom/bytedance/adsdk/ahm/noq$2;

    invoke-direct {p1, p0}, Lcom/bytedance/adsdk/ahm/noq$2;-><init>(Lcom/bytedance/adsdk/ahm/noq;)V

    iput-object p1, p0, Lcom/bytedance/adsdk/ahm/noq;->wy:Ljava/lang/Runnable;

    .line 168
    invoke-direct {p0}, Lcom/bytedance/adsdk/ahm/noq;->fi()V

    return-void
.end method

.method static synthetic ahm(Lcom/bytedance/adsdk/ahm/noq;)Lcom/bytedance/adsdk/ahm/nu;
    .locals 0

    .line 77
    iget-object p0, p0, Lcom/bytedance/adsdk/ahm/noq;->ct:Lcom/bytedance/adsdk/ahm/nu;

    return-object p0
.end method

.method private ahm(Ljava/lang/String;)Lcom/bytedance/adsdk/ahm/twf;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lcom/bytedance/adsdk/ahm/twf<",
            "Lcom/bytedance/adsdk/ahm/yo;",
            ">;"
        }
    .end annotation

    .line 960
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/noq;->isInEditMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 961
    new-instance v0, Lcom/bytedance/adsdk/ahm/twf;

    new-instance v1, Lcom/bytedance/adsdk/ahm/noq$10;

    invoke-direct {v1, p0, p1}, Lcom/bytedance/adsdk/ahm/noq$10;-><init>(Lcom/bytedance/adsdk/ahm/noq;Ljava/lang/String;)V

    const/4 p1, 0x1

    invoke-direct {v0, v1, p1}, Lcom/bytedance/adsdk/ahm/twf;-><init>(Ljava/util/concurrent/Callable;Z)V

    return-object v0

    .line 968
    :cond_0
    iget-boolean v0, p0, Lcom/bytedance/adsdk/ahm/noq;->at:Z

    if-eqz v0, :cond_1

    .line 969
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/noq;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/bytedance/adsdk/ahm/fi;->ahm(Landroid/content/Context;Ljava/lang/String;)Lcom/bytedance/adsdk/ahm/twf;

    move-result-object p1

    return-object p1

    :cond_1
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/noq;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Lcom/bytedance/adsdk/ahm/fi;->ahm(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/adsdk/ahm/twf;

    move-result-object p1

    return-object p1
.end method

.method private ahm(Landroid/graphics/Matrix;FFFF)V
    .locals 3

    cmpl-float v0, p4, p2

    const/high16 v1, 0x40000000    # 2.0f

    if-gez v0, :cond_1

    cmpl-float v0, p5, p3

    if-ltz v0, :cond_0

    goto :goto_0

    :cond_0
    sub-float/2addr p2, p4

    div-float/2addr p2, v1

    sub-float/2addr p3, p5

    div-float/2addr p3, v1

    .line 728
    invoke-virtual {p1, p2, p3}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    return-void

    :cond_1
    :goto_0
    div-float v0, p4, p5

    div-float v2, p2, p3

    cmpl-float v0, v0, v2

    const/4 v2, 0x0

    if-ltz v0, :cond_2

    div-float/2addr p2, p4

    .line 718
    invoke-virtual {p1, p2, p2}, Landroid/graphics/Matrix;->preScale(FF)Z

    mul-float/2addr p5, p2

    sub-float/2addr p3, p5

    div-float/2addr p3, v1

    .line 719
    invoke-virtual {p1, v2, p3}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    return-void

    :cond_2
    div-float/2addr p3, p5

    .line 723
    invoke-virtual {p1, p3, p3}, Landroid/graphics/Matrix;->preScale(FF)Z

    mul-float/2addr p4, p3

    sub-float/2addr p2, p4

    div-float/2addr p2, v1

    .line 724
    invoke-virtual {p1, p2, v2}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    return-void
.end method

.method private ahm(Landroid/graphics/RectF;Landroid/graphics/RectF;)V
    .locals 7

    .line 670
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/noq;->getWidth()I

    move-result v0

    int-to-float v3, v0

    .line 671
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/noq;->getHeight()I

    move-result v0

    int-to-float v4, v0

    .line 672
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/gf;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    int-to-float v5, v0

    .line 673
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/gf;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    int-to-float v6, v0

    const/4 v0, 0x0

    cmpl-float v1, v3, v0

    if-eqz v1, :cond_5

    cmpl-float v1, v4, v0

    if-eqz v1, :cond_5

    cmpl-float v1, v5, v0

    if-eqz v1, :cond_5

    cmpl-float v0, v6, v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 677
    :cond_0
    new-instance v2, Landroid/graphics/Matrix;

    invoke-direct {v2}, Landroid/graphics/Matrix;-><init>()V

    .line 678
    sget-object v0, Lcom/bytedance/adsdk/ahm/noq$3;->kgy:[I

    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/noq;->getScaleType()Landroid/widget/ImageView$ScaleType;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/ImageView$ScaleType;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_4

    const/4 v1, 0x2

    if-eq v0, v1, :cond_3

    const/4 v1, 0x3

    if-eq v0, v1, :cond_2

    const/4 v1, 0x4

    if-eq v0, v1, :cond_1

    goto :goto_0

    :cond_1
    move-object v1, p0

    .line 689
    invoke-direct/range {v1 .. v6}, Lcom/bytedance/adsdk/ahm/noq;->uq(Landroid/graphics/Matrix;FFFF)V

    goto :goto_0

    :cond_2
    move-object v1, p0

    .line 686
    invoke-direct/range {v1 .. v6}, Lcom/bytedance/adsdk/ahm/noq;->rz(Landroid/graphics/Matrix;FFFF)V

    goto :goto_0

    :cond_3
    move-object v1, p0

    .line 683
    invoke-direct/range {v1 .. v6}, Lcom/bytedance/adsdk/ahm/noq;->ahm(Landroid/graphics/Matrix;FFFF)V

    goto :goto_0

    :cond_4
    move-object v1, p0

    .line 680
    invoke-direct/range {v1 .. v6}, Lcom/bytedance/adsdk/ahm/noq;->kgy(Landroid/graphics/Matrix;FFFF)V

    .line 692
    :goto_0
    invoke-virtual {v2, p1, p2}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    :cond_5
    :goto_1
    return-void
.end method

.method static synthetic at(Lcom/bytedance/adsdk/ahm/noq;)Lcom/bytedance/adsdk/ahm/gf;
    .locals 0

    .line 77
    iget-object p0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    return-object p0
.end method

.method private at()V
    .locals 1

    .line 294
    new-instance v0, Lcom/bytedance/adsdk/ahm/noq$7;

    invoke-direct {v0, p0}, Lcom/bytedance/adsdk/ahm/noq$7;-><init>(Lcom/bytedance/adsdk/ahm/noq;)V

    invoke-virtual {p0, v0}, Lcom/bytedance/adsdk/ahm/noq;->kgy(Landroid/animation/Animator$AnimatorListener;)V

    return-void
.end method

.method static synthetic ay(Lcom/bytedance/adsdk/ahm/noq;)Ljava/lang/String;
    .locals 0

    .line 77
    iget-object p0, p0, Lcom/bytedance/adsdk/ahm/noq;->jpc:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic ct(Lcom/bytedance/adsdk/ahm/noq;)I
    .locals 2

    .line 77
    iget v0, p0, Lcom/bytedance/adsdk/ahm/noq;->um:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/bytedance/adsdk/ahm/noq;->um:I

    return v0
.end method

.method static synthetic dg(Lcom/bytedance/adsdk/ahm/noq;)I
    .locals 0

    .line 77
    iget p0, p0, Lcom/bytedance/adsdk/ahm/noq;->ay:I

    return p0
.end method

.method private dg()V
    .locals 2

    .line 1205
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->xh:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic fi(Lcom/bytedance/adsdk/ahm/noq;)Lcom/bytedance/adsdk/ahm/noq$kgy;
    .locals 0

    .line 77
    iget-object p0, p0, Lcom/bytedance/adsdk/ahm/noq;->vg:Lcom/bytedance/adsdk/ahm/noq$kgy;

    return-object p0
.end method

.method private fi()V
    .locals 5

    const/4 v0, 0x0

    .line 187
    invoke-virtual {p0, v0}, Lcom/bytedance/adsdk/ahm/noq;->setSaveEnabled(Z)V

    const/4 v1, 0x1

    .line 188
    iput-boolean v1, p0, Lcom/bytedance/adsdk/ahm/noq;->at:Z

    .line 189
    invoke-virtual {p0, v0}, Lcom/bytedance/adsdk/ahm/noq;->setFallbackResource(I)V

    .line 190
    const-string v2, ""

    invoke-virtual {p0, v2}, Lcom/bytedance/adsdk/ahm/noq;->setImageAssetsFolder(Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 191
    invoke-direct {p0, v2, v0}, Lcom/bytedance/adsdk/ahm/noq;->kgy(FZ)V

    .line 192
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/noq;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {p0, v0, v3}, Lcom/bytedance/adsdk/ahm/noq;->kgy(ZLandroid/content/Context;)V

    .line 193
    invoke-virtual {p0, v0}, Lcom/bytedance/adsdk/ahm/noq;->setIgnoreDisabledSystemAnimations(Z)V

    .line 194
    iget-object v3, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/noq;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Lcom/bytedance/adsdk/ahm/noq/noq;->kgy(Landroid/content/Context;)F

    move-result v4

    cmpl-float v2, v4, v2

    if-eqz v2, :cond_0

    move v0, v1

    :cond_0
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v3, v0}, Lcom/bytedance/adsdk/ahm/gf;->kgy(Ljava/lang/Boolean;)V

    .line 195
    invoke-direct {p0}, Lcom/bytedance/adsdk/ahm/noq;->gf()V

    .line 196
    invoke-direct {p0}, Lcom/bytedance/adsdk/ahm/noq;->ra()V

    .line 197
    invoke-direct {p0}, Lcom/bytedance/adsdk/ahm/noq;->at()V

    return-void
.end method

.method static synthetic fpp(Lcom/bytedance/adsdk/ahm/noq;)Lcom/bytedance/adsdk/ahm/rz/rz/rz;
    .locals 0

    .line 77
    iget-object p0, p0, Lcom/bytedance/adsdk/ahm/noq;->gm:Lcom/bytedance/adsdk/ahm/rz/rz/rz;

    return-object p0
.end method

.method private getGlobalConfig()Lcom/bytedance/adsdk/ahm/yo$kgy;
    .locals 1

    .line 446
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    if-eqz v0, :cond_0

    .line 447
    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/gf;->jpc()Lcom/bytedance/adsdk/ahm/yo;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 449
    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/yo;->nu()Lcom/bytedance/adsdk/ahm/yo$kgy;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method private getGlobalEvent()Lcom/bytedance/adsdk/ahm/yo$ahm;
    .locals 1

    .line 436
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    if-eqz v0, :cond_0

    .line 437
    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/gf;->jpc()Lcom/bytedance/adsdk/ahm/yo;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 439
    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/yo;->ra()Lcom/bytedance/adsdk/ahm/yo$ahm;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method private getPlayDelayedELExpressTimeS()Ljava/lang/String;
    .locals 1

    .line 408
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    if-eqz v0, :cond_0

    .line 409
    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/gf;->jpc()Lcom/bytedance/adsdk/ahm/yo;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 411
    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/yo;->gf()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method static synthetic gf(Lcom/bytedance/adsdk/ahm/noq;)Lcom/bytedance/adsdk/ahm/noq$ahm;
    .locals 0

    .line 77
    iget-object p0, p0, Lcom/bytedance/adsdk/ahm/noq;->uf:Lcom/bytedance/adsdk/ahm/noq$ahm;

    return-object p0
.end method

.method private gf()V
    .locals 1

    .line 202
    new-instance v0, Lcom/bytedance/adsdk/ahm/noq$4;

    invoke-direct {v0, p0}, Lcom/bytedance/adsdk/ahm/noq$4;-><init>(Lcom/bytedance/adsdk/ahm/noq;)V

    invoke-virtual {p0, v0}, Lcom/bytedance/adsdk/ahm/noq;->kgy(Landroid/animation/Animator$AnimatorListener;)V

    return-void
.end method

.method static synthetic gm(Lcom/bytedance/adsdk/ahm/noq;)I
    .locals 0

    .line 77
    iget p0, p0, Lcom/bytedance/adsdk/ahm/noq;->fpz:I

    return p0
.end method

.method static synthetic ioy(Lcom/bytedance/adsdk/ahm/noq;)Lorg/json/JSONArray;
    .locals 0

    .line 77
    iget-object p0, p0, Lcom/bytedance/adsdk/ahm/noq;->ft:Lorg/json/JSONArray;

    return-object p0
.end method

.method static synthetic kgy(Lcom/bytedance/adsdk/ahm/noq;)I
    .locals 0

    .line 77
    iget p0, p0, Lcom/bytedance/adsdk/ahm/noq;->noq:I

    return p0
.end method

.method static synthetic kgy(Lcom/bytedance/adsdk/ahm/noq;Landroid/os/Handler;)Landroid/os/Handler;
    .locals 0

    .line 77
    iput-object p1, p0, Lcom/bytedance/adsdk/ahm/noq;->fpp:Landroid/os/Handler;

    return-object p1
.end method

.method private kgy(Ljava/lang/String;)Lcom/bytedance/adsdk/ahm/ra;
    .locals 2

    .line 418
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    .line 422
    :cond_0
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    if-eqz v0, :cond_1

    .line 423
    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/gf;->jpc()Lcom/bytedance/adsdk/ahm/yo;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 425
    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/yo;->dg()Ljava/util/Map;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 427
    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/bytedance/adsdk/ahm/ra;

    return-object p1

    :cond_1
    return-object v1
.end method

.method private kgy(Landroid/view/MotionEvent;)Lcom/bytedance/adsdk/ahm/rz/rz/kgy;
    .locals 2

    .line 573
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 577
    :cond_0
    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/gf;->ahm()Lcom/bytedance/adsdk/ahm/rz/rz/ahm;

    move-result-object v0

    if-nez v0, :cond_1

    return-object v1

    .line 582
    :cond_1
    invoke-direct {p0, v0, p1}, Lcom/bytedance/adsdk/ahm/noq;->kgy(Lcom/bytedance/adsdk/ahm/rz/rz/ahm;Landroid/view/MotionEvent;)Lcom/bytedance/adsdk/ahm/rz/rz/kgy;

    move-result-object p1

    return-object p1
.end method

.method private kgy(Lcom/bytedance/adsdk/ahm/rz/rz/ahm;Landroid/view/MotionEvent;)Lcom/bytedance/adsdk/ahm/rz/rz/kgy;
    .locals 5

    .line 586
    invoke-virtual {p1}, Lcom/bytedance/adsdk/ahm/rz/rz/ahm;->at()Ljava/util/List;

    move-result-object p1

    .line 587
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;

    .line 588
    instance-of v1, v0, Lcom/bytedance/adsdk/ahm/rz/rz/ahm;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    .line 589
    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->fi()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->noq()F

    move-result v1

    cmpg-float v1, v1, v2

    if-lez v1, :cond_0

    .line 592
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    .line 593
    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->uq()Landroid/graphics/Matrix;

    move-result-object v2

    invoke-virtual {v0, v1, v2, v3}, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->kgy(Landroid/graphics/RectF;Landroid/graphics/Matrix;Z)V

    .line 594
    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v2

    const/high16 v3, 0x40400000    # 3.0f

    cmpg-float v2, v2, v3

    if-ltz v2, :cond_0

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    cmpg-float v1, v1, v3

    if-ltz v1, :cond_0

    .line 597
    check-cast v0, Lcom/bytedance/adsdk/ahm/rz/rz/ahm;

    invoke-direct {p0, v0, p2}, Lcom/bytedance/adsdk/ahm/noq;->kgy(Lcom/bytedance/adsdk/ahm/rz/rz/ahm;Landroid/view/MotionEvent;)Lcom/bytedance/adsdk/ahm/rz/rz/kgy;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 602
    :cond_1
    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->fi()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->noq()F

    move-result v1

    cmpg-float v1, v1, v2

    if-lez v1, :cond_0

    .line 605
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    .line 606
    iget-object v2, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Lcom/bytedance/adsdk/ahm/gf;->yo()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 607
    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->uq()Landroid/graphics/Matrix;

    move-result-object v2

    invoke-virtual {v0, v1, v2, v3}, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->kgy(Landroid/graphics/RectF;Landroid/graphics/Matrix;Z)V

    .line 608
    iget-object v2, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v2}, Lcom/bytedance/adsdk/ahm/gf;->vg()Landroid/graphics/RectF;

    move-result-object v2

    if-eqz v2, :cond_3

    .line 610
    invoke-direct {p0, v1, v2}, Lcom/bytedance/adsdk/ahm/noq;->kgy(Landroid/graphics/RectF;Landroid/graphics/RectF;)V

    goto :goto_0

    .line 613
    :cond_2
    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2}, Landroid/graphics/RectF;-><init>()V

    .line 614
    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->uq()Landroid/graphics/Matrix;

    move-result-object v4

    invoke-virtual {v0, v2, v4, v3}, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->kgy(Landroid/graphics/RectF;Landroid/graphics/Matrix;Z)V

    .line 616
    invoke-direct {p0, v1, v2}, Lcom/bytedance/adsdk/ahm/noq;->ahm(Landroid/graphics/RectF;Landroid/graphics/RectF;)V

    .line 619
    :cond_3
    :goto_0
    invoke-direct {p0, p2, v1}, Lcom/bytedance/adsdk/ahm/noq;->kgy(Landroid/view/MotionEvent;Landroid/graphics/RectF;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    :cond_4
    const/4 p1, 0x0

    return-object p1
.end method

.method private kgy(Lcom/bytedance/adsdk/ahm/rz/rz/ahm;Ljava/lang/String;)Lcom/bytedance/adsdk/ahm/rz/rz/rz;
    .locals 2

    .line 1087
    invoke-virtual {p1}, Lcom/bytedance/adsdk/ahm/rz/rz/ahm;->at()Ljava/util/List;

    move-result-object p1

    .line 1088
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;

    .line 1089
    instance-of v1, v0, Lcom/bytedance/adsdk/ahm/rz/rz/ahm;

    if-eqz v1, :cond_1

    .line 1090
    check-cast v0, Lcom/bytedance/adsdk/ahm/rz/rz/ahm;

    invoke-direct {p0, v0, p2}, Lcom/bytedance/adsdk/ahm/noq;->kgy(Lcom/bytedance/adsdk/ahm/rz/rz/ahm;Ljava/lang/String;)Lcom/bytedance/adsdk/ahm/rz/rz/rz;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 1095
    :cond_1
    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->gf()Ljava/lang/String;

    move-result-object v1

    invoke-static {p2, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    instance-of v1, v0, Lcom/bytedance/adsdk/ahm/rz/rz/rz;

    if-eqz v1, :cond_0

    .line 1096
    check-cast v0, Lcom/bytedance/adsdk/ahm/rz/rz/rz;

    return-object v0

    :cond_2
    const/4 p1, 0x0

    return-object p1
.end method

.method private kgy(I)Lcom/bytedance/adsdk/ahm/twf;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lcom/bytedance/adsdk/ahm/twf<",
            "Lcom/bytedance/adsdk/ahm/yo;",
            ">;"
        }
    .end annotation

    .line 939
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/noq;->isInEditMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 940
    new-instance v0, Lcom/bytedance/adsdk/ahm/twf;

    new-instance v1, Lcom/bytedance/adsdk/ahm/noq$9;

    invoke-direct {v1, p0, p1}, Lcom/bytedance/adsdk/ahm/noq$9;-><init>(Lcom/bytedance/adsdk/ahm/noq;I)V

    const/4 p1, 0x1

    invoke-direct {v0, v1, p1}, Lcom/bytedance/adsdk/ahm/twf;-><init>(Ljava/util/concurrent/Callable;Z)V

    return-object v0

    .line 948
    :cond_0
    iget-boolean v0, p0, Lcom/bytedance/adsdk/ahm/noq;->at:Z

    if-eqz v0, :cond_1

    .line 949
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/noq;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/bytedance/adsdk/ahm/fi;->kgy(Landroid/content/Context;I)Lcom/bytedance/adsdk/ahm/twf;

    move-result-object p1

    return-object p1

    :cond_1
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/noq;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Lcom/bytedance/adsdk/ahm/fi;->kgy(Landroid/content/Context;ILjava/lang/String;)Lcom/bytedance/adsdk/ahm/twf;

    move-result-object p1

    return-object p1
.end method

.method private kgy(FZ)V
    .locals 1

    if-eqz p2, :cond_0

    .line 1729
    iget-object p2, p0, Lcom/bytedance/adsdk/ahm/noq;->twf:Ljava/util/Set;

    sget-object v0, Lcom/bytedance/adsdk/ahm/noq$uq;->ahm:Lcom/bytedance/adsdk/ahm/noq$uq;

    invoke-interface {p2, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1731
    :cond_0
    iget-object p2, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {p2, p1}, Lcom/bytedance/adsdk/ahm/gf;->uq(F)V

    return-void
.end method

.method private kgy(J)V
    .locals 3

    .line 280
    invoke-direct {p0}, Lcom/bytedance/adsdk/ahm/noq;->getGlobalConfig()Lcom/bytedance/adsdk/ahm/yo$kgy;

    move-result-object v0

    .line 281
    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/noq;->vg:Lcom/bytedance/adsdk/ahm/noq$kgy;

    if-eqz v1, :cond_0

    .line 282
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 283
    const-string v2, "duration"

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {v1, v2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 284
    iget-object p1, v0, Lcom/bytedance/adsdk/ahm/yo$kgy;->ahm:Ljava/util/Map;

    if-eqz p1, :cond_0

    iget-object p1, v0, Lcom/bytedance/adsdk/ahm/yo$kgy;->ahm:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_0

    .line 285
    iget-object p1, v0, Lcom/bytedance/adsdk/ahm/yo$kgy;->ahm:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    :cond_0
    return-void
.end method

.method private kgy(Landroid/graphics/Matrix;FFFF)V
    .locals 3

    div-float v0, p4, p5

    div-float v1, p2, p3

    cmpl-float v0, v0, v1

    const/high16 v1, 0x40000000    # 2.0f

    const/4 v2, 0x0

    if-ltz v0, :cond_0

    div-float/2addr p3, p5

    .line 700
    invoke-virtual {p1, p3, p3}, Landroid/graphics/Matrix;->preScale(FF)Z

    mul-float/2addr p4, p3

    sub-float/2addr p4, p2

    div-float/2addr p4, v1

    neg-float p2, p4

    .line 701
    invoke-virtual {p1, p2, v2}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    return-void

    :cond_0
    div-float/2addr p2, p4

    .line 705
    invoke-virtual {p1, p2, p2}, Landroid/graphics/Matrix;->preScale(FF)Z

    mul-float/2addr p5, p2

    sub-float/2addr p5, p3

    div-float/2addr p5, v1

    neg-float p2, p5

    .line 706
    invoke-virtual {p1, v2, p2}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    return-void
.end method

.method private kgy(Landroid/graphics/RectF;Landroid/graphics/RectF;)V
    .locals 7

    .line 640
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/noq;->getWidth()I

    move-result v0

    int-to-float v3, v0

    .line 641
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/noq;->getHeight()I

    move-result v0

    int-to-float v4, v0

    .line 642
    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v5

    .line 643
    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result v6

    const/4 p2, 0x0

    cmpl-float v0, v3, p2

    if-eqz v0, :cond_5

    cmpl-float v0, v4, p2

    if-eqz v0, :cond_5

    cmpl-float v0, v5, p2

    if-eqz v0, :cond_5

    cmpl-float p2, v6, p2

    if-nez p2, :cond_0

    goto :goto_1

    .line 647
    :cond_0
    new-instance v2, Landroid/graphics/Matrix;

    invoke-direct {v2}, Landroid/graphics/Matrix;-><init>()V

    .line 648
    sget-object p2, Lcom/bytedance/adsdk/ahm/noq$3;->kgy:[I

    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/noq;->getScaleType()Landroid/widget/ImageView$ScaleType;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/ImageView$ScaleType;->ordinal()I

    move-result v0

    aget p2, p2, v0

    const/4 v0, 0x1

    if-eq p2, v0, :cond_4

    const/4 v0, 0x2

    if-eq p2, v0, :cond_3

    const/4 v0, 0x3

    if-eq p2, v0, :cond_2

    const/4 v0, 0x4

    if-eq p2, v0, :cond_1

    goto :goto_0

    :cond_1
    move-object v1, p0

    .line 659
    invoke-direct/range {v1 .. v6}, Lcom/bytedance/adsdk/ahm/noq;->uq(Landroid/graphics/Matrix;FFFF)V

    goto :goto_0

    :cond_2
    move-object v1, p0

    .line 656
    invoke-direct/range {v1 .. v6}, Lcom/bytedance/adsdk/ahm/noq;->rz(Landroid/graphics/Matrix;FFFF)V

    goto :goto_0

    :cond_3
    move-object v1, p0

    .line 653
    invoke-direct/range {v1 .. v6}, Lcom/bytedance/adsdk/ahm/noq;->ahm(Landroid/graphics/Matrix;FFFF)V

    goto :goto_0

    :cond_4
    move-object v1, p0

    .line 650
    invoke-direct/range {v1 .. v6}, Lcom/bytedance/adsdk/ahm/noq;->kgy(Landroid/graphics/Matrix;FFFF)V

    .line 662
    :goto_0
    invoke-virtual {v2, p1}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    :cond_5
    :goto_1
    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/adsdk/ahm/noq;J)V
    .locals 0

    .line 77
    invoke-direct {p0, p1, p2}, Lcom/bytedance/adsdk/ahm/noq;->kgy(J)V

    return-void
.end method

.method private kgy(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONArray;)V
    .locals 2

    .line 489
    invoke-direct {p0}, Lcom/bytedance/adsdk/ahm/noq;->getGlobalEvent()Lcom/bytedance/adsdk/ahm/yo$ahm;

    move-result-object v0

    if-eqz v0, :cond_2

    if-eqz p1, :cond_2

    .line 492
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "CSJNO"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 493
    iget-object p2, v0, Lcom/bytedance/adsdk/ahm/yo$ahm;->kgy:Ljava/lang/String;

    :cond_0
    if-eqz p3, :cond_1

    .line 496
    invoke-virtual {p3}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-gtz v1, :cond_2

    :cond_1
    const-string v1, "CSJLELNO"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 497
    iget-object p3, v0, Lcom/bytedance/adsdk/ahm/yo$ahm;->rz:Lorg/json/JSONArray;

    .line 501
    :cond_2
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_3

    if-eqz p3, :cond_3

    invoke-virtual {p3}, Lorg/json/JSONArray;->length()I

    :cond_3
    return-void
.end method

.method private kgy([[I)V
    .locals 4

    if-eqz p1, :cond_1

    .line 456
    array-length v0, p1

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 460
    :try_start_0
    aget-object p1, p1, v0

    aget v0, p1, v0

    const/4 v1, 0x1

    .line 461
    aget p1, p1, v1

    if-ltz v0, :cond_1

    if-ltz p1, :cond_1

    .line 463
    const-string v1, "TMe"

    const-string v2, "--==--- inel enter, play anim, startframe: "

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 464
    invoke-direct {p0}, Lcom/bytedance/adsdk/ahm/noq;->dg()V

    .line 465
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/noq;->kgy()V

    .line 466
    invoke-virtual {p0, v0}, Lcom/bytedance/adsdk/ahm/noq;->setFrame(I)V

    .line 467
    new-instance v0, Lcom/bytedance/adsdk/ahm/noq$8;

    invoke-direct {v0, p0, p1}, Lcom/bytedance/adsdk/ahm/noq$8;-><init>(Lcom/bytedance/adsdk/ahm/noq;I)V

    invoke-virtual {p0, v0}, Lcom/bytedance/adsdk/ahm/noq;->kgy(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    :goto_0
    return-void
.end method

.method private kgy(Landroid/view/MotionEvent;Landroid/graphics/RectF;)Z
    .locals 3

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    if-nez p2, :cond_0

    goto :goto_0

    .line 632
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    .line 633
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    .line 634
    iget v2, p2, Landroid/graphics/RectF;->left:F

    cmpl-float v2, v1, v2

    if-ltz v2, :cond_1

    iget v2, p2, Landroid/graphics/RectF;->right:F

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_1

    iget v1, p2, Landroid/graphics/RectF;->top:F

    cmpl-float v1, p1, v1

    if-ltz v1, :cond_1

    iget p2, p2, Landroid/graphics/RectF;->bottom:F

    cmpg-float p1, p1, p2

    if-gtz p1, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    :goto_0
    return v0
.end method

.method private kus()V
    .locals 9

    .line 1117
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->dg:Lcom/bytedance/adsdk/ahm/yo;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    if-eqz v0, :cond_3

    .line 1118
    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/gf;->lqi()Lcom/bytedance/adsdk/ahm/sx;

    move-result-object v0

    .line 1119
    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/noq;->dg:Lcom/bytedance/adsdk/ahm/yo;

    invoke-virtual {v1}, Lcom/bytedance/adsdk/ahm/yo;->fi()Lcom/bytedance/adsdk/ahm/yo$rz;

    move-result-object v1

    if-eqz v1, :cond_3

    if-eqz v0, :cond_3

    .line 1121
    iget v2, v1, Lcom/bytedance/adsdk/ahm/yo$rz;->kgy:I

    .line 1122
    const-string v3, "TMe"

    if-gez v2, :cond_0

    .line 1123
    const-string v0, "--==--- timer fail, ke is invalid: "

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1130
    :cond_0
    iget-object v4, v1, Lcom/bytedance/adsdk/ahm/yo$rz;->ct:[I

    const/4 v5, -0x1

    if-eqz v4, :cond_1

    iget-object v4, v1, Lcom/bytedance/adsdk/ahm/yo$rz;->ct:[I

    array-length v4, v4

    const/4 v6, 0x2

    if-lt v4, v6, :cond_1

    .line 1131
    iget-object v4, v1, Lcom/bytedance/adsdk/ahm/yo$rz;->ct:[I

    const/4 v6, 0x0

    aget v4, v4, v6

    .line 1132
    iget-object v6, v1, Lcom/bytedance/adsdk/ahm/yo$rz;->ct:[I

    const/4 v7, 0x1

    aget v6, v6, v7

    goto :goto_0

    :cond_1
    move v4, v5

    move v6, v4

    .line 1138
    :goto_0
    iget-object v7, v1, Lcom/bytedance/adsdk/ahm/yo$rz;->rz:Ljava/lang/String;

    invoke-virtual {v0, v7}, Lcom/bytedance/adsdk/ahm/sx;->kgy(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 1139
    iget-object v8, v1, Lcom/bytedance/adsdk/ahm/yo$rz;->uq:Ljava/lang/String;

    invoke-virtual {v0, v8}, Lcom/bytedance/adsdk/ahm/sx;->kgy(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1141
    :try_start_0
    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1142
    :try_start_1
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_0
    move v7, v5

    .line 1146
    :catch_1
    :goto_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v8, "--==--- prepare timer, startS: "

    invoke-direct {v0, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v8, ", lenS: "

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1148
    iget-object v0, v1, Lcom/bytedance/adsdk/ahm/yo$rz;->ahm:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 1149
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v8, "--==--- timer, id:"

    invoke-direct {v0, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v8, v1, Lcom/bytedance/adsdk/ahm/yo$rz;->ahm:Ljava/lang/String;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1150
    iget-object v0, v1, Lcom/bytedance/adsdk/ahm/yo$rz;->ahm:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/bytedance/adsdk/ahm/noq;->rz(Ljava/lang/String;)Lcom/bytedance/adsdk/ahm/rz/rz/rz;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 1152
    const-string v8, "--==--- timer success"

    invoke-static {v3, v8}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1153
    iget-object v3, v1, Lcom/bytedance/adsdk/ahm/yo$rz;->noq:Ljava/lang/String;

    iput-object v3, p0, Lcom/bytedance/adsdk/ahm/noq;->jpc:Ljava/lang/String;

    .line 1154
    iget-object v1, v1, Lcom/bytedance/adsdk/ahm/yo$rz;->yo:Lorg/json/JSONArray;

    iput-object v1, p0, Lcom/bytedance/adsdk/ahm/noq;->ft:Lorg/json/JSONArray;

    .line 1155
    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->gm:Lcom/bytedance/adsdk/ahm/rz/rz/rz;

    .line 1156
    iput v7, p0, Lcom/bytedance/adsdk/ahm/noq;->ay:I

    sub-int v1, v7, v5

    .line 1157
    iput v1, p0, Lcom/bytedance/adsdk/ahm/noq;->ioy:I

    .line 1158
    iput v4, p0, Lcom/bytedance/adsdk/ahm/noq;->lqi:I

    .line 1159
    iput v6, p0, Lcom/bytedance/adsdk/ahm/noq;->fpz:I

    .line 1161
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v3, p0, Lcom/bytedance/adsdk/ahm/noq;->ay:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/adsdk/ahm/rz/rz/rz;->kgy(Ljava/lang/String;)V

    .line 1166
    new-instance v0, Lcom/bytedance/adsdk/ahm/noq$11;

    invoke-direct {v0, p0, v2, v7, v5}, Lcom/bytedance/adsdk/ahm/noq$11;-><init>(Lcom/bytedance/adsdk/ahm/noq;III)V

    invoke-virtual {p0, v0}, Lcom/bytedance/adsdk/ahm/noq;->kgy(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    goto :goto_2

    .line 1186
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "--==--- timer fail, id is invalid: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, v1, Lcom/bytedance/adsdk/ahm/yo$rz;->ahm:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    :goto_2
    return-void
.end method

.method static synthetic kus(Lcom/bytedance/adsdk/ahm/noq;)Z
    .locals 0

    .line 77
    iget-boolean p0, p0, Lcom/bytedance/adsdk/ahm/noq;->at:Z

    return p0
.end method

.method static synthetic noq(Lcom/bytedance/adsdk/ahm/noq;)Lcom/bytedance/adsdk/ahm/yo$kgy;
    .locals 0

    .line 77
    invoke-direct {p0}, Lcom/bytedance/adsdk/ahm/noq;->getGlobalConfig()Lcom/bytedance/adsdk/ahm/yo$kgy;

    move-result-object p0

    return-object p0
.end method

.method static synthetic nu(Lcom/bytedance/adsdk/ahm/noq;)Ljava/lang/String;
    .locals 0

    .line 77
    invoke-direct {p0}, Lcom/bytedance/adsdk/ahm/noq;->getPlayDelayedELExpressTimeS()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private nu()V
    .locals 4

    .line 253
    invoke-direct {p0}, Lcom/bytedance/adsdk/ahm/noq;->getGlobalConfig()Lcom/bytedance/adsdk/ahm/yo$kgy;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 254
    iget v1, v0, Lcom/bytedance/adsdk/ahm/yo$kgy;->ct:I

    if-lez v1, :cond_2

    iget-object v1, v0, Lcom/bytedance/adsdk/ahm/yo$kgy;->noq:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, v0, Lcom/bytedance/adsdk/ahm/yo$kgy;->yo:Lorg/json/JSONArray;

    if-eqz v1, :cond_2

    .line 255
    :cond_0
    iget v1, v0, Lcom/bytedance/adsdk/ahm/yo$kgy;->ct:I

    int-to-float v2, v1

    .line 256
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/noq;->getMaxFrame()F

    move-result v3

    cmpl-float v2, v2, v3

    if-lez v2, :cond_1

    .line 257
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/noq;->getMaxFrame()F

    move-result v1

    float-to-int v1, v1

    :cond_1
    int-to-float v1, v1

    .line 259
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/noq;->getMaxFrame()F

    move-result v2

    div-float/2addr v1, v2

    .line 260
    new-instance v2, Lcom/bytedance/adsdk/ahm/noq$6;

    invoke-direct {v2, p0, v1, v0}, Lcom/bytedance/adsdk/ahm/noq$6;-><init>(Lcom/bytedance/adsdk/ahm/noq;FLcom/bytedance/adsdk/ahm/yo$kgy;)V

    invoke-virtual {p0, v2}, Lcom/bytedance/adsdk/ahm/noq;->kgy(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    :cond_2
    return-void
.end method

.method static synthetic ra(Lcom/bytedance/adsdk/ahm/noq;)J
    .locals 2

    .line 77
    iget-wide v0, p0, Lcom/bytedance/adsdk/ahm/noq;->sx:J

    return-wide v0
.end method

.method private ra()V
    .locals 1

    .line 223
    new-instance v0, Lcom/bytedance/adsdk/ahm/noq$5;

    invoke-direct {v0, p0}, Lcom/bytedance/adsdk/ahm/noq$5;-><init>(Lcom/bytedance/adsdk/ahm/noq;)V

    invoke-virtual {p0, v0}, Lcom/bytedance/adsdk/ahm/noq;->kgy(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    return-void
.end method

.method private rz(Ljava/lang/String;)Lcom/bytedance/adsdk/ahm/rz/rz/rz;
    .locals 2

    .line 1104
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 1108
    :cond_0
    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/gf;->ahm()Lcom/bytedance/adsdk/ahm/rz/rz/ahm;

    move-result-object v0

    if-nez v0, :cond_1

    return-object v1

    .line 1113
    :cond_1
    invoke-direct {p0, v0, p1}, Lcom/bytedance/adsdk/ahm/noq;->kgy(Lcom/bytedance/adsdk/ahm/rz/rz/ahm;Ljava/lang/String;)Lcom/bytedance/adsdk/ahm/rz/rz/rz;

    move-result-object p1

    return-object p1
.end method

.method private rz(Landroid/graphics/Matrix;FFFF)V
    .locals 0

    sub-float/2addr p2, p4

    const/high16 p4, 0x40000000    # 2.0f

    div-float/2addr p2, p4

    sub-float/2addr p3, p5

    div-float/2addr p3, p4

    .line 734
    invoke-virtual {p1, p2, p3}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    return-void
.end method

.method static synthetic rz(Lcom/bytedance/adsdk/ahm/noq;)V
    .locals 0

    .line 77
    invoke-direct {p0}, Lcom/bytedance/adsdk/ahm/noq;->kus()V

    return-void
.end method

.method private setCompositionTask(Lcom/bytedance/adsdk/ahm/twf;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bytedance/adsdk/ahm/twf<",
            "Lcom/bytedance/adsdk/ahm/yo;",
            ">;)V"
        }
    .end annotation

    .line 1071
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->twf:Ljava/util/Set;

    sget-object v1, Lcom/bytedance/adsdk/ahm/noq$uq;->kgy:Lcom/bytedance/adsdk/ahm/noq$uq;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1072
    invoke-direct {p0}, Lcom/bytedance/adsdk/ahm/noq;->xh()V

    .line 1073
    invoke-direct {p0}, Lcom/bytedance/adsdk/ahm/noq;->twf()V

    .line 1074
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->rz:Lcom/bytedance/adsdk/ahm/nu;

    .line 1075
    invoke-virtual {p1, v0}, Lcom/bytedance/adsdk/ahm/twf;->kgy(Lcom/bytedance/adsdk/ahm/nu;)Lcom/bytedance/adsdk/ahm/twf;

    move-result-object p1

    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->uq:Lcom/bytedance/adsdk/ahm/nu;

    .line 1076
    invoke-virtual {p1, v0}, Lcom/bytedance/adsdk/ahm/twf;->rz(Lcom/bytedance/adsdk/ahm/nu;)Lcom/bytedance/adsdk/ahm/twf;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/adsdk/ahm/noq;->vs:Lcom/bytedance/adsdk/ahm/twf;

    return-void
.end method

.method static synthetic sx(Lcom/bytedance/adsdk/ahm/noq;)I
    .locals 0

    .line 77
    iget p0, p0, Lcom/bytedance/adsdk/ahm/noq;->lqi:I

    return p0
.end method

.method static synthetic twf(Lcom/bytedance/adsdk/ahm/noq;)Landroid/os/Handler;
    .locals 0

    .line 77
    iget-object p0, p0, Lcom/bytedance/adsdk/ahm/noq;->fpp:Landroid/os/Handler;

    return-object p0
.end method

.method private twf()V
    .locals 2

    .line 1080
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->vs:Lcom/bytedance/adsdk/ahm/twf;

    if-eqz v0, :cond_0

    .line 1081
    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/noq;->rz:Lcom/bytedance/adsdk/ahm/nu;

    invoke-virtual {v0, v1}, Lcom/bytedance/adsdk/ahm/twf;->ahm(Lcom/bytedance/adsdk/ahm/nu;)Lcom/bytedance/adsdk/ahm/twf;

    .line 1082
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->vs:Lcom/bytedance/adsdk/ahm/twf;

    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/noq;->uq:Lcom/bytedance/adsdk/ahm/nu;

    invoke-virtual {v0, v1}, Lcom/bytedance/adsdk/ahm/twf;->uq(Lcom/bytedance/adsdk/ahm/nu;)Lcom/bytedance/adsdk/ahm/twf;

    :cond_0
    return-void
.end method

.method static synthetic um(Lcom/bytedance/adsdk/ahm/noq;)I
    .locals 2

    .line 77
    iget v0, p0, Lcom/bytedance/adsdk/ahm/noq;->ay:I

    add-int/lit8 v1, v0, -0x1

    iput v1, p0, Lcom/bytedance/adsdk/ahm/noq;->ay:I

    return v0
.end method

.method private um()V
    .locals 2

    .line 1842
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/noq;->uq()Z

    move-result v0

    const/4 v1, 0x0

    .line 1845
    invoke-virtual {p0, v1}, Lcom/bytedance/adsdk/ahm/noq;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1846
    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {p0, v1}, Lcom/bytedance/adsdk/ahm/noq;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    if-eqz v0, :cond_0

    .line 1849
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/gf;->twf()V

    :cond_0
    return-void
.end method

.method private uq(Landroid/graphics/Matrix;FFFF)V
    .locals 4

    cmpl-float v0, p4, p2

    const/4 v1, 0x0

    const/high16 v2, 0x40000000    # 2.0f

    if-gez v0, :cond_2

    cmpl-float v0, p5, p3

    if-ltz v0, :cond_0

    goto :goto_0

    :cond_0
    div-float v0, p4, p5

    div-float v3, p2, p3

    cmpl-float v0, v0, v3

    if-ltz v0, :cond_1

    div-float/2addr p2, p4

    .line 759
    invoke-virtual {p1, p2, p2}, Landroid/graphics/Matrix;->preScale(FF)Z

    mul-float/2addr p5, p2

    sub-float/2addr p3, p5

    div-float/2addr p3, v2

    .line 760
    invoke-virtual {p1, v1, p3}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    return-void

    :cond_1
    div-float/2addr p3, p5

    .line 764
    invoke-virtual {p1, p3, p3}, Landroid/graphics/Matrix;->preScale(FF)Z

    mul-float/2addr p4, p3

    sub-float/2addr p2, p4

    div-float/2addr p2, v2

    .line 765
    invoke-virtual {p1, p2, v1}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    return-void

    :cond_2
    :goto_0
    div-float v0, p4, p5

    div-float v3, p2, p3

    cmpl-float v0, v0, v3

    if-ltz v0, :cond_3

    div-float/2addr p2, p4

    .line 745
    invoke-virtual {p1, p2, p2}, Landroid/graphics/Matrix;->preScale(FF)Z

    mul-float/2addr p5, p2

    sub-float/2addr p3, p5

    div-float/2addr p3, v2

    .line 746
    invoke-virtual {p1, v1, p3}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    return-void

    :cond_3
    div-float/2addr p3, p5

    .line 750
    invoke-virtual {p1, p3, p3}, Landroid/graphics/Matrix;->preScale(FF)Z

    mul-float/2addr p4, p3

    sub-float/2addr p2, p4

    div-float/2addr p2, v2

    .line 751
    invoke-virtual {p1, p2, v1}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    return-void
.end method

.method static synthetic uq(Lcom/bytedance/adsdk/ahm/noq;)V
    .locals 0

    .line 77
    invoke-direct {p0}, Lcom/bytedance/adsdk/ahm/noq;->nu()V

    return-void
.end method

.method private vs()V
    .locals 4

    .line 1201
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->xh:Landroid/os/Handler;

    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/noq;->wy:Ljava/lang/Runnable;

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method static synthetic vs(Lcom/bytedance/adsdk/ahm/noq;)V
    .locals 0

    .line 77
    invoke-direct {p0}, Lcom/bytedance/adsdk/ahm/noq;->vs()V

    return-void
.end method

.method static synthetic xh(Lcom/bytedance/adsdk/ahm/noq;)I
    .locals 0

    .line 77
    iget p0, p0, Lcom/bytedance/adsdk/ahm/noq;->ioy:I

    return p0
.end method

.method private xh()V
    .locals 1

    const/4 v0, 0x0

    .line 1753
    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->dg:Lcom/bytedance/adsdk/ahm/yo;

    .line 1754
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/gf;->ra()V

    return-void
.end method

.method static synthetic yo(Lcom/bytedance/adsdk/ahm/noq;)I
    .locals 0

    .line 77
    iget p0, p0, Lcom/bytedance/adsdk/ahm/noq;->um:I

    return p0
.end method

.method static synthetic yo()Lcom/bytedance/adsdk/ahm/nu;
    .locals 1

    .line 77
    sget-object v0, Lcom/bytedance/adsdk/ahm/noq;->ahm:Lcom/bytedance/adsdk/ahm/nu;

    return-object v0
.end method


# virtual methods
.method public ahm()V
    .locals 1

    .line 1460
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/gf;->xh()V

    return-void
.end method

.method public ahm(Landroid/animation/Animator$AnimatorListener;)V
    .locals 1

    .line 1468
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ahm/gf;->ahm(Landroid/animation/Animator$AnimatorListener;)V

    return-void
.end method

.method public ahm(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
    .locals 1

    .line 1456
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ahm/gf;->ahm(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    return-void
.end method

.method public ct()V
    .locals 2

    .line 1695
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->twf:Ljava/util/Set;

    sget-object v1, Lcom/bytedance/adsdk/ahm/noq$uq;->noq:Lcom/bytedance/adsdk/ahm/noq$uq;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1696
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/gf;->ft()V

    return-void
.end method

.method public getClipToCompositionBounds()Z
    .locals 1

    .line 903
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/gf;->rz()Z

    move-result v0

    return v0
.end method

.method public getComposition()Lcom/bytedance/adsdk/ahm/yo;
    .locals 1

    .line 1283
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->dg:Lcom/bytedance/adsdk/ahm/yo;

    return-object v0
.end method

.method public getDuration()J
    .locals 2

    .line 1740
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->dg:Lcom/bytedance/adsdk/ahm/yo;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/yo;->ct()F

    move-result v0

    float-to-long v0, v0

    return-wide v0

    :cond_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getFrame()I
    .locals 1

    .line 1718
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/gf;->fpp()I

    move-result v0

    return v0
.end method

.method public getImageAssetsFolder()Ljava/lang/String;
    .locals 1

    .line 1562
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/gf;->uq()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getMaintainOriginalImageBounds()Z
    .locals 1

    .line 1582
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/gf;->ct()Z

    move-result v0

    return v0
.end method

.method public getMaxFrame()F
    .locals 1

    .line 1358
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/gf;->vs()F

    move-result v0

    return v0
.end method

.method public getMinFrame()F
    .locals 1

    .line 1334
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/gf;->kus()F

    move-result v0

    return v0
.end method

.method public getPerformanceTracker()Lcom/bytedance/adsdk/ahm/um;
    .locals 1

    .line 1749
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/gf;->fi()Lcom/bytedance/adsdk/ahm/um;

    move-result-object v0

    return-object v0
.end method

.method public getProgress()F
    .locals 1

    .line 1736
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/gf;->uf()F

    move-result v0

    return v0
.end method

.method public getRenderMode()Lcom/bytedance/adsdk/ahm/fpp;
    .locals 1

    .line 1797
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/gf;->noq()Lcom/bytedance/adsdk/ahm/fpp;

    move-result-object v0

    return-object v0
.end method

.method public getRepeatCount()I
    .locals 1

    .line 1535
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/gf;->gm()I

    move-result v0

    return v0
.end method

.method public getRepeatMode()I
    .locals 1

    .line 1512
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/gf;->sx()I

    move-result v0

    return v0
.end method

.method public getSpeed()F
    .locals 1

    .line 1448
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/gf;->dg()F

    move-result v0

    return v0
.end method

.method public invalidate()V
    .locals 2

    .line 380
    invoke-super {p0}, Landroid/widget/ImageView;->invalidate()V

    .line 381
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/noq;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 382
    instance-of v1, v0, Lcom/bytedance/adsdk/ahm/gf;

    if-eqz v1, :cond_0

    check-cast v0, Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/gf;->noq()Lcom/bytedance/adsdk/ahm/fpp;

    move-result-object v0

    sget-object v1, Lcom/bytedance/adsdk/ahm/fpp;->rz:Lcom/bytedance/adsdk/ahm/fpp;

    if-ne v0, v1, :cond_0

    .line 388
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/gf;->invalidateSelf()V

    :cond_0
    return-void
.end method

.method public invalidateDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 2

    .line 394
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/noq;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    if-ne v0, v1, :cond_0

    .line 397
    invoke-super {p0, v1}, Landroid/widget/ImageView;->invalidateDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void

    .line 400
    :cond_0
    invoke-super {p0, p1}, Landroid/widget/ImageView;->invalidateDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public kgy(Ljava/lang/String;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 1

    .line 1593
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0, p1, p2}, Lcom/bytedance/adsdk/ahm/gf;->kgy(Ljava/lang/String;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method public kgy()V
    .locals 4

    .line 1306
    iget-wide v0, p0, Lcom/bytedance/adsdk/ahm/noq;->sx:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    .line 1307
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/adsdk/ahm/noq;->sx:J

    .line 1309
    :cond_0
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->twf:Ljava/util/Set;

    sget-object v1, Lcom/bytedance/adsdk/ahm/noq$uq;->noq:Lcom/bytedance/adsdk/ahm/noq$uq;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1310
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/gf;->nu()V

    return-void
.end method

.method public kgy(Landroid/animation/Animator$AnimatorListener;)V
    .locals 1

    .line 1464
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ahm/gf;->kgy(Landroid/animation/Animator$AnimatorListener;)V

    return-void
.end method

.method public kgy(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
    .locals 1

    .line 1452
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ahm/gf;->kgy(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    return-void
.end method

.method public kgy(Ljava/io/InputStream;Ljava/lang/String;)V
    .locals 0

    .line 998
    invoke-static {p1, p2}, Lcom/bytedance/adsdk/ahm/fi;->kgy(Ljava/io/InputStream;Ljava/lang/String;)Lcom/bytedance/adsdk/ahm/twf;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/bytedance/adsdk/ahm/noq;->setCompositionTask(Lcom/bytedance/adsdk/ahm/twf;)V

    return-void
.end method

.method public kgy(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 987
    new-instance v0, Ljava/io/ByteArrayInputStream;

    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-virtual {p0, v0, p2}, Lcom/bytedance/adsdk/ahm/noq;->kgy(Ljava/io/InputStream;Ljava/lang/String;)V

    return-void
.end method

.method public kgy(Z)V
    .locals 1

    .line 1490
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    if-eqz p1, :cond_0

    const/4 p1, -0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ahm/gf;->ct(I)V

    return-void
.end method

.method public kgy(ZLandroid/content/Context;)V
    .locals 1

    .line 876
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0, p1, p2}, Lcom/bytedance/adsdk/ahm/gf;->kgy(ZLandroid/content/Context;)V

    return-void
.end method

.method public noq()V
    .locals 1

    const/4 v0, 0x0

    .line 1701
    iput-boolean v0, p0, Lcom/bytedance/adsdk/ahm/noq;->nu:Z

    .line 1702
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/gf;->wy()V

    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 1

    .line 820
    invoke-super {p0}, Landroid/widget/ImageView;->onAttachedToWindow()V

    .line 821
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/noq;->isInEditMode()Z

    move-result v0

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/bytedance/adsdk/ahm/noq;->nu:Z

    if-eqz v0, :cond_0

    .line 822
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/gf;->nu()V

    :cond_0
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .line 831
    invoke-super {p0}, Landroid/widget/ImageView;->onDetachedFromWindow()V

    .line 832
    invoke-direct {p0}, Lcom/bytedance/adsdk/ahm/noq;->dg()V

    .line 833
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->fpp:Landroid/os/Handler;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 834
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 836
    :cond_0
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/noq;->rz()V

    .line 837
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/noq;->ahm()V

    return-void
.end method

.method protected onRestoreInstanceState(Landroid/os/Parcelable;)V
    .locals 2

    .line 786
    instance-of v0, p1, Lcom/bytedance/adsdk/ahm/noq$rz;

    if-nez v0, :cond_0

    .line 787
    invoke-super {p0, p1}, Landroid/widget/ImageView;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    return-void

    .line 791
    :cond_0
    check-cast p1, Lcom/bytedance/adsdk/ahm/noq$rz;

    .line 792
    invoke-virtual {p1}, Lcom/bytedance/adsdk/ahm/noq$rz;->getSuperState()Landroid/os/Parcelable;

    move-result-object v0

    invoke-super {p0, v0}, Landroid/widget/ImageView;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    .line 793
    iget-object v0, p1, Lcom/bytedance/adsdk/ahm/noq$rz;->kgy:Ljava/lang/String;

    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->fi:Ljava/lang/String;

    .line 794
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->twf:Ljava/util/Set;

    sget-object v1, Lcom/bytedance/adsdk/ahm/noq$uq;->kgy:Lcom/bytedance/adsdk/ahm/noq$uq;

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->fi:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 795
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->fi:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/bytedance/adsdk/ahm/noq;->setAnimation(Ljava/lang/String;)V

    .line 797
    :cond_1
    iget v0, p1, Lcom/bytedance/adsdk/ahm/noq$rz;->ahm:I

    iput v0, p0, Lcom/bytedance/adsdk/ahm/noq;->gf:I

    .line 798
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->twf:Ljava/util/Set;

    sget-object v1, Lcom/bytedance/adsdk/ahm/noq$uq;->kgy:Lcom/bytedance/adsdk/ahm/noq$uq;

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    iget v0, p0, Lcom/bytedance/adsdk/ahm/noq;->gf:I

    if-eqz v0, :cond_2

    .line 799
    invoke-virtual {p0, v0}, Lcom/bytedance/adsdk/ahm/noq;->setAnimation(I)V

    .line 801
    :cond_2
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->twf:Ljava/util/Set;

    sget-object v1, Lcom/bytedance/adsdk/ahm/noq$uq;->ahm:Lcom/bytedance/adsdk/ahm/noq$uq;

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 802
    iget v0, p1, Lcom/bytedance/adsdk/ahm/noq$rz;->rz:F

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/bytedance/adsdk/ahm/noq;->kgy(FZ)V

    .line 804
    :cond_3
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->twf:Ljava/util/Set;

    sget-object v1, Lcom/bytedance/adsdk/ahm/noq$uq;->noq:Lcom/bytedance/adsdk/ahm/noq$uq;

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    iget-boolean v0, p1, Lcom/bytedance/adsdk/ahm/noq$rz;->uq:Z

    if-eqz v0, :cond_4

    .line 805
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/noq;->kgy()V

    .line 807
    :cond_4
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->twf:Ljava/util/Set;

    sget-object v1, Lcom/bytedance/adsdk/ahm/noq$uq;->ct:Lcom/bytedance/adsdk/ahm/noq$uq;

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    .line 808
    iget-object v0, p1, Lcom/bytedance/adsdk/ahm/noq$rz;->ct:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/bytedance/adsdk/ahm/noq;->setImageAssetsFolder(Ljava/lang/String;)V

    .line 810
    :cond_5
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->twf:Ljava/util/Set;

    sget-object v1, Lcom/bytedance/adsdk/ahm/noq$uq;->rz:Lcom/bytedance/adsdk/ahm/noq$uq;

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    .line 811
    iget v0, p1, Lcom/bytedance/adsdk/ahm/noq$rz;->noq:I

    invoke-virtual {p0, v0}, Lcom/bytedance/adsdk/ahm/noq;->setRepeatMode(I)V

    .line 813
    :cond_6
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->twf:Ljava/util/Set;

    sget-object v1, Lcom/bytedance/adsdk/ahm/noq$uq;->uq:Lcom/bytedance/adsdk/ahm/noq$uq;

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 814
    iget p1, p1, Lcom/bytedance/adsdk/ahm/noq$rz;->yo:I

    invoke-virtual {p0, p1}, Lcom/bytedance/adsdk/ahm/noq;->setRepeatCount(I)V

    :cond_7
    return-void
.end method

.method protected onSaveInstanceState()Landroid/os/Parcelable;
    .locals 2

    .line 772
    invoke-super {p0}, Landroid/widget/ImageView;->onSaveInstanceState()Landroid/os/Parcelable;

    move-result-object v0

    .line 773
    new-instance v1, Lcom/bytedance/adsdk/ahm/noq$rz;

    invoke-direct {v1, v0}, Lcom/bytedance/adsdk/ahm/noq$rz;-><init>(Landroid/os/Parcelable;)V

    .line 774
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->fi:Ljava/lang/String;

    iput-object v0, v1, Lcom/bytedance/adsdk/ahm/noq$rz;->kgy:Ljava/lang/String;

    .line 775
    iget v0, p0, Lcom/bytedance/adsdk/ahm/noq;->gf:I

    iput v0, v1, Lcom/bytedance/adsdk/ahm/noq$rz;->ahm:I

    .line 776
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/gf;->uf()F

    move-result v0

    iput v0, v1, Lcom/bytedance/adsdk/ahm/noq$rz;->rz:F

    .line 777
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/gf;->ioy()Z

    move-result v0

    iput-boolean v0, v1, Lcom/bytedance/adsdk/ahm/noq$rz;->uq:Z

    .line 778
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/gf;->uq()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/bytedance/adsdk/ahm/noq$rz;->ct:Ljava/lang/String;

    .line 779
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/gf;->sx()I

    move-result v0

    iput v0, v1, Lcom/bytedance/adsdk/ahm/noq$rz;->noq:I

    .line 780
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/gf;->gm()I

    move-result v0

    iput v0, v1, Lcom/bytedance/adsdk/ahm/noq$rz;->yo:I

    return-object v1
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 5

    .line 524
    invoke-direct {p0, p1}, Lcom/bytedance/adsdk/ahm/noq;->kgy(Landroid/view/MotionEvent;)Lcom/bytedance/adsdk/ahm/rz/rz/kgy;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_6

    .line 526
    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->gf()Ljava/lang/String;

    move-result-object v3

    .line 527
    instance-of v4, v0, Lcom/bytedance/adsdk/ahm/rz/rz/ahm;

    if-eqz v4, :cond_1

    .line 528
    invoke-direct {p0}, Lcom/bytedance/adsdk/ahm/noq;->getGlobalConfig()Lcom/bytedance/adsdk/ahm/yo$kgy;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/bytedance/adsdk/ahm/noq;->getGlobalConfig()Lcom/bytedance/adsdk/ahm/yo$kgy;

    move-result-object v0

    iget v0, v0, Lcom/bytedance/adsdk/ahm/yo$kgy;->kgy:I

    if-ne v0, v2, :cond_0

    return v1

    .line 531
    :cond_0
    invoke-super {p0, p1}, Landroid/widget/ImageView;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    :cond_1
    if-eqz v3, :cond_2

    .line 534
    const-string v4, "CSJCLOSE"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 535
    invoke-direct {p0}, Lcom/bytedance/adsdk/ahm/noq;->dg()V

    .line 538
    :cond_2
    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->ct()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/bytedance/adsdk/ahm/noq;->kgy(Ljava/lang/String;)Lcom/bytedance/adsdk/ahm/ra;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 539
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v4

    if-ne v4, v2, :cond_4

    .line 541
    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/ra;->ct()Ljava/lang/String;

    move-result-object v2

    .line 542
    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/ra;->yo()Lorg/json/JSONArray;

    move-result-object v4

    .line 543
    invoke-direct {p0, v3, v2, v4}, Lcom/bytedance/adsdk/ahm/noq;->kgy(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONArray;)V

    .line 547
    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/ra;->noq()[[I

    move-result-object v0

    if-eqz v0, :cond_3

    .line 548
    invoke-direct {p0, v0}, Lcom/bytedance/adsdk/ahm/noq;->kgy([[I)V

    goto :goto_0

    .line 549
    :cond_3
    invoke-direct {p0}, Lcom/bytedance/adsdk/ahm/noq;->getGlobalEvent()Lcom/bytedance/adsdk/ahm/yo$ahm;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-direct {p0}, Lcom/bytedance/adsdk/ahm/noq;->getGlobalEvent()Lcom/bytedance/adsdk/ahm/yo$ahm;

    move-result-object v0

    iget-object v0, v0, Lcom/bytedance/adsdk/ahm/yo$ahm;->ahm:[[I

    if-eqz v0, :cond_4

    .line 550
    invoke-direct {p0, v0}, Lcom/bytedance/adsdk/ahm/noq;->kgy([[I)V

    :cond_4
    :goto_0
    if-eqz v3, :cond_5

    .line 554
    const-string v0, "CSJNTP"

    invoke-virtual {v3, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    return v1

    .line 560
    :cond_5
    invoke-super {p0, p1}, Landroid/widget/ImageView;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 563
    :cond_6
    invoke-direct {p0}, Lcom/bytedance/adsdk/ahm/noq;->getGlobalConfig()Lcom/bytedance/adsdk/ahm/yo$kgy;

    move-result-object v0

    if-eqz v0, :cond_7

    invoke-direct {p0}, Lcom/bytedance/adsdk/ahm/noq;->getGlobalConfig()Lcom/bytedance/adsdk/ahm/yo$kgy;

    move-result-object v0

    iget v0, v0, Lcom/bytedance/adsdk/ahm/yo$kgy;->kgy:I

    if-ne v0, v2, :cond_7

    return v1

    .line 568
    :cond_7
    invoke-super {p0, p1}, Landroid/widget/ImageView;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public rz()V
    .locals 1

    .line 1472
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/gf;->um()V

    return-void
.end method

.method public setAnimation(I)V
    .locals 1

    .line 932
    iput p1, p0, Lcom/bytedance/adsdk/ahm/noq;->gf:I

    const/4 v0, 0x0

    .line 933
    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->fi:Ljava/lang/String;

    .line 934
    invoke-direct {p0, p1}, Lcom/bytedance/adsdk/ahm/noq;->kgy(I)Lcom/bytedance/adsdk/ahm/twf;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/bytedance/adsdk/ahm/noq;->setCompositionTask(Lcom/bytedance/adsdk/ahm/twf;)V

    return-void
.end method

.method public setAnimation(Ljava/lang/String;)V
    .locals 1

    .line 954
    iput-object p1, p0, Lcom/bytedance/adsdk/ahm/noq;->fi:Ljava/lang/String;

    const/4 v0, 0x0

    .line 955
    iput v0, p0, Lcom/bytedance/adsdk/ahm/noq;->gf:I

    .line 956
    invoke-direct {p0, p1}, Lcom/bytedance/adsdk/ahm/noq;->ahm(Ljava/lang/String;)Lcom/bytedance/adsdk/ahm/twf;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/bytedance/adsdk/ahm/noq;->setCompositionTask(Lcom/bytedance/adsdk/ahm/twf;)V

    return-void
.end method

.method public setAnimationFromJson(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 978
    invoke-virtual {p0, p1, v0}, Lcom/bytedance/adsdk/ahm/noq;->kgy(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setAnimationFromUrl(Ljava/lang/String;)V
    .locals 2

    .line 1016
    iget-boolean v0, p0, Lcom/bytedance/adsdk/ahm/noq;->at:Z

    if-eqz v0, :cond_0

    .line 1017
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/noq;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/bytedance/adsdk/ahm/fi;->kgy(Landroid/content/Context;Ljava/lang/String;)Lcom/bytedance/adsdk/ahm/twf;

    move-result-object p1

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/noq;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Lcom/bytedance/adsdk/ahm/fi;->kgy(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/adsdk/ahm/twf;

    move-result-object p1

    .line 1018
    :goto_0
    invoke-direct {p0, p1}, Lcom/bytedance/adsdk/ahm/noq;->setCompositionTask(Lcom/bytedance/adsdk/ahm/twf;)V

    return-void
.end method

.method public setApplyingOpacityToLayersEnabled(Z)V
    .locals 1

    .line 1813
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ahm/gf;->ct(Z)V

    return-void
.end method

.method public setCacheComposition(Z)V
    .locals 0

    .line 914
    iput-boolean p1, p0, Lcom/bytedance/adsdk/ahm/noq;->at:Z

    return-void
.end method

.method public setClipToCompositionBounds(Z)V
    .locals 1

    .line 894
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ahm/gf;->kgy(Z)V

    return-void
.end method

.method public setComposition(Lcom/bytedance/adsdk/ahm/yo;)V
    .locals 3

    .line 1250
    sget-boolean v0, Lcom/bytedance/adsdk/ahm/ct;->kgy:Z

    if-eqz v0, :cond_0

    .line 1251
    sget-object v0, Lcom/bytedance/adsdk/ahm/noq;->kgy:Ljava/lang/String;

    const-string v1, "Set Composition \n"

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1253
    :cond_0
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0, p0}, Lcom/bytedance/adsdk/ahm/gf;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    .line 1255
    iput-object p1, p0, Lcom/bytedance/adsdk/ahm/noq;->dg:Lcom/bytedance/adsdk/ahm/yo;

    const/4 v0, 0x1

    .line 1256
    iput-boolean v0, p0, Lcom/bytedance/adsdk/ahm/noq;->ra:Z

    .line 1257
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/noq;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/bytedance/adsdk/ahm/gf;->kgy(Lcom/bytedance/adsdk/ahm/yo;Landroid/content/Context;)Z

    move-result p1

    const/4 v0, 0x0

    .line 1258
    iput-boolean v0, p0, Lcom/bytedance/adsdk/ahm/noq;->ra:Z

    .line 1259
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/noq;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    if-ne v0, v1, :cond_1

    if-nez p1, :cond_1

    goto :goto_1

    :cond_1
    if-nez p1, :cond_2

    .line 1265
    invoke-direct {p0}, Lcom/bytedance/adsdk/ahm/noq;->um()V

    .line 1271
    :cond_2
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/noq;->getVisibility()I

    move-result p1

    invoke-virtual {p0, p0, p1}, Lcom/bytedance/adsdk/ahm/noq;->onVisibilityChanged(Landroid/view/View;I)V

    .line 1273
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/noq;->requestLayout()V

    .line 1275
    iget-object p1, p0, Lcom/bytedance/adsdk/ahm/noq;->kus:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    goto :goto_0

    :cond_3
    :goto_1
    return-void
.end method

.method public setDefaultFontFileExtension(Ljava/lang/String;)V
    .locals 1

    .line 1623
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ahm/gf;->yo(Ljava/lang/String;)V

    return-void
.end method

.method public setFailureListener(Lcom/bytedance/adsdk/ahm/nu;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bytedance/adsdk/ahm/nu<",
            "Ljava/lang/Throwable;",
            ">;)V"
        }
    .end annotation

    .line 1055
    iput-object p1, p0, Lcom/bytedance/adsdk/ahm/noq;->ct:Lcom/bytedance/adsdk/ahm/nu;

    return-void
.end method

.method public setFallbackResource(I)V
    .locals 0

    .line 1067
    iput p1, p0, Lcom/bytedance/adsdk/ahm/noq;->noq:I

    return-void
.end method

.method public setFontAssetDelegate(Lcom/bytedance/adsdk/ahm/rz;)V
    .locals 1

    .line 1630
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ahm/gf;->kgy(Lcom/bytedance/adsdk/ahm/rz;)V

    return-void
.end method

.method public setFontMap(Ljava/util/Map;)V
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

    .line 1645
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ahm/gf;->kgy(Ljava/util/Map;)V

    return-void
.end method

.method public setFrame(I)V
    .locals 1

    .line 1711
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ahm/gf;->rz(I)V

    return-void
.end method

.method public setIgnoreDisabledSystemAnimations(Z)V
    .locals 1

    .line 852
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ahm/gf;->yo(Z)V

    return-void
.end method

.method public setImageAssetDelegate(Lcom/bytedance/adsdk/ahm/uq;)V
    .locals 1

    .line 1608
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ahm/gf;->kgy(Lcom/bytedance/adsdk/ahm/uq;)V

    return-void
.end method

.method public setImageAssetsFolder(Ljava/lang/String;)V
    .locals 1

    .line 1557
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ahm/gf;->kgy(Ljava/lang/String;)V

    return-void
.end method

.method public setImageBitmap(Landroid/graphics/Bitmap;)V
    .locals 0

    .line 364
    invoke-direct {p0}, Lcom/bytedance/adsdk/ahm/noq;->twf()V

    .line 365
    invoke-super {p0, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method public setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    .line 358
    invoke-direct {p0}, Lcom/bytedance/adsdk/ahm/noq;->twf()V

    .line 359
    invoke-super {p0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public setImageResource(I)V
    .locals 0

    .line 352
    invoke-direct {p0}, Lcom/bytedance/adsdk/ahm/noq;->twf()V

    .line 353
    invoke-super {p0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void
.end method

.method public setLottieAnimListener(Lcom/bytedance/adsdk/ahm/noq$kgy;)V
    .locals 0

    .line 1926
    iput-object p1, p0, Lcom/bytedance/adsdk/ahm/noq;->vg:Lcom/bytedance/adsdk/ahm/noq$kgy;

    return-void
.end method

.method public setLottieClicklistener(Lcom/bytedance/adsdk/ahm/noq$ahm;)V
    .locals 0

    .line 1915
    iput-object p1, p0, Lcom/bytedance/adsdk/ahm/noq;->uf:Lcom/bytedance/adsdk/ahm/noq$ahm;

    return-void
.end method

.method public setMaintainOriginalImageBounds(Z)V
    .locals 1

    .line 1572
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ahm/gf;->ahm(Z)V

    return-void
.end method

.method public setMaxFrame(I)V
    .locals 1

    .line 1351
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ahm/gf;->ahm(I)V

    return-void
.end method

.method public setMaxFrame(Ljava/lang/String;)V
    .locals 1

    .line 1383
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ahm/gf;->rz(Ljava/lang/String;)V

    return-void
.end method

.method public setMaxProgress(F)V
    .locals 1

    .line 1365
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ahm/gf;->ahm(F)V

    return-void
.end method

.method public setMinAndMaxFrame(Ljava/lang/String;)V
    .locals 1

    .line 1393
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ahm/gf;->uq(Ljava/lang/String;)V

    return-void
.end method

.method public setMinFrame(I)V
    .locals 1

    .line 1327
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ahm/gf;->kgy(I)V

    return-void
.end method

.method public setMinFrame(Ljava/lang/String;)V
    .locals 1

    .line 1374
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ahm/gf;->ahm(Ljava/lang/String;)V

    return-void
.end method

.method public setMinProgress(F)V
    .locals 1

    .line 1341
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ahm/gf;->kgy(F)V

    return-void
.end method

.method public setOutlineMasksAndMattes(Z)V
    .locals 1

    .line 924
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ahm/gf;->uq(Z)V

    return-void
.end method

.method public setPerformanceTrackingEnabled(Z)V
    .locals 1

    .line 1744
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ahm/gf;->rz(Z)V

    return-void
.end method

.method public setProgress(F)V
    .locals 1

    const/4 v0, 0x1

    .line 1722
    invoke-direct {p0, p1, v0}, Lcom/bytedance/adsdk/ahm/noq;->kgy(FZ)V

    return-void
.end method

.method public setRenderMode(Lcom/bytedance/adsdk/ahm/fpp;)V
    .locals 1

    .line 1789
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ahm/gf;->kgy(Lcom/bytedance/adsdk/ahm/fpp;)V

    return-void
.end method

.method public setRepeatCount(I)V
    .locals 2

    .line 1524
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->twf:Ljava/util/Set;

    sget-object v1, Lcom/bytedance/adsdk/ahm/noq$uq;->uq:Lcom/bytedance/adsdk/ahm/noq$uq;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1525
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ahm/gf;->ct(I)V

    return-void
.end method

.method public setRepeatMode(I)V
    .locals 2

    .line 1501
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->twf:Ljava/util/Set;

    sget-object v1, Lcom/bytedance/adsdk/ahm/noq$uq;->rz:Lcom/bytedance/adsdk/ahm/noq$uq;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1502
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ahm/gf;->uq(I)V

    return-void
.end method

.method public setSafeMode(Z)V
    .locals 1

    .line 1769
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ahm/gf;->noq(Z)V

    return-void
.end method

.method public setSpeed(F)V
    .locals 1

    .line 1441
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ahm/gf;->rz(F)V

    return-void
.end method

.method public setTextDelegate(Lcom/bytedance/adsdk/ahm/sx;)V
    .locals 1

    .line 1652
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ahm/gf;->kgy(Lcom/bytedance/adsdk/ahm/sx;)V

    return-void
.end method

.method public setUseCompositionFrameRate(Z)V
    .locals 1

    .line 865
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ahm/gf;->fi(Z)V

    return-void
.end method

.method public setView(Landroid/view/View;)V
    .locals 1

    .line 347
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ahm/gf;->kgy(Landroid/view/View;)V

    return-void
.end method

.method public unscheduleDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 2

    .line 370
    iget-boolean v0, p0, Lcom/bytedance/adsdk/ahm/noq;->ra:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    if-ne p1, v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/gf;->ay()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 371
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/noq;->noq()V

    goto :goto_0

    .line 372
    :cond_0
    iget-boolean v0, p0, Lcom/bytedance/adsdk/ahm/noq;->ra:Z

    if-nez v0, :cond_1

    instance-of v0, p1, Lcom/bytedance/adsdk/ahm/gf;

    if-eqz v0, :cond_1

    move-object v0, p1

    check-cast v0, Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/gf;->ay()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 373
    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/gf;->wy()V

    .line 375
    :cond_1
    :goto_0
    invoke-super {p0, p1}, Landroid/widget/ImageView;->unscheduleDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public uq()Z
    .locals 1

    .line 1539
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq;->yo:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/gf;->ay()Z

    move-result v0

    return v0
.end method
