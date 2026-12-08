.class public Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;
.super Lcom/bytedance/sdk/openadsdk/core/ct/rz;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm$kgy;
    }
.end annotation


# instance fields
.field private ahm:Lcom/bytedance/sdk/openadsdk/core/uxe;

.field private at:Lcom/bytedance/sdk/openadsdk/uq/twf;

.field private ay:I

.field private ct:J

.field private dg:Ljava/lang/String;

.field private fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

.field private volatile fpp:I

.field private fpz:Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ct;

.field private ft:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private gf:Ljava/lang/String;

.field private gm:I

.field private ioy:Lcom/bytedance/sdk/openadsdk/common/ct;

.field private jpc:Ljava/util/concurrent/atomic/AtomicBoolean;

.field kgy:Lcom/bytedance/sdk/openadsdk/core/ahm/ahm;

.field private kus:Z

.field private lqi:Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm$kgy;

.field private final noq:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private nu:Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;

.field private ra:I

.field private rz:Lcom/bytedance/sdk/component/ra/fi;

.field private volatile sx:I

.field private twf:Z

.field private volatile um:I

.field private uq:Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/uq;

.field private vs:Lcom/bytedance/sdk/openadsdk/core/widget/kgy/ct;

.field private wy:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private xh:Lcom/bykv/vk/openvk/preload/falconx/loader/ILoader;

.field private final yo:Landroid/app/Activity;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V
    .locals 2

    .line 97
    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/ct/rz;-><init>(Landroid/content/Context;)V

    .line 71
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->noq:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 84
    iput v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->um:I

    .line 85
    iput v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->fpp:I

    .line 86
    iput v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->sx:I

    .line 92
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->jpc:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 93
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->ft:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 94
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->wy:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 98
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->yo:Landroid/app/Activity;

    .line 99
    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    return-void
.end method

.method static synthetic ahm(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;)Lcom/bytedance/sdk/openadsdk/core/model/ioy;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    return-object p0
.end method

.method static synthetic at(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;)Lcom/bykv/vk/openvk/preload/falconx/loader/ILoader;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->xh:Lcom/bykv/vk/openvk/preload/falconx/loader/ILoader;

    return-object p0
.end method

.method private at()V
    .locals 7

    .line 408
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->noq:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    .line 409
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->noq:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 412
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->noq:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 413
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->fpz:Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ct;

    if-eqz v0, :cond_2

    .line 414
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->ft:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_2

    .line 415
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->ft:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 416
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->fpz:Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ct;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->uq:Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/uq;

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/uq;->ahm()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_1
    const-string v2, ""

    :goto_0
    const/4 v3, 0x2

    const/4 v4, 0x0

    invoke-interface {v0, v2, v3, v4}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ct;->kgy(Ljava/lang/String;II)V

    .line 421
    :cond_2
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->gf:Ljava/lang/String;

    .line 422
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iget-wide v5, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->ct:J

    sub-long/2addr v3, v5

    .line 421
    invoke-static {v0, v2, v3, v4, v1}, Lcom/bytedance/sdk/openadsdk/uq/rz;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;JZ)V

    return-void
.end method

.method static synthetic ay(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;)I
    .locals 0

    .line 64
    iget p0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->um:I

    return p0
.end method

.method static synthetic ct(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;)Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ct;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->fpz:Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ct;

    return-object p0
.end method

.method static synthetic dg(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;)Lcom/bytedance/sdk/openadsdk/uq/twf;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->at:Lcom/bytedance/sdk/openadsdk/uq/twf;

    return-object p0
.end method

.method static synthetic fi(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;)V
    .locals 0

    .line 64
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->at()V

    return-void
.end method

.method static synthetic fpp(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;)Lcom/bytedance/sdk/openadsdk/common/ct;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->ioy:Lcom/bytedance/sdk/openadsdk/common/ct;

    return-object p0
.end method

.method static synthetic gf(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->jpc:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method static synthetic gm(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;)I
    .locals 0

    .line 64
    iget p0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->fpp:I

    return p0
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;J)J
    .locals 0

    .line 64
    iput-wide p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->ct:J

    return-wide p1
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->noq:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;Z)Z
    .locals 0

    .line 64
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->kus:Z

    return p1
