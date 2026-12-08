.class public Lcom/bytedance/sdk/openadsdk/activity/single/ahm;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/sdk/openadsdk/activity/single/ahm$rz;,
        Lcom/bytedance/sdk/openadsdk/activity/single/ahm$kgy;,
        Lcom/bytedance/sdk/openadsdk/activity/single/ahm$uq;,
        Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ahm;,
        Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ct;
    }
.end annotation


# instance fields
.field private final ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

.field private at:I

.field private ct:Lcom/bytedance/sdk/openadsdk/kgy/ct/kgy;

.field private dg:Z

.field private final fi:Z

.field private gf:Lcom/bytedance/sdk/openadsdk/activity/single/rz;

.field public kgy:Lcom/bytedance/sdk/openadsdk/component/reward/at;

.field private kus:Ljava/lang/Runnable;

.field private noq:Lcom/bytedance/sdk/openadsdk/kgy/rz/ahm;

.field private nu:Landroid/app/Activity;

.field private final ra:Z

.field private final rz:Landroid/os/Bundle;

.field private twf:Landroid/os/Bundle;

.field private final uq:Lcom/bytedance/sdk/openadsdk/twf/ra;

.field private final vs:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/at$ahm;

.field private final xh:Z

.field private final yo:Z


# direct methods
.method public constructor <init>(Landroid/app/Activity;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V
    .locals 4

    .line 92
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->rz:Landroid/os/Bundle;

    .line 82
    new-instance v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/at$ahm;

    invoke-direct {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/at$ahm;-><init>()V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->vs:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/at$ahm;

    .line 93
    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 97
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->nu:Landroid/app/Activity;

    .line 98
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/lqi/ct;->gf()Z

    move-result v0

    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->xh:Z

    .line 100
    new-instance v0, Lcom/bytedance/sdk/openadsdk/twf/ra;

    invoke-virtual {p1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-direct {v0, p1}, Lcom/bytedance/sdk/openadsdk/twf/ra;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->uq:Lcom/bytedance/sdk/openadsdk/twf/ra;

    .line 102
    invoke-virtual {p2}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->lb()Z

    move-result p1

    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->yo:Z

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    const/16 v2, 0x27

    .line 103
    invoke-virtual {p2}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->naw()I

    move-result v3

    if-ne v2, v3, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    iput-boolean v2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->fi:Z

    if-eqz p1, :cond_1

    const/16 p1, 0x28

    .line 104
    invoke-virtual {p2}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->naw()I

    move-result v2

    if-ne p1, v2, :cond_1

    goto :goto_1

    :cond_1
    move v0, v1

    :goto_1
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->ra:Z

    .line 105
    invoke-virtual {p2}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->naw()I

    move-result p1

    const/16 v0, 0x2b

    if-eq p1, v0, :cond_3

    const/16 v0, 0x2c

    if-ne p1, v0, :cond_2

    goto :goto_2

    .line 109
    :cond_2
    new-instance p1, Lcom/bytedance/sdk/openadsdk/activity/single/gf;

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->nu:Landroid/app/Activity;

    invoke-direct {p1, v0, p2, p0}, Lcom/bytedance/sdk/openadsdk/activity/single/gf;-><init>(Landroid/app/Activity;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/activity/single/ahm;)V

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->gf:Lcom/bytedance/sdk/openadsdk/activity/single/rz;

    goto :goto_3

    .line 107
    :cond_3
    :goto_2
    new-instance p1, Lcom/bytedance/sdk/openadsdk/activity/single/uq;

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->nu:Landroid/app/Activity;

    invoke-direct {p1, v0, p2, p0}, Lcom/bytedance/sdk/openadsdk/activity/single/uq;-><init>(Landroid/app/Activity;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/activity/single/ahm;)V

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->gf:Lcom/bytedance/sdk/openadsdk/activity/single/rz;

    .line 112
    :goto_3
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->gf:Lcom/bytedance/sdk/openadsdk/activity/single/rz;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/activity/single/rz;->kgy()V

    .line 113
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->ikw()V

    return-void
.end method

.method static synthetic ahm(Lcom/bytedance/sdk/openadsdk/activity/single/ahm;)Lcom/bytedance/sdk/openadsdk/activity/single/rz;
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->gf:Lcom/bytedance/sdk/openadsdk/activity/single/rz;

    return-object p0
.end method

.method private ikw()V
    .locals 2

    .line 121
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->hdr()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 122
    new-instance v0, Lcom/bytedance/sdk/openadsdk/component/reward/at;

    new-instance v1, Lcom/bytedance/sdk/openadsdk/activity/single/ahm$1;

    invoke-direct {v1, p0}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm$1;-><init>(Lcom/bytedance/sdk/openadsdk/activity/single/ahm;)V

    invoke-direct {v0, v1}, Lcom/bytedance/sdk/openadsdk/component/reward/at;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/at$kgy;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/at;

    :cond_0
    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/activity/single/ahm;)Lcom/bytedance/sdk/openadsdk/kgy/ct/kgy;
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->ct:Lcom/bytedance/sdk/openadsdk/kgy/ct/kgy;

    return-object p0
.end method


# virtual methods
.method public ahm(Lcom/bytedance/sdk/openadsdk/activity/single/TTAdActivity;)V
    .locals 3

    const/4 v0, 0x3

    .line 194
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->at:I

    .line 195
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->gf:Lcom/bytedance/sdk/openadsdk/activity/single/rz;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/rz;->ahm()V

    .line 196
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/at;

    if-eqz v0, :cond_0

    .line 197
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/at;->ahm()V

    .line 200
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->vs:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/at$ahm;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->tpu()I

    move-result v1

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->vai()F

    move-result v2

    invoke-virtual {v0, p1, v1, v2}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/at$ahm;->kgy(Landroid/app/Activity;IF)V

    return-void
.end method

.method public ahm(Lcom/bytedance/sdk/openadsdk/activity/single/fi;)V
    .locals 2

    .line 465
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->nu:Landroid/app/Activity;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->twf:Landroid/os/Bundle;

    invoke-virtual {p1, v0, v1}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->kgy(Landroid/app/Activity;Landroid/os/Bundle;)V

    .line 466
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->at:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_3

    const/4 v1, 0x3

    if-eq v0, v1, :cond_2

    const/4 v1, 0x4

    if-eq v0, v1, :cond_1

    const/4 v1, 0x5

    if-eq v0, v1, :cond_0

    return-void

    .line 480
    :cond_0
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->uq()V

    return-void

    :cond_1
    const/4 v0, 0x0

    .line 476
    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->rz(Z)V

    .line 477
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->kus()V

    return-void

    .line 471
    :cond_2
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->twf()V

    .line 472
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->rz()V

    const/4 v0, 0x1

    .line 473
    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->rz(Z)V

    return-void

    .line 468
    :cond_3
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->twf()V

    return-void
.end method

.method public ahm(Lcom/bytedance/sdk/openadsdk/activity/single/fi;I)V
    .locals 1

    .line 1278
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->gf:Lcom/bytedance/sdk/openadsdk/activity/single/rz;

    invoke-virtual {v0, p1, p2}, Lcom/bytedance/sdk/openadsdk/activity/single/rz;->ahm(Lcom/bytedance/sdk/openadsdk/activity/single/fi;I)V

    return-void
.end method

.method public ahm(Lcom/bytedance/sdk/openadsdk/activity/single/fi;Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ct;)V
    .locals 1

    .line 498
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->gf:Lcom/bytedance/sdk/openadsdk/activity/single/rz;

    invoke-virtual {v0, p1, p2}, Lcom/bytedance/sdk/openadsdk/activity/single/rz;->kgy(Lcom/bytedance/sdk/openadsdk/activity/single/fi;Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ct;)V

    return-void
.end method

.method public ahm(Z)V
    .locals 4

    .line 295
    :try_start_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-eqz v0, :cond_0

    .line 296
    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->rz(Z)V

    .line 298
    :cond_0
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    const/4 v0, 0x0

    const/4 v1, 0x3

    invoke-static {p1, v0, v1}, Lcom/bytedance/sdk/openadsdk/component/reward/at;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;ZI)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 299
    const-string v0, "SOs5oBC5e++BWfBUmhSVOGnrOpQRuA=="

    const/16 v1, 0x12b

    const-string v2, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE40StCFN5zmMTa9gyYdG0g=="

    const-string v3, "euoelgaybOqBRNZaiQM="

    invoke-static {p1, v2, v3, v0, v1}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method public ahm()Z
    .locals 1

    .line 87
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->xh:Z

    return v0
.end method

.method public at()Z
    .locals 1

    .line 305
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->xh()Z

    move-result v0

    return v0
.end method

.method public ay()Z
    .locals 1

    .line 453
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->gf:Lcom/bytedance/sdk/openadsdk/activity/single/rz;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/rz;->ct()Z

    move-result v0

    return v0
.end method

.method public bmz()I
    .locals 1

    .line 1270
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->gf:Lcom/bytedance/sdk/openadsdk/activity/single/rz;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/rz;->fi()I

    move-result v0

    return v0
.end method

.method public ct(Lcom/bytedance/sdk/openadsdk/activity/single/TTAdActivity;)V
    .locals 1

    const/4 v0, 0x6

    .line 242
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->at:I

    .line 243
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->gf:Lcom/bytedance/sdk/openadsdk/activity/single/rz;

    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/activity/single/rz;->kgy(Landroid/app/Activity;)V

    .line 244
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->vs:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/at$ahm;

    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/at$ahm;->kgy(Landroid/app/Activity;)V

    const/4 p1, 0x0

    .line 245
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->nu:Landroid/app/Activity;

    return-void
.end method

.method public ct()Z
    .locals 1

    .line 165
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->yo:Z

    return v0
.end method

.method public dg()Z
    .locals 1

    .line 364
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->gbb()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public fi()V
    .locals 1

    .line 277
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->gf:Lcom/bytedance/sdk/openadsdk/activity/single/rz;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/rz;->gf()V

    return-void
.end method

.method public fpp()Z
    .locals 1

    .line 412
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->gf:Lcom/bytedance/sdk/openadsdk/activity/single/rz;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/rz;->uq()Z

    move-result v0

    return v0
.end method

.method public fpz()Z
    .locals 1

    .line 506
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->gf:Lcom/bytedance/sdk/openadsdk/activity/single/rz;

    instance-of v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/uq;

    return v0
.end method

.method public ft()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/bytedance/sdk/openadsdk/core/model/ioy;",
            ">;"
        }
    .end annotation

    .line 518
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->gf:Lcom/bytedance/sdk/openadsdk/activity/single/rz;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/rz;->vs()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public gf()I
    .locals 1

    .line 281
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->gf:Lcom/bytedance/sdk/openadsdk/activity/single/rz;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/rz;->ra()I

    move-result v0

    return v0
