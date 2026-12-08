.class public Lcom/bytedance/sdk/openadsdk/component/yo;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/component/utils/ft$kgy;


# instance fields
.field private final ahm:Lcom/bytedance/sdk/openadsdk/core/ay;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/bytedance/sdk/openadsdk/core/ay<",
            "Lcom/bytedance/sdk/openadsdk/uq/kgy;",
            ">;"
        }
    .end annotation
.end field

.field private ct:I

.field private fi:I

.field private volatile gf:I

.field private final kgy:Landroid/content/Context;

.field private noq:Lcom/bytedance/sdk/openadsdk/AdSlot;

.field private nu:Z

.field private final ra:Lcom/bytedance/sdk/openadsdk/core/model/bmz;

.field private final rz:Lcom/bytedance/sdk/openadsdk/component/noq;

.field private final uq:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private yo:Lcom/bytedance/sdk/openadsdk/api/open/PAGAppOpenAdLoadListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 73
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->uq:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 64
    iput v1, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->ct:I

    .line 68
    iput v1, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->gf:I

    .line 69
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/model/bmz;

    invoke-direct {v0}, Lcom/bytedance/sdk/openadsdk/core/model/bmz;-><init>()V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->ra:Lcom/bytedance/sdk/openadsdk/core/model/bmz;

    if-eqz p1, :cond_0

    .line 75
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->kgy:Landroid/content/Context;

    goto :goto_0

    .line 77
    :cond_0
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->kgy()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->kgy:Landroid/content/Context;

    .line 79
    :goto_0
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->rz()Lcom/bytedance/sdk/openadsdk/core/ay;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->ahm:Lcom/bytedance/sdk/openadsdk/core/ay;

    .line 80
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->kgy:Landroid/content/Context;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/noq;->kgy(Landroid/content/Context;)Lcom/bytedance/sdk/openadsdk/component/noq;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->rz:Lcom/bytedance/sdk/openadsdk/component/noq;

    return-void
.end method

.method private ahm()V
    .locals 5

    .line 248
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/utils/mca;->ahm()Lcom/bytedance/sdk/openadsdk/utils/mca;

    move-result-object v0

    .line 249
    new-instance v1, Lcom/bytedance/sdk/openadsdk/core/model/ft;

    invoke-direct {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ft;-><init>()V

    .line 250
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->ra:Lcom/bytedance/sdk/openadsdk/core/model/bmz;

    iput-object v2, v1, Lcom/bytedance/sdk/openadsdk/core/model/ft;->nu:Lcom/bytedance/sdk/openadsdk/core/model/bmz;

    const/4 v2, 0x1

    .line 251
    iput v2, v1, Lcom/bytedance/sdk/openadsdk/core/model/ft;->uq:I

    const/4 v3, 0x2

    .line 252
    iput v3, v1, Lcom/bytedance/sdk/openadsdk/core/model/ft;->gf:I

    .line 253
    iput v2, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->gf:I

    .line 254
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->ahm:Lcom/bytedance/sdk/openadsdk/core/ay;

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->noq:Lcom/bytedance/sdk/openadsdk/AdSlot;

    new-instance v4, Lcom/bytedance/sdk/openadsdk/component/yo$4;

    invoke-direct {v4, p0, v0}, Lcom/bytedance/sdk/openadsdk/component/yo$4;-><init>(Lcom/bytedance/sdk/openadsdk/component/yo;Lcom/bytedance/sdk/openadsdk/utils/mca;)V

    const/4 v0, 0x3

    invoke-interface {v2, v3, v1, v0, v4}, Lcom/bytedance/sdk/openadsdk/core/ay;->kgy(Lcom/bytedance/sdk/openadsdk/AdSlot;Lcom/bytedance/sdk/openadsdk/core/model/ft;ILcom/bytedance/sdk/openadsdk/core/sx;)V

    return-void
.end method

.method private ahm(Lcom/bytedance/sdk/openadsdk/AdSlot;)V
    .locals 1

    const/4 v0, 0x1

    .line 134
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->gf:I

    .line 135
    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/component/yo;->rz(Lcom/bytedance/sdk/openadsdk/AdSlot;)V

    return-void
.end method

.method static synthetic ahm(Lcom/bytedance/sdk/openadsdk/component/yo;)V
    .locals 0

    .line 52
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/component/yo;->ahm()V

    return-void
.end method

.method static synthetic ct(Lcom/bytedance/sdk/openadsdk/component/yo;)Lcom/bytedance/sdk/openadsdk/component/noq;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->rz:Lcom/bytedance/sdk/openadsdk/component/noq;

    return-object p0
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/component/yo;I)I
    .locals 0

    .line 52
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->gf:I

    return p1
