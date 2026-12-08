.class public Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;
.super Lcom/bytedance/sdk/openadsdk/core/ct/rz;
.source "SourceFile"

# interfaces
.implements Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$kgy;
.implements Lcom/bytedance/sdk/component/utils/ft$kgy;
.implements Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$kgy;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq$kgy;,
        Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq$ahm;
    }
.end annotation


# static fields
.field private static final ay:Ljava/lang/Integer;

.field private static final ioy:Ljava/lang/Integer;


# instance fields
.field protected ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

.field protected at:Ljava/lang/String;

.field private bmz:Z

.field public ct:Z

.field public dg:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq$ahm;

.field private final dta:Landroid/view/ViewTreeObserver$OnScrollChangedListener;

.field protected fi:Landroid/widget/ImageView;

.field private fpp:Z

.field private fpz:Z

.field private ft:Z

.field private final ftg:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final gbb:Ljava/util/concurrent/atomic/AtomicBoolean;

.field protected gf:Landroid/widget/ImageView;

.field private gm:Ljava/lang/String;

.field private ikw:J

.field private jpc:Z

.field protected final kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

.field kus:Z

.field private lqi:Z

.field private mca:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

.field private final muf:Ljava/lang/String;

.field private mw:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$rz;

.field public noq:Lcom/bytedance/sdk/openadsdk/uq/yo;

.field protected nu:Z

.field protected ra:Landroid/widget/ImageView;

.field protected rz:Landroid/widget/FrameLayout;

.field private sx:Z

.field protected twf:I

.field private final uf:Z

.field private um:Landroid/view/ViewGroup;

.field protected uq:Z

.field private uxe:Z

.field private final vg:Landroid/os/Handler;

.field private vrj:Landroid/view/View;

.field protected vs:Z

.field private final wl:Ljava/lang/Runnable;

.field private wy:J

.field private final xh:Landroid/content/Context;