.end method

.method static synthetic kus(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;)I
    .locals 2

    .line 64
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->sx:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->sx:I

    return v0
.end method

.method static synthetic noq(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->ft:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method static synthetic nu(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;)I
    .locals 2

    .line 64
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->um:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->um:I

    return v0
.end method

.method private nu()V
    .locals 2

    .line 387
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/uxe;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->yo:Landroid/app/Activity;

    invoke-direct {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/uxe;

    .line 389
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->rz:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->ahm(Lcom/bytedance/sdk/component/ra/fi;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 390
    invoke-static {v1}, Lcom/bytedance/sdk/openadsdk/core/gf/ahm/rz;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->ahm(Lorg/json/JSONObject;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 391
    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->wzd()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->rz(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 392
    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->bcr()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->uq(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 393
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v0

    const/4 v1, -0x1

    .line 394
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->ahm(I)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 395
    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->af()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->kgy(I)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->gf:Ljava/lang/String;

    .line 396
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->ahm(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 397
    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->tml()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->ct(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->rz:Lcom/bytedance/sdk/component/ra/fi;

    .line 398
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->kgy(Lcom/bytedance/sdk/component/ra/fi;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v0

    new-instance v1, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm$6;

    invoke-direct {v1, p0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm$6;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;)V

    .line 399
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->kgy(Lcom/bytedance/sdk/openadsdk/core/widget/noq;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    return-void
.end method

.method static synthetic ra(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;)Ljava/lang/String;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->dg:Ljava/lang/String;

    return-object p0
.end method

.method private ra()V
    .locals 10

    .line 179
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->rz:Lcom/bytedance/sdk/component/ra/fi;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ra/fi;->getWebView()Landroid/webkit/WebView;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 180
    invoke-static {}, Lcom/bytedance/sdk/component/utils/wy;->ahm()Z

    move-result v0

    if-nez v0, :cond_0

    .line 181
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->kgy()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/sdk/component/ra/yo;->kgy(Landroid/content/Context;)Lcom/bytedance/sdk/component/ra/yo;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/ra/yo;->kgy(Z)Lcom/bytedance/sdk/component/ra/yo;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/ra/yo;->ahm(Z)Lcom/bytedance/sdk/component/ra/yo;

    move-result-object v0

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->rz:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {v2}, Lcom/bytedance/sdk/component/ra/fi;->getWebView()Landroid/webkit/WebView;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/bytedance/sdk/component/ra/yo;->kgy(Landroid/webkit/WebView;)V

    .line 184
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->rz:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/ra/fi;->setMixedContentMode(I)V

    .line 187
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->rz:Lcom/bytedance/sdk/component/ra/fi;

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ra/fi;->getWebView()Landroid/webkit/WebView;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 188
    new-instance v0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm$kgy;

    iget v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->gm:I

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->gf:Ljava/lang/String;

    invoke-direct {v0, v2, v3, v4, p0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm$kgy;-><init>(ILcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->lqi:Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm$kgy;

    .line 189
    new-instance v0, Lcom/bytedance/sdk/openadsdk/uq/twf;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->rz:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {v3}, Lcom/bytedance/sdk/component/ra/fi;->getWebView()Landroid/webkit/WebView;

    move-result-object v3

    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->lqi:Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm$kgy;

    iget v5, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->ay:I

    invoke-direct {v0, v2, v3, v4, v5}, Lcom/bytedance/sdk/openadsdk/uq/twf;-><init>(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Landroid/webkit/WebView;Lcom/bytedance/sdk/openadsdk/uq/at;I)V

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/uq/twf;->ahm(Z)Lcom/bytedance/sdk/openadsdk/uq/twf;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->at:Lcom/bytedance/sdk/openadsdk/uq/twf;

    .line 190
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->gf:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lcom/bytedance/sdk/openadsdk/uq/twf;->kgy(Ljava/lang/String;)V

    .line 191
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->rz:Lcom/bytedance/sdk/component/ra/fi;

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->yo:Landroid/app/Activity;

    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->gf:Ljava/lang/String;

    invoke-static {v0, v2, v3, v4}, Lcom/bytedance/sdk/openadsdk/utils/ftg;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/component/ra/fi;Landroid/content/Context;Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/common/ct;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->ioy:Lcom/bytedance/sdk/openadsdk/common/ct;

    if-eqz v0, :cond_1

    .line 193
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->gf:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lcom/bytedance/sdk/openadsdk/common/ct;->kgy(Ljava/lang/String;)V

    .line 195
    :cond_1
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->rz:Lcom/bytedance/sdk/component/ra/fi;

    invoke-static {v0, v2}, Lcom/bytedance/sdk/openadsdk/utils/ftg;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/component/ra/fi;)V

    .line 197
    :cond_2
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->nu()V

    .line 199
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->rz:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/ra/fi;->setLandingPage(Z)V

    .line 200
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->rz:Lcom/bytedance/sdk/component/ra/fi;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->gf:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/ra/fi;->setTag(Ljava/lang/String;)V

    .line 201
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->rz:Lcom/bytedance/sdk/component/ra/fi;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->jq()Lcom/bytedance/sdk/component/ra/ahm/kgy;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/ra/fi;->setMaterialMeta(Lcom/bytedance/sdk/component/ra/ahm/kgy;)V

    .line 202
    new-instance v2, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm$2;

    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->kgy()Landroid/content/Context;

    move-result-object v4

    iget-object v5, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/uxe;

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 203
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->wzd()Ljava/lang/String;

    move-result-object v6

    iget-object v7, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->ioy:Lcom/bytedance/sdk/openadsdk/common/ct;

    iget-object v8, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->at:Lcom/bytedance/sdk/openadsdk/uq/twf;

    const/4 v9, 0x1

    move-object v3, p0

    invoke-direct/range {v2 .. v9}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm$2;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/uxe;Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/common/ct;Lcom/bytedance/sdk/openadsdk/uq/twf;Z)V

    iput-object v2, v3, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->vs:Lcom/bytedance/sdk/openadsdk/core/widget/kgy/ct;

    .line 288
    iget-object v0, v3, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->rz:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {v0, v2}, Lcom/bytedance/sdk/component/ra/fi;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 289
    iget-object v0, v3, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->vs:Lcom/bytedance/sdk/openadsdk/core/widget/kgy/ct;

    iget-object v1, v3, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/widget/kgy/ct;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    .line 290
    iget-object v0, v3, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->vs:Lcom/bytedance/sdk/openadsdk/core/widget/kgy/ct;

    iget-object v1, v3, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->gf:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/widget/kgy/ct;->kgy(Ljava/lang/String;)V

    .line 291
    iget-object v0, v3, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->rz:Lcom/bytedance/sdk/component/ra/fi;

    new-instance v1, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm$3;

    iget-object v2, v3, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/uxe;

    iget-object v4, v3, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->at:Lcom/bytedance/sdk/openadsdk/uq/twf;

    iget-object v5, v3, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->ioy:Lcom/bytedance/sdk/openadsdk/common/ct;

    invoke-direct {v1, p0, v2, v4, v5}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm$3;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;Lcom/bytedance/sdk/openadsdk/core/uxe;Lcom/bytedance/sdk/openadsdk/uq/twf;Lcom/bytedance/sdk/openadsdk/common/ct;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/ra/fi;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 302
    iget-object v0, v3, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->nu:Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;

    if-nez v0, :cond_3

    .line 303
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->kgy()Landroid/content/Context;

    move-result-object v0

    iget-object v1, v3, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->gf:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/uq;->kgy(Landroid/content/Context;Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;

    move-result-object v0

    iput-object v0, v3, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->nu:Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;

    .line 305
    :cond_3
    iget-object v0, v3, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->rz:Lcom/bytedance/sdk/component/ra/fi;

    new-instance v1, Lcom/bytedance/sdk/openadsdk/core/ahm/yo;

    iget-object v2, v3, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->nu:Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;

    iget-object v4, v3, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-direct {v1, v2, v4}, Lcom/bytedance/sdk/openadsdk/core/ahm/yo;-><init>(Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/ra/fi;->setDownloadListener(Landroid/webkit/DownloadListener;)V

    .line 306
    iget-object v0, v3, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->rz:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ra/fi;->getWebView()Landroid/webkit/WebView;

    move-result-object v1

    const/16 v2, 0x2070

    invoke-static {v1, v2}, Lcom/bytedance/sdk/openadsdk/utils/sx;->kgy(Landroid/webkit/WebView;I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/ra/fi;->setUserAgentString(Ljava/lang/String;)V

    .line 309
    iget-object v0, v3, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->rz:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ra/fi;->getWebView()Landroid/webkit/WebView;

    move-result-object v0

    new-instance v1, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm$4;

    invoke-direct {v1, p0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm$4;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setOnScrollChangeListener(Landroid/view/View$OnScrollChangeListener;)V

    .line 319
    iget-object v0, v3, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->rz:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ra/fi;->getWebView()Landroid/webkit/WebView;

    move-result-object v0

    new-instance v1, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm$5;

    invoke-direct {v1, p0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm$5;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 339
    iget-object v0, v3, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->rz:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ra/fi;->getWebView()Landroid/webkit/WebView;

    move-result-object v0

    iget-object v1, v3, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->kgy:Lcom/bytedance/sdk/openadsdk/core/ahm/ahm;

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 340
    iget-object v0, v3, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v1, v3, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->gf:Ljava/lang/String;

    iget v2, v3, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->ay:I

    invoke-static {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/uq/rz;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;I)V

    return-void

    :cond_4
    move-object v3, p0

    return-void
.end method

.method static synthetic rz(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;)Ljava/lang/String;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->gf:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic sx(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;)I
    .locals 0

    .line 64
    iget p0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->sx:I

    return p0
.end method

.method static synthetic twf(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;)I
    .locals 2

    .line 64
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->fpp:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->fpp:I

    return v0
.end method

.method static synthetic um(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;)Lcom/bytedance/sdk/component/ra/fi;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->rz:Lcom/bytedance/sdk/component/ra/fi;

    return-object p0
.end method

.method static synthetic uq(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;)J
    .locals 2

    .line 64
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->ct:J

    return-wide v0
.end method

.method static synthetic vs(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;)Landroid/app/Activity;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->yo:Landroid/app/Activity;

    return-object p0
.end method

.method static synthetic xh(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;)Z
    .locals 0

    .line 64
    iget-boolean p0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->kus:Z

    return p0
.end method

.method static synthetic yo(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;)Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/uq;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->uq:Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/uq;

    return-object p0
.end method


# virtual methods
.method public ahm()V
    .locals 6

    .line 154
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->fpz()Lcom/bytedance/sdk/openadsdk/core/model/gm;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 157
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->fpz()Lcom/bytedance/sdk/openadsdk/core/model/gm;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/gm;->kgy()J

    move-result-wide v0

    .line 158
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/kus;->rz()Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm$1;

    invoke-direct {v3, p0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm$1;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;)V

    const-wide/16 v4, 0x3e8

    mul-long/2addr v0, v4

    invoke-virtual {v2, v3, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    :goto_0
    return-void
.end method

.method public ct()V
    .locals 5

    .line 367
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->uq:Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/uq;

    if-eqz v0, :cond_2

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->rz:Lcom/bytedance/sdk/component/ra/fi;

    if-nez v1, :cond_0

    goto :goto_0

    .line 370
    :cond_0
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/uq;->noq()F

    move-result v0

    .line 371
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->uq:Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/uq;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/uq;->yo()F

    move-result v1

    .line 372
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->uq:Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/uq;

    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/uq;->fi()F

    move-result v2

    .line 373
    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->uq:Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/uq;

    invoke-virtual {v3}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/uq;->gf()F

    move-result v3

    .line 374
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    float-to-int v2, v2

    float-to-int v3, v3

    invoke-direct {v4, v2, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    float-to-int v0, v0

    .line 375
    iput v0, v4, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    float-to-int v0, v1

    .line 376
    iput v0, v4, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 377
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->rz:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {v0, v4}, Lcom/bytedance/sdk/component/ra/fi;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 378
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->rz:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ra/fi;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 379
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->rz:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ra/fi;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->rz:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 381
    :cond_1
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->rz:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->addView(Landroid/view/View;)V

    :cond_2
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
    .locals 1

    .line 466
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->at:Lcom/bytedance/sdk/openadsdk/uq/twf;

    if-eqz v0, :cond_0

    .line 467
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/uq/twf;->yo()V

    :cond_0
    return-void
.end method

.method public gf()V
    .locals 1

    .line 472
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->at:Lcom/bytedance/sdk/openadsdk/uq/twf;

    if-eqz v0, :cond_0

    .line 473
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/uq/twf;->fi()V

    :cond_0
    return-void
.end method

.method public kgy()V
    .locals 11

    .line 143
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    .line 144
    new-instance v1, Lcom/bytedance/sdk/component/ra/fi;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->yo:Landroid/app/Activity;

    sget-object v3, Lcom/bytedance/sdk/component/ra/fi$rz;->ra:Lcom/bytedance/sdk/component/ra/fi$rz;

    invoke-direct {v1, v2, v3}, Lcom/bytedance/sdk/component/ra/fi;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/component/ra/fi$rz;)V

    iput-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->rz:Lcom/bytedance/sdk/component/ra/fi;

    .line 146
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->ra()V

    .line 147
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v1}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ct(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 148
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->ahm()V

    .line 150
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    sub-long v5, v1, v3

    iget-object v7, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v8, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->gf:Ljava/lang/String;

    iget-object v9, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->xh:Lcom/bykv/vk/openvk/preload/falconx/loader/ILoader;

    iget-object v10, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->dg:Ljava/lang/String;

    invoke-static/range {v5 .. v10}, Lcom/bytedance/sdk/openadsdk/uq/rz$kgy;->kgy(JLcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Lcom/bykv/vk/openvk/preload/falconx/loader/ILoader;Ljava/lang/String;)V

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/uq;)V
    .locals 7

    .line 108
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->uq:Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/uq;

    .line 109
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/uq;->ra()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->gf:Ljava/lang/String;

    .line 110
    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/utils/ftg;->kgy(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->ra:I

    .line 111
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-eqz p1, :cond_0

    .line 112
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->gj()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->dg:Ljava/lang/String;

    .line 114
    :cond_0
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->dg:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    const/4 v0, 0x2

    if-nez p1, :cond_2

    .line 115
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/yo/ahm;->kgy()Lcom/bytedance/sdk/openadsdk/yo/ahm;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/yo/ahm;->ahm()Lcom/bykv/vk/openvk/preload/falconx/loader/ILoader;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->xh:Lcom/bykv/vk/openvk/preload/falconx/loader/ILoader;

    .line 116
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/yo/ahm;->kgy()Lcom/bytedance/sdk/openadsdk/yo/ahm;

    move-result-object p1

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->xh:Lcom/bykv/vk/openvk/preload/falconx/loader/ILoader;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->dg:Ljava/lang/String;

    invoke-virtual {p1, v1, v2}, Lcom/bytedance/sdk/openadsdk/yo/ahm;->kgy(Lcom/bykv/vk/openvk/preload/falconx/loader/ILoader;Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->gm:I

    if-lez p1, :cond_1

    move p1, v0

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    .line 117
    :goto_0
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->ay:I

    .line 120
    :cond_2
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    .line 121
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->gf:Ljava/lang/String;

    const-string v2, "landingpage_endcard"

    .line 122
    invoke-static {v1, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_3

    goto :goto_1

    :cond_3
    const/4 v0, 0x1

    :goto_1
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 121
    const-string v1, "click_scence"

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 123
    const-string v0, "dynamic_show_type"

    const/16 v1, 0xb

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 124
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 126
    :try_start_0
    const-string v0, "render_sequence"

    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    .line 127
    const-string v1, "UuAkgSe9fcY="

    const/16 v3, 0x7f

    const-string v4, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48erThU4CibF/J7wpdLxVnCBK4hXfdjmQKybdeBTdI="

    const-string v5, "buAkkxqQaMmEQ9lavBCnLQ=="

    invoke-static {v0, v4, v5, v1, v3}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 130
    :goto_2
    const-string v0, "pag_json_data"

    invoke-interface {p1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 131
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->yo:Landroid/app/Activity;

    const v1, 0x1020002

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 132
    new-instance v1, Lcom/bytedance/sdk/openadsdk/core/ahm/ahm;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->yo:Landroid/app/Activity;

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->gf:Ljava/lang/String;

    .line 133
    invoke-static {v4}, Lcom/bytedance/sdk/openadsdk/utils/ftg;->kgy(Ljava/lang/String;)I

    move-result v5

    const/4 v6, 0x1

    invoke-direct/range {v1 .. v6}, Lcom/bytedance/sdk/openadsdk/core/ahm/ahm;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;IZ)V

    iput-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->kgy:Lcom/bytedance/sdk/openadsdk/core/ahm/ahm;

    .line 134
    invoke-virtual {v1, p1}, Lcom/bytedance/sdk/openadsdk/core/ahm/ahm;->kgy(Ljava/util/Map;)V

    .line 135
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->kgy:Lcom/bytedance/sdk/openadsdk/core/ahm/ahm;

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/core/ahm/ahm;->ahm(Landroid/view/View;)V

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V
    .locals 0

    .line 104
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    return-void
.end method

.method public noq()Z
    .locals 1

    .line 426
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->noq:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    return v0
.end method

.method protected onMeasure(II)V
    .locals 1
    .param p1, "widthMeasureSpec"    # I
    .param p2, "heightMeasureSpec"    # I

    const-string v0, "com.bytedance.sdk"

    const/4 v0, 0x1

    if-nez v0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, v0, v0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->setMeasuredDimension(II)V

    return-void

    :cond_0
    invoke-super {p0, p1, p2}, Lcom/bytedance/sdk/openadsdk/core/ct/rz;->onMeasure(II)V

    const-string v0, "com.bytedance.sdk"

    invoke-static {v0, p0, p1, p2}, Lcom/safedk/android/analytics/brandsafety/creatives/CreativeInfoManager;->viewOnMeasure(Ljava/lang/String;Landroid/view/View;II)V

    return-void
.end method

.method public rz()V
    .locals 4

    .line 346
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->uq:Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/uq;

    if-nez v0, :cond_0

    goto :goto_0

    .line 349
    :cond_0
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->kgy()V

    .line 350
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->uq:Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/uq;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/uq;->ct()Ljava/lang/String;

    move-result-object v0

    .line 351
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 352
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->fpz:Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ct;

    if-eqz v0, :cond_1

    .line 353
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->uq:Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/uq;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/uq;->ahm()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x3

    const/4 v3, -0x2

    invoke-interface {v0, v1, v2, v3}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ct;->kgy(Ljava/lang/String;II)V

    :cond_1
    :goto_0
    return-void

    .line 358
    :cond_2
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->rz:Lcom/bytedance/sdk/component/ra/fi;

    invoke-static {v1, v0}, Lcom/bytedance/sdk/openadsdk/utils/ioy;->kgy(Lcom/bytedance/sdk/component/ra/fi;Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 359
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->twf:Z

    return-void
.end method

.method public setLoadStatusListener(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ct;)V
    .locals 0

    .line 139
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->fpz:Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ct;

    return-void
.end method

.method public uq()Z
    .locals 1

    .line 363
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->twf:Z

    return v0
.end method

.method public yo()V
    .locals 2

    .line 455
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->rz:Lcom/bytedance/sdk/component/ra/fi;

    if-eqz v0, :cond_0

    .line 456
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->wy:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 457
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->rz:Lcom/bytedance/sdk/component/ra/fi;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/ra/fi;->setVisibility(I)V

    .line 458
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->rz:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ra/fi;->getWebView()Landroid/webkit/WebView;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/mca;->kgy(Landroid/webkit/WebView;)V

    :cond_0
    return-void
.end method
