.class public abstract Lcom/bytedance/sdk/openadsdk/common/dg;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field protected ahm:Ljava/lang/String;

.field protected ct:Ljava/lang/String;

.field protected noq:Ljava/lang/String;

.field protected rz:Ljava/lang/String;

.field protected uq:Ljava/lang/String;

.field protected final yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;


# direct methods
.method public constructor <init>(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/common/dg;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    .line 36
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/common/dg;->ct()V

    return-void
.end method

.method private ahm(Z)V
    .locals 1

    .line 187
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/dg;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->gm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ay()V

    if-eqz p1, :cond_0

    .line 189
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/common/dg;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ioy:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/gf;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/gf;->noq()V

    .line 191
    :cond_0
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/common/dg;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->xh:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method

.method private ahm(ZLjava/lang/Runnable;)V
    .locals 1

    .line 170
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/common/dg;->noq()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/common/dg;->fi()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    if-nez p2, :cond_2

    if-eqz p1, :cond_1

    .line 176
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/common/dg;->rz()V

    return-void

    .line 179
    :cond_1
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/common/dg;->uq()V

    :cond_2
    :goto_0
    return-void
.end method

.method private ahm(ZZLjava/lang/Runnable;)Z
    .locals 1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 150
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/common/dg;->noq()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/common/dg;->fi()Z

    move-result p1

    if-eqz p1, :cond_0

    return v0

    :cond_0
    if-nez p3, :cond_2

    if-eqz p2, :cond_1

    .line 156
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/common/dg;->rz()V

    const/4 p1, 0x1

    return p1

    .line 160
    :cond_1
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/common/dg;->uq()V

    :cond_2
    return v0
.end method

.method private ct()V
    .locals 5

    .line 43
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/dg;->ahm:Ljava/lang/String;

    if-eqz v0, :cond_0

    return-void

    .line 45
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/dg;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ftg:Landroid/content/Context;

    const-string v1, "tt_reward_msg"

    invoke-static {v0, v1}, Lcom/bytedance/sdk/component/utils/ay;->kgy(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/dg;->ahm:Ljava/lang/String;

    .line 46
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/dg;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ftg:Landroid/content/Context;

    const-string v1, "tt_msgPlayable"

    invoke-static {v0, v1}, Lcom/bytedance/sdk/component/utils/ay;->kgy(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/dg;->rz:Ljava/lang/String;

    .line 47
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/dg;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ftg:Landroid/content/Context;

    const-string v1, "tt_negtiveBtnBtnText"

    invoke-static {v0, v1}, Lcom/bytedance/sdk/component/utils/ay;->kgy(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/dg;->noq:Ljava/lang/String;

    .line 48
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/dg;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ftg:Landroid/content/Context;

    const-string v1, "tt_postiveBtnText"

    invoke-static {v0, v1}, Lcom/bytedance/sdk/component/utils/ay;->kgy(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/dg;->uq:Ljava/lang/String;

    .line 49
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/dg;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ftg:Landroid/content/Context;

    const-string v1, "tt_postiveBtnTextPlayable"

    invoke-static {v0, v1}, Lcom/bytedance/sdk/component/utils/ay;->kgy(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/dg;->ct:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 50
    const-string v1, "UuAkgTG5esiVWNRYuBS4PA=="

    const/16 v2, 0x32

    const-string v3, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48erSVU4A=="

    const-string v4, "aes6lBG4Xc6Qbt5cgB6nAF7iPZAR"

    invoke-static {v0, v3, v4, v1, v2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 51
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "init res text failed\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RewardTipDialogHelper"

    invoke-static {v1, v0}, Lcom/bytedance/sdk/component/utils/sx;->rz(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private fi()Z
    .locals 1

    .line 209
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/dg;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->fi(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 210
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/dg;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ioy:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/gf;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/gf;->gf()V

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private gf()Z
    .locals 1

    .line 220
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/dg;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->lb()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/dg;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->fi(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/dg;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->vg:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;

    .line 221
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->fi()Lcom/bytedance/sdk/component/ra/fi;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ra/fi;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/common/dg;Z)V
    .locals 0

    .line 18
    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/common/dg;->rz(Z)V

    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/common/dg;)Z
    .locals 0

    .line 18
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/common/dg;->fi()Z

    move-result p0

    return p0
.end method

.method private kgy(ZLjava/lang/Runnable;)Z
    .locals 0

    if-nez p1, :cond_2

    .line 117
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/common/dg;->kgy()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 118
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/common/dg;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-boolean p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->yx:Z

    if-eqz p1, :cond_1

    if-nez p2, :cond_0

    .line 122
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/common/dg;->uq()V

    :cond_0
    const/4 p1, 0x1

    return p1

    .line 125
    :cond_1
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/common/dg;->noq()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 126
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/common/dg;->fi()Z

    move-result p1

    return p1

    :cond_2
    const/4 p1, 0x0

    return p1
.end method

.method private noq()Z
    .locals 1

    .line 134
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/dg;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-boolean v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->yx:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/dg;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->gf:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private rz(Z)V
    .locals 1

    .line 198
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/dg;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->gm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->gm()V

    if-eqz p1, :cond_0

    .line 200
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/common/dg;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ioy:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/gf;

    const/16 v0, 0x3e8

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/gf;->kgy(I)V

    .line 202
    :cond_0
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/common/dg;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->xh:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method

.method private rz(ZLjava/lang/Runnable;)V
    .locals 3

    .line 229
    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/common/dg;->ahm(Z)V

    .line 231
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/dg;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    const-string v1, "RewardTipDialogHelper"

    if-eqz v0, :cond_4

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->mw:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/dg;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->mw:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 236
    :cond_0
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/widget/ahm;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/common/dg;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v2, v2, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->mw:Landroid/app/Activity;

    invoke-direct {v0, v2}, Lcom/bytedance/sdk/openadsdk/core/widget/ahm;-><init>(Landroid/content/Context;)V

    .line 237
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/common/dg;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v2, v2, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->xkh:Lcom/bytedance/sdk/openadsdk/component/reward/ahm/ahm;

    if-nez v2, :cond_1

    .line 238
    const-string p1, "adContext or  adType == null"

    invoke-static {v1, p1}, Lcom/bytedance/sdk/component/utils/sx;->rz(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 241
    :cond_1
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/common/dg;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v1, v1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->xkh:Lcom/bytedance/sdk/openadsdk/component/reward/ahm/ahm;

    iput-object v0, v1, Lcom/bytedance/sdk/openadsdk/component/reward/ahm/ahm;->at:Lcom/bytedance/sdk/openadsdk/core/widget/ahm;

    if-eqz p1, :cond_2

    .line 245
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/common/dg;->rz:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/widget/ahm;->kgy(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/widget/ahm;

    move-result-object v1

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/common/dg;->ct:Ljava/lang/String;

    .line 246
    invoke-virtual {v1, v2}, Lcom/bytedance/sdk/openadsdk/core/widget/ahm;->rz(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/widget/ahm;

    move-result-object v1

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/common/dg;->noq:Ljava/lang/String;

    .line 247
    invoke-virtual {v1, v2}, Lcom/bytedance/sdk/openadsdk/core/widget/ahm;->uq(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/widget/ahm;

    goto :goto_0

    .line 249
    :cond_2
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/common/dg;->ahm:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/widget/ahm;->kgy(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/widget/ahm;

    move-result-object v1

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/common/dg;->uq:Ljava/lang/String;

    .line 250
    invoke-virtual {v1, v2}, Lcom/bytedance/sdk/openadsdk/core/widget/ahm;->rz(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/widget/ahm;

    move-result-object v1

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/common/dg;->noq:Ljava/lang/String;

    .line 251
    invoke-virtual {v1, v2}, Lcom/bytedance/sdk/openadsdk/core/widget/ahm;->uq(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/widget/ahm;

    .line 254
    :goto_0
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/common/dg;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v1, v1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->lqi:Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/common/dg;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v1, v1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->lqi:Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->kgy()Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 255
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/common/dg;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v1, v1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->lqi:Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->kgy()Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;

    move-result-object v1

    const-string v2, "reward_popup"

    invoke-static {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/widget/ct;->kgy(Landroid/app/Dialog;Lcom/bytedance/sdk/openadsdk/core/gf/um;Ljava/lang/String;)V

    .line 258
    :cond_3
    new-instance v1, Lcom/bytedance/sdk/openadsdk/common/dg$1;

    invoke-direct {v1, p0, p1, v0, p2}, Lcom/bytedance/sdk/openadsdk/common/dg$1;-><init>(Lcom/bytedance/sdk/openadsdk/common/dg;ZLcom/bytedance/sdk/openadsdk/core/widget/ahm;Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/widget/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/core/widget/ahm$ahm;)Lcom/bytedance/sdk/openadsdk/core/widget/ahm;

    move-result-object p1

    .line 294
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/widget/ahm;->show()V

    return-void

    .line 232
    :cond_4
    :goto_1
    const-string p1, "adContext or activity is null"

    invoke-static {v1, p1}, Lcom/bytedance/sdk/component/utils/sx;->rz(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private yo()Z
    .locals 2

    .line 141
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->uq()Lcom/bytedance/sdk/openadsdk/core/settings/nu;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/common/dg;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget v1, v1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->noq:I

    .line 142
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->fi(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method


# virtual methods
.method protected abstract ahm()Z
.end method

.method protected abstract kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;)V
.end method

.method protected abstract kgy(Z)V
.end method

.method protected abstract kgy()Z
.end method

.method public final kgy(ZZLjava/lang/Runnable;)Z
    .locals 3

    .line 63
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/dg;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->oyj:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    instance-of v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/ct;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_4

    .line 66
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/dg;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-boolean v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->uq:Z

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/common/dg;->ahm()Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/dg;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->oyj:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->wl()Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/dg;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->oyj:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->wl()Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->dg()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    if-nez p2, :cond_1

    .line 69
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/common/dg;->kgy()Z

    move-result v0

    if-eqz v0, :cond_1

    return v2

    .line 73
    :cond_1
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/common/dg;->yo()Z

    move-result v0

    if-nez v0, :cond_8

    if-nez p2, :cond_2

    return v2

    :cond_2
    if-nez p3, :cond_8

    if-eqz p1, :cond_8

    .line 79
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/common/dg;->rz()V

    return v1

    :cond_3
    :goto_0
    return v2

    .line 85
    :cond_4
    invoke-direct {p0, p2, p3}, Lcom/bytedance/sdk/openadsdk/common/dg;->kgy(ZLjava/lang/Runnable;)Z

    move-result v0

    if-eqz v0, :cond_5

    return v2

    .line 90
    :cond_5
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/common/dg;->yo()Z

    move-result v0

    if-nez v0, :cond_6

    .line 91
    invoke-direct {p0, p2, p1, p3}, Lcom/bytedance/sdk/openadsdk/common/dg;->ahm(ZZLjava/lang/Runnable;)Z

    move-result p1

    return p1

    .line 95
    :cond_6
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/common/dg;->ahm()Z

    move-result p2

    if-eqz p2, :cond_7

    .line 96
    invoke-direct {p0, p1, p3}, Lcom/bytedance/sdk/openadsdk/common/dg;->ahm(ZLjava/lang/Runnable;)V

    return v2

    .line 101
    :cond_7
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/common/dg;->gf()Z

    move-result p2

    if-eqz p2, :cond_8

    .line 102
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/common/dg;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ioy:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/gf;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/gf;->gf()V

    return v2

    .line 107
    :cond_8
    invoke-direct {p0, p1, p3}, Lcom/bytedance/sdk/openadsdk/common/dg;->rz(ZLjava/lang/Runnable;)V

    return v1
.end method

.method protected abstract rz()V
.end method

.method public uq()V
    .locals 2

    .line 322
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/dg;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 323
    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "execSkipTaskBaseImpl adContext is null"

    invoke-static {v1, v0}, Lcom/bytedance/sdk/component/utils/sx;->rz(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 327
    :cond_0
    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->oyj:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/dg;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->oyj:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    instance-of v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/ct;

    if-eqz v0, :cond_2

    .line 329
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/dg;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->oyj:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    check-cast v0, Lcom/bytedance/sdk/openadsdk/activity/single/ct;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/ct;->fi()Z

    move-result v0

    if-nez v0, :cond_1

    .line 331
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/common/dg;->rz()V

    :cond_1
    return-void

    .line 334
    :cond_2
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/dg;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->gm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ikw()V

    .line 335
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/dg;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/common/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;)V

    .line 336
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/dg;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/common/dg;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;)V

    return-void
.end method