.end method

.method public static kgy(Landroid/content/Context;)Lcom/bytedance/sdk/openadsdk/component/yo;
    .locals 1

    .line 84
    new-instance v0, Lcom/bytedance/sdk/openadsdk/component/yo;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/openadsdk/component/yo;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/component/yo;)Lcom/bytedance/sdk/openadsdk/core/model/bmz;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->ra:Lcom/bytedance/sdk/openadsdk/core/model/bmz;

    return-object p0
.end method

.method private kgy()V
    .locals 2

    .line 238
    new-instance v0, Lcom/bytedance/sdk/openadsdk/component/yo$3;

    const-string v1, "tryGetAppOpenAdFromCache"

    invoke-direct {v0, p0, v1}, Lcom/bytedance/sdk/openadsdk/component/yo$3;-><init>(Lcom/bytedance/sdk/openadsdk/component/yo;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/utils/mw;->rz(Ljava/lang/Runnable;)V

    return-void
.end method

.method private kgy(Lcom/bytedance/sdk/openadsdk/component/ct/rz;)V
    .locals 10

    .line 396
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/ct/rz;->ahm()I

    move-result v0

    .line 397
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/ct/rz;->rz()I

    move-result v1

    .line 399
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->ra:Lcom/bytedance/sdk/openadsdk/core/model/bmz;

    invoke-static {v2, v1, v0}, Lcom/bytedance/sdk/openadsdk/component/uq/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/bmz;II)V

    .line 402
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->uq:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-virtual {v2, v3, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v2

    const/16 v5, 0x64

    if-nez v2, :cond_0

    if-ne v0, v4, :cond_8

    if-ne v1, v5, :cond_8

    .line 404
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->ra:Lcom/bytedance/sdk/openadsdk/core/model/bmz;

    iget-boolean v0, v0, Lcom/bytedance/sdk/openadsdk/core/model/bmz;->kgy:Z

    if-nez v0, :cond_8

    .line 406
    new-instance v0, Lcom/bytedance/sdk/openadsdk/component/ct/kgy;

    iget v1, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->ct:I

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/ct/rz;->uq()Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    move-result-object v2

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/ct/rz;->kgy()Lcom/bytedance/sdk/openadsdk/core/model/kgy;

    move-result-object v3

    invoke-direct {v0, v1, v2, v3}, Lcom/bytedance/sdk/openadsdk/component/ct/kgy;-><init>(ILcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/core/model/kgy;)V

    .line 407
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->kgy()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/bytedance/sdk/openadsdk/component/noq;->kgy(Landroid/content/Context;)Lcom/bytedance/sdk/openadsdk/component/noq;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/bytedance/sdk/openadsdk/component/noq;->kgy(Lcom/bytedance/sdk/openadsdk/component/ct/kgy;)V

    .line 409
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->nu:Z

    if-nez v0, :cond_8

    .line 410
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/ct/rz;->uq()Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    move-result-object p1

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->ra:Lcom/bytedance/sdk/openadsdk/core/model/bmz;

    invoke-static {p1, v4, v0}, Lcom/bytedance/sdk/openadsdk/component/uq/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;ILcom/bytedance/sdk/openadsdk/core/model/bmz;)V

    return-void

    :cond_0
    if-ne v0, v4, :cond_5

    if-ne v1, v5, :cond_1

    .line 416
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->ra:Lcom/bytedance/sdk/openadsdk/core/model/bmz;

    iget-boolean v0, v0, Lcom/bytedance/sdk/openadsdk/core/model/bmz;->kgy:Z

    if-nez v0, :cond_1

    .line 417
    new-instance v0, Lcom/bytedance/sdk/openadsdk/component/ct/kgy;

    iget v2, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->ct:I

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/ct/rz;->uq()Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    move-result-object v6

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/ct/rz;->kgy()Lcom/bytedance/sdk/openadsdk/core/model/kgy;

    move-result-object v7

    invoke-direct {v0, v2, v6, v7}, Lcom/bytedance/sdk/openadsdk/component/ct/kgy;-><init>(ILcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/core/model/kgy;)V

    .line 418
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->rz:Lcom/bytedance/sdk/openadsdk/component/noq;

    invoke-virtual {v2, v0}, Lcom/bytedance/sdk/openadsdk/component/noq;->kgy(Lcom/bytedance/sdk/openadsdk/component/ct/kgy;)V

    .line 420
    :cond_1
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->yo:Lcom/bytedance/sdk/openadsdk/api/open/PAGAppOpenAdLoadListener;

    const/16 v2, 0x65

    if-eqz v0, :cond_3

    .line 421
    new-instance v0, Lcom/bytedance/sdk/openadsdk/component/uq;

    iget-object v6, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->kgy:Landroid/content/Context;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/ct/rz;->uq()Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    move-result-object v7

    if-ne v1, v2, :cond_2

    move v8, v4

    goto :goto_0

    :cond_2
    move v8, v3

    :goto_0
    iget-object v9, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->noq:Lcom/bytedance/sdk/openadsdk/AdSlot;

    invoke-direct {v0, v6, v7, v8, v9}, Lcom/bytedance/sdk/openadsdk/component/uq;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;ZLcom/bytedance/sdk/openadsdk/AdSlot;)V

    .line 422
    iget-object v6, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->yo:Lcom/bytedance/sdk/openadsdk/api/open/PAGAppOpenAdLoadListener;

    invoke-interface {v6, v0}, Lcom/bytedance/sdk/openadsdk/api/open/PAGAppOpenAdLoadListener;->onAdLoaded(Ljava/lang/Object;)V

    :cond_3
    if-ne v1, v2, :cond_4

    .line 428
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/ct/rz;->uq()Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    move-result-object p1

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->ra:Lcom/bytedance/sdk/openadsdk/core/model/bmz;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/bmz;->kgy()Lcom/bytedance/sdk/openadsdk/utils/mca;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/utils/mca;->uq()J

    move-result-wide v0

    invoke-static {p1, v0, v1}, Lcom/bytedance/sdk/openadsdk/component/uq/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;J)V

    return-void

    :cond_4
    if-ne v1, v5, :cond_8

    .line 431
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/ct/rz;->uq()Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    move-result-object p1

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->ra:Lcom/bytedance/sdk/openadsdk/core/model/bmz;

    invoke-static {p1, v3, v0}, Lcom/bytedance/sdk/openadsdk/component/uq/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;ILcom/bytedance/sdk/openadsdk/core/model/bmz;)V

    .line 432
    iput-boolean v4, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->nu:Z

    return-void

    :cond_5
    const/4 v1, 0x2

    const/4 v2, 0x3

    if-eq v0, v1, :cond_6

    if-ne v0, v2, :cond_8

    .line 435
    :cond_6
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->yo:Lcom/bytedance/sdk/openadsdk/api/open/PAGAppOpenAdLoadListener;

    if-eqz v1, :cond_7

    .line 436
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/ct/rz;->ct()I

    move-result v3

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/ct/rz;->noq()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v1, v3, p1}, Lcom/bytedance/sdk/openadsdk/api/open/PAGAppOpenAdLoadListener;->onError(ILjava/lang/String;)V

    :cond_7
    if-ne v0, v2, :cond_8

    .line 442
    iget p1, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->gf:I

    iget v0, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->fi:I

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->ra:Lcom/bytedance/sdk/openadsdk/core/model/bmz;

    invoke-static {p1, v0, v1}, Lcom/bytedance/sdk/openadsdk/component/uq/ahm;->kgy(IILcom/bytedance/sdk/openadsdk/core/model/bmz;)V

    :cond_8
    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/component/yo;Lcom/bytedance/sdk/openadsdk/component/ct/rz;)V
    .locals 0

    .line 52
    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/component/yo;->kgy(Lcom/bytedance/sdk/openadsdk/component/ct/rz;)V

    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/component/yo;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V
    .locals 0

    .line 52
    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/component/yo;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/component/yo;Lcom/bytedance/sdk/openadsdk/core/model/kgy;Lcom/bytedance/sdk/openadsdk/core/model/rz;Lcom/bytedance/sdk/openadsdk/AdSlot;Lcom/bytedance/sdk/openadsdk/utils/mca;)V
    .locals 0

    .line 52
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/bytedance/sdk/openadsdk/component/yo;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/kgy;Lcom/bytedance/sdk/openadsdk/core/model/rz;Lcom/bytedance/sdk/openadsdk/AdSlot;Lcom/bytedance/sdk/openadsdk/utils/mca;)V

    return-void
