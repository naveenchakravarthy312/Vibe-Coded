.class public Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;
.super Lcom/bytedance/sdk/openadsdk/core/gf/um;
.source "SourceFile"


# static fields
.field public static kgy:F = 100.0f


# instance fields
.field ahm:Lcom/bytedance/sdk/openadsdk/core/gf/twf;

.field private final ct:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

.field private noq:F

.field rz:Lcom/bytedance/sdk/openadsdk/core/gf/vs;

.field public uq:I

.field private yo:Lcom/bytedance/sdk/openadsdk/ay/kgy/kgy;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;Lcom/bytedance/sdk/openadsdk/AdSlot;Ljava/lang/String;)V
    .locals 8

    .line 64
    iget-object v1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->mw:Landroid/app/Activity;

    iget-object v2, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-boolean v5, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->tp:Z

    iget-boolean v0, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->yx:Z

    const/4 v7, 0x1

    xor-int/lit8 v6, v0, 0x1

    move-object v0, p0

    move-object v3, p2

    move-object v4, p3

    invoke-direct/range {v0 .. v6}, Lcom/bytedance/sdk/openadsdk/core/gf/um;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/AdSlot;Ljava/lang/String;ZZ)V

    .line 60
    iput v7, v0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->uq:I

    const/high16 p2, -0x40800000    # -1.0f

    .line 61
    iput p2, v0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->noq:F

    .line 65
    iput-object p1, v0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->ct:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    .line 66
    iget-object p2, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->mca:Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;

    invoke-virtual {p0, p2}, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->setVideoBusiness(Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;)V

    .line 67
    new-instance p2, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz$1;

    invoke-direct {p2, p0, p1}, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz$1;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;)V

    invoke-virtual {p0, p2}, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->setCallbackRequestListener(Lcom/bytedance/sdk/openadsdk/core/uxe$kgy;)V

    .line 83
    iget-object p2, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->gm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;

    if-eqz p2, :cond_0

    .line 84
    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->gm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;

    new-instance p2, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz$2;

    invoke-direct {p2, p0}, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz$2;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;)V

    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ahm(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy$kgy;)V

    :cond_0
    return-void
.end method

.method static synthetic ahm(Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;)Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->ct:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    return-object p0
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;)Lcom/bytedance/sdk/openadsdk/core/model/ioy;
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    return-object p0
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;Lcom/bytedance/sdk/component/adexpress/ahm/kus;)V
    .locals 0

    .line 54
    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->uq(Lcom/bytedance/sdk/component/adexpress/ahm/kus;)V

    return-void
.end method

.method private kus()V
    .locals 1

    .line 137
    new-instance v0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz$4;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz$4;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;)V

    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->setBackupListener(Lcom/bytedance/sdk/component/adexpress/ahm/rz;)V

    return-void
.end method