.end method

.method public gm()Lcom/bytedance/sdk/openadsdk/twf/ra;
    .locals 1

    .line 446
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->uq:Lcom/bytedance/sdk/openadsdk/twf/ra;

    return-object v0
.end method

.method public ioy()Lcom/bytedance/sdk/openadsdk/component/reward/top/rz;
    .locals 1

    .line 486
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->gf:Lcom/bytedance/sdk/openadsdk/activity/single/rz;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/rz;->at()Lcom/bytedance/sdk/openadsdk/component/reward/top/rz;

    move-result-object v0

    return-object v0
.end method

.method public jpc()Z
    .locals 1

    .line 514
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->dg:Z

    return v0
.end method

.method public kgy()Lcom/bytedance/sdk/openadsdk/core/model/ioy;
    .locals 1

    .line 63
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    return-object v0
.end method

.method public kgy(F)V
    .locals 1

    .line 494
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->gf:Lcom/bytedance/sdk/openadsdk/activity/single/rz;

    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/activity/single/rz;->kgy(F)V

    return-void
.end method

.method public kgy(I)V
    .locals 1

    .line 1274
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->gf:Lcom/bytedance/sdk/openadsdk/activity/single/rz;

    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/activity/single/rz;->kgy(I)V

    return-void
.end method