.end method

.method private kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V
    .locals 1

    .line 327
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->mu()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 329
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/kus/rz;->kgy()Lcom/bytedance/sdk/openadsdk/kus/rz;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/kus/rz;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    :cond_0
    return-void
.end method

.method private kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/AdSlot;ZLcom/bytedance/sdk/openadsdk/core/model/kgy;)V
    .locals 3

    .line 336
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->rz:Lcom/bytedance/sdk/openadsdk/component/noq;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->ra:Lcom/bytedance/sdk/openadsdk/core/model/bmz;

    new-instance v2, Lcom/bytedance/sdk/openadsdk/component/yo$5;

    invoke-direct {v2, p0, p3, p1, p4}, Lcom/bytedance/sdk/openadsdk/component/yo$5;-><init>(Lcom/bytedance/sdk/openadsdk/component/yo;ZLcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/core/model/kgy;)V

    invoke-virtual {v0, p1, p2, v1, v2}, Lcom/bytedance/sdk/openadsdk/component/noq;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/AdSlot;Lcom/bytedance/sdk/openadsdk/core/model/bmz;Lcom/bytedance/sdk/openadsdk/component/noq$ahm;)V

    return-void
.end method

.method private kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;ZLcom/bytedance/sdk/openadsdk/core/model/kgy;)V
    .locals 3

    .line 365
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->rz:Lcom/bytedance/sdk/openadsdk/component/noq;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->ra:Lcom/bytedance/sdk/openadsdk/core/model/bmz;

    new-instance v2, Lcom/bytedance/sdk/openadsdk/component/yo$6;

    invoke-direct {v2, p0, p2, p1, p3}, Lcom/bytedance/sdk/openadsdk/component/yo$6;-><init>(Lcom/bytedance/sdk/openadsdk/component/yo;ZLcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/core/model/kgy;)V

    invoke-virtual {v0, p1, v1, v2}, Lcom/bytedance/sdk/openadsdk/component/noq;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/core/model/bmz;Lcom/bytedance/sdk/openadsdk/component/noq$kgy;)V

    return-void
