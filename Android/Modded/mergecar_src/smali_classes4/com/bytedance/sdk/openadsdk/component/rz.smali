.class public Lcom/bytedance/sdk/openadsdk/component/rz;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/sdk/openadsdk/component/rz$ahm;,
        Lcom/bytedance/sdk/openadsdk/component/rz$kgy;
    }
.end annotation


# instance fields
.field protected final ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

.field protected final at:Lcom/bytedance/sdk/openadsdk/component/fi/kgy;

.field private ay:F

.field protected final ct:Lcom/bytedance/sdk/openadsdk/component/kgy;

.field private dg:Lcom/bytedance/sdk/openadsdk/core/ct/fi;

.field protected fi:Landroid/widget/FrameLayout;

.field private fpp:Lcom/bytedance/sdk/openadsdk/core/ct/fi;

.field private fpz:Lcom/bytedance/sdk/openadsdk/core/ct/fi;

.field private ft:Lcom/bytedance/sdk/openadsdk/core/widget/xh;

.field protected gf:Landroid/view/View;

.field private gm:F

.field private final ioy:Lcom/bytedance/sdk/openadsdk/component/gf/yo;

.field private jpc:Lcom/bytedance/sdk/openadsdk/core/ct/uq;

.field protected final kgy:Landroid/app/Activity;

.field private kus:Landroid/widget/ImageView;

.field private lqi:Lcom/bytedance/sdk/openadsdk/component/fi/rz;

.field protected final noq:I

.field protected nu:Lcom/bytedance/sdk/openadsdk/core/ct/fi;

.field protected ra:Lcom/bytedance/sdk/openadsdk/core/ct/uq;

.field protected final rz:Z

.field private sx:Lcom/bytedance/sdk/openadsdk/core/ct/fi;

.field private twf:Landroid/widget/RelativeLayout;

.field private um:Lcom/bytedance/sdk/openadsdk/core/widget/um;

.field protected final uq:Landroid/widget/FrameLayout;

.field private vs:Lcom/bytedance/sdk/openadsdk/core/widget/PAGLogoView;

.field private wy:Landroid/view/View;

.field private xh:Landroid/widget/ImageView;

.field protected yo:I


# direct methods
.method public constructor <init>(Landroid/app/Activity;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Landroid/widget/FrameLayout;Lcom/bytedance/sdk/openadsdk/component/kgy;IZLcom/bytedance/sdk/openadsdk/component/fi/kgy;)V
    .locals 1

    .line 101
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 85
    new-instance v0, Lcom/bytedance/sdk/openadsdk/component/gf/yo;

    invoke-direct {v0}, Lcom/bytedance/sdk/openadsdk/component/gf/yo;-><init>()V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->ioy:Lcom/bytedance/sdk/openadsdk/component/gf/yo;

    .line 102
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->kgy:Landroid/app/Activity;

    .line 103
    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 104
    iput-object p3, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->uq:Landroid/widget/FrameLayout;

    .line 105
    iput p5, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->yo:I

    .line 106
    iput-boolean p6, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->rz:Z

    .line 107
    iput-object p4, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->ct:Lcom/bytedance/sdk/openadsdk/component/kgy;

    .line 108
    invoke-virtual {p2}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ws()I

    move-result p1

    iput p1, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->noq:I

    .line 109
    iput-object p7, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->at:Lcom/bytedance/sdk/openadsdk/component/fi/kgy;

    return-void
.end method

.method private ahm(I)V
    .locals 1

    .line 286
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->fi:Landroid/widget/FrameLayout;

    invoke-static {v0, p1}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->kgy(Landroid/view/View;I)V

    return-void
.end method

