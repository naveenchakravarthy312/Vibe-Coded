.class public Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;
.super Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;
.source "SourceFile"

# interfaces
.implements Landroid/os/Handler$Callback;


# instance fields
.field ahm:J

.field private ay:I

.field ct:I

.field private fpz:I

.field private ft:Z

.field private gm:Z

.field private ioy:I

.field private jpc:I

.field kgy:Z

.field private lqi:Z

.field noq:Z

.field rz:I

.field private final sx:Landroid/os/Handler;

.field uq:I

.field protected yo:I


# direct methods
.method public constructor <init>(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;)V
    .locals 2

    .line 68
    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;)V

    .line 23
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1, p0}, Landroid/os/Handler;-><init>(Landroid/os/Handler$Callback;)V

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->sx:Landroid/os/Handler;

    const/4 p1, 0x0

    .line 25
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->kgy:Z

    const-wide/16 v0, 0x0

    .line 27
    iput-wide v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->ahm:J

    .line 29
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->rz:I

    .line 31
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->uq:I

    .line 33
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->ct:I

    .line 34
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->noq:Z

    .line 35
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->gm:Z

    .line 36
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->ay:I

    .line 61
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->lqi:Z

    .line 63
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->fpz:I

    .line 65
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->jpc:I

    .line 113
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->ft:Z

    .line 69
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->ra:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->gf(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)I

    move-result v0

    iput v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->yo:I

    .line 70
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->ra:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->tv()I

    move-result v0

    iput v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->uq:I

    .line 72
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->ra:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->rqk()I

    move-result v0

    iput v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->ct:I

    .line 74
    iget v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->uq:I

    sub-int/2addr v1, v0

    invoke-static {p1, v1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->fpz:I

    return-void
.end method

.method private ahm(I)V
    .locals 3

    .line 161
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->ct:I

    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->kgy(I)V

    .line 162
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->gm:Z

    if-eqz v0, :cond_0

    return-void

    .line 165
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->sx:Landroid/os/Handler;

    const/16 v1, 0x384

    iget v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->ct:I

    invoke-virtual {v0, v1, v2, p1}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method static synthetic ahm(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;I)V
    .locals 0

    .line 21
    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->ahm(I)V

    return-void
.end method

.method static synthetic ahm(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;)Z
    .locals 0

    .line 21
    iget-boolean p0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->ft:Z

    return p0
.end method

.method private dg()Z
    .locals 3

    .line 157
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->at:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-boolean v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->yx:Z

    if-nez v0, :cond_1

    iget v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->yo:I

    const/4 v1, 0x1

    if-eq v1, v0, :cond_0

    const/4 v2, 0x2

    if-ne v2, v0, :cond_1

    :cond_0
    return v1

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;I)I
    .locals 0

    .line 21
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->ay:I

    return p1
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;)V
    .locals 0

    .line 21
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->xh()V

    return-void
.end method

