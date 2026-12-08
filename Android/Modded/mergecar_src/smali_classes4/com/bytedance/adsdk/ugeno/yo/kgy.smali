.class public abstract Lcom/bytedance/adsdk/ugeno/yo/kgy;
.super Landroid/widget/FrameLayout;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/adsdk/ugeno/gf/rz$uq;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/adsdk/ugeno/yo/kgy$rz;,
        Lcom/bytedance/adsdk/ugeno/yo/kgy$ahm;,
        Lcom/bytedance/adsdk/ugeno/yo/kgy$kgy;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Landroid/widget/FrameLayout;",
        "Lcom/bytedance/adsdk/ugeno/gf/rz$uq;"
    }
.end annotation


# static fields
.field private static final uf:Landroid/view/animation/Interpolator;


# instance fields
.field protected ahm:Lcom/bytedance/adsdk/ugeno/gf/rz;

.field private at:F

.field private ay:I

.field private final bmz:Ljava/lang/Runnable;

.field private ct:I

.field private dg:Z

.field private fi:I

.field private fpp:I

.field private fpz:Lcom/bytedance/adsdk/ugeno/yo/kgy$kgy;

.field private ft:Landroid/widget/Scroller;

.field private gf:I

.field private gm:I

.field private ioy:Landroid/widget/FrameLayout;

.field private jpc:Lcom/bytedance/adsdk/ugeno/yo/rz;

.field protected kgy:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation
.end field

.field private kus:Z

.field private lqi:Lcom/bytedance/adsdk/ugeno/yo/kgy/kgy;

.field private noq:I

.field private nu:Ljava/lang/String;

.field private ra:I

.field protected rz:Landroid/content/Context;

.field private sx:I

.field private twf:Z

.field private um:Z

.field private uq:I

.field private final vg:Ljava/lang/Runnable;

.field private vs:Z

.field private wy:Z

.field private xh:Z