.end method

.method private kgy(Lcom/bytedance/sdk/openadsdk/core/model/kgy;Lcom/bytedance/sdk/openadsdk/core/model/rz;Lcom/bytedance/sdk/openadsdk/AdSlot;Lcom/bytedance/sdk/openadsdk/utils/mca;)V
    .locals 11

    const/4 v0, 0x2

    .line 168
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->gf:I

    const/4 v1, 0x3

    const/16 v2, 0x64

    if-eqz p1, :cond_9

    .line 170
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/kgy;->ct()Ljava/util/List;

    move-result-object v3

    if-eqz v3, :cond_9

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/kgy;->ct()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-nez v3, :cond_0

    goto/16 :goto_1

    .line 180
    :cond_0
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/kgy;->ct()Ljava/util/List;

    move-result-object p2

    const/4 v3, 0x0

    invoke-interface {p2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 181
    invoke-virtual {p2}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->qdr()J

    move-result-wide v4

    .line 182
    iget-object v6, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->ra:Lcom/bytedance/sdk/openadsdk/core/model/bmz;

    iput-wide v4, v6, Lcom/bytedance/sdk/openadsdk/core/model/bmz;->ahm:J

    .line 183
    iget-object v6, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->ra:Lcom/bytedance/sdk/openadsdk/core/model/bmz;

    invoke-virtual {v6}, Lcom/bytedance/sdk/openadsdk/core/model/bmz;->ra()I

    move-result v6

    invoke-virtual {p2, v6}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->uq(I)V

    .line 184
    invoke-static {p2}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->yo(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v6

    .line 185
    invoke-virtual {p2}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->bmz()Z

    move-result v7

    const/4 v8, 0x1

    if-eqz v7, :cond_1

    .line 186
    new-instance p3, Lcom/bytedance/sdk/openadsdk/component/ct/rz;

    invoke-direct {p3, v8, v2, p2, p1}, Lcom/bytedance/sdk/openadsdk/component/ct/rz;-><init>(IILcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/core/model/kgy;)V

    invoke-direct {p0, p3}, Lcom/bytedance/sdk/openadsdk/component/yo;->kgy(Lcom/bytedance/sdk/openadsdk/component/ct/rz;)V

    return-void

    :cond_1
    if-nez v6, :cond_7

    .line 188
    invoke-virtual {p2}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->vvg()Z

    move-result v6

    if-eqz v6, :cond_2

    goto/16 :goto_0

    .line 196
    :cond_2
    invoke-static {p2}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ct(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v6

    const-wide/16 v9, -0x1

    if-eqz v6, :cond_6

    .line 197
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/component/yo/kgy;->noq()Z

    move-result v6

    if-eqz v6, :cond_3

    .line 199
    iget-object p4, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->ra:Lcom/bytedance/sdk/openadsdk/core/model/bmz;

    iput-wide v9, p4, Lcom/bytedance/sdk/openadsdk/core/model/bmz;->ahm:J

    .line 200
    iget-object p4, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->ra:Lcom/bytedance/sdk/openadsdk/core/model/bmz;

    invoke-virtual {p4, v1}, Lcom/bytedance/sdk/openadsdk/core/model/bmz;->kgy(I)V

    .line 201
    new-instance p4, Lcom/bytedance/sdk/openadsdk/component/ct/rz;

    invoke-direct {p4, v8, v2, p2, p1}, Lcom/bytedance/sdk/openadsdk/component/ct/rz;-><init>(IILcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/core/model/kgy;)V

    invoke-direct {p0, p4}, Lcom/bytedance/sdk/openadsdk/component/yo;->kgy(Lcom/bytedance/sdk/openadsdk/component/ct/rz;)V

    .line 202
    invoke-direct {p0, p2, p3, v3, p1}, Lcom/bytedance/sdk/openadsdk/component/yo;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/AdSlot;ZLcom/bytedance/sdk/openadsdk/core/model/kgy;)V

    return-void

    .line 206
    :cond_3
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->ra:Lcom/bytedance/sdk/openadsdk/core/model/bmz;

    iget-boolean v1, v1, Lcom/bytedance/sdk/openadsdk/core/model/bmz;->kgy:Z

    xor-int/2addr v1, v8

    invoke-direct {p0, p2, p3, v1, p1}, Lcom/bytedance/sdk/openadsdk/component/yo;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/AdSlot;ZLcom/bytedance/sdk/openadsdk/core/model/kgy;)V

    .line 215
    iget-object p3, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->ra:Lcom/bytedance/sdk/openadsdk/core/model/bmz;

    iget-boolean p3, p3, Lcom/bytedance/sdk/openadsdk/core/model/bmz;->kgy:Z

    if-eqz p3, :cond_5

    .line 216
    invoke-virtual {p4}, Lcom/bytedance/sdk/openadsdk/utils/mca;->uq()J

    move-result-wide p3

    .line 217
    invoke-static {p2, p3, p4}, Lcom/bytedance/sdk/openadsdk/dg/uq;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;J)V

    .line 219
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    const-string p4, "ms for bidding"

    const-string v1, "onAdLoad: invoke callback after "

    filled-new-array {v1, p3, p4}, [Ljava/lang/Object;

    const-wide/16 p3, 0x0

    cmp-long p3, v4, p3

    if-nez p3, :cond_4

    .line 222
    iget-object p3, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->ra:Lcom/bytedance/sdk/openadsdk/core/model/bmz;

    invoke-virtual {p3, v0}, Lcom/bytedance/sdk/openadsdk/core/model/bmz;->kgy(I)V

    .line 223
    new-instance p3, Lcom/bytedance/sdk/openadsdk/component/ct/rz;

    invoke-direct {p3, v8, v2, p2, p1}, Lcom/bytedance/sdk/openadsdk/component/ct/rz;-><init>(IILcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/core/model/kgy;)V

    invoke-direct {p0, p3}, Lcom/bytedance/sdk/openadsdk/component/yo;->kgy(Lcom/bytedance/sdk/openadsdk/component/ct/rz;)V

    return-void

    .line 226
    :cond_4
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/kus;->ahm()Landroid/os/Handler;

    move-result-object p3

    new-instance p4, Lcom/bytedance/sdk/openadsdk/component/yo$2;

    invoke-direct {p4, p0, p2, p1}, Lcom/bytedance/sdk/openadsdk/component/yo$2;-><init>(Lcom/bytedance/sdk/openadsdk/component/yo;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/core/model/kgy;)V

    invoke-virtual {p3, p4, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_5
    return-void

    .line 208
    :cond_6
    iget-object p3, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->ra:Lcom/bytedance/sdk/openadsdk/core/model/bmz;

    iput-wide v9, p3, Lcom/bytedance/sdk/openadsdk/core/model/bmz;->ahm:J

    .line 209
    iget-object p3, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->ra:Lcom/bytedance/sdk/openadsdk/core/model/bmz;

    invoke-virtual {p3, v1}, Lcom/bytedance/sdk/openadsdk/core/model/bmz;->kgy(I)V

    .line 210
    new-instance p3, Lcom/bytedance/sdk/openadsdk/component/ct/rz;

    invoke-direct {p3, v8, v2, p2, p1}, Lcom/bytedance/sdk/openadsdk/component/ct/rz;-><init>(IILcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/core/model/kgy;)V

    invoke-direct {p0, p3}, Lcom/bytedance/sdk/openadsdk/component/yo;->kgy(Lcom/bytedance/sdk/openadsdk/component/ct/rz;)V

    .line 211
    invoke-direct {p0, p2, v3, p1}, Lcom/bytedance/sdk/openadsdk/component/yo;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;ZLcom/bytedance/sdk/openadsdk/core/model/kgy;)V

    return-void

    .line 189
    :cond_7
    :goto_0
    new-instance p4, Lcom/bytedance/sdk/openadsdk/component/ct/rz;

    invoke-direct {p4, v8, v2, p2, p1}, Lcom/bytedance/sdk/openadsdk/component/ct/rz;-><init>(IILcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/core/model/kgy;)V

    invoke-direct {p0, p4}, Lcom/bytedance/sdk/openadsdk/component/yo;->kgy(Lcom/bytedance/sdk/openadsdk/component/ct/rz;)V

    .line 190
    invoke-static {p2}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ct(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result p4

    if-eqz p4, :cond_8

    .line 191
    invoke-direct {p0, p2, p3, v3, p1}, Lcom/bytedance/sdk/openadsdk/component/yo;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/AdSlot;ZLcom/bytedance/sdk/openadsdk/core/model/kgy;)V

    return-void

    .line 193
    :cond_8
    invoke-direct {p0, p2, v3, p1}, Lcom/bytedance/sdk/openadsdk/component/yo;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;ZLcom/bytedance/sdk/openadsdk/core/model/kgy;)V

    return-void

    .line 171
    :cond_9
    :goto_1
    iput v1, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->gf:I

    .line 172
    new-instance p1, Lcom/bytedance/sdk/openadsdk/component/ct/rz;

    const/16 p3, 0x4e21

    .line 173
    invoke-static {p3}, Lcom/bytedance/sdk/openadsdk/core/gf;->kgy(I)Ljava/lang/String;

    move-result-object p4

    invoke-direct {p1, v0, v2, p3, p4}, Lcom/bytedance/sdk/openadsdk/component/ct/rz;-><init>(IIILjava/lang/String;)V

    .line 172
    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/component/yo;->kgy(Lcom/bytedance/sdk/openadsdk/component/ct/rz;)V

    const/4 p1, -0x3

    .line 175
    invoke-virtual {p2, p1}, Lcom/bytedance/sdk/openadsdk/core/model/rz;->kgy(I)V

    .line 176
    invoke-virtual {p2, v1}, Lcom/bytedance/sdk/openadsdk/core/model/rz;->rz(I)V

    .line 177
    invoke-static {p2}, Lcom/bytedance/sdk/openadsdk/core/model/rz;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/rz;)V

    return-void