.method public kgy(Landroid/app/Activity;)V
    .locals 1

    .line 273
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->gf:Lcom/bytedance/sdk/openadsdk/activity/single/rz;

    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/activity/single/rz;->ahm(Landroid/app/Activity;)V

    return-void
.end method

.method public kgy(Landroid/view/View;)V
    .locals 1

    .line 450
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->gf:Lcom/bytedance/sdk/openadsdk/activity/single/rz;

    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/activity/single/rz;->kgy(Landroid/view/View;)V

    return-void
.end method

.method public kgy(Landroid/view/View;Z)V
    .locals 1

    .line 458
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->gf:Lcom/bytedance/sdk/openadsdk/activity/single/rz;

    invoke-virtual {v0, p1, p2}, Lcom/bytedance/sdk/openadsdk/activity/single/rz;->kgy(Landroid/view/View;Z)V

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/activity/single/TTAdActivity;)V
    .locals 0

    const/4 p1, 0x2

    .line 186
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->at:I

    .line 187
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->gf:Lcom/bytedance/sdk/openadsdk/activity/single/rz;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/activity/single/rz;->noq()V

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/activity/single/TTAdActivity;Landroid/os/Bundle;I)V
    .locals 1

    if-eqz p1, :cond_0

    .line 232
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/activity/single/TTAdActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 235
    :goto_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0, p1, p2, p3}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/rz;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Landroid/content/Intent;Landroid/os/Bundle;I)V

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/activity/single/TTAdActivity;Landroid/os/Bundle;Lcom/bytedance/sdk/openadsdk/kgy/ct/kgy;Lcom/bytedance/sdk/openadsdk/kgy/rz/ahm;)V
    .locals 0

    .line 169
    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->twf:Landroid/os/Bundle;

    const/4 p1, 0x1

    .line 173
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->at:I

    .line 176
    iput-object p3, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->ct:Lcom/bytedance/sdk/openadsdk/kgy/ct/kgy;

    .line 177
    iput-object p4, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->noq:Lcom/bytedance/sdk/openadsdk/kgy/rz/ahm;

    .line 179
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->gf:Lcom/bytedance/sdk/openadsdk/activity/single/rz;

    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/openadsdk/activity/single/rz;->kgy(Landroid/os/Bundle;)V

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/activity/single/fi;)V
    .locals 1

    .line 432
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->gf:Lcom/bytedance/sdk/openadsdk/activity/single/rz;

    if-nez v0, :cond_0

    return-void

    .line 435
    :cond_0
    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/activity/single/rz;->kgy(Lcom/bytedance/sdk/openadsdk/activity/single/fi;)V

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/activity/single/fi;Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ct;)V
    .locals 2

    .line 253
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->gf:Lcom/bytedance/sdk/openadsdk/activity/single/rz;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1, p2}, Lcom/bytedance/sdk/openadsdk/activity/single/rz;->kgy(Lcom/bytedance/sdk/openadsdk/activity/single/fi;Lcom/bytedance/sdk/openadsdk/activity/single/fi;Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ct;)V

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/activity/single/fi;Z)V
    .locals 1

    .line 439
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->gf:Lcom/bytedance/sdk/openadsdk/activity/single/rz;

    if-nez v0, :cond_0

    return-void

    .line 442
    :cond_0
    invoke-virtual {v0, p1, p2}, Lcom/bytedance/sdk/openadsdk/activity/single/rz;->kgy(Lcom/bytedance/sdk/openadsdk/activity/single/fi;Z)V

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/activity/single/fi;ZILjava/lang/String;ILjava/lang/String;I)V
    .locals 9

    .line 377
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->um()Z

    move-result v0

    if-nez v0, :cond_0

    .line 379
    new-instance v0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm$2;

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move v4, p3

    move-object v5, p4

    move v6, p5

    move-object v7, p6

    move/from16 v8, p7

    invoke-direct/range {v0 .. v8}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm$2;-><init>(Lcom/bytedance/sdk/openadsdk/activity/single/ahm;Lcom/bytedance/sdk/openadsdk/activity/single/fi;ZILjava/lang/String;ILjava/lang/String;I)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->kus:Ljava/lang/Runnable;

    return-void

    :cond_0
    move/from16 v8, p7

    .line 387
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->dg()Z

    move-result p1

    if-eqz p1, :cond_1

    return-void

    .line 393
    :cond_1
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->xh()V

    .line 394
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->ct:Lcom/bytedance/sdk/openadsdk/kgy/ct/kgy;

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->nu:Landroid/app/Activity;

    if-eqz p1, :cond_2

    .line 395
    new-instance v1, Lcom/bytedance/sdk/openadsdk/activity/single/ahm$3;

    move-object v2, p0

    move v3, p2

    move v4, p3

    move-object v5, p4

    move v6, p5

    move-object v7, p6

    invoke-direct/range {v1 .. v7}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm$3;-><init>(Lcom/bytedance/sdk/openadsdk/activity/single/ahm;ZILjava/lang/String;ILjava/lang/String;)V

    move-object p3, v1

    invoke-virtual {p1, p3}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 401
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {p1, p2, v8}, Lcom/bytedance/sdk/openadsdk/component/reward/at;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;ZI)V

    return-void

    .line 403
    :cond_2
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    const/4 p2, 0x0

    invoke-static {p1, p2, v8}, Lcom/bytedance/sdk/openadsdk/component/reward/at;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;ZI)V

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/activity/single/fi;ZZZI)V
    .locals 6

    .line 1282
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->gf:Lcom/bytedance/sdk/openadsdk/activity/single/rz;

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lcom/bytedance/sdk/openadsdk/activity/single/rz;->kgy(Lcom/bytedance/sdk/openadsdk/activity/single/fi;ZZZI)V

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/activity/single/kgy;Z)V
    .locals 1

    .line 428
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->gf:Lcom/bytedance/sdk/openadsdk/activity/single/rz;

    invoke-virtual {v0, p1, p2}, Lcom/bytedance/sdk/openadsdk/activity/single/rz;->kgy(Lcom/bytedance/sdk/openadsdk/activity/single/kgy;Z)V

    return-void
