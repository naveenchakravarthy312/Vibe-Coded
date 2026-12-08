.class public abstract Lcom/bytedance/sdk/openadsdk/activity/single/fi;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;


# instance fields
.field private ahm:Z

.field public at:Z

.field public dg:Z

.field protected final fi:Ljava/util/concurrent/atomic/AtomicBoolean;

.field protected fpp:Lcom/bytedance/sdk/openadsdk/common/dg;

.field protected gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

.field private kgy:Z

.field public kus:Ljava/lang/String;

.field protected noq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

.field public nu:I

.field public ra:I

.field private rz:Lcom/bytedance/sdk/openadsdk/core/widget/fpp;

.field public twf:Z

.field protected um:Z

.field public vs:Ljava/lang/String;

.field public xh:Z

.field protected final yo:Lcom/bytedance/sdk/openadsdk/activity/single/ahm;


# direct methods
.method public constructor <init>(Lcom/bytedance/sdk/openadsdk/activity/single/ahm;Lcom/bytedance/sdk/openadsdk/core/model/ioy;IIZ)V
    .locals 2

    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->fi:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 66
    iput-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->dg:Z

    .line 76
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->yo:Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    .line 77
    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->noq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 78
    iput p3, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->ra:I

    .line 79
    iput p4, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->nu:I

    .line 80
    iput-boolean p5, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->xh:Z

    return-void
.end method

.method private fi()Lcom/bytedance/sdk/openadsdk/common/dg;
    .locals 2

    .line 99
    new-instance v0, Lcom/bytedance/sdk/openadsdk/activity/single/fi$1;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    invoke-direct {v0, p0, v1}, Lcom/bytedance/sdk/openadsdk/activity/single/fi$1;-><init>(Lcom/bytedance/sdk/openadsdk/activity/single/fi;Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;)V

    return-object v0
.end method

.method private gm()Ljava/lang/Runnable;
    .locals 1

    .line 157
    new-instance v0, Lcom/bytedance/sdk/openadsdk/activity/single/fi$2;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/openadsdk/activity/single/fi$2;-><init>(Lcom/bytedance/sdk/openadsdk/activity/single/fi;)V

    return-object v0
.end method

.method private ioy()Lcom/bytedance/sdk/openadsdk/common/kgy$ahm;
    .locals 1

    .line 170
    new-instance v0, Lcom/bytedance/sdk/openadsdk/activity/single/fi$3;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/openadsdk/activity/single/fi$3;-><init>(Lcom/bytedance/sdk/openadsdk/activity/single/fi;)V

    return-object v0
.end method

.method private kgy(Lcom/bytedance/sdk/openadsdk/common/dg;)V
    .locals 5

    .line 137
    new-instance v0, Lcom/bytedance/sdk/openadsdk/common/kus$kgy;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    .line 140
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->gm()Ljava/lang/Runnable;

    move-result-object v2

    .line 141
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->ioy()Lcom/bytedance/sdk/openadsdk/common/kgy$ahm;

    move-result-object v3

    const-string v4, "BVA"

    invoke-direct {v0, v1, v4, v2, v3}, Lcom/bytedance/sdk/openadsdk/common/kus$kgy;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;Ljava/lang/String;Ljava/lang/Runnable;Lcom/bytedance/sdk/openadsdk/common/kgy$ahm;)V

    .line 144
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->c_()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/common/kus$kgy;->kgy(Z)Lcom/bytedance/sdk/openadsdk/common/kus$kgy;

    move-result-object v0

    .line 145
    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/common/kus$kgy;->kgy(Lcom/bytedance/sdk/openadsdk/common/dg;)Lcom/bytedance/sdk/openadsdk/common/kus$kgy;

    move-result-object p1

    .line 146
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->wy()Lcom/bytedance/sdk/openadsdk/common/kgy$kgy;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/common/kus$kgy;->kgy(Lcom/bytedance/sdk/openadsdk/common/kgy$kgy;)Lcom/bytedance/sdk/openadsdk/common/kus$kgy;

    move-result-object p1

    .line 147
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/common/kus$kgy;->kgy()Lcom/bytedance/sdk/openadsdk/common/kus;

    move-result-object p1

    .line 150
    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/common/kgy;->ahm(Lcom/bytedance/sdk/openadsdk/common/kus;)V

    return-void