.method private um()Z
    .locals 1

    .line 425
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->fi:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->at:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 426
    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->rz(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->fpp:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 427
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private xh()V
    .locals 5

    .line 383
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->lqi:Z

    if-nez v0, :cond_0

    .line 384
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->ct:I

    iget v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->rz:I

    sub-int/2addr v0, v1

    goto :goto_0

    .line 386
    :cond_0
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->ct:I

    iget v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->jpc:I

    add-int/2addr v0, v1

    .line 388
    :goto_0
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->uq()Lcom/bytedance/sdk/openadsdk/core/settings/nu;

    move-result-object v1

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->at:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget v2, v2, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->noq:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ft(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/settings/ahm;

    move-result-object v1

    iget v1, v1, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->noq:I

    .line 390
    iget v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->uq:I

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-lez v2, :cond_2

    int-to-float v0, v0

    int-to-float v2, v2

    div-float/2addr v0, v2

    const/high16 v2, 0x42c80000    # 100.0f

    mul-float/2addr v0, v2

    int-to-float v1, v1

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_1

    goto :goto_1

    :cond_1
    move v0, v4

    goto :goto_2

    :cond_2
    :goto_1
    move v0, v3

    .line 391
    :goto_2
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->uq()Lcom/bytedance/sdk/openadsdk/core/settings/nu;

    move-result-object v1

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->at:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget v2, v2, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->noq:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->kgy(Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_5

    .line 396
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->um:Lcom/bytedance/sdk/openadsdk/ay/kgy/kgy;

    if-eqz v1, :cond_3

    .line 397
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->um:Lcom/bytedance/sdk/openadsdk/ay/kgy/kgy;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/ay/kgy/kgy;->noq()Z

    move-result v1

    goto :goto_3

    :cond_3
    move v1, v4

    .line 399
    :goto_3
    iget-boolean v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->vs:Z

    if-eqz v2, :cond_4

    move v1, v3

    :cond_4
    if-eqz v0, :cond_6

    if-eqz v1, :cond_6

    move v4, v3

    goto :goto_4

    :cond_5
    if-ne v1, v3, :cond_6

    move v4, v0

    :cond_6
    :goto_4
    if-eqz v4, :cond_7

    .line 412
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->at:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->mca:Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;

    invoke-interface {v0, v3}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;->ahm(Z)V

    :cond_7
    return-void
.end method


# virtual methods
.method protected ahm()Lcom/bytedance/sdk/openadsdk/twf/yo;
    .locals 1

    .line 105
    new-instance v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi$1;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi$1;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;)V

    return-object v0
.end method

.method public ct()V
    .locals 1

    .line 192
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->kus:Z

    if-nez v0, :cond_0

    return-void

    .line 196
    :cond_0
    invoke-super {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;->ct()V

    .line 197
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->gf()V

    return-void
.end method

.method public fi()I
    .locals 1

    .line 219
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->ioy:I

    return v0
.end method

.method public gf()V
    .locals 2

    .line 228
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->kus:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 235
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->gm:Z

    .line 236
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->sx:Landroid/os/Handler;

    const/16 v1, 0x384

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 237
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->sx:Landroid/os/Handler;

    const/16 v1, 0x258

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    return-void
.end method

.method public handleMessage(Landroid/os/Message;)Z
    .locals 8

    .line 273
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    const/16 v2, 0x384

    if-ne v0, v2, :cond_b

    .line 277
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->um()Z

    move-result v0

    if-nez v0, :cond_0

    return v1

    .line 281
    :cond_0
    iget p1, p1, Landroid/os/Message;->arg1:I

    .line 282
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->lqi:Z

    const-wide/16 v3, 0x3e8

    const/4 v5, 0x0

    if-nez v0, :cond_9

    if-lez p1, :cond_3

    .line 285
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->ay:I

    if-nez v0, :cond_1

    const/4 v0, 0x2

    iget v6, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->yo:I

    if-ne v0, v6, :cond_1

    move v5, v1

    .line 286
    :cond_1
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->at:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ikw:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/twf;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/twf;->uq(Z)V

    if-nez v5, :cond_2

    .line 288
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->at:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ikw:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/twf;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    invoke-virtual {v0, v5, v6}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/twf;->kgy(Ljava/lang/String;Ljava/lang/CharSequence;)V

    .line 290
    :cond_2
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    .line 291
    iput v2, v0, Landroid/os/Message;->what:I

    add-int/lit8 v2, p1, -0x1

    .line 292
    iput v2, v0, Landroid/os/Message;->arg1:I

    .line 293
    iget-object v5, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->sx:Landroid/os/Handler;

    invoke-virtual {v5, v0, v3, v4}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 294
    iput v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->rz:I

    .line 295
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->ioy:I

    goto/16 :goto_1

    .line 297
    :cond_3
    iput-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->noq:Z

    .line 298
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->ra:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->fi(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 299
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->ra:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->sx(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result p1

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->um:Lcom/bytedance/sdk/openadsdk/ay/kgy/kgy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/ay/kgy/kgy;->ct()Z

    move-result p1

    if-nez p1, :cond_5

    .line 305
    :cond_4
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->at:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ikw:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/twf;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/twf;->rz()V

    .line 306
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->at:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ikw:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/twf;

    invoke-virtual {p1, v1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/twf;->ct(Z)V

    goto :goto_0

    .line 309
    :cond_5
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->at:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ikw:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/twf;

    invoke-virtual {p1, v5}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/twf;->uq(Z)V

    .line 310
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->at:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->dg:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 311
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->at:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->xkh:Lcom/bytedance/sdk/openadsdk/component/reward/ahm/ahm;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/ahm/ahm;->twf()V

    .line 315
    :goto_0
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->um:Lcom/bytedance/sdk/openadsdk/ay/kgy/kgy;

    if-eqz p1, :cond_6

    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->um:Lcom/bytedance/sdk/openadsdk/ay/kgy/kgy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/ay/kgy/kgy;->ct()Z

    move-result p1

    if-eqz p1, :cond_7

    .line 316
    :cond_6
    iput-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->vs:Z

    .line 319
    :cond_7
    iget p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->fpz:I

    if-lez p1, :cond_8

    .line 320
    iput-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->lqi:Z

    .line 322
    iget p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->jpc:I

    add-int/2addr p1, v1

    iput p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->jpc:I

    .line 324
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object p1

    .line 325
    iput v2, p1, Landroid/os/Message;->what:I

    .line 326
    iput v5, p1, Landroid/os/Message;->arg1:I

    .line 327
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->sx:Landroid/os/Handler;

    invoke-virtual {v0, p1, v3, v4}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 329
    :cond_8
    iput v5, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->ioy:I

    goto :goto_1

    .line 333
    :cond_9
    iget p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->ct:I

    iget v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->jpc:I

    add-int v6, p1, v0

    .line 334
    iget v7, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->uq:I

    if-ge v6, v7, :cond_a

    add-int/2addr v0, v1

    .line 336
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->jpc:I

    .line 338
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object p1

    .line 339
    iput v2, p1, Landroid/os/Message;->what:I

    .line 340
    iput v5, p1, Landroid/os/Message;->arg1:I

    .line 341
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->sx:Landroid/os/Handler;

    invoke-virtual {v0, p1, v3, v4}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto :goto_1

    :cond_a
    sub-int/2addr v7, p1

    .line 345
    iput v7, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->jpc:I

    .line 349
    :goto_1
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->xh()V

    :cond_b
    return v1
.end method

.method public kgy()V
    .locals 1

    .line 78
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->kus:Z

    if-nez v0, :cond_0

    goto :goto_0

    .line 81
    :cond_0
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->twf:Z

    if-eqz v0, :cond_1

    :goto_0
    return-void

    .line 84
    :cond_1
    invoke-super {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;->kgy()V

    return-void
.end method

.method public kgy(I)V
    .locals 0

    .line 223
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->rz:I

    .line 224
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->ioy:I

    return-void
.end method

.method public kgy(J)V
    .locals 2

    .line 246
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->kus:Z

    if-nez v0, :cond_0

    goto :goto_0

    .line 250
    :cond_0
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->fi:Z

    if-nez v0, :cond_1

    goto :goto_0

    .line 253
    :cond_1
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->at:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ra:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    .line 257
    :cond_2
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->gm:Z

    if-nez v0, :cond_3

    :goto_0
    return-void

    :cond_3
    const/4 v0, 0x0

    .line 260
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->gm:Z

    .line 261
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0x384

    .line 262
    iput v1, v0, Landroid/os/Message;->what:I

    .line 263
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->yo()I

    move-result v1

    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 264
    iget v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->ay:I

    iput v1, v0, Landroid/os/Message;->arg2:I

    .line 265
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->sx:Landroid/os/Handler;

    invoke-virtual {v1, v0, p1, p2}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void
.end method

.method protected kgy(Z)V
    .locals 5

    .line 89
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->xh:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    .line 91
    :try_start_0
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/ay/kgy/uq;->kgy()Lcom/bytedance/sdk/openadsdk/ay/kgy/uq;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->ra:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->xh:Landroid/widget/FrameLayout;

    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->ahm()Lcom/bytedance/sdk/openadsdk/twf/yo;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/bytedance/sdk/openadsdk/ay/kgy/uq;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Landroid/widget/FrameLayout;Lcom/bytedance/sdk/openadsdk/twf/yo;)Lcom/bytedance/sdk/openadsdk/ay/kgy/ahm;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->um:Lcom/bytedance/sdk/openadsdk/ay/kgy/kgy;

    .line 92
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->um:Lcom/bytedance/sdk/openadsdk/ay/kgy/kgy;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->at:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v1, v1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->mca:Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/ay/kgy/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 93
    const-string v1, "XOs5pQ+9cMaCRtJwjR+hL178"

    const/16 v2, 0x5d

    const-string v3, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48erThU4CibF/J7wpdLxVnCHKEmWukohw=="

    const-string v4, "aes6lBG4T9KMRvhTgAiQJFr3LJcPuUfCl2fWU40WpTo="

    invoke-static {v0, v3, v4, v1, v2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 95
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "PreRender injection exception"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RVIVPlayableNewManager"

    invoke-static {v1, v0}, Lcom/bytedance/sdk/component/utils/sx;->rz(Ljava/lang/String;Ljava/lang/String;)V

    .line 97
    :goto_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->um:Lcom/bytedance/sdk/openadsdk/ay/kgy/kgy;

    if-nez v0, :cond_0

    .line 98
    invoke-super {p0, p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;->kgy(Z)V

    :cond_0
    return-void
.end method

.method public noq()V
    .locals 2

    .line 201
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->kus:Z

    if-nez v0, :cond_0

    goto :goto_0

    .line 205
    :cond_0
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->dg:Z

    if-eqz v0, :cond_1

    :goto_0
    return-void

    .line 208
    :cond_1
    invoke-super {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;->noq()V

    .line 209
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->sx:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    return-void
.end method

.method public ra()Z
    .locals 1

    .line 356
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->noq:Z

    return v0
.end method

.method public rz()V
    .locals 3

    .line 116
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->kus:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 119
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->fi:Z

    .line 122
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->dg()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 124
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->um:Lcom/bytedance/sdk/openadsdk/ay/kgy/kgy;

    new-instance v2, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi$2;

    invoke-direct {v2, p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi$2;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;)V

    invoke-virtual {v1, v2}, Lcom/bytedance/sdk/openadsdk/ay/kgy/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/ay/kgy/kgy$kgy;)V

    .line 140
    :cond_1
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->um:Lcom/bytedance/sdk/openadsdk/ay/kgy/kgy;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/ay/kgy/kgy;->kgy()V

    .line 141
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->ra:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v1}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->fi(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 142
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->at:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v1, v1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->vg:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->noq()V

    .line 144
    :cond_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->ahm:J

    if-nez v0, :cond_3

    const/4 v0, 0x0

    .line 147
    invoke-direct {p0, v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->ahm(I)V

    .line 149
    :cond_3
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->at:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->mca:Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;

    invoke-interface {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;->znm()V

    .line 151
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->at:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->vf:Lcom/bytedance/sdk/openadsdk/component/reward/at;

    if-eqz v0, :cond_4

    .line 152
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->at:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->vf:Lcom/bytedance/sdk/openadsdk/component/reward/at;

    iget v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->uq:I

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/component/reward/at;->kgy(J)V

    :cond_4
    :goto_0
    return-void
.end method

.method public uq()V
    .locals 2

    .line 170
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->kus:Z

    if-nez v0, :cond_0

    goto :goto_0

    .line 174
    :cond_0
    invoke-super {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;->uq()V

    .line 176
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/utils/DeviceUtils;->yo()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_1

    .line 177
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->at:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iput-boolean v1, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->tp:Z

    .line 179
    :cond_1
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->at:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-boolean v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->tp:Z

    if-eqz v0, :cond_2

    .line 180
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->at:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ikw:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/twf;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/twf;->ahm(Z)V

    .line 181
    invoke-virtual {p0, v1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->rz(Z)V

    .line 183
    :cond_2
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->at:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->xkh:Lcom/bytedance/sdk/openadsdk/component/reward/ahm/ahm;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->at:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->xkh:Lcom/bytedance/sdk/openadsdk/component/reward/ahm/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/ahm/ahm;->at:Lcom/bytedance/sdk/openadsdk/core/widget/ahm;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->at:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->xkh:Lcom/bytedance/sdk/openadsdk/component/reward/ahm/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/ahm/ahm;->at:Lcom/bytedance/sdk/openadsdk/core/widget/ahm;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/widget/ahm;->isShowing()Z

    move-result v0

    if-nez v0, :cond_4

    .line 185
    :cond_3
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->nu()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->yo()I

    move-result v0

    if-lez v0, :cond_4

    const-wide/16 v0, 0x0

    .line 186
    invoke-virtual {p0, v0, v1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->kgy(J)V

    :cond_4
    :goto_0
    return-void
.end method

.method public yo()I
    .locals 1

    .line 214
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->rz:I

    return v0
.end method