.end method

.method public kgy(Ljava/util/Map;Lcom/bytedance/sdk/openadsdk/activity/single/fi;FF)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Lcom/bytedance/sdk/openadsdk/activity/single/fi;",
            "FF)V"
        }
    .end annotation

    .line 522
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->gf:Lcom/bytedance/sdk/openadsdk/activity/single/rz;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/bytedance/sdk/openadsdk/activity/single/rz;->kgy(Ljava/util/Map;Lcom/bytedance/sdk/openadsdk/activity/single/fi;FF)V

    return-void
.end method

.method public kgy(Z)V
    .locals 1

    .line 204
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->gf:Lcom/bytedance/sdk/openadsdk/activity/single/rz;

    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/activity/single/rz;->kgy(Z)V

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/activity/single/fi;I)Z
    .locals 1

    .line 462
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->gf:Lcom/bytedance/sdk/openadsdk/activity/single/rz;

    invoke-virtual {v0, p1, p2}, Lcom/bytedance/sdk/openadsdk/activity/single/rz;->kgy(Lcom/bytedance/sdk/openadsdk/activity/single/fi;I)Z

    move-result p1

    return p1
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 154
    :cond_0
    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ra(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v1

    if-eqz v1, :cond_1

    return v0

    .line 158
    :cond_1
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->war()Z

    move-result v1

    if-eqz v1, :cond_2

    return v0

    .line 161
    :cond_2
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->st()Lcom/bytedance/sdk/openadsdk/core/model/jpc;

    move-result-object v1

    if-eqz v1, :cond_3

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->st()Lcom/bytedance/sdk/openadsdk/core/model/jpc;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/jpc;->uq()I

    move-result p1

    if-lez p1, :cond_3

    const/4 p1, 0x1

    return p1

    :cond_3
    return v0
.end method

.method public kus()V
    .locals 3

    .line 325
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->ct:Lcom/bytedance/sdk/openadsdk/kgy/ct/kgy;

    if-eqz v0, :cond_0

    .line 326
    invoke-interface {v0}, Lcom/bytedance/sdk/openadsdk/kgy/ct/kgy;->ahm()V

    return-void

    .line 327
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->noq:Lcom/bytedance/sdk/openadsdk/kgy/rz/ahm;

    if-eqz v0, :cond_1

    .line 328
    invoke-interface {v0}, Lcom/bytedance/sdk/openadsdk/kgy/rz/ahm;->ahm()V

    return-void

    .line 330
    :cond_1
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->ra()Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 333
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->ftg()I

    move-result v0

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    .line 335
    :goto_0
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    const-string v2, "close"

    invoke-static {v1, v2, v0}, Lcom/bytedance/sdk/openadsdk/uq/ra;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;I)V

    return-void