.end method

.method private wy()Lcom/bytedance/sdk/openadsdk/common/kgy$kgy;
    .locals 1

    .line 192
    new-instance v0, Lcom/bytedance/sdk/openadsdk/activity/single/fi$4;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/openadsdk/activity/single/fi$4;-><init>(Lcom/bytedance/sdk/openadsdk/activity/single/fi;)V

    return-object v0
.end method


# virtual methods
.method public ahm(I)V
    .locals 1

    const/16 v0, 0x2711

    if-ne p1, v0, :cond_0

    .line 546
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    if-eqz p1, :cond_0

    .line 547
    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->mw:Landroid/app/Activity;

    invoke-virtual {p0, p1}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->ahm(Landroid/app/Activity;)V

    :cond_0
    return-void
.end method

.method public ahm(Landroid/app/Activity;)V
    .locals 6

    .line 319
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/lqi/ct;->fi()Z

    move-result v0

    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/app/Activity;->isChangingConfigurations()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 321
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->yo:Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->kgy()Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 322
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->yo:Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->kgy()Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    move-result-object p1

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->yo:Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->kgy()Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ct()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "close_interception_config_change"

    invoke-static {p1, v2, v0, v1}, Lcom/bytedance/sdk/openadsdk/uq/ra;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void

    .line 326
    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "callbackOnAdClose: sceneManager = "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->yo:Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 327
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->yo:Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->um()Z

    move-result p1

    if-nez p1, :cond_3

    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->tp()Z

    move-result p1

    if-nez p1, :cond_3

    .line 329
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->yo:Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->kgy()Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    move-result-object p1

    .line 330
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->gf()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-lez p1, :cond_2

    .line 332
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    sub-long/2addr v4, v0

    cmp-long p1, v4, v2

    if-lez p1, :cond_2

    .line 335
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->noq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {p1, v4, v5}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ahm(J)V

    .line 338
    :cond_2
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->lqi()Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 340
    const-string v0, "close not show"

    const/16 v1, 0x3ec

    const/16 v2, -0xc00

    invoke-virtual {p1, v2, v0, v1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->kgy(ILjava/lang/String;I)V

    .line 341
    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->jpc:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/nu;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/nu;->kgy()V

    .line 344
    :cond_3
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->lb()V

    .line 345
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->yo:Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->kus()V

    return-void
.end method

.method public final ahm(Landroid/app/Activity;Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ct;)V
    .locals 1

    .line 266
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->kgy:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 269
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->kgy:Z

    .line 270
    invoke-virtual {p0, p1, p2}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->kgy(Landroid/app/Activity;Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ct;)V

    return-void
.end method

.method public ahm(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;)V
    .locals 5

    if-nez p1, :cond_0

    return-void

    .line 599
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->yo:Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->bmz()I

    move-result v0

    .line 600
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 601
    const-string v2, "click_countdown_remaining"

    const/4 v3, 0x0

    invoke-static {v0, v3}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 602
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->noq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v2, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ct:Ljava/lang/String;

    invoke-static {v0, v2, v1}, Lcom/bytedance/sdk/openadsdk/uq/rz;->ct(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 603
    const-string v1, "VOAdmQKlaMWMT/RVjR+nLXXrNYE="

    const/16 v2, 0x25b

    const-string v3, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE40StCFN5zmMTa9gyYdG0g=="

    const-string v4, "aO0omwY="

    invoke-static {v0, v3, v4, v1, v2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 605
    :goto_0
    invoke-virtual {p0, p1}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->rz(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;)V

    return-void
.end method

.method public abstract ay()Z
.end method

.method protected b_()V
    .locals 2

    .line 201
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->yo:Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    if-eqz v0, :cond_0

    .line 202
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->ahm()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    .line 204
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    if-eqz v1, :cond_1

    iget-object v1, v1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->oyj:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    instance-of v1, v1, Lcom/bytedance/sdk/openadsdk/activity/single/noq;

    if-nez v1, :cond_1

    .line 205
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->fi()Lcom/bytedance/sdk/openadsdk/common/dg;

    move-result-object v1

    iput-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->fpp:Lcom/bytedance/sdk/openadsdk/common/dg;

    :cond_1
    if-eqz v0, :cond_2

    .line 210
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->fpp:Lcom/bytedance/sdk/openadsdk/common/dg;

    invoke-direct {p0, v0}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->kgy(Lcom/bytedance/sdk/openadsdk/common/dg;)V

    :cond_2
    return-void
.end method

.method public bmz()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method protected c_()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public cc()Lorg/json/JSONObject;
    .locals 7

    .line 447
    const-string v0, ""

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 449
    :try_start_0
    const-string v2, "oversea_version_type"

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 450
    const-string v2, "sdk_version"

    const-string v4, "8.3.0.4"

    invoke-virtual {v1, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 451
    const-string v2, "media_extra"

    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->vs:Ljava/lang/String;

    invoke-virtual {v1, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 452
    const-string v2, "play_start_ts"

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 453
    const-string v2, "play_end_ts"

    invoke-virtual {v1, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 454
    const-string v2, "user_id"

    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->kus:Ljava/lang/String;

    invoke-virtual {v1, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 455
    const-string v2, "trans_id"

    invoke-static {}, Lcom/bytedance/sdk/openadsdk/utils/ft;->kgy()Ljava/lang/String;

    move-result-object v4

    const-string v5, "-"

    invoke-virtual {v4, v5, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 456
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->lqi()Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 457
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->lqi()Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object v2

    .line 458
    iget-object v4, v2, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->gm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;

    invoke-virtual {v4}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ft()J

    move-result-wide v4

    long-to-int v4, v4

    .line 459
    const-string v5, "duration"

    invoke-virtual {v1, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 460
    const-string v4, "reward_name"

    iget-object v5, v2, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v5}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->yx()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 461
    const-string v4, "reward_amount"

    iget-object v5, v2, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v5}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->gc()I

    move-result v5

    invoke-virtual {v1, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 462
    const-string v4, "network"

    iget-object v5, v2, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ftg:Landroid/content/Context;

    invoke-static {v5}, Lcom/bytedance/sdk/component/utils/um;->rz(Landroid/content/Context;)I

    move-result v5

    invoke-virtual {v1, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 463
    iget-object v4, v2, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v4}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->wk()Lorg/json/JSONObject;

    move-result-object v4

    .line 464
    const-string v5, "gaid"

    invoke-static {}, Lcom/bytedance/sdk/openadsdk/gm/kgy/ahm/kgy;->kgy()Lcom/bytedance/sdk/openadsdk/gm/kgy/ahm/kgy;

    move-result-object v6

    invoke-virtual {v6}, Lcom/bytedance/sdk/openadsdk/gm/kgy/ahm/kgy;->ahm()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 465
    const-string v5, "extra"

    invoke-virtual {v1, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 466
    const-string v4, "video_duration"

    iget-object v5, v2, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v5}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->jw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;

    move-result-object v5

    invoke-virtual {v5}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->noq()D

    move-result-wide v5

    invoke-virtual {v1, v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 467
    const-string v4, "unKnow"

    .line 468
    iget-object v2, v2, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->af()I

    move-result v2

    const/4 v5, 0x2

    if-ne v2, v5, :cond_0

    .line 470
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/utils/ftg;->ahm()Ljava/lang/String;

    move-result-object v4

    goto :goto_0

    :cond_0
    if-ne v2, v3, :cond_1

    .line 472
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/utils/ftg;->uq()Ljava/lang/String;

    move-result-object v4

    .line 474
    :cond_1
    :goto_0
    const-string v2, "user_agent"

    invoke-virtual {v1, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_2
    return-object v1

    :catchall_0
    move-exception v1

    .line 476
    const-string v2, "WfskmQeKbNWJTM5/gxW5"

    const/16 v3, 0x1dc

    const-string v4, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE40StCFN5zmMTa9gyYdG0g=="

    const-string v5, "aO0omwY="

    invoke-static {v1, v4, v5, v2, v3}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 477
    const-string v2, "Scene"

    invoke-static {v2, v0, v1}, Lcom/bytedance/sdk/component/utils/sx;->kgy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method public ct(Z)V
    .locals 0

    .line 515
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->ahm:Z

    return-void
.end method

.method protected abstract d_()Z
.end method

.method public dpp()Z
    .locals 1

    .line 519
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->ahm:Z

    return v0
.end method

.method protected dta()V
    .locals 3

    .line 280
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->noq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-eqz v0, :cond_0

    .line 281
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/noq/ahm;->kgy()Lcom/bytedance/sdk/openadsdk/noq/ahm;

    move-result-object v0

    const-string v1, "videoForceBreak"

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->noq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/noq/ahm;->kgy(Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    .line 283
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->yo:Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->noq()V

    return-void
.end method

.method public abstract e_()Ljava/lang/String;
.end method

.method public abstract f_()V
.end method

.method public fpp()V
    .locals 1

    .line 256
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->rz:Lcom/bytedance/sdk/openadsdk/core/widget/fpp;

    if-eqz v0, :cond_0

    .line 257
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/widget/fpp;->fi()V

    const/4 v0, 0x0

    .line 258
    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->rz:Lcom/bytedance/sdk/openadsdk/core/widget/fpp;

    :cond_0
    const/4 v0, 0x0

    .line 260
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->kgy:Z

    return-void
.end method

.method public fpz()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public ft()V
    .locals 0

    return-void
.end method

.method public ftg()I
    .locals 1

    .line 92
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->nu:I

    return v0
.end method

.method public abstract g_()Z
.end method

.method public gbb()Landroid/app/Activity;
    .locals 1

    .line 276
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->yo:Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->yo()Landroid/app/Activity;

    move-result-object v0

    return-object v0
.end method

.method protected final gg()V
    .locals 1

    .line 371
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->yo:Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->twf()V

    return-void
.end method

.method public ikw()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method protected jc()V
    .locals 1

    .line 355
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->yo:Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    if-nez v0, :cond_0

    goto :goto_0

    .line 358
    :cond_0
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->um()Z

    move-result v0

    if-eqz v0, :cond_1

    :goto_0
    return-void

    .line 361
    :cond_1
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->yo:Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->vs()V

    .line 362
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->yo:Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->sx()V

    return-void
.end method

.method public abstract kgy()Lcom/bytedance/sdk/openadsdk/component/reward/view/fi;
.end method

.method public kgy(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public kgy(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method protected abstract kgy(Landroid/app/Activity;Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ct;)V
.end method

.method public kgy(Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/activity/single/fi;Lcom/bytedance/sdk/openadsdk/activity/single/fi;Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ct;)V
    .locals 0

    return-void
.end method

.method protected kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;)V
    .locals 0

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;II)V
    .locals 0

    .line 527
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->noq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 528
    iput p2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->ra:I

    .line 529
    iput p3, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->nu:I

    return-void
.end method

.method public abstract kgy(Ljava/lang/String;)V
.end method

.method public kgy(Ljava/util/Map;FF)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;FF)V"
        }
    .end annotation

    return-void
.end method

.method protected final kgy(ZILjava/lang/String;ILjava/lang/String;I)V
    .locals 9

    .line 375
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->yo:Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->dg()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 378
    :cond_0
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->yo:Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    move-object v2, p0

    move v3, p1

    move v4, p2

    move-object v5, p3

    move v6, p4

    move-object v7, p5

    move v8, p6

    invoke-virtual/range {v1 .. v8}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/activity/single/fi;ZILjava/lang/String;ILjava/lang/String;I)V

    .line 379
    iget-object p1, v2, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->noq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {p1, v3, v8}, Lcom/bytedance/sdk/openadsdk/component/reward/at;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;ZI)V

    return-void
.end method

.method protected kgy(ZZZI)V
    .locals 6

    .line 225
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->yo:Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    move-object v1, p0

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    invoke-virtual/range {v0 .. v5}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/activity/single/fi;ZZZI)V

    return-void
.end method

.method public kus()V
    .locals 0

    return-void
.end method

.method protected lb()V
    .locals 1

    .line 349
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->d_()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->vf:Lcom/bytedance/sdk/openadsdk/component/reward/at;

    if-eqz v0, :cond_0

    .line 350
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->vf:Lcom/bytedance/sdk/openadsdk/component/reward/at;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/at;->uq()V

    :cond_0
    return-void
.end method

.method public abstract lqi()Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;
.end method

.method public mca()Z
    .locals 1

    .line 88
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->xh:Z

    return v0
.end method

.method public muf()V
    .locals 1

    const/4 v0, 0x2

    .line 553
    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->rz(I)V

    return-void
.end method

.method public mw()Z
    .locals 2

    .line 85
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->yo:Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    if-eqz v0, :cond_0

    iget v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->ra:I

    invoke-virtual {v0, p0, v1}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/activity/single/fi;I)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public naw()V
    .locals 3

    .line 646
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->mca()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 649
    :cond_0
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->lqi()Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->lqi()Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object v0

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->vrj:Lcom/bytedance/sdk/openadsdk/component/reward/view/fi;

    if-nez v0, :cond_1

    goto :goto_0

    .line 652
    :cond_1
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->lqi()Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object v0

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->war()Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    .line 655
    :cond_2
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/widget/fpp;

    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->lqi()Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object v1

    new-instance v2, Lcom/bytedance/sdk/openadsdk/activity/single/fi$7;

    invoke-direct {v2, p0}, Lcom/bytedance/sdk/openadsdk/activity/single/fi$7;-><init>(Lcom/bytedance/sdk/openadsdk/activity/single/fi;)V

    invoke-direct {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/widget/fpp;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;Lcom/bytedance/sdk/openadsdk/core/widget/fpp$kgy;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->rz:Lcom/bytedance/sdk/openadsdk/core/widget/fpp;

    .line 696
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->lqi()Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object v1

    iget-object v1, v1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->vrj:Lcom/bytedance/sdk/openadsdk/component/reward/view/fi;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/widget/fpp;->kgy(Landroid/view/ViewGroup;)V

    :cond_3
    :goto_0
    return-void
.end method

.method public noq(Z)V
    .locals 0

    .line 591
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->um:Z

    return-void
.end method

.method public pft()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/bytedance/sdk/openadsdk/core/model/ioy;",
            ">;"
        }
    .end annotation

    .line 557
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->yo:Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->ft()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public pxt()V
    .locals 3

    .line 491
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->noq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->noq(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Lcom/bytedance/sdk/openadsdk/core/kus/kgy/ahm;

    move-result-object v0

    .line 492
    const-string v1, "material_meta"

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->noq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0, v1, v2}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->kgy(Ljava/lang/String;Ljava/lang/Object;)V

    .line 493
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->noq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->jvt()Lcom/bytedance/sdk/openadsdk/AdSlot;

    move-result-object v1

    const-string v2, "ad_slot"

    invoke-virtual {v0, v2, v1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->kgy(Ljava/lang/String;Ljava/lang/Object;)V

    .line 494
    new-instance v1, Lcom/bytedance/sdk/openadsdk/activity/single/fi$6;

    invoke-direct {v1, p0}, Lcom/bytedance/sdk/openadsdk/activity/single/fi$6;-><init>(Lcom/bytedance/sdk/openadsdk/activity/single/fi;)V

    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/kus/ct/kgy;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;Lcom/bykv/vk/openvk/kgy/kgy/kgy/ct/kgy$kgy;)V

    return-void
.end method

.method public final qdr()V
    .locals 4

    .line 568
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->gg()V

    .line 569
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-eqz v0, :cond_0

    .line 570
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->tca()V

    .line 571
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->uq(Z)V

    .line 572
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ct(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 573
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v1, v1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ct:Ljava/lang/String;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v2, v2, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->nge()J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Lcom/bytedance/sdk/openadsdk/uq/rz;->ahm(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;J)V

    :cond_0
    return-void
.end method

.method public ra()V
    .locals 2

    .line 585
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "invoke callback onShow, "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 586
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->jc()V

    return-void
.end method

.method public rz()V
    .locals 0

    return-void
.end method

.method public rz(I)V
    .locals 9

    .line 399
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->yo:Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->nu()Landroid/os/Bundle;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "reward_verify"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->yo:Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    .line 400
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->dg()Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->yo:Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    .line 401
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->at()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 408
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->yo:Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->nu()Landroid/os/Bundle;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 410
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->lqi()Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 413
    :cond_1
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->lqi()Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object v0

    .line 414
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->uq()Lcom/bytedance/sdk/openadsdk/core/settings/nu;

    move-result-object v1

    iget v2, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->noq:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->xh(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 420
    iget-object v1, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->gc()I

    move-result v4

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->yx()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    const-string v7, ""

    const/4 v3, 0x1

    move-object v2, p0

    move v8, p1

    invoke-virtual/range {v2 .. v8}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->kgy(ZILjava/lang/String;ILjava/lang/String;I)V

    return-void

    :cond_2
    move-object v2, p0

    move v8, p1

    .line 424
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->cc()Lorg/json/JSONObject;

    move-result-object p1

    .line 425
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->rz()Lcom/bytedance/sdk/openadsdk/core/ay;

    move-result-object v0

    new-instance v1, Lcom/bytedance/sdk/openadsdk/activity/single/fi$5;

    invoke-direct {v1, p0, v8}, Lcom/bytedance/sdk/openadsdk/activity/single/fi$5;-><init>(Lcom/bytedance/sdk/openadsdk/activity/single/fi;I)V

    invoke-interface {v0, p1, v1}, Lcom/bytedance/sdk/openadsdk/core/ay;->kgy(Lorg/json/JSONObject;Lcom/bytedance/sdk/openadsdk/core/ay$ahm;)V

    return-void

    :cond_3
    :goto_0
    move-object v2, p0

    return-void
.end method

.method public rz(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;)V
    .locals 2

    .line 608
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->mw()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 611
    :cond_0
    new-instance v0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ct;

    const/16 v1, 0x8

    invoke-direct {v0, v1, p1}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ct;-><init>(ILcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;)V

    .line 612
    iget-boolean p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->tp:Z

    iput-boolean p1, v0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ct;->uq:Z

    .line 613
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->yo:Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    if-eqz p1, :cond_1

    .line 614
    invoke-virtual {p1, p0, v0}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->ahm(Lcom/bytedance/sdk/openadsdk/activity/single/fi;Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ct;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public abstract rz(Z)V
.end method

.method public sm()V
    .locals 1

    const/4 v0, 0x0

    .line 395
    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->rz(I)V

    return-void
.end method

.method public sx()V
    .locals 0

    return-void
.end method

.method public tp()Z
    .locals 4

    .line 305
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->yo:Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->kgy()Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 307
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ygf()Ljava/util/List;

    move-result-object v0

    move v2, v1

    .line 308
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_1

    .line 309
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-eqz v3, :cond_0

    .line 310
    invoke-virtual {v3}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->tp()Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method public twf()V
    .locals 0

    return-void
.end method

.method public uq()V
    .locals 0

    return-void
.end method

.method public uq(I)V
    .locals 1

    .line 700
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->yo:Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    if-eqz v0, :cond_0

    .line 701
    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->kgy(I)V

    :cond_0
    return-void
.end method

.method public uxe()V
    .locals 0

    .line 367
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->gg()V

    return-void
.end method

.method public vrj()V
    .locals 0

    return-void
.end method

.method public wl()Lcom/bytedance/sdk/openadsdk/activity/single/ahm;
    .locals 1

    .line 229
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->yo:Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    return-object v0
.end method

.method public xrn()V
    .locals 2

    .line 561
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->yo:Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    .line 562
    invoke-virtual {v0, p0, v1}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/activity/single/fi;Z)V

    :cond_0
    return-void
.end method

.method public zjw()Z
    .locals 3

    .line 622
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->mca()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 625
    :cond_0
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->lqi()Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 626
    iget-object v2, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->war()Z

    move-result v2

    if-nez v2, :cond_1

    goto :goto_0

    .line 629
    :cond_1
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->rz:Lcom/bytedance/sdk/openadsdk/core/widget/fpp;

    if-nez v2, :cond_2

    return v1

    .line 632
    :cond_2
    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->mw:Landroid/app/Activity;

    invoke-virtual {v2, v0}, Lcom/bytedance/sdk/openadsdk/core/widget/fpp;->kgy(Landroid/app/Activity;)Z

    move-result v0

    return v0

    :cond_3
    :goto_0
    return v1
.end method

.method public znm()V
    .locals 1

    .line 708
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->lqi()Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 709
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->lqi()Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object v0

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->jpc:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/nu;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/nu;->kgy()V

    :cond_0
    return-void
.end method