.field private yo:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 442
    new-instance v0, Lcom/bytedance/adsdk/ugeno/yo/kgy$1;

    invoke-direct {v0}, Lcom/bytedance/adsdk/ugeno/yo/kgy$1;-><init>()V

    sput-object v0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->uf:Landroid/view/animation/Interpolator;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 83
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 32
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->kgy:Ljava/util/List;

    const/4 v0, -0x1

    .line 40
    iput v0, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->uq:I

    const/16 v1, 0x7d0

    .line 41
    iput v1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ct:I

    const/16 v1, 0x1f4

    .line 42
    iput v1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->noq:I

    .line 43
    iput v1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->yo:I

    const/4 v1, 0x0

    .line 44
    iput v1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->fi:I

    .line 45
    iput v0, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->gf:I

    .line 46
    iput v0, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ra:I

    .line 48
    const-string v2, "normal"

    iput-object v2, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->nu:Ljava/lang/String;

    const/high16 v2, 0x3f800000    # 1.0f

    .line 49
    iput v2, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->at:F

    const/4 v2, 0x1

    .line 50
    iput-boolean v2, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->twf:Z

    .line 51
    iput-boolean v2, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->kus:Z

    .line 52
    iput-boolean v2, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->vs:Z

    .line 53
    iput-boolean v2, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->dg:Z

    .line 57
    iput v1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->fpp:I

    .line 58
    iput v1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->sx:I

    .line 59
    iput v1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->gm:I

    .line 62
    iput v1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ay:I

    .line 80
    iput-boolean v2, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->wy:Z

    .line 562
    new-instance v1, Lcom/bytedance/adsdk/ugeno/yo/kgy$2;

    invoke-direct {v1, p0}, Lcom/bytedance/adsdk/ugeno/yo/kgy$2;-><init>(Lcom/bytedance/adsdk/ugeno/yo/kgy;)V

    iput-object v1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->vg:Ljava/lang/Runnable;

    .line 587
    new-instance v1, Lcom/bytedance/adsdk/ugeno/yo/kgy$3;

    invoke-direct {v1, p0}, Lcom/bytedance/adsdk/ugeno/yo/kgy$3;-><init>(Lcom/bytedance/adsdk/ugeno/yo/kgy;)V

    iput-object v1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->bmz:Ljava/lang/Runnable;

    .line 84
    iput-object p1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->rz:Landroid/content/Context;

    .line 85
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ioy:Landroid/widget/FrameLayout;

    .line 86
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ugeno/yo/kgy;->kgy()Lcom/bytedance/adsdk/ugeno/gf/rz;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ahm:Lcom/bytedance/adsdk/ugeno/gf/rz;

    .line 87
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p1, v0, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v0, 0x11

    .line 88
    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 89
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ioy:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ahm:Lcom/bytedance/adsdk/ugeno/gf/rz;

    invoke-virtual {v0, v1, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 90
    iget-object p1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ioy:Landroid/widget/FrameLayout;

    invoke-virtual {p0, p1}, Lcom/bytedance/adsdk/ugeno/yo/kgy;->addView(Landroid/view/View;)V

    return-void
.end method

.method static synthetic ahm(Lcom/bytedance/adsdk/ugeno/yo/kgy;)F
    .locals 0

    .line 29
    iget p0, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->at:F

    return p0
.end method

.method static synthetic ct(Lcom/bytedance/adsdk/ugeno/yo/kgy;)I
    .locals 0

    .line 29
    iget p0, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ct:I

    return p0
.end method

.method static synthetic fi(Lcom/bytedance/adsdk/ugeno/yo/kgy;)I
    .locals 0

    .line 29
    iget p0, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->yo:I

    return p0
.end method

.method private kgy(ILandroid/view/View;)V
    .locals 3

    .line 732
    instance-of v0, p2, Landroid/view/ViewGroup;

    if-eqz v0, :cond_6

    .line 733
    const-string v0, "two_items_tag"

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 737
    :cond_0
    iget-object v1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->kgy:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    invoke-static {v2, p1, v1}, Lcom/bytedance/adsdk/ugeno/yo/uq;->kgy(ZII)I

    move-result p1

    .line 738
    iget-object v1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->kgy:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_1

    goto :goto_1

    .line 742
    :cond_1
    instance-of v1, p1, Lcom/bytedance/adsdk/ugeno/ahm/rz;

    if-eqz v1, :cond_2

    .line 743
    check-cast p1, Lcom/bytedance/adsdk/ugeno/ahm/rz;

    invoke-virtual {p1}, Lcom/bytedance/adsdk/ugeno/ahm/rz;->nu()Landroid/view/View;

    move-result-object v0

    goto :goto_0

    .line 744
    :cond_2
    instance-of v1, p1, Landroid/view/View;

    if-eqz v1, :cond_3

    .line 745
    move-object v0, p1

    check-cast v0, Landroid/view/View;

    :cond_3
    :goto_0
    if-nez v0, :cond_4

    goto :goto_1

    .line 751
    :cond_4
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    instance-of p1, p1, Landroid/view/ViewGroup;

    if-eqz p1, :cond_5

    .line 752
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 754
    :cond_5
    check-cast p2, Landroid/view/ViewGroup;

    invoke-virtual {p2, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_6
    :goto_1
    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/adsdk/ugeno/yo/kgy;)Z
    .locals 0

    .line 29
    iget-boolean p0, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->vs:Z

    return p0
.end method

.method static synthetic kgy(Lcom/bytedance/adsdk/ugeno/yo/kgy;Z)Z
    .locals 0

    .line 29
    iput-boolean p1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->wy:Z

    return p1
.end method

.method static synthetic noq(Lcom/bytedance/adsdk/ugeno/yo/kgy;)Z
    .locals 0

    .line 29
    iget-boolean p0, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->dg:Z

    return p0
.end method

.method static synthetic rz(Lcom/bytedance/adsdk/ugeno/yo/kgy;)Z
    .locals 0

    .line 29
    iget-boolean p0, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->kus:Z

    return p0
.end method

.method static synthetic uq(Lcom/bytedance/adsdk/ugeno/yo/kgy;)Ljava/lang/Runnable;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->bmz:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic yo(Lcom/bytedance/adsdk/ugeno/yo/kgy;)I
    .locals 0

    .line 29
    iget p0, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ay:I

    return p0
.end method

.method private yo()Z
    .locals 2

    .line 759
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->kgy:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x2

    if-gt v0, v1, :cond_0

    iget-boolean v0, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->vs:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method public ahm()Lcom/bytedance/adsdk/ugeno/yo/kgy;
    .locals 1

    .line 129
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->lqi:Lcom/bytedance/adsdk/ugeno/yo/kgy/kgy;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ugeno/yo/kgy/kgy;->kgy()V

    return-object p0
.end method

.method public ahm(F)Lcom/bytedance/adsdk/ugeno/yo/kgy;
    .locals 1

    .line 114
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->lqi:Lcom/bytedance/adsdk/ugeno/yo/kgy/kgy;

    float-to-int p1, p1

    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ugeno/yo/kgy/kgy;->setIndicatorHeight(I)V

    return-object p0
.end method

.method public ahm(I)Lcom/bytedance/adsdk/ugeno/yo/kgy;
    .locals 0

    .line 150
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->noq:I

    return-object p0
.end method

.method public ahm(Ljava/lang/String;)Lcom/bytedance/adsdk/ugeno/yo/kgy;
    .locals 1

    .line 134
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->lqi:Lcom/bytedance/adsdk/ugeno/yo/kgy/kgy;

    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ugeno/yo/kgy/kgy;->setIndicatorDirection(Ljava/lang/String;)V

    return-object p0
.end method

.method public ahm(Z)Lcom/bytedance/adsdk/ugeno/yo/kgy;
    .locals 0

    .line 179
    iput-boolean p1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->dg:Z

    return-object p0
.end method

.method public at(I)V
    .locals 8

    .line 420
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->jpc:Lcom/bytedance/adsdk/ugeno/yo/rz;

    if-eqz v0, :cond_2

    .line 421
    iget-boolean v0, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->vs:Z

    iget-object v1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->kgy:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-static {v0, p1, v1}, Lcom/bytedance/adsdk/ugeno/yo/uq;->kgy(ZII)I

    move-result v4

    .line 422
    iget-object v2, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->jpc:Lcom/bytedance/adsdk/ugeno/yo/rz;

    iget-boolean v3, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->vs:Z

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-nez v4, :cond_0

    move v6, v1

    goto :goto_0

    :cond_0
    move v6, v0

    :goto_0
    iget-object v5, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->kgy:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    sub-int/2addr v5, v1

    if-ne v4, v5, :cond_1

    move v7, v1

    goto :goto_1

    :cond_1
    move v7, v0

    :goto_1
    move v5, p1

    invoke-interface/range {v2 .. v7}, Lcom/bytedance/adsdk/ugeno/yo/rz;->kgy(ZIIZZ)V

    goto :goto_2

    :cond_2
    move v5, p1

    .line 424
    :goto_2
    iget-boolean p1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->twf:Z

    if-eqz p1, :cond_3

    .line 425
    iget-object p1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->lqi:Lcom/bytedance/adsdk/ugeno/yo/kgy/kgy;

    invoke-virtual {p1, v5}, Lcom/bytedance/adsdk/ugeno/yo/kgy/kgy;->kgy(I)V

    :cond_3
    return-void
.end method

.method public ct(F)Lcom/bytedance/adsdk/ugeno/yo/kgy;
    .locals 0

    .line 213
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->at:F

    return-object p0
.end method

.method public ct(I)Lcom/bytedance/adsdk/ugeno/yo/kgy;
    .locals 0

    if-gez p1, :cond_0

    .line 171
    iget p1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ct:I

    .line 173
    :cond_0
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->uq:I

    .line 174
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ct()V

    return-object p0
.end method

.method public ct(Z)Lcom/bytedance/adsdk/ugeno/yo/kgy;
    .locals 0

    .line 242
    iput-boolean p1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->xh:Z

    return-object p0
.end method

.method public ct()V
    .locals 4

    .line 495
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->bmz:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/bytedance/adsdk/ugeno/yo/kgy;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 496
    iget v0, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ct:I

    .line 497
    iget-boolean v1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->wy:Z

    if-eqz v1, :cond_0

    .line 498
    iget v1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->uq:I

    if-lez v1, :cond_0

    move v0, v1

    .line 502
    :cond_0
    iget-object v1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->bmz:Ljava/lang/Runnable;

    int-to-long v2, v0

    invoke-virtual {p0, v1, v2, v3}, Lcom/bytedance/adsdk/ugeno/yo/kgy;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 620
    iget-boolean v0, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->kus:Z

    if-eqz v0, :cond_2

    .line 621
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    if-nez v0, :cond_2

    .line 629
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ugeno/yo/kgy;->noq()V

    goto :goto_1

    .line 625
    :cond_1
    :goto_0
    iget-boolean v0, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->xh:Z

    if-nez v0, :cond_2

    .line 626
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ct()V

    .line 633
    :cond_2
    :goto_1
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public fi(I)Lcom/bytedance/adsdk/ugeno/yo/kgy;
    .locals 6

    .line 224
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->fi:I

    .line 225
    iget-object v1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->nu:Ljava/lang/String;

    iget v3, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->gf:I

    iget v4, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ra:I

    const/4 v5, 0x1

    move-object v0, p0

    move v2, p1

    invoke-virtual/range {v0 .. v5}, Lcom/bytedance/adsdk/ugeno/yo/kgy;->kgy(Ljava/lang/String;IIIZ)V

    return-object v0
.end method

.method public getAdapter()Lcom/bytedance/adsdk/ugeno/gf/ahm;
    .locals 1

    .line 641
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ahm:Lcom/bytedance/adsdk/ugeno/gf/rz;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ugeno/gf/rz;->getAdapter()Lcom/bytedance/adsdk/ugeno/gf/ahm;

    move-result-object v0

    return-object v0
.end method

.method public getCurrentItem()I
    .locals 1

    .line 637
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ahm:Lcom/bytedance/adsdk/ugeno/gf/rz;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ugeno/gf/rz;->getCurrentItem()I

    move-result v0

    return v0
.end method

.method public getViewPager()Lcom/bytedance/adsdk/ugeno/gf/rz;
    .locals 1

    .line 645
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ahm:Lcom/bytedance/adsdk/ugeno/gf/rz;

    return-object v0
.end method

.method public gf(I)Lcom/bytedance/adsdk/ugeno/yo/kgy;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lcom/bytedance/adsdk/ugeno/yo/kgy<",
            "TT;>;"
        }
    .end annotation

    .line 230
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->gf:I

    .line 231
    iget-object v1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->nu:Ljava/lang/String;

    iget v2, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->fi:I

    iget v4, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ra:I

    const/4 v5, 0x1

    move-object v0, p0

    move v3, p1

    invoke-virtual/range {v0 .. v5}, Lcom/bytedance/adsdk/ugeno/yo/kgy;->kgy(Ljava/lang/String;IIIZ)V

    return-object v0