.end method

.method public lqi()Lcom/bytedance/sdk/openadsdk/activity/single/fi;
    .locals 1

    .line 490
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->gf:Lcom/bytedance/sdk/openadsdk/activity/single/rz;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/rz;->twf()Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    move-result-object v0

    return-object v0
.end method

.method public noq()V
    .locals 1

    .line 260
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->nu:Landroid/app/Activity;

    if-eqz v0, :cond_0

    .line 261
    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    :cond_0
    return-void
.end method

.method public nu()Landroid/os/Bundle;
    .locals 1

    .line 290
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->rz:Landroid/os/Bundle;

    return-object v0
.end method

.method public ra()Lcom/bytedance/sdk/openadsdk/activity/single/fi;
    .locals 1

    .line 286
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->gf:Lcom/bytedance/sdk/openadsdk/activity/single/rz;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/rz;->nu()Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    move-result-object v0

    return-object v0
.end method

.method public rz(Lcom/bytedance/sdk/openadsdk/activity/single/TTAdActivity;)V
    .locals 0

    const/4 p1, 0x4

    .line 211
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->at:I

    .line 212
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->gf:Lcom/bytedance/sdk/openadsdk/activity/single/rz;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/activity/single/rz;->rz()V

    .line 213
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/at;

    if-eqz p1, :cond_0

    .line 214
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/at;->kgy()V

    :cond_0
    return-void