.method private gf()V
    .locals 7

    .line 290
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->fpp:Lcom/bytedance/sdk/openadsdk/core/ct/fi;

    const/16 v1, 0x8

    if-eqz v0, :cond_2

    .line 291
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->yv()Lcom/bytedance/sdk/openadsdk/core/model/noq;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->yv()Lcom/bytedance/sdk/openadsdk/core/model/noq;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/noq;->ahm()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 292
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->fpp:Lcom/bytedance/sdk/openadsdk/core/ct/fi;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->yv()Lcom/bytedance/sdk/openadsdk/core/model/noq;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/core/model/noq;->ahm()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/bytedance/sdk/openadsdk/core/ct/fi;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 293
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->kt()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 294
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->fpp:Lcom/bytedance/sdk/openadsdk/core/ct/fi;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->kt()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/bytedance/sdk/openadsdk/core/ct/fi;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 296
    :cond_1
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->fpp:Lcom/bytedance/sdk/openadsdk/core/ct/fi;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/ct/fi;->setVisibility(I)V

    .line 299
    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->sx:Lcom/bytedance/sdk/openadsdk/core/ct/fi;

    if-eqz v0, :cond_4

    .line 300
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ti()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 301
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->sx:Lcom/bytedance/sdk/openadsdk/core/ct/fi;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ti()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/ct/fi;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 303
    :cond_3
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->sx:Lcom/bytedance/sdk/openadsdk/core/ct/fi;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/ct/fi;->setVisibility(I)V

    .line 306
    :cond_4
    :goto_1
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->um:Lcom/bytedance/sdk/openadsdk/core/widget/um;

    if-eqz v0, :cond_5

    .line 307
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->pm()Lcom/bytedance/sdk/openadsdk/core/model/um;

    move-result-object v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->pm()Lcom/bytedance/sdk/openadsdk/core/model/um;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/um;->kgy()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_5

    .line 308
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/sx/ahm;->ahm()Lcom/bytedance/sdk/openadsdk/sx/ahm;

    move-result-object v1

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->pm()Lcom/bytedance/sdk/openadsdk/core/model/um;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/um;->kgy()Ljava/lang/String;

    move-result-object v2

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->pm()Lcom/bytedance/sdk/openadsdk/core/model/um;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/um;->ahm()I

    move-result v3

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->pm()Lcom/bytedance/sdk/openadsdk/core/model/um;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/um;->rz()I

    move-result v4

    iget-object v5, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->um:Lcom/bytedance/sdk/openadsdk/core/widget/um;

    iget-object v6, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual/range {v1 .. v6}, Lcom/bytedance/sdk/openadsdk/sx/ahm;->kgy(Ljava/lang/String;IILandroid/widget/ImageView;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    .line 311
    :cond_5
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->ct:Lcom/bytedance/sdk/openadsdk/component/kgy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/kgy;->uq()V

    return-void
.end method

.method private kgy()V
    .locals 8

    .line 225
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->ioy:Lcom/bytedance/sdk/openadsdk/component/gf/yo;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/gf/yo;->kgy()V

    .line 227
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->dg:Lcom/bytedance/sdk/openadsdk/core/ct/fi;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->em()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/ct/fi;->setText(Ljava/lang/CharSequence;)V

    .line 228
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->bmz()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 229
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/component/rz;->gf()V

    return-void

    .line 232
    :cond_0
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->rz:Z

    const/4 v1, 0x0

    const/16 v2, 0x8

    if-eqz v0, :cond_2

    .line 233
    invoke-direct {p0, v1}, Lcom/bytedance/sdk/openadsdk/component/rz;->ahm(I)V

    .line 234
    invoke-virtual {p0, v2}, Lcom/bytedance/sdk/openadsdk/component/rz;->kgy(I)V

    .line 235
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->fi:Landroid/widget/FrameLayout;

    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/component/rz;->kgy(Landroid/widget/FrameLayout;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 236
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->ct:Lcom/bytedance/sdk/openadsdk/component/kgy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/kgy;->uq()V

    goto :goto_0

    .line 238
    :cond_1
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->ct:Lcom/bytedance/sdk/openadsdk/component/kgy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/kgy;->ct()V

    .line 241
    :goto_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    new-instance v3, Lcom/bytedance/sdk/openadsdk/component/rz$kgy;

    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->kgy:Landroid/app/Activity;

    invoke-direct {v3, v4, p0}, Lcom/bytedance/sdk/openadsdk/component/rz$kgy;-><init>(Landroid/app/Activity;Lcom/bytedance/sdk/openadsdk/component/rz;)V

    const/16 v4, 0x19

    invoke-static {v0, v3, v4}, Lcom/bytedance/sdk/openadsdk/component/noq;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/component/noq$rz;I)V

    goto :goto_1

    .line 243
    :cond_2
    invoke-direct {p0, v2}, Lcom/bytedance/sdk/openadsdk/component/rz;->ahm(I)V

    .line 244
    invoke-virtual {p0, v1}, Lcom/bytedance/sdk/openadsdk/component/rz;->kgy(I)V

    .line 245
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/component/rz;->ra()V

    .line 246
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->ct:Lcom/bytedance/sdk/openadsdk/component/kgy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/kgy;->uq()V

    .line 250
    :goto_1
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->fpz:Lcom/bytedance/sdk/openadsdk/core/ct/fi;

    const/4 v3, 0x1

    if-eqz v0, :cond_4

    .line 251
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->kt()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 252
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->fpz:Lcom/bytedance/sdk/openadsdk/core/ct/fi;

    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v4}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->kt()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/bytedance/sdk/openadsdk/core/ct/fi;->setText(Ljava/lang/CharSequence;)V

    :goto_2
    move v0, v3

    goto :goto_3

    .line 254
    :cond_3
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->yv()Lcom/bytedance/sdk/openadsdk/core/model/noq;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 255
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->fpz:Lcom/bytedance/sdk/openadsdk/core/ct/fi;

    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v4}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->yv()Lcom/bytedance/sdk/openadsdk/core/model/noq;

    move-result-object v4

    invoke-virtual {v4}, Lcom/bytedance/sdk/openadsdk/core/model/noq;->ahm()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/bytedance/sdk/openadsdk/core/ct/fi;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2

    :cond_4
    move v0, v1

    .line 260
    :goto_3
    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->jpc:Lcom/bytedance/sdk/openadsdk/core/ct/uq;

    if-eqz v4, :cond_5

    .line 261
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/sx/ahm;->ahm()Lcom/bytedance/sdk/openadsdk/sx/ahm;

    move-result-object v4

    iget-object v5, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v5}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->pm()Lcom/bytedance/sdk/openadsdk/core/model/um;

    move-result-object v5

    iget-object v6, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->jpc:Lcom/bytedance/sdk/openadsdk/core/ct/uq;

    iget-object v7, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v4, v5, v6, v7}, Lcom/bytedance/sdk/openadsdk/sx/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/um;Landroid/widget/ImageView;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    .line 264
    :cond_5
    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->ft:Lcom/bytedance/sdk/openadsdk/core/widget/xh;

    if-eqz v4, :cond_7

    const/4 v5, 0x0

    .line 265
    iget-object v6, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v5, v4, v6}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->kgy(Landroid/widget/TextView;Lcom/bytedance/sdk/openadsdk/core/widget/xh;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    .line 266
    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v4}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->yv()Lcom/bytedance/sdk/openadsdk/core/model/noq;

    move-result-object v4

    if-eqz v4, :cond_6

    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v4}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->yv()Lcom/bytedance/sdk/openadsdk/core/model/noq;

    move-result-object v4

    invoke-virtual {v4}, Lcom/bytedance/sdk/openadsdk/core/model/noq;->uq()D

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmpg-double v4, v4, v6

    if-gez v4, :cond_8

    .line 267
    :cond_6
    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->ft:Lcom/bytedance/sdk/openadsdk/core/widget/xh;

    invoke-virtual {v3, v2}, Lcom/bytedance/sdk/openadsdk/core/widget/xh;->setVisibility(I)V

    :cond_7
    move v3, v0

    .line 272
    :cond_8
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->wy:Landroid/view/View;

    if-eqz v0, :cond_a

    if-eqz v3, :cond_9

    goto :goto_4

    :cond_9
    move v1, v2

    .line 273
    :goto_4
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_a
    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/component/rz;Ljava/lang/Object;)V
    .locals 0

    .line 60
    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/component/rz;->kgy(Ljava/lang/Object;)V

    return-void
