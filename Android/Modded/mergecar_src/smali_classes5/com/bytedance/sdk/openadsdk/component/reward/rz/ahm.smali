.class public abstract Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/component/utils/ft$kgy;
.implements Lcom/bytedance/sdk/openadsdk/api/PAGExpressAdWrapperListener;
.implements Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy;
.implements Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ct;


# instance fields
.field public ahm:Z

.field protected final at:Lcom/bytedance/sdk/component/utils/ft;

.field private ay:Z

.field protected ct:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

.field protected dg:Z

.field protected fi:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/uq;

.field private fpp:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/yo;

.field private fpz:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private ft:Z

.field protected gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/at;

.field private gm:Lcom/bytedance/sdk/openadsdk/core/ct/rz;

.field private ioy:Landroid/view/ViewGroup;

.field private jpc:Ljava/util/concurrent/atomic/AtomicBoolean;

.field protected kgy:Ljava/lang/String;

.field protected kus:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private lqi:Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;

.field protected noq:Ljava/lang/String;

.field protected nu:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/rz;

.field protected ra:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/kgy;

.field protected rz:Z

.field private sx:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/kgy;

.field protected twf:Landroid/content/Context;

.field private um:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/ct;

.field protected uq:Landroid/app/Activity;

.field protected vs:J

.field private final xh:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Landroid/view/ViewGroup;Ljava/lang/String;)V
    .locals 7

    .line 101
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 64
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->xh:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 66
    iput-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->rz:Z

    .line 83
    iput-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->ay:Z

    .line 84
    new-instance v0, Lcom/bytedance/sdk/component/utils/ft;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v0, v2, p0}, Lcom/bytedance/sdk/component/utils/ft;-><init>(Landroid/os/Looper;Lcom/bytedance/sdk/component/utils/ft$kgy;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->at:Lcom/bytedance/sdk/component/utils/ft;

    .line 88
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->kus:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 93
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->fpz:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 95
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->jpc:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 98
    iput-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->ft:Z

    .line 102
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->uq:Landroid/app/Activity;

    .line 103
    iput-object p3, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->ct:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 104
    iput-object p4, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->noq:Ljava/lang/String;

    .line 105
    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->twf:Landroid/content/Context;

    .line 106
    iput-object p5, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->ioy:Landroid/view/ViewGroup;

    .line 107
    new-instance p2, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/uq;

    invoke-direct {p2, p0, p1, p3, p4}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/uq;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;Landroid/app/Activity;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;)V

    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->fi:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/uq;

    .line 108
    new-instance v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;

    invoke-virtual {p1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    move-object v6, p0

    move-object v4, p1

    move-object v2, p3

    move-object v3, p4

    move-object v1, p5

    invoke-direct/range {v0 .. v6}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;-><init>(Landroid/view/ViewGroup;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Landroid/app/Activity;Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;)V

    move-object p1, v3

    move-object p2, v4

    iput-object v0, v6, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;

    .line 109
    new-instance v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/at;

    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->tpu()I

    move-result v3

    iget-boolean v4, v6, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->ahm:Z

    const/4 v5, 0x0

    move-object v1, p2

    invoke-direct/range {v0 .. v5}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/at;-><init>(Landroid/app/Activity;Lcom/bytedance/sdk/openadsdk/core/model/ioy;IZLcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;)V

    iput-object v0, v6, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/at;

    .line 111
    new-instance p3, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/ct;

    invoke-direct {p3, p0, p2, v2}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/ct;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;Landroid/app/Activity;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    iput-object p3, v6, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->um:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/ct;

    .line 112
    new-instance p3, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/yo;

    invoke-direct {p3, v2}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/yo;-><init>(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    iput-object p3, v6, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->fpp:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/yo;

    .line 113
    new-instance p3, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/kgy;

    invoke-direct {p3, p5, p2}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/kgy;-><init>(Landroid/view/ViewGroup;Landroid/content/Context;)V

    iput-object p3, v6, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->sx:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/kgy;

    .line 114
    new-instance p3, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/kgy;

    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->tpu()I

    move-result p4

    invoke-direct {p3, p2, v2, p4, p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/kgy;-><init>(Landroid/app/Activity;Lcom/bytedance/sdk/openadsdk/core/model/ioy;ILjava/lang/String;)V

    iput-object p3, v6, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->ra:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/kgy;

    .line 115
    iput-object p6, v6, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->kgy:Ljava/lang/String;

    .line 117
    new-instance p1, Lcom/bytedance/sdk/openadsdk/core/ct/rz;

    invoke-direct {p1, p2}, Lcom/bytedance/sdk/openadsdk/core/ct/rz;-><init>(Landroid/content/Context;)V

    iput-object p1, v6, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->gm:Lcom/bytedance/sdk/openadsdk/core/ct/rz;

    .line 118
    new-instance p1, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/rz;

    iget-object p4, v6, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->gm:Lcom/bytedance/sdk/openadsdk/core/ct/rz;

    iget-object p6, v6, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;

    move-object p3, v2

    invoke-direct/range {p1 .. p6}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/rz;-><init>(Landroid/app/Activity;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Landroid/view/ViewGroup;Landroid/view/ViewGroup;Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;)V

    iput-object p1, v6, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->nu:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/rz;

    .line 119
    invoke-virtual {p1, p0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/rz;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ct;)V

    .line 121
    iget-object p1, v6, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->fi:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/uq;

    invoke-virtual {p1, p0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/uq;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy;)V

    .line 122
    iget-object p1, v6, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;

    invoke-virtual {p1, p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;->kgy(Lcom/bytedance/sdk/openadsdk/api/PAGExpressAdWrapperListener;)V

    .line 124
    iget-object p1, v6, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->ra:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/kgy;

    invoke-virtual {p0, v2}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Lcom/bytedance/sdk/openadsdk/core/ahm/ct;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/core/ahm/ct;)V

    .line 126
    iget-object p1, v6, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/at;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/at;->kgy()V

    return-void
.end method

.method static synthetic ahm(Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;)Z
    .locals 0

    .line 56
    iget-boolean p0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->ft:Z

    return p0
.end method

.method private ay()V
    .locals 3

    .line 458
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->fi:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/uq;

    if-eqz v0, :cond_1

    .line 459
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 460
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;->ahm()Lcom/bytedance/sdk/openadsdk/core/gf/gm;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 461
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;->ahm()Lcom/bytedance/sdk/openadsdk/core/gf/gm;

    move-result-object v1

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->ct:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v1, v0, v2}, Lcom/bytedance/sdk/openadsdk/core/gf/gm;->kgy(Lorg/json/JSONObject;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Lorg/json/JSONObject;

    move-result-object v0

    .line 463
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->vs:J

    .line 464
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->fi:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/uq;

    invoke-virtual {v1, v0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/uq;->kgy(Lorg/json/JSONObject;)V

    :cond_1
    return-void
.end method

.method private gm()V
    .locals 2

    .line 259
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->sx:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/kgy;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->kus:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 260
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/fi;->yo()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->ft:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 263
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->sx:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/kgy;

    new-instance v1, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm$3;

    invoke-direct {v1, p0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm$3;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/ahm$kgy;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private ioy()V
    .locals 7

    .line 494
    const-string v0, "BaseManagerBundle"

    const-string v1, "removeLoadingPage: "

    invoke-static {v0, v1}, Lcom/bytedance/sdk/component/utils/sx;->kgy(Ljava/lang/String;Ljava/lang/String;)V

    .line 496
    :try_start_0
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->ra:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/kgy;

    if-eqz v2, :cond_0

    .line 497
    const-string v3, "destroy"

    invoke-virtual {v2, v3}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/kgy;->kgy(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v2

    .line 499
    const-string v3, "X+s+gRGzcOuPS9NUghaQKVzr"

    const/16 v4, 0x1f3

    const-string v5, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48erThU4CibF/J7wpdLxVnCBK4hXfc="

    const-string v6, "buAkkxqeaNSFfdJfoRCuKVzrP7cWsm3LhQ=="

    invoke-static {v2, v5, v6, v3, v4}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 500
    invoke-static {v0, v1, v2}, Lcom/bytedance/sdk/component/utils/sx;->kgy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 501
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->ra:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/kgy;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/kgy;->yo()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 502
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->ra:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/kgy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/kgy;->yo()Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    :cond_0
    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;)Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/ct;
    .locals 0

    .line 56
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->um:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/ct;

    return-object p0
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;Ljava/lang/String;)V
    .locals 0

    .line 56
    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->kgy(Ljava/lang/String;)V

    return-void
.end method

.method private kgy(Ljava/lang/String;)V
    .locals 3

    .line 519
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->ra:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/kgy;

    if-eqz v0, :cond_0

    .line 520
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->lqi()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2, p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/kgy;->kgy(JLjava/lang/String;)V

    :cond_0
    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;Z)Z
    .locals 0

    .line 56
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->ft:Z

    return p1
.end method

.method private lqi()J
    .locals 9

    .line 508
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->uq()Lcom/bytedance/sdk/openadsdk/core/settings/nu;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->uxe()I

    move-result v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-long v0, v0

    .line 509
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->ct:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v2}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ct(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v2

    const-wide/16 v3, 0x3e8

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->ct:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-eqz v2, :cond_0

    .line 510
    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->fpz()Lcom/bytedance/sdk/openadsdk/core/model/gm;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 511
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->ct:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->fpz()Lcom/bytedance/sdk/openadsdk/core/model/gm;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/core/model/gm;->kgy()J

    move-result-wide v5

    const-wide/16 v7, 0x0

    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v5

    mul-long/2addr v5, v3

    .line 513
    invoke-static {v0, v1, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    :cond_0
    add-long/2addr v0, v3

    return-wide v0
.end method

.method static synthetic rz(Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;)Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/kgy;
    .locals 0

    .line 56
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->sx:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/kgy;

    return-object p0
.end method

.method private sx()V
    .locals 4

    .line 211
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->ra:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/kgy;

    if-nez v0, :cond_0

    goto :goto_0

    .line 214
    :cond_0
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/kgy;->kgy()V

    .line 215
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->ra:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/kgy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/kgy;->yo()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 216
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->ioy:Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->ra:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/kgy;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/kgy;->yo()Landroid/view/View;

    move-result-object v1

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 218
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->ra:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/kgy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/kgy;->rz()V

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public ahm()V
    .locals 3

    .line 373
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->xh:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 376
    :cond_0
    const-string v0, "invoke callback onShow, "

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "BVA"

    invoke-static {v1, v0}, Lcom/bytedance/sdk/component/utils/sx;->kgy(Ljava/lang/String;Ljava/lang/String;)V

    .line 377
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->nu()V

    return-void
.end method

.method public ahm(Landroid/os/Bundle;)V
    .locals 1

    .line 143
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->fi:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/uq;

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/uq;->kgy()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 144
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->ct:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ra(Z)V

    .line 146
    :cond_0
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->xh:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 147
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->ct:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->fi(Z)V

    :cond_1
    return-void
.end method

.method public ahm(Z)V
    .locals 0

    .line 525
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->rz:Z

    return-void
.end method

.method protected abstract at()V
.end method

.method protected ct()V
    .locals 3

    .line 223
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;

    if-nez v0, :cond_0

    goto :goto_0

    .line 226
    :cond_0
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;->ahm()Lcom/bytedance/sdk/openadsdk/core/gf/gm;

    move-result-object v0

    .line 228
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;

    invoke-virtual {v1, p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy;)V

    if-eqz v0, :cond_1

    .line 231
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->fpp:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/yo;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/gm;->getWebView()Lcom/bytedance/sdk/component/ra/fi;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/yo;->kgy(Landroid/view/ViewGroup;)V

    .line 232
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->fpp:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/yo;

    invoke-virtual {v1, v2}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/rz/gf;)V

    .line 233
    new-instance v1, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm$2;

    invoke-direct {v1, p0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm$2;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/gf/gm;->setJsbLandingPageOpenListener(Lcom/bytedance/sdk/openadsdk/core/widget/noq;)V

    :cond_1
    :goto_0
    return-void
.end method

.method protected abstract dg()V
.end method

.method public fi()V
    .locals 4

    .line 305
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->ioy()V

    .line 306
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->fi:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/uq;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/uq;->kgy()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->fi:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/uq;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/uq;->ahm()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_1

    .line 307
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->um()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->fpp()Z

    move-result v0

    if-nez v0, :cond_1

    .line 308
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->fi:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/uq;

    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/uq;->ahm()J

    move-result-wide v2

    sub-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    .line 310
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;->ahm()Lcom/bytedance/sdk/openadsdk/core/gf/gm;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 311
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;->ahm()Lcom/bytedance/sdk/openadsdk/core/gf/gm;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/gf/gm;->getAdShowTime()Lcom/bytedance/sdk/openadsdk/uq/yo;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 313
    :goto_0
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->ct:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->noq:Ljava/lang/String;

    invoke-static {v0, v2, v3, v1}, Lcom/bytedance/sdk/openadsdk/uq/rz;->kgy(Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/uq/yo;)V

    .line 315
    :cond_1
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->um:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/ct;

    if-eqz v0, :cond_2

    .line 316
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/ct;->kgy()V

    .line 318
    :cond_2
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;

    if-eqz v0, :cond_3

    .line 319
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;->noq()V

    .line 321
    :cond_3
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/utils/dg;->kgy()V

    return-void
.end method

.method protected fpp()Z
    .locals 1

    .line 642
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 645
    :cond_0
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;->fi()Z

    move-result v0

    return v0
.end method

.method public gf()V
    .locals 1

    .line 327
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/at;

    if-eqz v0, :cond_0

    .line 328
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/at;->ahm()V

    :cond_0
    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Lcom/bytedance/sdk/openadsdk/core/ahm/ct;
    .locals 7

    .line 578
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->lqi:Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;

    if-nez v0, :cond_0

    .line 579
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->uq:Landroid/app/Activity;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->noq:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/uq;->kgy(Landroid/content/Context;Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->lqi:Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;

    .line 582
    :cond_0
    new-instance v1, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm$6;

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->uq:Landroid/app/Activity;

    iget-object v5, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->noq:Ljava/lang/String;

    const-string v0, "rewarded_video"

    invoke-static {v5, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x7

    goto :goto_0

    :cond_1
    const/4 v0, 0x5

    :goto_0
    move-object v2, p0

    move-object v4, p1

    move v6, v0

    invoke-direct/range {v1 .. v6}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm$6;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;I)V

    .line 595
    iget-object p1, v2, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->lqi:Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;

    invoke-virtual {v1, p1}, Lcom/bytedance/sdk/openadsdk/core/ahm/ct;->kgy(Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;)V

    return-object v1
.end method

.method public kgy()V
    .locals 4

    .line 357
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->ra()V

    .line 358
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->ct:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->tca()V

    .line 359
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->ct:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->uq(Z)V

    .line 360
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->ct:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ct(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->um()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->fpp()Z

    move-result v0

    if-nez v0, :cond_0

    .line 361
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->ct:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->noq:Ljava/lang/String;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->nge()J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Lcom/bytedance/sdk/openadsdk/uq/rz;->ahm(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;J)V

    :cond_0
    return-void
.end method

.method public kgy(Landroid/os/Bundle;)V
    .locals 3

    .line 131
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->ct:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->twf:Landroid/content/Context;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->noq:Ljava/lang/String;

    invoke-static {p1, v0, v1, p0}, Lcom/bytedance/sdk/openadsdk/utils/dg;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Landroid/content/Context;Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;)V

    .line 132
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->sx()V

    .line 133
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->ct:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ct(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 134
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->ra:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/kgy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/kgy;->ahm()V

    .line 136
    :cond_0
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->ioy:Landroid/view/ViewGroup;

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->gm:Lcom/bytedance/sdk/openadsdk/core/ct/rz;

    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 138
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->gm:Lcom/bytedance/sdk/openadsdk/core/ct/rz;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/core/ct/rz;->setVisibility(I)V

    return-void
.end method

.method public kgy(Landroid/os/Message;)V
    .locals 0

    return-void
.end method

.method public kgy(Ljava/lang/String;II)V
    .locals 2

    .line 602
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;

    if-eqz v0, :cond_5

    .line 603
    invoke-virtual {v0, p1, p2, p3}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;->kgy(Ljava/lang/String;II)V

    const/4 p1, 0x2

    if-eq p2, p1, :cond_0

    const/4 p3, 0x3

    if-ne p2, p3, :cond_5

    .line 605
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 606
    iget-object p3, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->jpc:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x1

    invoke-virtual {p3, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 607
    iget-object p3, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->kus:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p3

    const/4 v1, 0x0

    if-eqz p3, :cond_3

    iget-object p3, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->ct:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {p3}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ct(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result p3

    if-eqz p3, :cond_3

    iget-object p3, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->fpz:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p3

    if-nez p3, :cond_3

    .line 608
    iget-object p3, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->fpz:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p3, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 609
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->ay()V

    .line 610
    iget-object p3, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->gm:Lcom/bytedance/sdk/openadsdk/core/ct/rz;

    if-eqz p3, :cond_1

    .line 611
    invoke-virtual {p3, v1}, Lcom/bytedance/sdk/openadsdk/core/ct/rz;->setVisibility(I)V

    .line 613
    :cond_1
    iget-object p3, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->nu:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/rz;

    if-eqz p3, :cond_2

    if-ne p2, p1, :cond_2

    .line 614
    invoke-virtual {p3}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/rz;->kgy()V

    .line 616
    :cond_2
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->ra:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/kgy;

    if-eqz p1, :cond_5

    .line 617
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/kgy;->uq()V

    .line 618
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->ra:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/kgy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/kgy;->ct()V

    return-void

    .line 621
    :cond_3
    iget-object p3, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->gm:Lcom/bytedance/sdk/openadsdk/core/ct/rz;

    if-eqz p3, :cond_4

    .line 622
    invoke-virtual {p3, v1}, Lcom/bytedance/sdk/openadsdk/core/ct/rz;->setVisibility(I)V

    .line 624
    :cond_4
    iget-object p3, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->nu:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/rz;

    if-eqz p3, :cond_5

    if-ne p2, p1, :cond_5

    .line 625
    invoke-virtual {p3}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/rz;->kgy()V

    :cond_5
    return-void
.end method

.method public kgy(Z)V
    .locals 3

    .line 336
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->fi:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/uq;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->um()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->fpp()Z

    move-result v0

    if-nez v0, :cond_1

    .line 337
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;->ahm()Lcom/bytedance/sdk/openadsdk/core/gf/gm;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 338
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;->ahm()Lcom/bytedance/sdk/openadsdk/core/gf/gm;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/gm;->getAdShowTime()Lcom/bytedance/sdk/openadsdk/uq/yo;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 340
    :goto_0
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->fi:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/uq;

    invoke-virtual {v1, p1, v0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/uq;->kgy(ZLcom/bytedance/sdk/openadsdk/uq/yo;)V

    .line 341
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->fi:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/uq;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->ct:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->noq:Ljava/lang/String;

    invoke-virtual {v0, p1, v1, v2}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/uq;->kgy(ZLcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method protected abstract kgy(ZILjava/lang/String;ILjava/lang/String;ILcom/bytedance/sdk/openadsdk/core/model/ioy;)V
.end method

.method protected kus()V
    .locals 0

    return-void
.end method

.method public noq()V
    .locals 2

    .line 246
    const-string v0, "BaseManagerBundle"

    const-string v1, "onPause: "

    invoke-static {v0, v1}, Lcom/bytedance/sdk/component/utils/sx;->kgy(Ljava/lang/String;Ljava/lang/String;)V

    .line 247
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;

    if-eqz v0, :cond_0

    .line 248
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;->uq()V

    .line 250
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->sx:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/kgy;

    if-eqz v0, :cond_1

    .line 251
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/kgy;->rz()V

    :cond_1
    return-void
.end method

.method protected nu()V
    .locals 1

    .line 381
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->at()V

    .line 382
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;->ahm()Lcom/bytedance/sdk/openadsdk/core/gf/gm;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 383
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;->ahm()Lcom/bytedance/sdk/openadsdk/core/gf/gm;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/gm;->sx()V

    :cond_0
    return-void
.end method

.method public onAdClicked()V
    .locals 0

    return-void
.end method

.method public onAdDismissed()V
    .locals 0

    return-void
.end method

.method public onAdShow(Landroid/view/View;I)V
    .locals 0

    return-void
.end method

.method public onRenderFail(Landroid/view/View;Ljava/lang/String;I)V
    .locals 0

    .line 474
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->kus:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method

.method public onRenderSuccess(Landroid/view/View;FF)V
    .locals 0

    .line 396
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->kus:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 397
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->ct:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ct(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 398
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->jpc:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->fpz:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-nez p1, :cond_1

    .line 399
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->fpz:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, p2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 400
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->ay()V

    .line 401
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->nu:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/rz;

    if-eqz p1, :cond_0

    .line 402
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/rz;->kgy()V

    .line 404
    :cond_0
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->ra:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/kgy;

    if-eqz p1, :cond_3

    .line 405
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/kgy;->ct()V

    .line 406
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->ra:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/kgy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/kgy;->uq()V

    goto :goto_0

    .line 409
    :cond_1
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->ra:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/kgy;

    if-eqz p1, :cond_3

    .line 410
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/kgy;->ahm()V

    goto :goto_0

    .line 415
    :cond_2
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->ay()V

    .line 416
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->ra:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/kgy;

    if-eqz p1, :cond_3

    .line 417
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/kgy;->ct()V

    .line 418
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->ra:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/kgy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/kgy;->uq()V

    .line 422
    :cond_3
    :goto_0
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->sx:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/kgy;

    if-eqz p1, :cond_4

    invoke-static {}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/fi;->yo()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 423
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->sx:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/kgy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/kgy;->kgy()V

    .line 424
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->sx:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/kgy;

    new-instance p2, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm$4;

    invoke-direct {p2, p0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm$4;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;)V

    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/kgy;->kgy(Landroid/view/View$OnClickListener;)V

    .line 436
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->gm()V

    .line 437
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;

    new-instance p2, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm$5;

    invoke-direct {p2, p0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm$5;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;)V

    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/rz/uq;)V

    .line 452
    :cond_4
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->ct:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-eqz p1, :cond_5

    .line 453
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->uq:Landroid/app/Activity;

    iget-object p3, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->ioy:Landroid/view/ViewGroup;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->wh()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/ioy/kgy/kgy;->kgy(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p3, p1}, Lcom/bytedance/sdk/openadsdk/ioy/kgy/kgy;->kgy(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)V

    :cond_5
    return-void
.end method

.method public ra()V
    .locals 2

    .line 366
    const-string v0, "invoke callback onAdClicked, "

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "BaseManagerBundle"

    invoke-static {v1, v0}, Lcom/bytedance/sdk/component/utils/sx;->kgy(Ljava/lang/String;Ljava/lang/String;)V

    .line 368
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->twf()V

    return-void
.end method

.method public rz()V
    .locals 2

    .line 158
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->uq()V

    .line 159
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/at;

    if-eqz v0, :cond_0

    .line 160
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->at:Lcom/bytedance/sdk/component/utils/ft;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/at;->kgy(Lcom/bytedance/sdk/component/utils/ft;)V

    .line 162
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->nu:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/rz;

    if-eqz v0, :cond_1

    .line 163
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/rz;->ahm()V

    .line 165
    :cond_1
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->gm()V

    return-void
.end method

.method public rz(Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method protected abstract twf()V
.end method

.method public um()Z
    .locals 1

    .line 635
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 638
    :cond_0
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;->yo()Z

    move-result v0

    return v0
.end method

.method protected uq()V
    .locals 2

    .line 170
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->ay:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 173
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->ct:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-nez v0, :cond_1

    :goto_0
    return-void

    :cond_1
    const/4 v0, 0x1

    .line 176
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->ay:Z

    .line 177
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->uq:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    .line 178
    new-instance v1, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm$1;

    invoke-direct {v1, p0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm$1;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public vs()Z
    .locals 1

    .line 529
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->rz:Z

    return v0
.end method

.method public xh()V
    .locals 6

    .line 540
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/lqi/ct;->fi()Z

    move-result v0

    const-string v1, "BVA"

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->uq:Landroid/app/Activity;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/Activity;->isChangingConfigurations()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 541
    const-string v0, "callback close is invoke by config change."

    invoke-static {v1, v0}, Lcom/bytedance/sdk/component/utils/sx;->kgy(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 545
    :cond_0
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->dg:Z

    if-nez v0, :cond_4

    const/4 v0, 0x1

    .line 546
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->dg:Z

    .line 548
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->ct:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-eqz v0, :cond_3

    .line 550
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->tp()Z

    move-result v0

    if-nez v0, :cond_3

    .line 551
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->ct:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->gf()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_1

    .line 553
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    sub-long/2addr v4, v0

    cmp-long v0, v4, v2

    if-lez v0, :cond_1

    .line 555
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->ct:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0, v4, v5}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ahm(J)V

    .line 558
    :cond_1
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->fi:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/uq;

    if-eqz v0, :cond_3

    .line 559
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 560
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;->ahm()Lcom/bytedance/sdk/openadsdk/core/gf/gm;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 561
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;->ahm()Lcom/bytedance/sdk/openadsdk/core/gf/gm;

    move-result-object v1

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->ct:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v1, v0, v2}, Lcom/bytedance/sdk/openadsdk/core/gf/gm;->kgy(Lorg/json/JSONObject;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Lorg/json/JSONObject;

    move-result-object v0

    .line 563
    :cond_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->vs:J

    .line 564
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->fi:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/uq;

    invoke-virtual {v1, v0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/uq;->kgy(Lorg/json/JSONObject;)V

    .line 571
    :cond_3
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->dg()V

    return-void

    .line 573
    :cond_4
    const-string v0, "invoke callback onAdClose has already been called "

    invoke-static {v1, v0}, Lcom/bytedance/sdk/component/utils/sx;->kgy(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public yo()V
    .locals 1

    .line 293
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->nu:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/rz;

    if-eqz v0, :cond_0

    .line 294
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/rz;->rz()V

    :cond_0
    return-void
.end method