.end method

.method public rz(Z)V
    .locals 0

    .line 510
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->dg:Z

    return-void
.end method

.method public rz()Z
    .locals 1

    .line 117
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->ra:Z

    return v0
.end method

.method public sx()V
    .locals 2

    .line 420
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->fi(Z)V

    .line 421
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->gf:Lcom/bytedance/sdk/openadsdk/activity/single/rz;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/rz;->dg()V

    return-void
.end method

.method public twf()V
    .locals 1

    .line 312
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->ct:Lcom/bytedance/sdk/openadsdk/kgy/ct/kgy;

    if-eqz v0, :cond_0

    .line 313
    invoke-interface {v0}, Lcom/bytedance/sdk/openadsdk/kgy/ct/kgy;->onAdClicked()V

    return-void

    .line 315
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->noq:Lcom/bytedance/sdk/openadsdk/kgy/rz/ahm;

    if-eqz v0, :cond_1

    .line 316
    invoke-interface {v0}, Lcom/bytedance/sdk/openadsdk/kgy/rz/ahm;->onAdClicked()V

    :cond_1
    return-void
.end method

.method public uf()V
    .locals 1

    .line 530
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->gf:Lcom/bytedance/sdk/openadsdk/activity/single/rz;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/rz;->um()V

    return-void