.method private rz(Lcom/bytedance/sdk/component/adexpress/ahm/kus;)V
    .locals 7

    .line 221
    :try_start_0
    instance-of v0, p1, Lcom/bytedance/sdk/openadsdk/core/at/noq/ahm;

    if-eqz v0, :cond_4

    .line 222
    check-cast p1, Lcom/bytedance/sdk/openadsdk/core/at/noq/ahm;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/at/noq/ahm;->fpp()Landroid/widget/FrameLayout;

    move-result-object v5

    if-eqz v5, :cond_4

    .line 226
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->ct:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->oyj:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    const/4 v0, 0x1

    const/4 v6, 0x0

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->ct:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->oyj:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->wl()Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 227
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->ct:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->oyj:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->wl()Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->ra()Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    move-result-object p1

    .line 228
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->ct:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v1, v1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->oyj:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    if-ne p1, v1, :cond_0

    move p1, v0

    goto :goto_0

    :cond_0
    move p1, v6

    .line 229
    :goto_0
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->ct:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v1, v1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->oyj:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->wl()Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->ay()Z

    move-result v1

    if-nez v1, :cond_3

    if-nez p1, :cond_1

    goto :goto_1

    :cond_1
    move v0, v6

    goto :goto_1

    :cond_2
    move p1, v6

    :cond_3
    :goto_1
    move v4, v0

    .line 231
    new-instance v0, Lcom/bytedance/sdk/openadsdk/ay/kgy/kgy;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->gf:Landroid/content/Context;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->ct:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget v3, v3, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->sm:I

    invoke-direct/range {v0 .. v5}, Lcom/bytedance/sdk/openadsdk/ay/kgy/kgy;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;IZLandroid/widget/FrameLayout;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->yo:Lcom/bytedance/sdk/openadsdk/ay/kgy/kgy;

    .line 232
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->ct:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v1, v1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->mca:Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/ay/kgy/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;)V

    .line 233
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->yo:Lcom/bytedance/sdk/openadsdk/ay/kgy/kgy;

    const/4 v1, 0x0

    invoke-virtual {v0, v6, v1}, Lcom/bytedance/sdk/openadsdk/ay/kgy/kgy;->kgy(ZLcom/bytedance/sdk/openadsdk/twf/yo;)V

    .line 234
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->yo:Lcom/bytedance/sdk/openadsdk/ay/kgy/kgy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/ay/kgy/kgy;->kgy()V

    .line 235
    const-string v0, "TTAD.FRExpressView"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "initPlayable success mute = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->ct:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-boolean v2, v2, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->tp:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ",isCurrentScene->"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ",isMute = "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/bytedance/sdk/component/utils/sx;->kgy(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_4
    return-void

    :catchall_0
    move-exception v0

    move-object p1, v0

    .line 239
    const-string v0, "UuAkgTOwaN6BSNtY"

    const/16 v1, 0xef

    const-string v2, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48erThU4CibF/J7wpdLxVnCB6ktTA=="

    const-string v3, "ffshmTG5fsaSTvJFnAOlO0jYJJAU"

    invoke-static {p1, v2, v3, v0, v1}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 240
    filled-new-array {p1}, [Ljava/lang/Object;

    return-void
.end method

.method private uq(Lcom/bytedance/sdk/component/adexpress/ahm/kus;)V
    .locals 10

    if-nez p1, :cond_0

    goto/16 :goto_0

    .line 314
    :cond_0
    invoke-virtual {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/kus;->yo()D

    move-result-wide v0

    .line 315
    invoke-virtual {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/kus;->fi()D

    move-result-wide v2

    .line 316
    invoke-virtual {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/kus;->gf()D

    move-result-wide v4

    .line 317
    invoke-virtual {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/kus;->ra()D

    move-result-wide v6

    .line 319
    iget-object v8, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->gf:Landroid/content/Context;

    double-to-float v0, v0

    invoke-static {v8, v0}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->ahm(Landroid/content/Context;F)I

    move-result v0

    .line 320
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->gf:Landroid/content/Context;

    double-to-float v2, v2

    invoke-static {v1, v2}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->ahm(Landroid/content/Context;F)I

    move-result v1

    .line 321
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->gf:Landroid/content/Context;

    double-to-float v3, v4

    invoke-static {v2, v3}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->ahm(Landroid/content/Context;F)I

    move-result v2

    .line 322
    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->gf:Landroid/content/Context;

    double-to-float v8, v6

    invoke-static {v3, v8}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->ahm(Landroid/content/Context;F)I

    move-result v3

    const-wide/16 v8, 0x0

    cmpl-double v6, v6, v8

    if-eqz v6, :cond_1

    cmpl-double v4, v4, v8

    if-nez v4, :cond_2

    .line 325
    :cond_1
    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->uf:Lcom/bytedance/sdk/component/adexpress/ahm/uq;

    invoke-interface {v4}, Lcom/bytedance/sdk/component/adexpress/ahm/uq;->rz()I

    move-result v4

    const/4 v5, 0x7

    if-eq v4, v5, :cond_2

    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->uf:Lcom/bytedance/sdk/component/adexpress/ahm/uq;

    .line 326
    invoke-interface {v4}, Lcom/bytedance/sdk/component/adexpress/ahm/uq;->rz()I

    move-result v4

    const/16 v5, 0xa

    if-eq v4, v5, :cond_2

    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->uf:Lcom/bytedance/sdk/component/adexpress/ahm/uq;

    instance-of v4, v4, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;

    if-nez v4, :cond_2

    goto :goto_0

    .line 329
    :cond_2
    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->uf:Lcom/bytedance/sdk/component/adexpress/ahm/uq;

    instance-of v4, v4, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;

    if-eqz v4, :cond_5

    instance-of v4, p1, Lcom/bytedance/sdk/openadsdk/core/at/noq/ahm;

    if-eqz v4, :cond_5

    .line 330
    check-cast p1, Lcom/bytedance/sdk/openadsdk/core/at/noq/ahm;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/at/noq/ahm;->um()Landroid/widget/FrameLayout;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 332
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->twf:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 333
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->twf:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->twf:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 335
    :cond_3
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v1, 0x11

    .line 336
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 337
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->twf:Landroid/widget/FrameLayout;

    invoke-virtual {p1, v1, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_4
    :goto_0
    return-void

    .line 340
    :cond_5
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->twf:Landroid/widget/FrameLayout;

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout$LayoutParams;

    if-nez p1, :cond_6

    .line 342
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p1, v2, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 344
    :cond_6
    iput v2, p1, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 345
    iput v3, p1, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 346
    iput v1, p1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 347
    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 349
    iget v0, p1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout$LayoutParams;->setMarginStart(I)V

    .line 350
    iget v0, p1, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout$LayoutParams;->setMarginEnd(I)V

    .line 352
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->twf:Landroid/widget/FrameLayout;

    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method


# virtual methods
.method public ahm()V
    .locals 1

    .line 390
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/twf;

    if-eqz v0, :cond_0

    .line 391
    invoke-interface {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/twf;->ahm()V

    :cond_0
    return-void
.end method

.method public ahm(I)V
    .locals 1

    .line 479
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/twf;

    if-eqz v0, :cond_0

    .line 480
    invoke-interface {v0, p1}, Lcom/bytedance/sdk/openadsdk/core/gf/twf;->ahm(I)V

    :cond_0
    return-void
.end method

.method public ahm(Lorg/json/JSONObject;)Z
    .locals 0

    .line 377
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->ct:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;)Z

    move-result p1

    return p1
.end method

.method public at()V
    .locals 2

    .line 209
    invoke-super {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at()V

    .line 210
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->yo:Lcom/bytedance/sdk/openadsdk/ay/kgy/kgy;

    if-eqz v0, :cond_1

    .line 211
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->ct:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->oyj:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->ct:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->oyj:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->wl()Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 212
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->yo:Lcom/bytedance/sdk/openadsdk/ay/kgy/kgy;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/ay/kgy/kgy;->kgy(Z)V

    .line 214
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->yo:Lcom/bytedance/sdk/openadsdk/ay/kgy/kgy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/ay/kgy/kgy;->rz()V

    :cond_1
    return-void
.end method

.method public ct()I
    .locals 1

    .line 429
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/twf;

    if-eqz v0, :cond_0

    .line 430
    invoke-interface {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/twf;->ct()I

    move-result v0

    .line 431
    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->yo(I)V

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 5

    const-string v0, "Pangle|SafeDK: Execution> Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z"

    invoke-static {v0}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;)I

    const-string v0, "com.bytedance.sdk"

    invoke-static {v0, p0, p1}, Lcom/safedk/android/analytics/brandsafety/DetectTouchUtils;->viewOnTouch(Ljava/lang/String;Landroid/view/View;Landroid/view/MotionEvent;)V

    invoke-virtual/range {p0 .. p1}, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->safedk_rz_dispatchTouchEvent_de79082799efdce9231dc917ca119be2(Landroid/view/MotionEvent;)Z

    move-result v2

    return v2
.end method

.method protected fi()V
    .locals 4

    .line 129
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->gf:Landroid/content/Context;

    instance-of v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/TTBaseVideoActivity;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->gf:Landroid/content/Context;

    check-cast v0, Lcom/bytedance/sdk/openadsdk/activity/single/TTBaseVideoActivity;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/TTBaseVideoActivity;->mw()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 130
    new-instance v0, Lcom/bytedance/sdk/openadsdk/uq/sx;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->ra:Ljava/lang/String;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    const/16 v3, 0x13

    invoke-direct {v0, v3, v1, v2}, Lcom/bytedance/sdk/openadsdk/uq/sx;-><init>(ILjava/lang/String;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->xh:Lcom/bytedance/sdk/openadsdk/uq/uq/ct;

    return-void

    .line 132
    :cond_0
    invoke-super {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->fi()V

    return-void
.end method

.method public getBackupContainerBackgroundView()Landroid/view/View;
    .locals 1

    .line 471
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->lqi()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 472
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->rz:Lcom/bytedance/sdk/openadsdk/core/gf/vs;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/vs;->getBackupContainerBackgroundView()Landroid/view/View;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getVideoFrameLayout()Landroid/widget/FrameLayout;
    .locals 1

    .line 464
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->lqi()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 465
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->rz:Lcom/bytedance/sdk/openadsdk/core/gf/vs;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/vs;->getVideoContainer()Landroid/widget/FrameLayout;

    move-result-object v0

    return-object v0

    .line 467
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->twf:Landroid/widget/FrameLayout;

    return-object v0
.end method

.method protected gf()Z
    .locals 1

    .line 178
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->ct:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->oyj:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->ct:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->oyj:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->wl()Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->fpz()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 179
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->ct:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-boolean v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->lb:Z

    return v0

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method public kgy()V
    .locals 1

    .line 383
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/twf;

    if-eqz v0, :cond_0

    .line 384
    invoke-interface {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/twf;->kgy()V

    :cond_0
    return-void
.end method

.method public kgy(I)V
    .locals 1

    .line 398
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/twf;

    if-eqz v0, :cond_0

    .line 399
    invoke-interface {v0, p1}, Lcom/bytedance/sdk/openadsdk/core/gf/twf;->kgy(I)V

    :cond_0
    return-void
.end method

.method public kgy(ILcom/bytedance/sdk/component/adexpress/ahm/kus;)V
    .locals 1

    .line 446
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/twf;

    if-eqz v0, :cond_0

    .line 447
    invoke-interface {v0, p1, p2}, Lcom/bytedance/sdk/openadsdk/core/gf/twf;->kgy(ILcom/bytedance/sdk/component/adexpress/ahm/kus;)V

    :cond_0
    return-void
.end method

.method public kgy(ILjava/lang/String;)V
    .locals 1

    .line 486
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/twf;

    if-eqz v0, :cond_0

    .line 487
    invoke-interface {v0, p1, p2}, Lcom/bytedance/sdk/openadsdk/core/gf/twf;->kgy(ILjava/lang/String;)V

    :cond_0
    return-void
.end method

.method public kgy(JJ)V
    .locals 1

    .line 501
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->uf:Lcom/bytedance/sdk/component/adexpress/ahm/uq;

    instance-of v0, v0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;

    if-eqz v0, :cond_0

    .line 502
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->uf:Lcom/bytedance/sdk/component/adexpress/ahm/uq;

    check-cast v0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->kgy(JJ)V

    :cond_0
    return-void
.end method

.method public kgy(Landroid/view/View;ILcom/bytedance/sdk/component/adexpress/rz;)V
    .locals 1

    const/4 v0, -0x1

    if-eq p2, v0, :cond_0

    if-eqz p3, :cond_0

    const/4 v0, 0x3

    if-ne p2, v0, :cond_0

    .line 456
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->noq()V

    return-void

    .line 460
    :cond_0
    invoke-super {p0, p1, p2, p3}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->kgy(Landroid/view/View;ILcom/bytedance/sdk/component/adexpress/rz;)V

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/component/adexpress/ahm/kus;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    .line 272
    :cond_0
    new-instance v0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz$5;

    invoke-direct {v0, p0, p1}, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz$5;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;Lcom/bytedance/sdk/component/adexpress/ahm/kus;)V

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/utils/mw;->kgy(Ljava/lang/Runnable;)V

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/component/adexpress/ahm/uq;Lcom/bytedance/sdk/component/adexpress/ahm/kus;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bytedance/sdk/component/adexpress/ahm/uq<",
            "+",
            "Landroid/view/View;",
            ">;",
            "Lcom/bytedance/sdk/component/adexpress/ahm/kus;",
            ")V"
        }
    .end annotation

    .line 154
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->uf:Lcom/bytedance/sdk/component/adexpress/ahm/uq;

    .line 155
    instance-of v0, p1, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->jpc()Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 156
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->jpc()Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/bytedance/sdk/openadsdk/core/uxe;->kgy(Lcom/bytedance/sdk/openadsdk/core/gf/twf;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    :cond_0
    if-eqz p2, :cond_2

    .line 158
    invoke-virtual {p2}, Lcom/bytedance/sdk/component/adexpress/ahm/kus;->uq()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 160
    invoke-virtual {p0, p2}, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->kgy(Lcom/bytedance/sdk/component/adexpress/ahm/kus;)V

    .line 161
    invoke-interface {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/uq;->rz()I

    move-result v0

    iput v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->uq:I

    .line 163
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->uf:Lcom/bytedance/sdk/component/adexpress/ahm/uq;

    instance-of v0, v0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->rz(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 164
    invoke-direct {p0, p2}, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->rz(Lcom/bytedance/sdk/component/adexpress/ahm/kus;)V

    .line 166
    :cond_1
    instance-of v0, p1, Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy/noq;

    if-eqz v0, :cond_2

    .line 168
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->ct:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->gm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ct(Z)V

    .line 172
    :cond_2
    invoke-super {p0, p1, p2}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->kgy(Lcom/bytedance/sdk/component/adexpress/ahm/uq;Lcom/bytedance/sdk/component/adexpress/ahm/kus;)V

    return-void
.end method

.method public kgy(Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 1

    .line 282
    invoke-super {p0, p1, p2}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->kgy(Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 283
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/twf;

    if-eqz v0, :cond_0

    .line 284
    invoke-interface {v0, p1, p2}, Lcom/bytedance/sdk/openadsdk/core/gf/twf;->kgy(Ljava/lang/String;Lorg/json/JSONObject;)V

    :cond_0
    return-void
.end method

.method public kgy(ZLjava/lang/String;)V
    .locals 1

    .line 360
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/twf;

    if-eqz v0, :cond_0

    .line 361
    invoke-interface {v0, p1, p2}, Lcom/bytedance/sdk/openadsdk/core/gf/twf;->kgy(ZLjava/lang/String;)V

    .line 363
    :cond_0
    invoke-virtual {p0, p1}, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->setSoundMute(Z)V

    return-void
.end method

.method public kgy(Lorg/json/JSONObject;)Z
    .locals 2

    .line 368
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setPlaybackSpeed,params:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 369
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/twf;

    if-eqz v0, :cond_0

    .line 370
    invoke-interface {v0, p1}, Lcom/bytedance/sdk/openadsdk/core/gf/twf;->kgy(Lorg/json/JSONObject;)Z

    move-result p1

    return p1

    .line 372
    :cond_0
    invoke-super {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->kgy(Lorg/json/JSONObject;)Z

    move-result p1

    return p1
.end method

.method public noq()V
    .locals 1

    .line 439
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/twf;

    if-eqz v0, :cond_0

    .line 440
    invoke-interface {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/twf;->noq()V

    :cond_0
    return-void
.end method

.method public nu()V
    .locals 2

    .line 200
    invoke-super {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->nu()V

    .line 201
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->yo:Lcom/bytedance/sdk/openadsdk/ay/kgy/kgy;

    if-eqz v0, :cond_1

    .line 202
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->ct:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->oyj:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->ct:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->oyj:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->wl()Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 203
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->yo:Lcom/bytedance/sdk/openadsdk/ay/kgy/kgy;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->ct:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v1, v1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->oyj:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->wl()Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->ay()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/ay/kgy/kgy;->kgy(Z)V

    .line 205
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->yo:Lcom/bytedance/sdk/openadsdk/ay/kgy/kgy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/ay/kgy/kgy;->ahm()V

    :cond_1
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

    invoke-virtual {p0, v0, v0}, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->setMeasuredDimension(II)V

    return-void

    :cond_0
    invoke-super {p0, p1, p2}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->onMeasure(II)V

    const-string v0, "com.bytedance.sdk"

    invoke-static {v0, p0, p1, p2}, Lcom/safedk/android/analytics/brandsafety/creatives/CreativeInfoManager;->viewOnMeasure(Ljava/lang/String;Landroid/view/View;II)V

    return-void
.end method

.method protected ra()Z
    .locals 1

    .line 187
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->ct:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->oyj:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->ct:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->oyj:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->wl()Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->fpz()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method public rz()J
    .locals 2

    .line 405
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/twf;

    if-eqz v0, :cond_0

    .line 406
    invoke-interface {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/twf;->rz()J

    move-result-wide v0

    return-wide v0

    :cond_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method protected rz(I)Lcom/bytedance/sdk/openadsdk/fpz/ahm/ct$kgy;
    .locals 1

    .line 493
    invoke-super {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->rz(I)Lcom/bytedance/sdk/openadsdk/fpz/ahm/ct$kgy;

    move-result-object p1

    .line 494
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->ct:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-boolean v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->yx:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->ct:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->oyj:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    if-eqz v0, :cond_0

    .line 495
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->ct:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->oyj:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    iget v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->nu:I

    iput v0, p1, Lcom/bytedance/sdk/openadsdk/fpz/ahm/ct$kgy;->ahm:I

    :cond_0
    return-object p1
.end method

.method public safedk_rz_dispatchTouchEvent_de79082799efdce9231dc917ca119be2(Landroid/view/MotionEvent;)Z
    .locals 4
    .param p1, "p0"    # Landroid/view/MotionEvent;

    .line 290
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->ct:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->muf:Lcom/bytedance/sdk/openadsdk/component/reward/view/nu;

    if-eqz v0, :cond_2

    .line 291
    iget-object v1, v0, Lcom/bytedance/sdk/openadsdk/component/reward/view/nu;->dg:Lcom/bytedance/sdk/openadsdk/core/model/sx;

    if-eqz v1, :cond_2

    .line 292
    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/view/nu;->dg:Lcom/bytedance/sdk/openadsdk/core/model/sx;

    .line 293
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ra()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 294
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    if-eqz v1, :cond_0

    const/4 v2, 0x1

    if-eq v1, v2, :cond_1

    goto :goto_0

    .line 297
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    iput v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->noq:F

    .line 299
    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    .line 300
    iget v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->noq:F

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->gf:Landroid/content/Context;

    invoke-static {v2, v1, v3}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->kgy(FFLandroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v1, 0x5

    .line 301
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ahm(I)V

    .line 307
    :cond_2
    :goto_0
    invoke-super {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public setExpressVideoListenerProxy(Lcom/bytedance/sdk/openadsdk/core/gf/twf;)V
    .locals 0

    .line 265
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/twf;

    return-void
.end method

.method public setSoundMute(Z)V
    .locals 1

    .line 192
    invoke-super {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->setSoundMute(Z)V

    .line 193
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->yo:Lcom/bytedance/sdk/openadsdk/ay/kgy/kgy;

    if-eqz v0, :cond_0

    .line 194
    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/ay/kgy/kgy;->kgy(Z)V

    :cond_0
    return-void
.end method

.method public twf()V
    .locals 5

    .line 248
    :try_start_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->yo:Lcom/bytedance/sdk/openadsdk/ay/kgy/kgy;

    if-eqz v0, :cond_0

    .line 249
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/ay/kgy/kgy;->uq()V

    .line 251
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->ct:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->gm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;

    if-eqz v0, :cond_1

    .line 252
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->ct:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->gm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ahm(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy$kgy;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 254
    const-string v1, "X+s+gRGzcA=="

    const/16 v2, 0xfe

    const-string v3, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48erThU4CibF/J7wpdLxVnCB6ktTA=="

    const-string v4, "ffshmTG5fsaSTvJFnAOlO0jYJJAU"

    invoke-static {v0, v3, v4, v1, v2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 255
    filled-new-array {v0}, [Ljava/lang/Object;

    .line 257
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->jpc()Z

    move-result v0

    if-nez v0, :cond_2

    .line 258
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->getExpressInteractionListener()Lcom/bytedance/sdk/openadsdk/api/PAGExpressAdWrapperListener;

    move-result-object v0

    instance-of v0, v0, Lcom/bytedance/sdk/openadsdk/api/reward/PAGRewardFullExpressAdListenerProxy;

    if-eqz v0, :cond_2

    .line 259
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->getExpressInteractionListener()Lcom/bytedance/sdk/openadsdk/api/PAGExpressAdWrapperListener;

    move-result-object v0

    check-cast v0, Lcom/bytedance/sdk/openadsdk/api/reward/PAGRewardFullExpressAdListenerProxy;

    invoke-virtual {v0, p0}, Lcom/bytedance/sdk/openadsdk/api/reward/PAGRewardFullExpressAdListenerProxy;->triggerUnfinishedFail(Landroid/view/View;)V

    .line 261
    :cond_2
    invoke-super {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->twf()V

    return-void
.end method

.method public uq()J
    .locals 2

    .line 413
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/twf;

    if-eqz v0, :cond_0

    .line 414
    invoke-interface {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/twf;->uq()J

    move-result-wide v0

    return-wide v0

    :cond_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method protected yo()V
    .locals 3

    const/4 v0, 0x1

    .line 106
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->vs:Z

    .line 107
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->gf:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->twf:Landroid/widget/FrameLayout;

    .line 108
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/at/noq;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/at/noq;->ahm(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 109
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->twf:Landroid/widget/FrameLayout;

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v1}, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 111
    :cond_0
    invoke-super {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->yo()V

    .line 112
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->getWebView()Lcom/bytedance/sdk/component/ra/fi;

    move-result-object v0

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    .line 114
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/ra/fi;->setBackgroundColor(I)V

    .line 116
    :cond_1
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->kus()V

    .line 118
    new-instance v0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz$3;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz$3;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;)V

    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->setVideoFrameChangeListener(Lcom/bytedance/sdk/openadsdk/twf/fi;)V

    return-void
.end method