.end method

.method static synthetic rz(Lcom/bytedance/sdk/openadsdk/component/yo;)Lcom/bytedance/sdk/openadsdk/AdSlot;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->noq:Lcom/bytedance/sdk/openadsdk/AdSlot;

    return-object p0
.end method

.method private rz(Lcom/bytedance/sdk/openadsdk/AdSlot;)V
    .locals 4

    .line 139
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/utils/mca;->ahm()Lcom/bytedance/sdk/openadsdk/utils/mca;

    move-result-object v0

    .line 140
    new-instance v1, Lcom/bytedance/sdk/openadsdk/core/model/ft;

    invoke-direct {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ft;-><init>()V

    .line 141
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->ra:Lcom/bytedance/sdk/openadsdk/core/model/bmz;

    iput-object v2, v1, Lcom/bytedance/sdk/openadsdk/core/model/ft;->nu:Lcom/bytedance/sdk/openadsdk/core/model/bmz;

    const/4 v2, 0x1

    .line 142
    iput v2, v1, Lcom/bytedance/sdk/openadsdk/core/model/ft;->uq:I

    const/4 v2, 0x2

    .line 143
    iput v2, v1, Lcom/bytedance/sdk/openadsdk/core/model/ft;->gf:I

    .line 144
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->ahm:Lcom/bytedance/sdk/openadsdk/core/ay;

    new-instance v3, Lcom/bytedance/sdk/openadsdk/component/yo$1;

    invoke-direct {v3, p0, p1, v0}, Lcom/bytedance/sdk/openadsdk/component/yo$1;-><init>(Lcom/bytedance/sdk/openadsdk/component/yo;Lcom/bytedance/sdk/openadsdk/AdSlot;Lcom/bytedance/sdk/openadsdk/utils/mca;)V

    const/4 v0, 0x3

    invoke-interface {v2, p1, v1, v0, v3}, Lcom/bytedance/sdk/openadsdk/core/ay;->kgy(Lcom/bytedance/sdk/openadsdk/AdSlot;Lcom/bytedance/sdk/openadsdk/core/model/ft;ILcom/bytedance/sdk/openadsdk/core/sx;)V

    return-void
.end method

.method static synthetic uq(Lcom/bytedance/sdk/openadsdk/component/yo;)I
    .locals 0

    .line 52
    iget p0, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->ct:I

    return p0
.end method


# virtual methods
.method public kgy(Lcom/bytedance/sdk/openadsdk/AdSlot;)I
    .locals 4

    .line 457
    :try_start_0
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/AdSlot;->getCodeId()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    move-exception p1

    .line 458
    const-string v0, "WOYolgidZ8OnT8N+gxWlAV/IP5oOnW30jEXD"

    const/16 v1, 0x1ca

    const-string v2, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48erThU4CibFw=="

    const-string v3, "b9oMhROTecKOa9NxgxCkBVrgLJIGrg=="

    invoke-static {p1, v2, v3, v0, v1}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const/4 p1, 0x0

    return p1
.end method

.method public kgy(Landroid/os/Message;)V
    .locals 4

    .line 466
    iget p1, p1, Landroid/os/Message;->what:I

    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    .line 467
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->uq:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 470
    :cond_0
    new-instance p1, Lcom/bytedance/sdk/openadsdk/component/ct/rz;

    const/16 v0, 0x66

    const/16 v1, 0x2712

    .line 471
    invoke-static {v1}, Lcom/bytedance/sdk/openadsdk/core/gf;->kgy(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x3

    invoke-direct {p1, v3, v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/component/ct/rz;-><init>(IIILjava/lang/String;)V

    .line 470
    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/component/yo;->kgy(Lcom/bytedance/sdk/openadsdk/component/ct/rz;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/AdSlot;Lcom/bytedance/sdk/openadsdk/common/yo;I)V
    .locals 4

    if-nez p2, :cond_0

    return-void

    :cond_0
    if-gtz p3, :cond_1

    .line 100
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/component/yo/kgy;->yo()I

    move-result p3

    .line 102
    :cond_1
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->noq:Lcom/bytedance/sdk/openadsdk/AdSlot;

    const/4 v0, 0x0

    .line 103
    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/AdSlot;->setCacheScene(I)V

    .line 104
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->ra:Lcom/bytedance/sdk/openadsdk/core/model/bmz;

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->noq:Lcom/bytedance/sdk/openadsdk/AdSlot;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/AdSlot;->getBidAdm()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    iput-boolean v0, p1, Lcom/bytedance/sdk/openadsdk/core/model/bmz;->kgy:Z

    .line 105
    instance-of p1, p2, Lcom/bytedance/sdk/openadsdk/api/open/PAGAppOpenAdLoadListener;

    if-eqz p1, :cond_2

    .line 106
    check-cast p2, Lcom/bytedance/sdk/openadsdk/api/open/PAGAppOpenAdLoadListener;

    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->yo:Lcom/bytedance/sdk/openadsdk/api/open/PAGAppOpenAdLoadListener;

    .line 109
    :cond_2
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->noq:Lcom/bytedance/sdk/openadsdk/AdSlot;

    invoke-virtual {p0, p1}, Lcom/bytedance/sdk/openadsdk/component/yo;->kgy(Lcom/bytedance/sdk/openadsdk/AdSlot;)I

    move-result p1

    iput p1, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->ct:I

    .line 110
    iput p3, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->fi:I

    .line 111
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->ra:Lcom/bytedance/sdk/openadsdk/core/model/bmz;

    invoke-static {}, Lcom/bytedance/sdk/openadsdk/utils/mca;->ahm()Lcom/bytedance/sdk/openadsdk/utils/mca;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/openadsdk/core/model/bmz;->kgy(Lcom/bytedance/sdk/openadsdk/utils/mca;)V

    .line 113
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->ra:Lcom/bytedance/sdk/openadsdk/core/model/bmz;

    invoke-static {}, Lcom/bytedance/sdk/openadsdk/component/yo/kgy;->ahm()J

    move-result-wide v2

    invoke-virtual {p1, v2, v3}, Lcom/bytedance/sdk/openadsdk/core/model/bmz;->ahm(J)V

    .line 114
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->ra:Lcom/bytedance/sdk/openadsdk/core/model/bmz;

    invoke-static {}, Lcom/bytedance/sdk/openadsdk/component/yo/kgy;->rz()I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/openadsdk/core/model/bmz;->ahm(I)V

    .line 116
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->ra:Lcom/bytedance/sdk/openadsdk/core/model/bmz;

    iget-boolean p1, p1, Lcom/bytedance/sdk/openadsdk/core/model/bmz;->kgy:Z

    if-eqz p1, :cond_3

    .line 118
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/yo;->noq:Lcom/bytedance/sdk/openadsdk/AdSlot;

    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/component/yo;->ahm(Lcom/bytedance/sdk/openadsdk/AdSlot;)V

    return-void

    .line 121
    :cond_3
    new-instance p1, Lcom/bytedance/sdk/component/utils/ft;

    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/kus;->ahm()Landroid/os/Handler;

    move-result-object p2

    invoke-virtual {p2}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2, p0}, Lcom/bytedance/sdk/component/utils/ft;-><init>(Landroid/os/Looper;Lcom/bytedance/sdk/component/utils/ft$kgy;)V

    int-to-long p2, p3

    invoke-virtual {p1, v1, p2, p3}, Lcom/bytedance/sdk/component/utils/ft;->sendEmptyMessageDelayed(IJ)Z

    .line 124
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/component/yo;->kgy()V

    return-void
.end method