.end method

.method public um()Z
    .locals 1

    .line 408
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->wl()Z

    move-result v0

    return v0
.end method

.method public uq(Lcom/bytedance/sdk/openadsdk/activity/single/TTAdActivity;)V
    .locals 0

    const/4 p1, 0x5

    .line 222
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->at:I

    .line 223
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->gf:Lcom/bytedance/sdk/openadsdk/activity/single/rz;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/activity/single/rz;->yo()V

    return-void
.end method

.method public uq()Z
    .locals 2

    .line 140
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 143
    :cond_0
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->yo:Z

    if-nez v0, :cond_1

    return v1

    .line 146
    :cond_1
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->fi:Z

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->ra:Z

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    return v1

    :cond_3
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method public vg()V
    .locals 1

    .line 534
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->gf:Lcom/bytedance/sdk/openadsdk/activity/single/rz;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/rz;->fpp()V

    return-void
.end method

.method public vs()V
    .locals 3

    .line 340
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->um()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    .line 343
    :cond_0
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->sx()V

    .line 344
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "invokeOnShowCallback: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->ct:Lcom/bytedance/sdk/openadsdk/kgy/ct/kgy;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->noq:Lcom/bytedance/sdk/openadsdk/kgy/rz/ahm;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 345
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->ct:Lcom/bytedance/sdk/openadsdk/kgy/ct/kgy;

    if-eqz v0, :cond_1

    .line 346
    invoke-interface {v0}, Lcom/bytedance/sdk/openadsdk/kgy/ct/kgy;->kgy()V

    goto :goto_1

    .line 347
    :cond_1
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->noq:Lcom/bytedance/sdk/openadsdk/kgy/rz/ahm;

    if-eqz v0, :cond_2

    .line 348
    invoke-interface {v0}, Lcom/bytedance/sdk/openadsdk/kgy/rz/ahm;->kgy()V

    goto :goto_1

    .line 350
    :cond_2
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->ra()Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 353
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->ftg()I

    move-result v0

    goto :goto_0

    :cond_3
    const/4 v0, 0x0

    .line 355
    :goto_0
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    const-string v2, "show"

    invoke-static {v1, v2, v0}, Lcom/bytedance/sdk/openadsdk/uq/ra;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;I)V

    .line 357
    :goto_1
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->kus:Ljava/lang/Runnable;

    if-eqz v0, :cond_4

    .line 358
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    const/4 v0, 0x0

    .line 359
    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->kus:Ljava/lang/Runnable;

    :cond_4
    :goto_2
    return-void
.end method

.method public wy()V
    .locals 1

    .line 526
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->gf:Lcom/bytedance/sdk/openadsdk/activity/single/rz;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/rz;->xh()V

    return-void
.end method

.method public xh()V
    .locals 2

    .line 368
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    .line 369
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->gf(Z)V

    .line 371
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/at;

    if-eqz v0, :cond_1

    .line 372
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/at;->rz()V

    :cond_1
    return-void
.end method

.method public yo()Landroid/app/Activity;
    .locals 1

    .line 266
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->gf:Lcom/bytedance/sdk/openadsdk/activity/single/rz;

    if-nez v0, :cond_0

    .line 267
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->nu:Landroid/app/Activity;

    return-object v0

    .line 269
    :cond_0
    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/rz;->kgy:Landroid/app/Activity;

    return-object v0
.end method