.field protected yo:Landroid/widget/RelativeLayout;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    .line 90
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    sput-object v0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ay:Ljava/lang/Integer;

    const/4 v0, 0x1

    .line 91
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    sput-object v0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ioy:Ljava/lang/Integer;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/uq/yo;)V
    .locals 1

    const/4 v0, 0x0

    .line 213
    invoke-direct {p0, p1, p2, v0, p3}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;ZLcom/bytedance/sdk/openadsdk/uq/yo;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;ZZLcom/bytedance/sdk/openadsdk/uq/yo;)V
    .locals 8

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, p3

    move v5, p4

    move v6, p5

    move-object v7, p6

    .line 209
    invoke-direct/range {v0 .. v7}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;ZLjava/lang/String;ZZLcom/bytedance/sdk/openadsdk/uq/yo;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;ZLcom/bytedance/sdk/openadsdk/uq/yo;)V
    .locals 8

    const/4 v5, 0x0

    const/4 v6, 0x0

    .line 205
    const-string v4, "embeded_ad"

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move-object v7, p4

    invoke-direct/range {v0 .. v7}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;ZLjava/lang/String;ZZLcom/bytedance/sdk/openadsdk/uq/yo;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;ZLjava/lang/String;ZZLcom/bytedance/sdk/openadsdk/uq/yo;)V
    .locals 4

    .line 217
    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/ct/rz;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    .line 85
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->fpp:Z

    .line 86
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->uq:Z

    const/4 v1, 0x0

    .line 87
    iput-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->sx:Z

    .line 89
    iput-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ct:Z

    .line 93
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->lqi:Z

    .line 95
    iput-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->fpz:Z

    .line 96
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->jpc:Z

    .line 103
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->nu:Z

    .line 104
    const-string v2, "embeded_ad"

    iput-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->at:Ljava/lang/String;

    const/16 v2, 0x32

    .line 105
    iput v2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->twf:I

    .line 109
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ft:Z

    .line 114
    iput-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->uf:Z

    .line 116
    new-instance v2, Lcom/bytedance/sdk/component/utils/ft;

    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/kus;->ahm()Landroid/os/Handler;

    move-result-object v3

    invoke-virtual {v3}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, v3, p0}, Lcom/bytedance/sdk/component/utils/ft;-><init>(Landroid/os/Looper;Lcom/bytedance/sdk/component/utils/ft$kgy;)V

    iput-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->vg:Landroid/os/Handler;

    .line 120
    iput-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->uxe:Z

    .line 122
    sget-object v2, Landroid/os/Build;->MODEL:Ljava/lang/String;

    iput-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->muf:Ljava/lang/String;

    .line 126
    iput-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->kus:Z

    .line 128
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->vs:Z

    .line 624
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ftg:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 659
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq$4;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq$4;-><init>(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->wl:Ljava/lang/Runnable;

    .line 1000
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->gbb:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 1207
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq$6;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq$6;-><init>(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->dta:Landroid/view/ViewTreeObserver$OnScrollChangedListener;

    if-eqz p7, :cond_0

    .line 219
    iput-object p7, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->noq:Lcom/bytedance/sdk/openadsdk/uq/yo;

    .line 221
    :cond_0
    iput-object p4, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->at:Ljava/lang/String;

    .line 222
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->xh:Landroid/content/Context;

    .line 223
    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 224
    iput-boolean p3, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->sx:Z

    .line 225
    const-string p1, "NativeVideoTsView"

    invoke-virtual {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 227
    iput-boolean p5, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->fpz:Z

    .line 228
    iput-boolean p6, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->jpc:Z

    .line 229
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->rz()V

    .line 230
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->noq()V

    return-void
.end method

.method static synthetic ahm(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;)Landroid/view/ViewGroup;
    .locals 0

    .line 78
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->um:Landroid/view/ViewGroup;

    return-object p0
.end method

.method private ahm(Landroid/content/Context;)Landroid/widget/RelativeLayout;
    .locals 7

    .line 325
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/ct/yo;

    invoke-direct {v0, p1}, Lcom/bytedance/sdk/openadsdk/core/ct/yo;-><init>(Landroid/content/Context;)V

    .line 326
    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 327
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/ct/yo;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v1, 0x8

    .line 328
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/ct/yo;->setVisibility(I)V

    .line 331
    new-instance v3, Lcom/bytedance/sdk/openadsdk/core/ct/uq;

    invoke-direct {v3, p1}, Lcom/bytedance/sdk/openadsdk/core/ct/uq;-><init>(Landroid/content/Context;)V

    .line 332
    new-instance v4, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v4, v2, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0xd

    .line 333
    invoke-virtual {v4, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 334
    invoke-virtual {v3, v4}, Lcom/bytedance/sdk/openadsdk/core/ct/uq;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 335
    sget-object v4, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v3, v4}, Lcom/bytedance/sdk/openadsdk/core/ct/uq;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 336
    iput-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->fi:Landroid/widget/ImageView;

    .line 339
    new-instance v4, Lcom/bytedance/sdk/openadsdk/core/ct/uq;

    invoke-direct {v4, p1}, Lcom/bytedance/sdk/openadsdk/core/ct/uq;-><init>(Landroid/content/Context;)V

    .line 340
    new-instance v5, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v5, v6, v6}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 341
    invoke-virtual {v5, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 342
    invoke-virtual {v4, v5}, Lcom/bytedance/sdk/openadsdk/core/ct/uq;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 343
    invoke-virtual {v4, v1}, Lcom/bytedance/sdk/openadsdk/core/ct/uq;->setVisibility(I)V

    .line 344
    const-string v1, "tt_new_play_video"

    invoke-static {p1, v1}, Lcom/bytedance/sdk/component/utils/ay;->rz(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {v4, p1}, Lcom/bytedance/sdk/openadsdk/core/ct/uq;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 345
    iput-object v4, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ra:Landroid/widget/ImageView;

    .line 348
    invoke-virtual {v0, v3}, Lcom/bytedance/sdk/openadsdk/core/ct/yo;->addView(Landroid/view/View;)V

    .line 350
    invoke-virtual {v0, v4}, Lcom/bytedance/sdk/openadsdk/core/ct/yo;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method private ay()V
    .locals 4

    .line 534
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    if-nez v0, :cond_0

    .line 535
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->sx()V

    goto :goto_0

    .line 537
    :cond_0
    instance-of v0, v0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->uxe()Z

    move-result v0

    if-nez v0, :cond_1

    .line 539
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->dg()V

    .line 543
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    if-eqz v0, :cond_5

    .line 544
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ftg:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 545
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ftg:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 546
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->rz()V

    .line 547
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->gf()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 548
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->yo:Landroid/widget/RelativeLayout;

    const/16 v2, 0x8

    invoke-static {v0, v2}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->kgy(Landroid/view/View;I)V

    .line 549
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->gf:Landroid/widget/ImageView;

    if-eqz v0, :cond_2

    .line 550
    invoke-static {v0, v2}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->kgy(Landroid/view/View;I)V

    .line 552
    :cond_2
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->jw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 553
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->noq(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Lcom/bytedance/sdk/openadsdk/core/kus/kgy/ahm;

    move-result-object v0

    .line 554
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->wzd()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->ahm(Ljava/lang/String;)V

    .line 555
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->um:Landroid/view/ViewGroup;

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getWidth()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->ahm(I)V

    .line 556
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->um:Landroid/view/ViewGroup;

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getHeight()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->rz(I)V

    .line 557
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->bcr()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->rz(Ljava/lang/String;)V

    const-wide/16 v2, 0x0

    .line 558
    invoke-virtual {v0, v2, v3}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->kgy(J)V

    .line 559
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ra()Z

    move-result v2

    invoke-virtual {v0, v2}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->kgy(Z)V

    .line 561
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    invoke-virtual {v2, v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;)Z

    .line 562
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->ahm(Z)V

    return-void

    .line 568
    :cond_3
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->twf()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 569
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->twf()Z

    const/4 v0, 0x1

    .line 570
    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm(Z)V

    return-void

    .line 574
    :cond_4
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->fi()V

    .line 575
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->yo:Landroid/widget/RelativeLayout;

    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->kgy(Landroid/view/View;I)V

    :cond_5
    return-void
.end method

.method private bmz()Z
    .locals 2

    .line 933
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ws()I

    move-result v0

    .line 934
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->uq()Lcom/bytedance/sdk/openadsdk/core/settings/nu;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ahm(I)I

    move-result v0

    const/4 v1, 0x2

    if-ne v1, v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private ct()V
    .locals 3

    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    .line 158
    invoke-virtual {p0, v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->kgy(JI)V

    const/4 v0, 0x0

    .line 159
    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->mw:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$rz;

    return-void
.end method

.method private fpp()V
    .locals 7

    .line 374
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 375
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->vg:Landroid/os/Handler;

    if-eqz v2, :cond_0

    iget-wide v3, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ikw:J

    sub-long v3, v0, v3

    const-wide/16 v5, 0x1f4

    cmp-long v3, v3, v5

    if-lez v3, :cond_0

    .line 376
    iput-wide v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ikw:J

    const/4 v0, 0x1

    .line 377
    invoke-virtual {v2, v0, v5, v6}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    :cond_0
    return-void
.end method

.method private fpz()V
    .locals 1

    .line 655
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->twf()Z

    move-result v0

    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->bmz:Z

    .line 656
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->wl:Ljava/lang/Runnable;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/utils/mw;->kgy(Ljava/lang/Runnable;)V

    return-void
.end method

.method private ft()Z
    .locals 4

    .line 676
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->uxe()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_3

    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->jpc()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 680
    :cond_0
    const-string v0, "key_video_isfromvideodetailpage"

    const-string v2, "sp_multi_native_video_data"

    invoke-static {v2, v0, v1}, Lcom/bytedance/sdk/openadsdk/fpp/uq/kgy;->kgy(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    .line 681
    const-string v3, "key_video_is_from_detail_page"

    invoke-static {v2, v3, v1}, Lcom/bytedance/sdk/openadsdk/fpp/uq/kgy;->kgy(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_2

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    return v1

    :cond_2
    :goto_0
    const/4 v0, 0x1

    return v0

    :cond_3
    :goto_1
    return v1
.end method

.method private gm()V
    .locals 2

    .line 508
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    if-nez v0, :cond_0

    return-void

    .line 511
    :cond_0
    iget-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->fpp:Z

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->uq(Z)V

    .line 512
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    invoke-virtual {v0, p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->kgy(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$kgy;)V

    .line 513
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    invoke-virtual {v0, p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$kgy;)V

    return-void
.end method

.method private ikw()Z
    .locals 2

    .line 940
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ws()I

    move-result v0

    .line 941
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->uq()Lcom/bytedance/sdk/openadsdk/core/settings/nu;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ahm(I)I

    move-result v0

    const/4 v1, 0x5

    if-ne v1, v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private ioy()V
    .locals 1

    const/4 v0, 0x0

    .line 614
    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->dg:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq$ahm;

    .line 615
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    instance-of v0, v0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->uxe()Z

    move-result v0

    if-nez v0, :cond_0

    .line 617
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->muf()V

    .line 619
    :cond_0
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->at()V

    const/4 v0, 0x0

    .line 620
    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->kgy(Z)V

    .line 621
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->lqi()V

    return-void
.end method

.method private jpc()Z
    .locals 1

    .line 667
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 670
    :cond_0
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->lz()Z

    move-result v0

    return v0
.end method

.method private kgy(Landroid/content/Context;)Landroid/view/View;
    .locals 5

    .line 298
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 299
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v3, 0x11

    .line 301
    iput v3, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    const/16 v1, 0x8

    .line 302
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 303
    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->um:Landroid/view/ViewGroup;

    .line 305
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 306
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v4, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 308
    iput v3, v4, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 309
    invoke-virtual {v1, v4}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 310
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 311
    iput-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->rz:Landroid/widget/FrameLayout;

    .line 313
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 314
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 317
    invoke-virtual {v1, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 318
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 319
    iput-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->vrj:Landroid/view/View;

    return-object v0
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;
    .locals 0

    .line 78
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->mca:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    return-object p1
.end method

.method private kgy(Landroid/view/View;Landroid/view/ViewGroup;Landroid/view/View;)V
    .locals 1

    .line 417
    invoke-virtual {p2, p3}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v0

    .line 418
    invoke-virtual {p2, p3}, Landroid/view/ViewGroup;->removeViewInLayout(Landroid/view/View;)V

    .line 420
    invoke-virtual {p3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p3

    if-eqz p3, :cond_0

    .line 422
    invoke-virtual {p2, p1, v0, p3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    return-void

    .line 424
    :cond_0
    invoke-virtual {p2, p1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;)V
    .locals 0

    .line 78
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->fpp()V

    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;ZI)V
    .locals 0

    .line 78
    invoke-direct {p0, p1, p2}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->kgy(ZI)V

    return-void
.end method

.method private kgy(ZI)V
    .locals 3

    .line 698
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    if-nez v0, :cond_0

    goto/16 :goto_1

    .line 702
    :cond_0
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ft()Z

    move-result v0

    .line 703
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->wy()V

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    .line 705
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->twf()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 707
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->twf()Z

    .line 708
    invoke-virtual {p0, v1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm(Z)V

    .line 709
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ct()V

    return-void

    :cond_1
    if-eqz p1, :cond_8

    .line 712
    iget-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->lqi:Z

    if-eqz p1, :cond_8

    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->twf()Z

    move-result p1

    if-nez p1, :cond_8

    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->ioy()Z

    move-result p1

    if-nez p1, :cond_8

    .line 713
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->nu()Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy;

    move-result-object p1

    const/4 v2, 0x0

    if-eqz p1, :cond_6

    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->nu()Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy;

    move-result-object p1

    invoke-interface {p1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy;->yo()Z

    move-result p1

    if-eqz p1, :cond_6

    .line 714
    iget-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->fpp:Z

    if-nez p1, :cond_2

    if-ne p2, v1, :cond_9

    .line 715
    :cond_2
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    if-eqz p1, :cond_3

    .line 716
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->lqi()Z

    move-result p1

    const-string p2, "changeVideoStatus"

    invoke-virtual {p0, p1, p2}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->kgy(ZLjava/lang/String;)V

    .line 718
    :cond_3
    const-string p1, "ALP-AL00"

    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->muf:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 720
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->rz()V

    goto :goto_0

    .line 724
    :cond_4
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/ra;->ahm()Lcom/bytedance/sdk/openadsdk/core/ra;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/ra;->dg()Z

    move-result p1

    if-nez p1, :cond_5

    move v0, v1

    .line 727
    :cond_5
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo(Z)V

    .line 729
    :goto_0
    invoke-virtual {p0, v2}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->kgy(Z)V

    .line 730
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->mw:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$rz;

    if-eqz p1, :cond_9

    .line 731
    invoke-interface {p1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$rz;->k_()V

    return-void

    .line 736
    :cond_6
    iget-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->fpp:Z

    if-eqz p1, :cond_9

    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->nu()Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy;

    move-result-object p1

    if-nez p1, :cond_9

    .line 737
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ftg:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-nez p1, :cond_7

    .line 738
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ftg:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 740
    :cond_7
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->gbb:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 741
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ay()V

    return-void

    .line 745
    :cond_8
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->nu()Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy;

    move-result-object p1

    if-eqz p1, :cond_9

    .line 746
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->nu()Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy;

    move-result-object p1

    invoke-interface {p1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy;->noq()Z

    move-result p1

    if-eqz p1, :cond_9

    .line 747
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->ahm()V

    .line 748
    invoke-virtual {p0, v1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->kgy(Z)V

    .line 750
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->mw:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$rz;

    if-eqz p1, :cond_9

    .line 751
    invoke-interface {p1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$rz;->j_()V

    :cond_9
    :goto_1
    return-void
.end method

.method private lqi()V
    .locals 3

    .line 627
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ftg:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    .line 628
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ftg:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 629
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    if-eqz v0, :cond_0

    const/4 v2, 0x3

    .line 630
    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->kgy(ZI)V

    .line 633
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->gbb:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method

.method private muf()V
    .locals 1

    .line 1083
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->gf:Landroid/widget/ImageView;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->ct(Landroid/view/View;)V

    .line 1084
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->yo:Landroid/widget/RelativeLayout;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->ct(Landroid/view/View;)V

    return-void
.end method

.method private noq()V
    .locals 1

    .line 356
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->xh:Landroid/content/Context;

    invoke-direct {p0, v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->kgy(Landroid/content/Context;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->addView(Landroid/view/View;)V

    .line 357
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->sx()V

    .line 358
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq$1;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq$1;-><init>(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;)V

    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    return-void
.end method

.method static synthetic rz(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;)Z
    .locals 0

    .line 78
    iget-boolean p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->bmz:Z

    return p0
.end method

.method private sx()V
    .locals 9

    .line 433
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->xh:Landroid/content/Context;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->rz:Landroid/widget/FrameLayout;

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->at:Ljava/lang/String;

    .line 434
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->uxe()Z

    move-result v5

    xor-int/lit8 v5, v5, 0x1

    iget-boolean v6, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->fpz:Z

    iget-boolean v7, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->jpc:Z

    iget-object v8, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->noq:Lcom/bytedance/sdk/openadsdk/uq/yo;

    invoke-direct/range {v0 .. v8}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;-><init>(Landroid/content/Context;Landroid/view/ViewGroup;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;ZZZLcom/bytedance/sdk/openadsdk/uq/yo;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    .line 435
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->gm()V

    .line 436
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->mca:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    if-nez v0, :cond_0

    .line 437
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq$3;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq$3;-><init>(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->mca:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    .line 449
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->um:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->mca:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    :cond_0
    return-void
.end method

.method private uf()V
    .locals 2

    .line 808
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->vg:Landroid/os/Handler;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 811
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/kus;->rz()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->wl:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic um()Ljava/lang/Integer;
    .locals 1

    .line 78
    sget-object v0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ay:Ljava/lang/Integer;

    return-object v0
.end method

.method private uxe()Z
    .locals 1

    .line 962
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->sx:Z

    return v0
.end method

.method private vg()V
    .locals 10

    .line 860
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->uxe()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->jpc()Z

    move-result v0

    const/4 v1, 0x0

    const-string v2, "key_video_is_update_flag"

    const-string v3, "sp_multi_native_video_data"

    if-eqz v0, :cond_0

    invoke-static {v3, v2, v1}, Lcom/bytedance/sdk/openadsdk/fpp/uq/kgy;->kgy(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 862
    :cond_0
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->jpc()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 865
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->gf()J

    move-result-wide v4

    .line 866
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo()J

    move-result-wide v6

    add-long/2addr v6, v4

    .line 867
    const-string v0, "key_native_video_complete"

    invoke-static {v3, v0, v1}, Lcom/bytedance/sdk/openadsdk/fpp/uq/kgy;->kgy(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    .line 868
    const-string v1, "key_video_current_play_position"

    const-wide/16 v8, 0x0

    invoke-static {v3, v1, v8, v9}, Lcom/bytedance/sdk/openadsdk/fpp/uq/kgy;->kgy(Ljava/lang/String;Ljava/lang/String;J)J

    move-result-wide v8

    .line 869
    const-string v1, "key_video_total_play_duration"

    invoke-static {v3, v1, v6, v7}, Lcom/bytedance/sdk/openadsdk/fpp/uq/kgy;->kgy(Ljava/lang/String;Ljava/lang/String;J)J

    move-result-wide v6

    .line 870
    const-string v1, "key_video_duration"

    invoke-static {v3, v1, v4, v5}, Lcom/bytedance/sdk/openadsdk/fpp/uq/kgy;->kgy(Ljava/lang/String;Ljava/lang/String;J)J

    move-result-wide v4

    .line 871
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v3, v2, v1}, Lcom/bytedance/sdk/openadsdk/fpp/uq/kgy;->kgy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 873
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    invoke-virtual {v1, v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->ahm(Z)V

    .line 874
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    invoke-virtual {v0, v8, v9}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->ahm(J)V

    .line 875
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    invoke-virtual {v0, v6, v7}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->rz(J)V

    .line 876
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    invoke-virtual {v0, v4, v5}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->uq(J)V

    :cond_1
    :goto_0
    return-void
.end method

.method private wy()V
    .locals 3

    .line 689
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->uxe()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->jpc()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 692
    :cond_0
    const-string v0, "key_video_isfromvideodetailpage"

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    const-string v2, "sp_multi_native_video_data"

    invoke-static {v2, v0, v1}, Lcom/bytedance/sdk/openadsdk/fpp/uq/kgy;->kgy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 693
    const-string v0, "key_video_is_from_detail_page"

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v2, v0, v1}, Lcom/bytedance/sdk/openadsdk/fpp/uq/kgy;->kgy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;)V

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public ahm()V
    .locals 0

    return-void
.end method

.method public ahm(JI)V
    .locals 0

    return-void
.end method

.method public ahm(Z)V
    .locals 4

    .line 1036
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    if-eqz v0, :cond_1

    .line 1037
    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->ahm(Z)V

    .line 1038
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->gm()Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 1040
    invoke-interface {p1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/ahm;->ahm()V

    .line 1041
    invoke-interface {p1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/ahm;->rz()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1043
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 1044
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    .line 1045
    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_0
    const/4 v1, 0x0

    .line 1047
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 1048
    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->addView(Landroid/view/View;)V

    .line 1049
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    new-instance v2, Ljava/lang/ref/WeakReference;

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->xh:Landroid/content/Context;

    invoke-direct {v2, v3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-interface {p1, v0, v2, v1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/ahm;->kgy(Ljava/lang/Object;Ljava/lang/ref/WeakReference;Z)V

    :cond_1
    return-void
.end method

.method public at()V
    .locals 2

    .line 1066
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    if-eqz v0, :cond_0

    .line 1067
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->gm()Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1069
    invoke-interface {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/ahm;->kgy()V

    .line 1070
    invoke-interface {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/ahm;->rz()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    const/16 v1, 0x8

    .line 1072
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 1073
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 1074
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    .line 1075
    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method public dg()V
    .locals 6

    .line 1130
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->kgy()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/sdk/component/utils/um;->rz(Landroid/content/Context;)I

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_0

    .line 1133
    :cond_0
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->twf()Z

    move-result v0

    if-nez v0, :cond_1

    goto/16 :goto_0

    .line 1136
    :cond_1
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->nu()Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy;

    move-result-object v0

    const-wide/16 v1, 0x1f4

    const/4 v3, 0x1

    if-eqz v0, :cond_3

    .line 1137
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->nu()Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy;

    move-result-object v0

    invoke-interface {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy;->yo()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1138
    sget-object v0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ioy:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-direct {p0, v3, v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->kgy(ZI)V

    .line 1139
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->rz()V

    .line 1140
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->vg:Landroid/os/Handler;

    if-eqz v0, :cond_6

    .line 1141
    invoke-virtual {v0, v3, v1, v2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    return-void

    .line 1144
    :cond_2
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->nu()Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy;

    move-result-object v0

    invoke-interface {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy;->ahm()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->vs:Z

    if-nez v0, :cond_3

    .line 1145
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->nu()V

    .line 1146
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    instance-of v1, v0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    if-eqz v1, :cond_6

    .line 1147
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->mw()V

    return-void

    .line 1153
    :cond_3
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->gf()Z

    move-result v0

    if-nez v0, :cond_6

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->gbb:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_6

    .line 1154
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->gbb:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 1156
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->muf()V

    .line 1157
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->jw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 1158
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->muf()V

    .line 1159
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->noq(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Lcom/bytedance/sdk/openadsdk/core/kus/kgy/ahm;

    move-result-object v0

    .line 1160
    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v4}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->wzd()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->ahm(Ljava/lang/String;)V

    .line 1161
    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->um:Landroid/view/ViewGroup;

    invoke-virtual {v4}, Landroid/view/ViewGroup;->getWidth()I

    move-result v4

    invoke-virtual {v0, v4}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->ahm(I)V

    .line 1162
    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->um:Landroid/view/ViewGroup;

    invoke-virtual {v4}, Landroid/view/ViewGroup;->getHeight()I

    move-result v4

    invoke-virtual {v0, v4}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->rz(I)V

    .line 1163
    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v4}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->bcr()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->rz(Ljava/lang/String;)V

    .line 1164
    iget-wide v4, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->wy:J

    invoke-virtual {v0, v4, v5}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->kgy(J)V

    .line 1165
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ra()Z

    move-result v4

    invoke-virtual {v0, v4}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->kgy(Z)V

    .line 1166
    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    invoke-virtual {v4, v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;)Z

    .line 1168
    :cond_4
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->vg:Landroid/os/Handler;

    if-eqz v0, :cond_5

    .line 1169
    invoke-virtual {v0, v3, v1, v2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    :cond_5
    const/4 v0, 0x0

    .line 1171
    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->kgy(Z)V

    :cond_6
    :goto_0
    return-void
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1
    .param p1, "me"    # Landroid/view/MotionEvent;

    const-string v0, "com.bytedance.sdk"

    invoke-static {v0, p0, p1}, Lcom/safedk/android/analytics/brandsafety/DetectTouchUtils;->viewOnTouch(Ljava/lang/String;Landroid/view/View;Landroid/view/MotionEvent;)V

    invoke-super {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/ct/rz;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    return v0
.end method

.method public fi()V
    .locals 7

    .line 389
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->xh:Landroid/content/Context;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->vrj:Landroid/view/View;

    if-eqz v0, :cond_4

    .line 390
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->yo:Landroid/widget/RelativeLayout;

    if-eqz v0, :cond_0

    goto :goto_0

    .line 394
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->vrj:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 396
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->xh:Landroid/content/Context;

    invoke-direct {p0, v1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm(Landroid/content/Context;)Landroid/widget/RelativeLayout;

    move-result-object v1

    if-eqz v0, :cond_1

    .line 397
    instance-of v2, v0, Landroid/view/ViewGroup;

    if-eqz v2, :cond_1

    .line 398
    check-cast v0, Landroid/view/ViewGroup;

    .line 399
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->vrj:Landroid/view/View;

    invoke-direct {p0, v1, v0, v2}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->kgy(Landroid/view/View;Landroid/view/ViewGroup;Landroid/view/View;)V

    .line 401
    :cond_1
    iput-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->yo:Landroid/widget/RelativeLayout;

    .line 402
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->nu:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ra:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->kgy(Landroid/view/View;I)V

    .line 403
    :cond_2
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->jw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;

    move-result-object v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->jw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->ra()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 404
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/sx/ahm;->ahm()Lcom/bytedance/sdk/openadsdk/sx/ahm;

    move-result-object v1

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->jw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->ra()Ljava/lang/String;

    move-result-object v2

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->jw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->rz()I

    move-result v3

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->jw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->ahm()I

    move-result v4

    iget-object v5, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->fi:Landroid/widget/ImageView;

    iget-object v6, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual/range {v1 .. v6}, Lcom/bytedance/sdk/openadsdk/sx/ahm;->kgy(Ljava/lang/String;IILandroid/widget/ImageView;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    .line 406
    :cond_3
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ra:Landroid/widget/ImageView;

    if-eqz v0, :cond_4

    const/4 v1, 0x1

    .line 407
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setClickable(Z)V

    .line 408
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ra:Landroid/widget/ImageView;

    new-instance v1, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq$2;

    invoke-direct {v1, p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq$2;-><init>(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_4
    :goto_0
    return-void
.end method

.method public getCurrentPlayTime()D
    .locals 4

    .line 1179
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    if-eqz v0, :cond_0

    .line 1180
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->noq()J

    move-result-wide v0

    long-to-double v0, v0

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    mul-double/2addr v0, v2

    const-wide v2, 0x408f400000000000L    # 1000.0

    div-double/2addr v0, v2

    return-wide v0

    :cond_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getNativeVideoController()Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;
    .locals 1

    .line 883
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    return-object v0
.end method

.method public gf()Z
    .locals 1

    .line 887
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->fpp:Z

    return v0
.end method

.method public kgy(Ljava/util/List;)Lcom/bytedance/sdk/openadsdk/core/twf/noq;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/util/Pair<",
            "Landroid/view/View;",
            "Lcom/iab/omid/library/bytedance2/adsession/FriendlyObstructionPurpose;",
            ">;>;)",
            "Lcom/bytedance/sdk/openadsdk/core/twf/noq;"
        }
    .end annotation

    .line 1201
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    instance-of v1, v0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    if-eqz v1, :cond_0

    .line 1202
    invoke-virtual {v0, p0, p1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->kgy(Landroid/view/View;Ljava/util/List;)Lcom/bytedance/sdk/openadsdk/core/twf/noq;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public kgy()V
    .locals 2

    .line 169
    const-string v0, "embeded_ad"

    const-string v1, "onTimeOut\u3001\u3001\u3001\u3001\u3001\u3001\u3001\u3001"

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    return-void
.end method

.method public kgy(I)V
    .locals 0

    .line 989
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->rz()V

    return-void
.end method

.method public kgy(JI)V
    .locals 0

    .line 152
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->mw:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$rz;

    if-eqz p1, :cond_0

    .line 153
    invoke-interface {p1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$rz;->l_()V

    :cond_0
    return-void
.end method

.method public kgy(JJ)V
    .locals 1

    .line 184
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->mw:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$rz;

    if-eqz v0, :cond_0

    .line 185
    invoke-interface {v0, p1, p2, p3, p4}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$rz;->kgy(JJ)V

    :cond_0
    return-void
.end method

.method public kgy(Landroid/os/Message;)V
    .locals 1

    .line 646
    iget p1, p1, Landroid/os/Message;->what:I

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 647
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->fpz()V

    :cond_0
    return-void
.end method

.method protected kgy(Z)V
    .locals 3

    .line 1003
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->gf:Landroid/widget/ImageView;

    if-nez v0, :cond_0

    .line 1004
    new-instance v0, Landroid/widget/ImageView;

    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->gf:Landroid/widget/ImageView;

    .line 1005
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->kgy()Landroid/content/Context;

    move-result-object v1

    const-string v2, "tt_new_play_video"

    invoke-static {v1, v2}, Lcom/bytedance/sdk/component/utils/ay;->uq(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 1006
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->gf:Landroid/widget/ImageView;

    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 1007
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->getContext()Landroid/content/Context;

    move-result-object v0

    iget v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->twf:I

    int-to-float v1, v1

    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->ahm(Landroid/content/Context;F)I

    move-result v0

    .line 1008
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->getContext()Landroid/content/Context;

    move-result-object v1

    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {v1, v2}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->ahm(Landroid/content/Context;F)I

    move-result v1

    .line 1009
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v0, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v0, 0x11

    .line 1010
    iput v0, v2, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 1011
    iput v1, v2, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 1012
    iput v1, v2, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 1013
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->um:Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->gf:Landroid/widget/ImageView;

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1014
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->gf:Landroid/widget/ImageView;

    new-instance v1, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq$5;

    invoke-direct {v1, p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq$5;-><init>(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_0
    if-eqz p1, :cond_1

    .line 1022
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->gf:Landroid/widget/ImageView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void

    .line 1024
    :cond_1
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->gf:Landroid/widget/ImageView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method

.method public kgy(ZLjava/lang/String;)V
    .locals 1

    .line 952
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->at:Ljava/lang/String;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->ahm(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x1

    .line 955
    :cond_0
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->uq:Z

    .line 956
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    if-eqz v0, :cond_1

    .line 957
    invoke-virtual {v0, p1, p2}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->kgy(ZLjava/lang/String;)V

    :cond_1
    return-void
.end method

.method public kgy(JZZ)Z
    .locals 4

    .line 465
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->um:Landroid/view/ViewGroup;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 466
    iput-wide p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->wy:J

    .line 468
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->uxe()Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_5

    .line 469
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->kgy(Z)V

    .line 471
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->jw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 472
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->noq(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Lcom/bytedance/sdk/openadsdk/core/kus/kgy/ahm;

    move-result-object v0

    .line 473
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->wzd()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->ahm(Ljava/lang/String;)V

    .line 474
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->um:Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getWidth()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->ahm(I)V

    .line 475
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->um:Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getHeight()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->rz(I)V

    .line 476
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->bcr()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->rz(Ljava/lang/String;)V

    .line 477
    invoke-virtual {v0, p1, p2}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->kgy(J)V

    .line 478
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ra()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->kgy(Z)V

    if-eqz p4, :cond_0

    .line 481
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->ahm(Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;)V

    return v2

    .line 484
    :cond_0
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    invoke-virtual {v1, v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;)Z

    move-result v1

    :cond_1
    const-wide/16 v2, 0x0

    cmp-long p1, p1, v2

    if-lez p1, :cond_2

    if-nez p3, :cond_2

    if-eqz p4, :cond_3

    :cond_2
    if-lez p1, :cond_4

    if-eqz p3, :cond_4

    .line 490
    :cond_3
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    if-eqz p1, :cond_4

    .line 491
    new-instance p1, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;

    invoke-direct {p1}, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;-><init>()V

    .line 492
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    invoke-virtual {p2}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->noq()J

    move-result-wide p2

    invoke-virtual {p1, p2, p3}, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;->ahm(J)V

    .line 493
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    invoke-virtual {p2}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->gf()J

    move-result-wide p2

    invoke-virtual {p1, p2, p3}, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;->uq(J)V

    .line 494
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    invoke-virtual {p2}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo()J

    move-result-wide p2

    invoke-virtual {p1, p2, p3}, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;->rz(J)V

    .line 495
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    invoke-virtual {p2}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->gm()Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    move-result-object p2

    invoke-static {p2, p1}, Lcom/bytedance/sdk/openadsdk/uq/ct/kgy/kgy;->ahm(Lcom/bykv/vk/openvk/kgy/kgy/kgy/ahm/kgy;Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;)V

    :cond_4
    return v1

    :cond_5
    return v2
.end method

.method public kus()Z
    .locals 2

    .line 1105
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->kgy()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/sdk/component/utils/um;->rz(Landroid/content/Context;)I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 1108
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->nu()Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1109
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->nu()Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy;

    move-result-object v0

    invoke-interface {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy;->noq()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1110
    sget-object v0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ay:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-direct {p0, v1, v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->kgy(ZI)V

    .line 1111
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->vg:Landroid/os/Handler;

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    .line 1112
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    :cond_1
    return v1
.end method

.method public nu()V
    .locals 1

    .line 1056
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    if-eqz v0, :cond_1

    .line 1057
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->gm()Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1059
    invoke-interface {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/ahm;->kgy()V

    .line 1061
    :cond_0
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->muf()V

    :cond_1
    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 2

    .line 518
    invoke-super {p0}, Lcom/bytedance/sdk/openadsdk/core/ct/rz;->onAttachedToWindow()V

    .line 519
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ay()V

    .line 520
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->vs:Z

    if-eqz v0, :cond_0

    .line 521
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->dta:Landroid/view/ViewTreeObserver$OnScrollChangedListener;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnScrollChangedListener(Landroid/view/ViewTreeObserver$OnScrollChangedListener;)V

    :cond_0
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .line 587
    invoke-super {p0}, Lcom/bytedance/sdk/openadsdk/core/ct/rz;->onDetachedFromWindow()V

    .line 588
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ioy()V

    .line 589
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->vs:Z

    if-eqz v0, :cond_1

    .line 590
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    .line 591
    invoke-virtual {v0}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 592
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->dta:Landroid/view/ViewTreeObserver$OnScrollChangedListener;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->removeOnScrollChangedListener(Landroid/view/ViewTreeObserver$OnScrollChangedListener;)V

    .line 595
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->um:Landroid/view/ViewGroup;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->mca:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    if-eqz v1, :cond_1

    .line 596
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    .line 597
    invoke-virtual {v0}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 598
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->mca:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    const/4 v0, 0x0

    .line 599
    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->mca:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    :cond_1
    return-void
.end method

.method public onFinishTemporaryDetach()V
    .locals 0

    .line 527
    invoke-super {p0}, Lcom/bytedance/sdk/openadsdk/core/ct/rz;->onFinishTemporaryDetach()V

    .line 530
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ay()V

    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 10

    .line 282
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->sx:Z

    if-nez v0, :cond_0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->dg:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq$ahm;

    if-eqz v1, :cond_0

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    if-eqz v0, :cond_0

    .line 283
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->twf()Z

    move-result v2

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->gf()J

    move-result-wide v3

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    .line 284
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->ikw()J

    move-result-wide v5

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->noq()J

    move-result-wide v7

    iget-boolean v9, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->fpp:Z

    .line 283
    invoke-interface/range {v1 .. v9}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq$ahm;->kgy(ZJJJZ)V

    .line 286
    :cond_0
    invoke-super {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/ct/rz;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method protected onMeasure(II)V
    .locals 1
    .param p1, "widthMeasureSpec"    # I
    .param p2, "heightMeasureSpec"    # I

    const-string v0, "com.bytedance.sdk"

    const/4 v0, 0x1

    if-nez v0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, v0, v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->setMeasuredDimension(II)V

    return-void

    :cond_0
    invoke-super {p0, p1, p2}, Lcom/bytedance/sdk/openadsdk/core/ct/rz;->onMeasure(II)V

    const-string v0, "com.bytedance.sdk"

    invoke-static {v0, p0, p1, p2}, Lcom/safedk/android/analytics/brandsafety/creatives/CreativeInfoManager;->viewOnMeasure(Ljava/lang/String;Landroid/view/View;II)V

    return-void
.end method

.method public onStartTemporaryDetach()V
    .locals 0

    .line 607
    invoke-super {p0}, Lcom/bytedance/sdk/openadsdk/core/ct/rz;->onStartTemporaryDetach()V

    .line 610
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ioy()V

    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 3

    .line 760
    const-string v0, "open_ad"

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->at:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 761
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->lqi:Z

    .line 762
    invoke-super {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/ct/rz;->onWindowFocusChanged(Z)V

    .line 763
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0, p1}, Lcom/bytedance/sdk/openadsdk/fpz/kgy/rz;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Z)V

    .line 764
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->vg()V

    .line 765
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->vs:Z

    if-nez v0, :cond_0

    goto/16 :goto_1

    .line 768
    :cond_0
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ft()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->twf()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 769
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->wy()V

    .line 770
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->yo:Landroid/widget/RelativeLayout;

    const/16 v0, 0x8

    invoke-static {p1, v0}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->kgy(Landroid/view/View;I)V

    .line 771
    invoke-virtual {p0, v1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm(Z)V

    .line 772
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ct()V

    return-void

    .line 776
    :cond_1
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->rz()V

    .line 778
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->uxe()Z

    move-result v0

    const/4 v2, 0x0

    if-nez v0, :cond_4

    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->gf()Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->ioy()Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    .line 794
    :cond_2
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->vg:Landroid/os/Handler;

    if-eqz v0, :cond_6

    if-eqz p1, :cond_3

    .line 795
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->twf()Z

    move-result p1

    if-nez p1, :cond_3

    .line 796
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->vg:Landroid/os/Handler;

    invoke-virtual {p1, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    return-void

    .line 798
    :cond_3
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->uf()V

    .line 799
    sget-object p1, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ay:Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-direct {p0, v2, p1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->kgy(ZI)V

    return-void

    .line 779
    :cond_4
    :goto_0
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->gf()Z

    move-result v0

    if-nez v0, :cond_6

    if-nez p1, :cond_5

    .line 781
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    if-eqz v0, :cond_5

    .line 783
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->nu()Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy;

    move-result-object v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    .line 784
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->nu()Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy;

    move-result-object v0

    invoke-interface {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy;->noq()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 785
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->uf()V

    .line 786
    sget-object p1, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ay:Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-direct {p0, v2, p1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->kgy(ZI)V

    return-void

    :cond_5
    if-eqz p1, :cond_6

    .line 788
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->vg:Landroid/os/Handler;

    invoke-virtual {p1, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    :cond_6
    :goto_1
    return-void

    .line 803
    :cond_7
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->uf()V

    return-void
.end method

.method protected onWindowVisibilityChanged(I)V
    .locals 5

    .line 817
    invoke-super {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/ct/rz;->onWindowVisibilityChanged(I)V

    .line 818
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->vg()V

    .line 820
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ft()Z

    move-result v0

    const/4 v1, 0x1

    const/16 v2, 0x8

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->twf()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 821
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->wy()V

    .line 823
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->yo:Landroid/widget/RelativeLayout;

    invoke-static {p1, v2}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->kgy(Landroid/view/View;I)V

    .line 824
    invoke-virtual {p0, v1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm(Z)V

    .line 825
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ct()V

    return-void

    .line 829
    :cond_0
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->rz()V

    .line 831
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->uxe()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->gf()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->ioy()Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-nez v0, :cond_1

    goto :goto_0

    .line 834
    :cond_1
    iget-boolean v3, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ft:Z

    if-eqz v3, :cond_2

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->jw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 835
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->noq(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Lcom/bytedance/sdk/openadsdk/core/kus/kgy/ahm;

    move-result-object v0

    .line 836
    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v3}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->wzd()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->ahm(Ljava/lang/String;)V

    .line 837
    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->um:Landroid/view/ViewGroup;

    invoke-virtual {v3}, Landroid/view/ViewGroup;->getWidth()I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->ahm(I)V

    .line 838
    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->um:Landroid/view/ViewGroup;

    invoke-virtual {v3}, Landroid/view/ViewGroup;->getHeight()I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->rz(I)V

    .line 839
    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v3}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->bcr()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->rz(Ljava/lang/String;)V

    .line 840
    iget-wide v3, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->wy:J

    invoke-virtual {v0, v3, v4}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->kgy(J)V

    .line 841
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ra()Z

    move-result v3

    invoke-virtual {v0, v3}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->kgy(Z)V

    .line 842
    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    invoke-virtual {v3, v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;)Z

    const/4 v0, 0x0

    .line 843
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ft:Z

    .line 844
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->yo:Landroid/widget/RelativeLayout;

    invoke-static {v0, v2}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->kgy(Landroid/view/View;I)V

    :cond_2
    if-nez p1, :cond_3

    .line 848
    iget-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->vs:Z

    if-eqz p1, :cond_3

    .line 849
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->vg:Landroid/os/Handler;

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->twf()Z

    move-result p1

    if-nez p1, :cond_3

    .line 850
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->vg:Landroid/os/Handler;

    invoke-virtual {p1, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    :cond_3
    :goto_0
    return-void
.end method

.method public ra()Z
    .locals 1

    .line 948
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->uq:Z

    return v0
.end method

.method protected rz()V
    .locals 6

    .line 234
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-nez v0, :cond_0

    return-void

    .line 235
    :cond_0
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ws()I

    move-result v0

    .line 236
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->uq()Lcom/bytedance/sdk/openadsdk/core/settings/nu;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ahm(I)I

    move-result v1

    .line 237
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->kgy()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/bytedance/sdk/component/utils/um;->rz(Landroid/content/Context;)I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eq v1, v4, :cond_9

    const/4 v5, 0x2

    if-eq v1, v5, :cond_6

    const/4 v5, 0x3

    if-eq v1, v5, :cond_5

    const/4 v5, 0x4

    if-eq v1, v5, :cond_4

    const/4 v5, 0x5

    if-eq v1, v5, :cond_1

    goto :goto_4

    .line 250
    :cond_1
    invoke-static {v2}, Lcom/bytedance/sdk/openadsdk/utils/ftg;->uq(I)Z

    move-result v1

    if-nez v1, :cond_3

    invoke-static {v2}, Lcom/bytedance/sdk/openadsdk/utils/ftg;->noq(I)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_0

    :cond_2
    move v1, v3

    goto :goto_1

    :cond_3
    :goto_0
    move v1, v4

    :goto_1
    iput-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->fpp:Z

    goto :goto_4

    .line 253
    :cond_4
    iput-boolean v4, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->kus:Z

    goto :goto_4

    .line 241
    :cond_5
    iput-boolean v3, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->fpp:Z

    goto :goto_4

    .line 247
    :cond_6
    invoke-static {v2}, Lcom/bytedance/sdk/openadsdk/utils/ftg;->ct(I)Z

    move-result v1

    if-nez v1, :cond_8

    invoke-static {v2}, Lcom/bytedance/sdk/openadsdk/utils/ftg;->uq(I)Z

    move-result v1

    if-nez v1, :cond_8

    invoke-static {v2}, Lcom/bytedance/sdk/openadsdk/utils/ftg;->noq(I)Z

    move-result v1

    if-eqz v1, :cond_7

    goto :goto_2

    :cond_7
    move v1, v3

    goto :goto_3

    :cond_8
    :goto_2
    move v1, v4

    :goto_3
    iput-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->fpp:Z

    goto :goto_4

    .line 244
    :cond_9
    invoke-static {v2}, Lcom/bytedance/sdk/openadsdk/utils/ftg;->uq(I)Z

    move-result v1

    iput-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->fpp:Z

    .line 257
    :goto_4
    iget-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->sx:Z

    if-nez v1, :cond_b

    .line 258
    iget-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ct:Z

    if-eqz v1, :cond_a

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->at:Ljava/lang/String;

    invoke-static {v1}, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->ahm(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_c

    .line 259
    :cond_a
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->uq()Lcom/bytedance/sdk/openadsdk/core/settings/nu;

    move-result-object v1

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->rz(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->uq:Z

    goto :goto_5

    .line 263
    :cond_b
    iput-boolean v3, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->uq:Z

    .line 267
    :cond_c
    :goto_5
    const-string v0, "open_ad"

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->at:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 268
    iput-boolean v4, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->fpp:Z

    .line 269
    iput-boolean v4, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->uq:Z

    .line 271
    :cond_d
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->at:Ljava/lang/String;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->ahm(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 272
    iput-boolean v4, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->uq:Z

    .line 274
    :cond_e
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    if-eqz v0, :cond_f

    .line 275
    iget-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->fpp:Z

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->uq(Z)V

    .line 277
    :cond_f
    iput-boolean v4, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ct:Z

    return-void
.end method

.method public setAdCreativeClickListener(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq$kgy;)V
    .locals 1

    .line 134
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    if-eqz v0, :cond_0

    .line 135
    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->kgy(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq$kgy;)V

    :cond_0
    return-void
.end method

.method public setControllerStatusCallBack(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq$ahm;)V
    .locals 0

    .line 146
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->dg:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq$ahm;

    return-void
.end method

.method public setIsAutoPlay(Z)V
    .locals 6

    .line 891
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->uxe:Z

    if-eqz v0, :cond_0

    return-void

    .line 895
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ws()I

    move-result v0

    .line 896
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->uq()Lcom/bytedance/sdk/openadsdk/core/settings/nu;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ahm(I)I

    move-result v0

    const/4 v1, 0x0

    if-eqz p1, :cond_3

    const/4 v2, 0x4

    if-eq v0, v2, :cond_3

    .line 900
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->xh:Landroid/content/Context;

    invoke-static {v0}, Lcom/bytedance/sdk/component/utils/um;->ct(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 901
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->bmz()Z

    move-result v0

    if-nez v0, :cond_3

    :goto_0
    move p1, v1

    goto :goto_1

    .line 904
    :cond_1
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->xh:Landroid/content/Context;

    invoke-static {v0}, Lcom/bytedance/sdk/component/utils/um;->noq(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 905
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->bmz()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ikw()Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    .line 908
    :cond_2
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->xh:Landroid/content/Context;

    invoke-static {v0}, Lcom/bytedance/sdk/component/utils/um;->uq(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    .line 913
    :cond_3
    :goto_1
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->fpp:Z

    .line 914
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    if-eqz v0, :cond_4

    .line 915
    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->uq(Z)V

    .line 918
    :cond_4
    iget-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->fpp:Z

    if-nez p1, :cond_5

    .line 919
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->fi()V

    .line 920
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->yo:Landroid/widget/RelativeLayout;

    if-eqz p1, :cond_6

    .line 921
    invoke-static {p1, v1}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->kgy(Landroid/view/View;I)V

    .line 922
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-eqz p1, :cond_6

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->jw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;

    move-result-object p1

    if-eqz p1, :cond_6

    .line 923
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/sx/ahm;->ahm()Lcom/bytedance/sdk/openadsdk/sx/ahm;

    move-result-object v0

    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->jw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->ra()Ljava/lang/String;

    move-result-object v1

    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->jw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->rz()I

    move-result v2

    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->jw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->ahm()I

    move-result v3

    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->fi:Landroid/widget/ImageView;

    iget-object v5, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual/range {v0 .. v5}, Lcom/bytedance/sdk/openadsdk/sx/ahm;->kgy(Ljava/lang/String;IILandroid/widget/ImageView;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    goto :goto_2

    .line 927
    :cond_5
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->yo:Landroid/widget/RelativeLayout;

    const/16 v0, 0x8

    invoke-static {p1, v0}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->kgy(Landroid/view/View;I)V

    :cond_6
    :goto_2
    const/4 p1, 0x1

    .line 929
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->uxe:Z

    return-void
.end method

.method public setNeedNativeVideoPlayBtnVisible(Z)V
    .locals 0

    .line 981
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->nu:Z

    return-void
.end method

.method public setNeedSelfManagerVideo(Z)V
    .locals 0

    .line 984
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->vs:Z

    return-void
.end method

.method public setVideoAdClickListenerTTNativeAd(Lcom/bytedance/sdk/openadsdk/api/nativeAd/PAGNativeAd;)V
    .locals 1

    .line 383
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    if-eqz v0, :cond_0

    .line 384
    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->kgy(Lcom/bytedance/sdk/openadsdk/api/nativeAd/PAGNativeAd;)V

    :cond_0
    return-void
.end method

.method public setVideoAdInteractionListener(Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$rz;)V
    .locals 0

    .line 966
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->mw:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$rz;

    return-void
.end method

.method public setVideoAdLoadListener(Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$uq;)V
    .locals 1

    .line 459
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    if-eqz v0, :cond_0

    .line 460
    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$uq;)V

    :cond_0
    return-void
.end method

.method public setVideoCacheUrl(Ljava/lang/String;)V
    .locals 0

    .line 1088
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->gm:Ljava/lang/String;

    return-void
.end method

.method public setVideoPlayCallback(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ahm;)V
    .locals 1

    .line 140
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    if-eqz v0, :cond_0

    .line 141
    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->kgy(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ahm;)V

    :cond_0
    return-void
.end method

.method public setVisibility(I)V
    .locals 1

    .line 638
    invoke-super {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/ct/rz;->setVisibility(I)V

    const/4 v0, 0x4

    if-eq p1, v0, :cond_1

    const/16 v0, 0x8

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    return-void

    .line 640
    :cond_1
    :goto_0
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->lqi()V

    return-void
.end method

.method twf()Z
    .locals 3

    .line 1094
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->at:Ljava/lang/String;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->ahm(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x5

    :goto_0
    const/16 v1, 0x32

    const/4 v2, 0x0

    .line 1098
    invoke-static {p0, v1, v0, v2}, Lcom/bytedance/sdk/openadsdk/core/muf;->kgy(Landroid/view/View;IIZ)Z

    move-result v0

    return v0
.end method

.method protected uq()V
    .locals 1

    .line 994
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->kus()Z

    move-result v0

    if-nez v0, :cond_0

    .line 995
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->dg()V

    :cond_0
    return-void
.end method

.method public vs()V
    .locals 2

    .line 1121
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->getNativeVideoController()Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->getNativeVideoController()Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    move-result-object v0

    instance-of v0, v0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    if-eqz v0, :cond_0

    .line 1122
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->getNativeVideoController()Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    move-result-object v0

    .line 1123
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->gm()Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    move-result-object v1

    invoke-virtual {v0, v1, p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/ahm;Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method public xh()V
    .locals 3

    .line 1186
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-eqz v0, :cond_0

    .line 1187
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->wuj()Lcom/bytedance/sdk/openadsdk/core/model/uq;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1189
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/uq;->kgy()Lcom/bytedance/sdk/openadsdk/core/twf/uq;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1191
    iget-wide v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->wy:J

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/twf/uq;->ct(J)V

    :cond_0
    return-void
.end method

.method public yo()V
    .locals 1

    .line 975
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq;->mw:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$rz;

    if-eqz v0, :cond_0

    .line 976
    invoke-interface {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$rz;->i_()V

    :cond_0
    return-void
.end method