.end method

.method public kgy(II)Landroid/view/View;
    .locals 4

    .line 342
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->kgy:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_0

    .line 343
    new-instance p1, Landroid/view/View;

    invoke-virtual {p0}, Lcom/bytedance/adsdk/ugeno/yo/kgy;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    return-object p1

    .line 345
    :cond_0
    invoke-virtual {p0, p2}, Lcom/bytedance/adsdk/ugeno/yo/kgy;->nu(I)Landroid/view/View;

    move-result-object p2

    .line 346
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-virtual {p0}, Lcom/bytedance/adsdk/ugeno/yo/kgy;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 347
    instance-of v1, p2, Landroid/view/ViewGroup;

    if-eqz v1, :cond_1

    const/4 v1, 0x1

    .line 348
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    .line 350
    :cond_1
    invoke-direct {p0}, Lcom/bytedance/adsdk/ugeno/yo/kgy;->yo()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 351
    const-string v1, "two_items_tag"

    invoke-virtual {p2, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 353
    :cond_2
    invoke-virtual {p2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/view/ViewGroup;

    if-eqz v1, :cond_3

    .line 354
    invoke-virtual {p2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1, p2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 356
    :cond_3
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v3, 0x11

    .line 357
    iput v3, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 358
    invoke-virtual {v0, p2, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 360
    new-instance p2, Landroid/view/View;

    invoke-virtual {p0}, Lcom/bytedance/adsdk/ugeno/yo/kgy;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {p2, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 361
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p2, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 364
    invoke-direct {p0}, Lcom/bytedance/adsdk/ugeno/yo/kgy;->yo()Z

    move-result p2

    if-eqz p2, :cond_4

    .line 365
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->setTag(Ljava/lang/Object;)V

    :cond_4
    return-object v0
.end method

.method public kgy()Lcom/bytedance/adsdk/ugeno/gf/rz;
    .locals 2

    .line 95
    new-instance v0, Lcom/bytedance/adsdk/ugeno/yo/kgy$rz;

    invoke-virtual {p0}, Lcom/bytedance/adsdk/ugeno/yo/kgy;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/bytedance/adsdk/ugeno/yo/kgy$rz;-><init>(Lcom/bytedance/adsdk/ugeno/yo/kgy;Landroid/content/Context;)V

    return-object v0
.end method

.method public kgy(F)Lcom/bytedance/adsdk/ugeno/yo/kgy;
    .locals 1

    .line 109
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->lqi:Lcom/bytedance/adsdk/ugeno/yo/kgy/kgy;

    float-to-int p1, p1

    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ugeno/yo/kgy/kgy;->setIndicatorWidth(I)V

    return-object p0
.end method

.method public kgy(I)Lcom/bytedance/adsdk/ugeno/yo/kgy;
    .locals 0

    .line 139
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ay:I

    return-object p0
.end method

.method public kgy(Ljava/lang/Object;)Lcom/bytedance/adsdk/ugeno/yo/kgy;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)",
            "Lcom/bytedance/adsdk/ugeno/yo/kgy<",
            "TT;>;"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 374
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->kgy:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 375
    iget-boolean p1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->twf:Z

    if-eqz p1, :cond_0

    .line 376
    iget-object p1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->lqi:Lcom/bytedance/adsdk/ugeno/yo/kgy/kgy;

    invoke-virtual {p1}, Lcom/bytedance/adsdk/ugeno/yo/kgy/kgy;->ahm()V

    .line 379
    :cond_0
    iget-object p1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->fpz:Lcom/bytedance/adsdk/ugeno/yo/kgy$kgy;

    if-eqz p1, :cond_1

    .line 380
    invoke-virtual {p1}, Lcom/bytedance/adsdk/ugeno/yo/kgy$kgy;->rz()V

    .line 381
    iget-object p1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->lqi:Lcom/bytedance/adsdk/ugeno/yo/kgy/kgy;

    iget v0, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->fpp:I

    iget-object v1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ahm:Lcom/bytedance/adsdk/ugeno/gf/rz;

    invoke-virtual {v1}, Lcom/bytedance/adsdk/ugeno/gf/rz;->getCurrentItem()I

    move-result v1

    invoke-virtual {p1, v0, v1}, Lcom/bytedance/adsdk/ugeno/yo/kgy/kgy;->kgy(II)V

    :cond_1
    return-object p0
.end method

.method public kgy(Ljava/lang/String;)Lcom/bytedance/adsdk/ugeno/yo/kgy;
    .locals 2

    .line 99
    const-string v0, "rectangle"

    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 100
    new-instance p1, Lcom/bytedance/adsdk/ugeno/yo/kgy/rz;

    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->rz:Landroid/content/Context;

    invoke-direct {p1, v0}, Lcom/bytedance/adsdk/ugeno/yo/kgy/rz;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->lqi:Lcom/bytedance/adsdk/ugeno/yo/kgy/kgy;

    goto :goto_0

    .line 102
    :cond_0
    new-instance p1, Lcom/bytedance/adsdk/ugeno/yo/kgy/ahm;

    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->rz:Landroid/content/Context;

    invoke-direct {p1, v0}, Lcom/bytedance/adsdk/ugeno/yo/kgy/ahm;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->lqi:Lcom/bytedance/adsdk/ugeno/yo/kgy/kgy;

    .line 104
    :goto_0
    iget-object p1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->lqi:Lcom/bytedance/adsdk/ugeno/yo/kgy/kgy;

    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1, v0}, Lcom/bytedance/adsdk/ugeno/yo/kgy;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object p0
.end method

.method public kgy(Z)Lcom/bytedance/adsdk/ugeno/yo/kgy;
    .locals 0

    .line 144
    iput-boolean p1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->kus:Z

    .line 145
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ct()V

    return-object p0
.end method

.method public kgy(IFI)V
    .locals 3

    .line 405
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->jpc:Lcom/bytedance/adsdk/ugeno/yo/rz;

    if-eqz v0, :cond_0

    .line 406
    iget-boolean v1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->vs:Z

    iget-object v2, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->kgy:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-static {v1, p1, v2}, Lcom/bytedance/adsdk/ugeno/yo/uq;->kgy(ZII)I

    move-result v2

    invoke-interface {v0, v1, v2, p2, p3}, Lcom/bytedance/adsdk/ugeno/yo/rz;->kgy(ZIFI)V

    .line 408
    :cond_0
    invoke-direct {p0}, Lcom/bytedance/adsdk/ugeno/yo/kgy;->yo()Z

    move-result p3

    if-eqz p3, :cond_1

    .line 409
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p0, p3}, Lcom/bytedance/adsdk/ugeno/yo/kgy;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p3

    .line 410
    invoke-direct {p0, p1, p3}, Lcom/bytedance/adsdk/ugeno/yo/kgy;->kgy(ILandroid/view/View;)V

    const/4 p3, 0x0

    cmpl-float p2, p2, p3

    if-lez p2, :cond_1

    add-int/lit8 p1, p1, 0x1

    .line 412
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/bytedance/adsdk/ugeno/yo/kgy;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p2

    .line 413
    invoke-direct {p0, p1, p2}, Lcom/bytedance/adsdk/ugeno/yo/kgy;->kgy(ILandroid/view/View;)V

    :cond_1
    return-void
.end method

.method public kgy(Ljava/lang/String;IIIZ)V
    .locals 2

    .line 247
    iget-object p5, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->fpz:Lcom/bytedance/adsdk/ugeno/yo/kgy$kgy;

    if-eqz p5, :cond_0

    .line 248
    invoke-virtual {p5}, Lcom/bytedance/adsdk/ugeno/yo/kgy$kgy;->rz()V

    .line 252
    :cond_0
    iget-object p5, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ahm:Lcom/bytedance/adsdk/ugeno/gf/rz;

    invoke-virtual {p5, p2}, Lcom/bytedance/adsdk/ugeno/gf/rz;->setPageMargin(I)V

    const/4 p5, 0x1

    const/4 v0, 0x0

    if-gtz p3, :cond_1

    if-lez p4, :cond_3

    .line 266
    :cond_1
    iget v1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ay:I

    if-ne v1, p5, :cond_2

    .line 267
    iget-object v1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ahm:Lcom/bytedance/adsdk/ugeno/gf/rz;

    add-int/2addr p3, p2

    add-int/2addr p4, p2

    invoke-virtual {v1, v0, p3, v0, p4}, Lcom/bytedance/adsdk/ugeno/gf/rz;->setPadding(IIII)V

    goto :goto_0

    .line 269
    :cond_2
    iget-object v1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ahm:Lcom/bytedance/adsdk/ugeno/gf/rz;

    add-int/2addr p3, p2

    add-int/2addr p4, p2

    invoke-virtual {v1, p3, v0, p4, v0}, Lcom/bytedance/adsdk/ugeno/gf/rz;->setPadding(IIII)V

    .line 271
    :goto_0
    iget-object p2, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ioy:Landroid/widget/FrameLayout;

    invoke-virtual {p2, v0}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    .line 272
    iget-object p2, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ahm:Lcom/bytedance/adsdk/ugeno/gf/rz;

    invoke-virtual {p2, v0}, Lcom/bytedance/adsdk/ugeno/gf/rz;->setClipChildren(Z)V

    .line 273
    iget-object p2, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ahm:Lcom/bytedance/adsdk/ugeno/gf/rz;

    invoke-virtual {p2, v0}, Lcom/bytedance/adsdk/ugeno/gf/rz;->setClipToPadding(Z)V

    .line 275
    :cond_3
    iget p2, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ay:I

    if-ne p2, p5, :cond_4

    .line 276
    new-instance p2, Lcom/bytedance/adsdk/ugeno/yo/ahm/uq;

    invoke-direct {p2}, Lcom/bytedance/adsdk/ugeno/yo/ahm/uq;-><init>()V

    .line 277
    invoke-virtual {p2, p1}, Lcom/bytedance/adsdk/ugeno/yo/ahm/uq;->kgy(Ljava/lang/String;)V

    .line 278
    iget-object p1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ahm:Lcom/bytedance/adsdk/ugeno/gf/rz;

    invoke-virtual {p1, p5, p2}, Lcom/bytedance/adsdk/ugeno/gf/rz;->kgy(ZLcom/bytedance/adsdk/ugeno/gf/rz$ct;)V

    .line 279
    iget-object p1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ahm:Lcom/bytedance/adsdk/ugeno/gf/rz;

    const/4 p2, 0x2

    invoke-virtual {p1, p2}, Lcom/bytedance/adsdk/ugeno/gf/rz;->setOverScrollMode(I)V

    goto :goto_1

    .line 281
    :cond_4
    const-string p2, "linear"

    invoke-static {p1, p2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_5

    .line 282
    iget-object p1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ahm:Lcom/bytedance/adsdk/ugeno/gf/rz;

    new-instance p2, Lcom/bytedance/adsdk/ugeno/yo/ahm/rz;

    invoke-direct {p2}, Lcom/bytedance/adsdk/ugeno/yo/ahm/rz;-><init>()V

    invoke-virtual {p1, v0, p2}, Lcom/bytedance/adsdk/ugeno/gf/rz;->kgy(ZLcom/bytedance/adsdk/ugeno/gf/rz$ct;)V

    goto :goto_1

    .line 283
    :cond_5
    const-string p2, "cube"

    invoke-static {p1, p2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_6

    .line 284
    iget-object p1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ahm:Lcom/bytedance/adsdk/ugeno/gf/rz;

    new-instance p2, Lcom/bytedance/adsdk/ugeno/yo/ahm/kgy;

    invoke-direct {p2}, Lcom/bytedance/adsdk/ugeno/yo/ahm/kgy;-><init>()V

    invoke-virtual {p1, v0, p2}, Lcom/bytedance/adsdk/ugeno/gf/rz;->kgy(ZLcom/bytedance/adsdk/ugeno/gf/rz$ct;)V

    goto :goto_1

    .line 285
    :cond_6
    const-string p2, "fade"

    invoke-static {p1, p2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_7

    .line 286
    iget-object p1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ahm:Lcom/bytedance/adsdk/ugeno/gf/rz;

    new-instance p2, Lcom/bytedance/adsdk/ugeno/yo/ahm/ahm;

    invoke-direct {p2}, Lcom/bytedance/adsdk/ugeno/yo/ahm/ahm;-><init>()V

    invoke-virtual {p1, v0, p2}, Lcom/bytedance/adsdk/ugeno/gf/rz;->kgy(ZLcom/bytedance/adsdk/ugeno/gf/rz$ct;)V

    goto :goto_1

    .line 290
    :cond_7
    iget-object p1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ahm:Lcom/bytedance/adsdk/ugeno/gf/rz;

    const/4 p2, 0x0

    invoke-virtual {p1, v0, p2}, Lcom/bytedance/adsdk/ugeno/gf/rz;->kgy(ZLcom/bytedance/adsdk/ugeno/gf/rz$ct;)V

    .line 294
    :goto_1
    iget-object p1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ahm:Lcom/bytedance/adsdk/ugeno/gf/rz;

    iget p2, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->at:F

    float-to-int p2, p2

    invoke-virtual {p1, p2}, Lcom/bytedance/adsdk/ugeno/gf/rz;->setOffscreenPageLimit(I)V

    return-void
.end method

.method public kus(I)V
    .locals 6

    .line 530
    iget-object v1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->nu:Ljava/lang/String;

    iget v2, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->fi:I

    iget v3, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->gf:I

    iget v4, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ra:I

    const/4 v5, 0x1

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Lcom/bytedance/adsdk/ugeno/yo/kgy;->kgy(Ljava/lang/String;IIIZ)V

    .line 531
    iget-object v1, v0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->fpz:Lcom/bytedance/adsdk/ugeno/yo/kgy$kgy;

    if-nez v1, :cond_0

    .line 532
    new-instance v1, Lcom/bytedance/adsdk/ugeno/yo/kgy$kgy;

    invoke-direct {v1, p0}, Lcom/bytedance/adsdk/ugeno/yo/kgy$kgy;-><init>(Lcom/bytedance/adsdk/ugeno/yo/kgy;)V

    iput-object v1, v0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->fpz:Lcom/bytedance/adsdk/ugeno/yo/kgy$kgy;

    .line 533
    iget-object v1, v0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ahm:Lcom/bytedance/adsdk/ugeno/gf/rz;

    invoke-virtual {v1, p0}, Lcom/bytedance/adsdk/ugeno/gf/rz;->kgy(Lcom/bytedance/adsdk/ugeno/gf/rz$uq;)V

    .line 534
    iget-object v1, v0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ahm:Lcom/bytedance/adsdk/ugeno/gf/rz;

    iget-object v2, v0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->fpz:Lcom/bytedance/adsdk/ugeno/yo/kgy$kgy;

    invoke-virtual {v1, v2}, Lcom/bytedance/adsdk/ugeno/gf/rz;->setAdapter(Lcom/bytedance/adsdk/ugeno/gf/ahm;)V

    .line 537
    :cond_0
    iget-boolean v1, v0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->vs:Z

    const/4 v2, 0x1

    if-eqz v1, :cond_2

    const/16 v1, 0x400

    if-lt p1, v1, :cond_1

    .line 540
    iget-object p1, v0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ahm:Lcom/bytedance/adsdk/ugeno/gf/rz;

    const/16 v1, 0x200

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2}, Lcom/bytedance/adsdk/ugeno/gf/rz;->kgy(IZ)V

    return-void

    .line 542
    :cond_1
    iget-object v1, v0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ahm:Lcom/bytedance/adsdk/ugeno/gf/rz;

    invoke-virtual {v1, p1, v2}, Lcom/bytedance/adsdk/ugeno/gf/rz;->kgy(IZ)V

    return-void

    :cond_2
    if-ltz p1, :cond_4

    .line 546
    iget-object v1, v0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->kgy:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lt p1, v1, :cond_3

    goto :goto_0

    .line 549
    :cond_3
    iget-object v1, v0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ahm:Lcom/bytedance/adsdk/ugeno/gf/rz;

    invoke-virtual {v1, p1, v2}, Lcom/bytedance/adsdk/ugeno/gf/rz;->kgy(IZ)V

    :cond_4
    :goto_0
    return-void
.end method

.method public noq(I)Lcom/bytedance/adsdk/ugeno/yo/kgy;
    .locals 1

    .line 189
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->lqi:Lcom/bytedance/adsdk/ugeno/yo/kgy/kgy;

    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ugeno/yo/kgy/kgy;->setSelectedColor(I)V

    return-object p0
.end method

.method public noq()V
    .locals 1

    .line 506
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->bmz:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/bytedance/adsdk/ugeno/yo/kgy;->removeCallbacks(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public abstract nu(I)Landroid/view/View;
.end method

.method public ra(I)Lcom/bytedance/adsdk/ugeno/yo/kgy;
    .locals 6

    .line 236
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ra:I

    .line 237
    iget-object v1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->nu:Ljava/lang/String;

    iget v2, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->fi:I

    iget v3, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->gf:I

    const/4 v5, 0x1

    move-object v0, p0

    move v4, p1

    invoke-virtual/range {v0 .. v5}, Lcom/bytedance/adsdk/ugeno/yo/kgy;->kgy(Ljava/lang/String;IIIZ)V

    return-object v0
.end method

.method public rz(F)Lcom/bytedance/adsdk/ugeno/yo/kgy;
    .locals 1

    .line 119
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->lqi:Lcom/bytedance/adsdk/ugeno/yo/kgy/kgy;

    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ugeno/yo/kgy/kgy;->setIndicatorX(F)V

    return-object p0
.end method

.method public rz(I)Lcom/bytedance/adsdk/ugeno/yo/kgy;
    .locals 2

    .line 155
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->yo:I

    .line 156
    iget-object p1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ft:Landroid/widget/Scroller;

    if-nez p1, :cond_0

    .line 157
    new-instance p1, Lcom/bytedance/adsdk/ugeno/yo/kgy$ahm;

    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->rz:Landroid/content/Context;

    sget-object v1, Lcom/bytedance/adsdk/ugeno/yo/kgy;->uf:Landroid/view/animation/Interpolator;

    invoke-direct {p1, p0, v0, v1}, Lcom/bytedance/adsdk/ugeno/yo/kgy$ahm;-><init>(Lcom/bytedance/adsdk/ugeno/yo/kgy;Landroid/content/Context;Landroid/view/animation/Interpolator;)V

    iput-object p1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ft:Landroid/widget/Scroller;

    .line 159
    :cond_0
    iget-object p1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ahm:Lcom/bytedance/adsdk/ugeno/gf/rz;

    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ft:Landroid/widget/Scroller;

    invoke-virtual {p1, v0}, Lcom/bytedance/adsdk/ugeno/gf/rz;->setScroller(Landroid/widget/Scroller;)V

    return-object p0
.end method

.method public rz(Ljava/lang/String;)Lcom/bytedance/adsdk/ugeno/yo/kgy;
    .locals 6

    .line 218
    iput-object p1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->nu:Ljava/lang/String;

    .line 219
    iget v2, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->fi:I

    iget v3, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->gf:I

    iget v4, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ra:I

    const/4 v5, 0x1

    move-object v0, p0

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Lcom/bytedance/adsdk/ugeno/yo/kgy;->kgy(Ljava/lang/String;IIIZ)V

    return-object v0
.end method

.method public rz(Z)Lcom/bytedance/adsdk/ugeno/yo/kgy;
    .locals 0

    .line 184
    iput-boolean p1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->twf:Z

    return-object p0
.end method

.method public rz()V
    .locals 6

    .line 299
    iget-object v1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->nu:Ljava/lang/String;

    iget v2, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->fi:I

    iget v3, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->gf:I

    iget v4, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ra:I

    const/4 v5, 0x1

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Lcom/bytedance/adsdk/ugeno/yo/kgy;->kgy(Ljava/lang/String;IIIZ)V

    .line 300
    iget-object v1, v0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->fpz:Lcom/bytedance/adsdk/ugeno/yo/kgy$kgy;

    if-nez v1, :cond_0

    .line 301
    new-instance v1, Lcom/bytedance/adsdk/ugeno/yo/kgy$kgy;

    invoke-direct {v1, p0}, Lcom/bytedance/adsdk/ugeno/yo/kgy$kgy;-><init>(Lcom/bytedance/adsdk/ugeno/yo/kgy;)V

    iput-object v1, v0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->fpz:Lcom/bytedance/adsdk/ugeno/yo/kgy$kgy;

    .line 302
    iget-object v1, v0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ahm:Lcom/bytedance/adsdk/ugeno/gf/rz;

    invoke-virtual {v1, p0}, Lcom/bytedance/adsdk/ugeno/gf/rz;->kgy(Lcom/bytedance/adsdk/ugeno/gf/rz$uq;)V

    .line 303
    iget-object v1, v0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ahm:Lcom/bytedance/adsdk/ugeno/gf/rz;

    iget-object v2, v0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->fpz:Lcom/bytedance/adsdk/ugeno/yo/kgy$kgy;

    invoke-virtual {v1, v2}, Lcom/bytedance/adsdk/ugeno/gf/rz;->setAdapter(Lcom/bytedance/adsdk/ugeno/gf/ahm;)V

    .line 307
    :cond_0
    iget v1, v0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->fpp:I

    if-ltz v1, :cond_1

    iget-object v2, v0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->kgy:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-lt v1, v2, :cond_2

    :cond_1
    const/4 v1, 0x0

    .line 308
    iput v1, v0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->fpp:I

    .line 310
    :cond_2
    iget-boolean v1, v0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->vs:Z

    if-eqz v1, :cond_3

    .line 311
    iget v1, v0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->fpp:I

    add-int/lit16 v1, v1, 0x200

    goto :goto_0

    .line 313
    :cond_3
    iget v1, v0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->fpp:I

    .line 315
    :goto_0
    iget-object v2, v0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ahm:Lcom/bytedance/adsdk/ugeno/gf/rz;

    const/4 v3, 0x1

    invoke-virtual {v2, v1, v3}, Lcom/bytedance/adsdk/ugeno/gf/rz;->kgy(IZ)V

    .line 316
    iget-boolean v2, v0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->vs:Z

    if-nez v2, :cond_4

    .line 317
    invoke-virtual {p0, v1}, Lcom/bytedance/adsdk/ugeno/yo/kgy;->at(I)V

    .line 319
    :cond_4
    iget-boolean v1, v0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->kus:Z

    if-eqz v1, :cond_5

    .line 320
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ct()V

    :cond_5
    return-void
.end method

.method public setOnPageChangeListener(Lcom/bytedance/adsdk/ugeno/yo/rz;)V
    .locals 0

    .line 649
    iput-object p1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->jpc:Lcom/bytedance/adsdk/ugeno/yo/rz;

    return-void
.end method

.method public setTwoItems(Z)V
    .locals 0

    .line 325
    iput-boolean p1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->um:Z

    return-void
.end method

.method public twf(I)V
    .locals 2

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 433
    iget-boolean v0, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->xh:Z

    if-eqz v0, :cond_0

    .line 434
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ugeno/yo/kgy;->noq()V

    .line 437
    :cond_0
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->jpc:Lcom/bytedance/adsdk/ugeno/yo/rz;

    if-eqz v0, :cond_1

    .line 438
    iget-boolean v1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->vs:Z

    invoke-interface {v0, v1, p1}, Lcom/bytedance/adsdk/ugeno/yo/rz;->kgy(ZI)V

    :cond_1
    return-void
.end method

.method public uq(F)Lcom/bytedance/adsdk/ugeno/yo/kgy;
    .locals 1

    .line 124
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->lqi:Lcom/bytedance/adsdk/ugeno/yo/kgy/kgy;

    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ugeno/yo/kgy/kgy;->setIndicatorY(F)V

    return-object p0
.end method

.method public uq(I)Lcom/bytedance/adsdk/ugeno/yo/kgy;
    .locals 0

    .line 164
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ct:I

    .line 165
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ct()V

    return-object p0
.end method

.method public uq(Z)Lcom/bytedance/adsdk/ugeno/yo/kgy;
    .locals 2

    .line 199
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->lqi:Lcom/bytedance/adsdk/ugeno/yo/kgy/kgy;

    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ugeno/yo/kgy/kgy;->setLoop(Z)V

    .line 200
    iget-boolean v0, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->vs:Z

    if-eq v0, p1, :cond_0

    .line 201
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ahm:Lcom/bytedance/adsdk/ugeno/gf/rz;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ugeno/gf/rz;->getCurrentItem()I

    move-result v0

    iget-object v1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->kgy:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-static {p1, v0, v1}, Lcom/bytedance/adsdk/ugeno/yo/uq;->kgy(ZII)I

    move-result v0

    .line 202
    iput-boolean p1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->vs:Z

    .line 203
    iget-object p1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->fpz:Lcom/bytedance/adsdk/ugeno/yo/kgy$kgy;

    if-eqz p1, :cond_0

    .line 204
    invoke-virtual {p1}, Lcom/bytedance/adsdk/ugeno/yo/kgy$kgy;->rz()V

    .line 205
    iget-object p1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ahm:Lcom/bytedance/adsdk/ugeno/gf/rz;

    invoke-virtual {p1, v0}, Lcom/bytedance/adsdk/ugeno/gf/rz;->setCurrentItem(I)V

    :cond_0
    return-object p0
.end method

.method public uq()V
    .locals 2

    .line 330
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ugeno/yo/kgy;->noq()V

    .line 331
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->fpz:Lcom/bytedance/adsdk/ugeno/yo/kgy$kgy;

    if-eqz v0, :cond_0

    .line 332
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ahm:Lcom/bytedance/adsdk/ugeno/gf/rz;

    invoke-virtual {v0, p0}, Lcom/bytedance/adsdk/ugeno/gf/rz;->ahm(Lcom/bytedance/adsdk/ugeno/gf/rz$uq;)V

    .line 333
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ahm:Lcom/bytedance/adsdk/ugeno/gf/rz;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/bytedance/adsdk/ugeno/gf/rz;->setAdapter(Lcom/bytedance/adsdk/ugeno/gf/ahm;)V

    .line 334
    iput-object v1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->fpz:Lcom/bytedance/adsdk/ugeno/yo/kgy$kgy;

    .line 335
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ahm:Lcom/bytedance/adsdk/ugeno/gf/rz;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ugeno/gf/rz;->removeAllViews()V

    .line 336
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->kgy:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 337
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->lqi:Lcom/bytedance/adsdk/ugeno/yo/kgy/kgy;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ugeno/yo/kgy/kgy;->rz()V

    :cond_0
    return-void
.end method

.method public yo(I)Lcom/bytedance/adsdk/ugeno/yo/kgy;
    .locals 1

    .line 194
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->lqi:Lcom/bytedance/adsdk/ugeno/yo/kgy/kgy;

    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ugeno/yo/kgy/kgy;->setUnSelectedColor(I)V

    return-object p0
.end method