.end method

.method private kgy(Ljava/lang/Object;)V
    .locals 4

    .line 337
    :try_start_0
    instance-of v0, p1, Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    .line 338
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->kgy()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    check-cast p1, Landroid/graphics/Bitmap;

    invoke-direct {v0, v1, p1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    .line 339
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->xh:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception p1

    .line 341
    const-string v0, "WecjkSG9asynWNhIghWJJVrpKA=="

    const/16 v1, 0x155

    const-string v2, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48erThU4CibFw=="

    const-string v3, "ev49uhO5Z+aEZNZJhQelBVrgLJIGrg=="

    invoke-static {p1, v2, v3, v0, v1}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 342
    const-string p1, "open_ad"

    const-string v0, "bindBackGroundImage error"

    filled-new-array {p1, v0}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "AppOpenAdNativeManager"

    invoke-static {v0, p1}, Lcom/bytedance/sdk/component/utils/sx;->rz(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private ra()V
    .locals 8

    .line 318
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->be()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/sdk/openadsdk/core/model/um;

    .line 319
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/um;->yo()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/um;->kgy()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/bytedance/sdk/component/utils/ct;->kgy(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/um;->yo()Ljava/lang/String;

    move-result-object v1

    .line 320
    :goto_0
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "../"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, ".."

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_2

    .line 324
    :cond_1
    invoke-static {v1}, Lcom/bytedance/sdk/openadsdk/component/yo/kgy;->kgy(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 326
    invoke-virtual {v1}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    :goto_1
    move-object v6, v1

    .line 328
    new-instance v2, Lcom/bytedance/sdk/openadsdk/sx/kgy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/um;->kgy()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/um;->yo()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v1, v3}, Lcom/bytedance/sdk/openadsdk/sx/kgy;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 329
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/um;->ahm()I

    move-result v3

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/um;->rz()I

    move-result v4

    new-instance v5, Lcom/bytedance/sdk/openadsdk/component/rz$ahm;

    invoke-direct {v5, p0}, Lcom/bytedance/sdk/openadsdk/component/rz$ahm;-><init>(Lcom/bytedance/sdk/openadsdk/component/rz;)V

    const/16 v7, 0x19

    invoke-static/range {v2 .. v7}, Lcom/bytedance/sdk/openadsdk/utils/um;->kgy(Lcom/bytedance/sdk/openadsdk/sx/kgy;IILcom/bytedance/sdk/openadsdk/utils/um$kgy;Ljava/lang/String;I)V

    :cond_3
    :goto_2
    return-void
.end method


# virtual methods
.method public ahm()V
    .locals 3

    .line 151
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->vs:Lcom/bytedance/sdk/openadsdk/core/widget/PAGLogoView;

    new-instance v1, Lcom/bytedance/sdk/openadsdk/component/rz$1;

    invoke-direct {v1, p0}, Lcom/bytedance/sdk/openadsdk/component/rz$1;-><init>(Lcom/bytedance/sdk/openadsdk/component/rz;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/widget/PAGLogoView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 165
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/rz;->yo()V

    .line 169
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->kgy:Landroid/app/Activity;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->at:Lcom/bytedance/sdk/openadsdk/component/fi/kgy;

    invoke-static {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/component/kgy/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Landroid/app/Activity;Lcom/bytedance/sdk/openadsdk/component/fi/kgy;)Lcom/bytedance/sdk/openadsdk/component/kgy/kgy;

    move-result-object v0

    .line 171
    new-instance v1, Lcom/bytedance/sdk/openadsdk/component/rz$2;

    invoke-direct {v1, p0}, Lcom/bytedance/sdk/openadsdk/component/rz$2;-><init>(Lcom/bytedance/sdk/openadsdk/component/rz;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/component/kgy/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/core/ahm/ahm$kgy;)V

    .line 177
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->lqi:Lcom/bytedance/sdk/openadsdk/component/fi/rz;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/component/kgy/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/core/ahm/kgy$kgy;)V

    .line 179
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->pft()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    .line 180
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->twf:Landroid/widget/RelativeLayout;

    invoke-virtual {v1, v0}, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 181
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->twf:Landroid/widget/RelativeLayout;

    invoke-virtual {v1, v0}, Landroid/widget/RelativeLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 184
    :cond_0
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->dg:Lcom/bytedance/sdk/openadsdk/core/ct/fi;

    invoke-virtual {v1, v0}, Lcom/bytedance/sdk/openadsdk/core/ct/fi;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 185
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->dg:Lcom/bytedance/sdk/openadsdk/core/ct/fi;

    invoke-virtual {v1, v0}, Lcom/bytedance/sdk/openadsdk/core/ct/fi;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method public ct()I
    .locals 1

    const/4 v0, -0x1

    return v0
.end method

.method public fi()Lcom/bytedance/sdk/openadsdk/component/fi/rz;
    .locals 1

    .line 440
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->lqi:Lcom/bytedance/sdk/openadsdk/component/fi/rz;

    return-object v0
.end method

.method public kgy(Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public kgy(FF)V
    .locals 0

    .line 407
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->ay:F

    .line 408
    iput p2, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->gm:F

    return-void
.end method

.method kgy(I)V
    .locals 1

    .line 376
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->kus:Landroid/widget/ImageView;

    invoke-static {v0, p1}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->kgy(Landroid/view/View;I)V

    return-void
.end method

.method public kgy(IZ)V
    .locals 2

    .line 412
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->ra:Lcom/bytedance/sdk/openadsdk/core/ct/uq;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->nu:Lcom/bytedance/sdk/openadsdk/core/ct/fi;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    if-eqz p2, :cond_2

    .line 416
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/ct/fi;->getVisibility()I

    move-result p1

    const/16 p2, 0x8

    if-eq p1, p2, :cond_1

    .line 417
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->nu:Lcom/bytedance/sdk/openadsdk/core/ct/fi;

    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/openadsdk/core/ct/fi;->setVisibility(I)V

    .line 419
    :cond_1
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->ra:Lcom/bytedance/sdk/openadsdk/core/ct/uq;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/ct/uq;->getVisibility()I

    move-result p1

    if-eqz p1, :cond_3

    .line 420
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->ra:Lcom/bytedance/sdk/openadsdk/core/ct/uq;

    invoke-virtual {p1, v1}, Lcom/bytedance/sdk/openadsdk/core/ct/uq;->setVisibility(I)V

    return-void

    .line 423
    :cond_2
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "s"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 424
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->nu:Lcom/bytedance/sdk/openadsdk/core/ct/fi;

    invoke-virtual {p2, p1}, Lcom/bytedance/sdk/openadsdk/core/ct/fi;->setText(Ljava/lang/CharSequence;)V

    .line 425
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->nu:Lcom/bytedance/sdk/openadsdk/core/ct/fi;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/ct/fi;->getVisibility()I

    move-result p1

    if-eqz p1, :cond_3

    .line 426
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->nu:Lcom/bytedance/sdk/openadsdk/core/ct/fi;

    invoke-virtual {p1, v1}, Lcom/bytedance/sdk/openadsdk/core/ct/fi;->setVisibility(I)V

    :cond_3
    :goto_0
    return-void
.end method

.method public kgy(Landroid/view/ViewGroup;)V
    .locals 9

    .line 113
    new-instance v0, Lcom/bytedance/sdk/openadsdk/component/gf/uq;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->kgy:Landroid/app/Activity;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-direct {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/component/gf/uq;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    .line 114
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->xrn()I

    move-result v1

    const/4 v2, 0x5

    if-ne v1, v2, :cond_0

    .line 117
    new-instance v0, Lcom/bytedance/sdk/openadsdk/component/gf/ct;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->kgy:Landroid/app/Activity;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-direct {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/component/gf/ct;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    :cond_0
    move-object v4, v0

    .line 119
    iput-object v4, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->twf:Landroid/widget/RelativeLayout;

    .line 120
    invoke-virtual {p1, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 121
    invoke-virtual {v4}, Lcom/bytedance/sdk/openadsdk/component/gf/rz;->getBackImage()Lcom/bytedance/sdk/openadsdk/core/ct/uq;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->xh:Landroid/widget/ImageView;

    .line 122
    invoke-virtual {v4}, Lcom/bytedance/sdk/openadsdk/component/gf/rz;->getVideoContainer()Lcom/bytedance/sdk/openadsdk/core/ct/rz;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->fi:Landroid/widget/FrameLayout;

    .line 123
    invoke-virtual {v4}, Lcom/bytedance/sdk/openadsdk/component/gf/rz;->getImageView()Lcom/bytedance/sdk/openadsdk/core/ct/uq;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->kus:Landroid/widget/ImageView;

    .line 124
    invoke-virtual {v4}, Lcom/bytedance/sdk/openadsdk/component/gf/rz;->getClickButton()Lcom/bytedance/sdk/openadsdk/core/ct/fi;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->dg:Lcom/bytedance/sdk/openadsdk/core/ct/fi;

    .line 125
    invoke-virtual {v4}, Lcom/bytedance/sdk/openadsdk/component/gf/rz;->getAdLogo()Lcom/bytedance/sdk/openadsdk/core/widget/PAGLogoView;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->vs:Lcom/bytedance/sdk/openadsdk/core/widget/PAGLogoView;

    .line 126
    invoke-virtual {v4}, Lcom/bytedance/sdk/openadsdk/component/gf/rz;->getAdTitleTextView()Lcom/bytedance/sdk/openadsdk/core/ct/fi;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->fpz:Lcom/bytedance/sdk/openadsdk/core/ct/fi;

    .line 127
    invoke-virtual {v4}, Lcom/bytedance/sdk/openadsdk/component/gf/rz;->getAdIconView()Lcom/bytedance/sdk/openadsdk/core/ct/uq;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->jpc:Lcom/bytedance/sdk/openadsdk/core/ct/uq;

    .line 128
    invoke-virtual {v4}, Lcom/bytedance/sdk/openadsdk/component/gf/rz;->getScoreBar()Lcom/bytedance/sdk/openadsdk/core/widget/xh;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->ft:Lcom/bytedance/sdk/openadsdk/core/widget/xh;

    .line 129
    invoke-virtual {v4}, Lcom/bytedance/sdk/openadsdk/component/gf/rz;->getOverlayLayout()Lcom/bytedance/sdk/openadsdk/core/ct/ct;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->wy:Landroid/view/View;

    .line 130
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->bmz()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 131
    invoke-virtual {v4}, Lcom/bytedance/sdk/openadsdk/component/gf/rz;->getIconOnlyView()Lcom/bytedance/sdk/openadsdk/core/widget/um;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->um:Lcom/bytedance/sdk/openadsdk/core/widget/um;

    .line 132
    invoke-virtual {v4}, Lcom/bytedance/sdk/openadsdk/component/gf/rz;->getTitle()Lcom/bytedance/sdk/openadsdk/core/ct/fi;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->fpp:Lcom/bytedance/sdk/openadsdk/core/ct/fi;

    .line 133
    invoke-virtual {v4}, Lcom/bytedance/sdk/openadsdk/component/gf/rz;->getContent()Lcom/bytedance/sdk/openadsdk/core/ct/fi;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->sx:Lcom/bytedance/sdk/openadsdk/core/ct/fi;

    .line 135
    :cond_1
    invoke-virtual {v4}, Lcom/bytedance/sdk/openadsdk/component/gf/rz;->getDspAdChoice()Lcom/bytedance/sdk/openadsdk/core/widget/rz;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 136
    invoke-virtual {v4}, Lcom/bytedance/sdk/openadsdk/component/gf/rz;->getDspAdChoice()Lcom/bytedance/sdk/openadsdk/core/widget/rz;

    move-result-object p1

    const/16 v0, 0xe

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {p1, v0, v1}, Lcom/bytedance/sdk/openadsdk/core/widget/rz;->kgy(ILcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    .line 138
    :cond_2
    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->ioy:Lcom/bytedance/sdk/openadsdk/component/gf/yo;

    iget-object v5, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget v6, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->ay:F

    iget v7, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->gm:F

    iget-boolean v8, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->rz:Z

    invoke-virtual/range {v3 .. v8}, Lcom/bytedance/sdk/openadsdk/component/gf/yo;->kgy(Lcom/bytedance/sdk/openadsdk/component/gf/rz;Lcom/bytedance/sdk/openadsdk/core/model/ioy;FFZ)V

    .line 140
    invoke-virtual {v4}, Lcom/bytedance/sdk/openadsdk/component/gf/rz;->getTopDisLike()Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->gf:Landroid/view/View;

    .line 141
    invoke-virtual {v4}, Lcom/bytedance/sdk/openadsdk/component/gf/rz;->getTopSkip()Lcom/bytedance/sdk/openadsdk/core/ct/uq;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->ra:Lcom/bytedance/sdk/openadsdk/core/ct/uq;

    .line 142
    invoke-virtual {v4}, Lcom/bytedance/sdk/openadsdk/component/gf/rz;->getTopCountDown()Lcom/bytedance/sdk/openadsdk/core/ct/fi;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->nu:Lcom/bytedance/sdk/openadsdk/core/ct/fi;

    return-void
.end method

.method kgy(Lcom/bytedance/sdk/openadsdk/sx/kgy/ahm;)V
    .locals 2

    .line 350
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->kus:Landroid/widget/ImageView;

    if-nez v0, :cond_0

    goto :goto_0

    .line 353
    :cond_0
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/sx/kgy/ahm;->ahm()Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 354
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->kus:Landroid/widget/ImageView;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/sx/kgy/ahm;->ahm()Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    return-void

    .line 357
    :cond_1
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/sx/kgy/ahm;->uq()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 359
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->kus:Landroid/widget/ImageView;

    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 360
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt p1, v1, :cond_2

    .line 361
    instance-of p1, v0, Landroid/graphics/drawable/AnimatedImageDrawable;

    if-eqz p1, :cond_2

    .line 362
    move-object p1, v0

    check-cast p1, Landroid/graphics/drawable/AnimatedImageDrawable;

    invoke-virtual {p1}, Landroid/graphics/drawable/AnimatedImageDrawable;->start()V

    .line 365
    :cond_2
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->kus:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void

    .line 366
    :cond_3
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->be()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->be()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 367
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->be()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/sdk/openadsdk/core/model/um;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/um;->ahm()I

    move-result v0

    .line 368
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/sx/kgy/ahm;->rz()[B

    move-result-object p1

    invoke-static {p1, v0}, Lcom/bytedance/sdk/openadsdk/utils/um;->kgy([BI)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 369
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->kus:Landroid/widget/ImageView;

    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 370
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->kus:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_4
    :goto_0
    return-void
.end method

.method protected kgy(Landroid/widget/FrameLayout;)Z
    .locals 3

    .line 281
    new-instance v0, Lcom/bytedance/sdk/openadsdk/component/fi/rz;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->kgy:Landroid/app/Activity;

    invoke-direct {v0, v1}, Lcom/bytedance/sdk/openadsdk/component/fi/rz;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->lqi:Lcom/bytedance/sdk/openadsdk/component/fi/rz;

    .line 282
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->ct:Lcom/bytedance/sdk/openadsdk/component/kgy;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0, p1, v1, v2}, Lcom/bytedance/sdk/openadsdk/component/fi/rz;->kgy(Landroid/widget/FrameLayout;Lcom/bytedance/sdk/openadsdk/component/kgy;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result p1

    return p1
.end method

.method public noq()V
    .locals 0

    return-void
.end method

.method public rz()V
    .locals 3

    .line 211
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/component/rz;->kgy()V

    .line 212
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->kgy:Landroid/app/Activity;

    instance-of v1, v0, Lcom/bytedance/sdk/openadsdk/activity/single/TTAppOpenAdTransActivity;

    if-eqz v1, :cond_0

    .line 214
    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 216
    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    const-string v2, "#1E1E1E"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-direct {v1, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_0
    return-void
.end method

.method public uq()V
    .locals 1

    .line 445
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->lqi:Lcom/bytedance/sdk/openadsdk/component/fi/rz;

    if-eqz v0, :cond_0

    .line 446
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/fi/rz;->at()V

    :cond_0
    return-void
.end method

.method protected yo()V
    .locals 2

    .line 189
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->gf:Landroid/view/View;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->ra:Lcom/bytedance/sdk/openadsdk/core/ct/uq;

    if-nez v1, :cond_0

    goto :goto_0

    .line 192
    :cond_0
    new-instance v1, Lcom/bytedance/sdk/openadsdk/component/rz$3;

    invoke-direct {v1, p0}, Lcom/bytedance/sdk/openadsdk/component/rz$3;-><init>(Lcom/bytedance/sdk/openadsdk/component/rz;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 200
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/rz;->ra:Lcom/bytedance/sdk/openadsdk/core/ct/uq;

    new-instance v1, Lcom/bytedance/sdk/openadsdk/component/rz$4;

    invoke-direct {v1, p0}, Lcom/bytedance/sdk/openadsdk/component/rz$4;-><init>(Lcom/bytedance/sdk/openadsdk/component/rz;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/ct/uq;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_1
    :goto_0
    return-void
.end method
