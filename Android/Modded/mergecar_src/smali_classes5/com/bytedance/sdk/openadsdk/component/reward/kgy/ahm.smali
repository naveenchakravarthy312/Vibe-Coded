.class public Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

.field public final at:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public final ay:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ct;

.field public bgd:Z

.field public final bmz:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/kus;

.field public cc:F

.field public final ct:Ljava/lang/String;

.field public final dg:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public dpp:I

.field private dr:J

.field public dta:Ljava/lang/String;

.field public ebs:Z

.field public fi:I

.field public final fpp:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public final fpz:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/at;

.field public final ft:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/yo;

.field public final ftg:Landroid/content/Context;

.field private fxy:Ljava/lang/String;

.field public final gbb:Z

.field public gc:Z

.field public final gf:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public gg:Z

.field public final gm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;

.field public idg:Z

.field public final ikw:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/twf;

.field public final ioy:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/gf;

.field public jc:I

.field public final jpc:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/nu;

.field private jvt:I

.field public final kgy:I

.field public ko:Lcom/bytedance/sdk/openadsdk/component/reward/top/rz;

.field public final kus:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public lb:Z

.field public final lqi:Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;

.field public final mca:Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;

.field public final muf:Lcom/bytedance/sdk/openadsdk/component/reward/view/nu;

.field public final mw:Landroid/app/Activity;

.field public naw:I

.field public final noq:I

.field public final nu:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public oyj:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

.field public pft:Z

.field public pxt:I

.field public qdr:J

.field public qi:Z

.field private qjb:J

.field public final ra:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public final rz:Z

.field public sm:I

.field public final sx:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public tp:Z

.field public final twf:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public uf:Lcom/bytedance/sdk/openadsdk/twf/ra;

.field public uh:Z

.field public final um:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public final uq:Z

.field public final uxe:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/noq;

.field public vf:Lcom/bytedance/sdk/openadsdk/component/reward/at;

.field public final vg:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;

.field public final vrj:Lcom/bytedance/sdk/openadsdk/component/reward/view/fi;

.field public final vs:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public final wl:Lcom/bytedance/sdk/component/utils/ft;

.field public final wy:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;

.field public final xh:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public xkh:Lcom/bytedance/sdk/openadsdk/component/reward/ahm/ahm;

.field private xlt:I

.field public xrn:Z

.field public xts:Lcom/bytedance/sdk/openadsdk/utils/kus;

.field public yjf:Z

.field public yo:I

.field public yx:Z

.field public zjw:Z

.field public znm:Z


# direct methods
.method public constructor <init>(Landroid/app/Activity;Lcom/bytedance/sdk/component/utils/ft;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;I)V
    .locals 7

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move v5, p5

    .line 172
    invoke-direct/range {v0 .. v6}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;-><init>(Landroid/app/Activity;Lcom/bytedance/sdk/component/utils/ft;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;ILcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;)V

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;Lcom/bytedance/sdk/component/utils/ft;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;ILcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;)V
    .locals 4

    .line 175
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 71
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->yo:I

    .line 73
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->fi:I

    .line 75
    new-instance v1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->gf:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 76
    new-instance v1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ra:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 77
    new-instance v1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->nu:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 78
    new-instance v1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->at:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 79
    new-instance v1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->twf:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 80
    new-instance v1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->kus:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 81
    new-instance v1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->vs:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 82
    new-instance v1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->dg:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 83
    new-instance v1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->xh:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 84
    new-instance v1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->um:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 85
    new-instance v1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->fpp:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 86
    new-instance v1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->sx:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 112
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->lb:Z

    const/4 v1, 0x1

    .line 115
    iput v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->sm:I

    const-wide/16 v2, 0x0

    .line 121
    iput-wide v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->qdr:J

    const/4 v2, 0x0

    .line 134
    iput-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->oyj:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    .line 136
    iput-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->idg:Z

    .line 139
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ebs:Z

    .line 140
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->bgd:Z

    const/4 v2, -0x1

    .line 142
    iput v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->xlt:I

    .line 143
    const-string v2, ""

    iput-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->fxy:Ljava/lang/String;

    .line 151
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->jvt:I

    .line 176
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->mw:Landroid/app/Activity;

    .line 177
    iput-object p4, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->mca:Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;

    .line 178
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->kgy()Landroid/content/Context;

    move-result-object p4

    iput-object p4, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ftg:Landroid/content/Context;

    .line 179
    iput-object p3, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 180
    iput p5, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->kgy:I

    if-eqz p6, :cond_0

    move v2, v1

    goto :goto_0

    :cond_0
    move v2, v0

    .line 181
    :goto_0
    iput-boolean v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->qi:Z

    if-eqz p5, :cond_2

    if-ne p5, v1, :cond_1

    goto :goto_1

    :cond_1
    move v2, v0

    goto :goto_2

    :cond_2
    :goto_1
    move v2, v1

    .line 182
    :goto_2
    iput-boolean v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->uh:Z

    const/4 v2, 0x2

    if-eqz p5, :cond_4

    if-ne p5, v2, :cond_3

    goto :goto_3

    :cond_3
    move v3, v0

    goto :goto_4

    :cond_4
    :goto_3
    move v3, v1

    .line 183
    :goto_4
    iput-boolean v3, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->gbb:Z

    .line 184
    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->wl:Lcom/bytedance/sdk/component/utils/ft;

    .line 185
    invoke-virtual {p3}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->jvt()Lcom/bytedance/sdk/openadsdk/AdSlot;

    move-result-object p2

    invoke-virtual {p2}, Lcom/bytedance/sdk/openadsdk/AdSlot;->getDurationSlotType()I

    move-result p2

    const/4 v3, 0x7

    if-ne p2, v3, :cond_5

    move v0, v1

    :cond_5
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->uq:Z

    if-eqz v0, :cond_6

    .line 186
    const-string p2, "rewarded_video"

    goto :goto_5

    :cond_6
    const-string p2, "fullscreen_interstitial_ad"

    :goto_5
    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ct:Ljava/lang/String;

    .line 187
    invoke-virtual {p3}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->noq()Z

    move-result v0

    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->znm:Z

    .line 188
    invoke-virtual {p3}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ws()I

    move-result v0

    iput v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->noq:I

    .line 189
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->uq()Lcom/bytedance/sdk/openadsdk/core/settings/nu;

    move-result-object v1

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->um(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->tp:Z

    .line 190
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ahm()Lcom/bytedance/sdk/openadsdk/core/settings/nu;

    move-result-object v1

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->vs(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->rz:Z

    .line 192
    new-instance v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/at;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/at;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->fpz:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/at;

    if-ne p5, v2, :cond_7

    .line 193
    new-instance p5, Lcom/bytedance/sdk/openadsdk/component/reward/view/at;

    invoke-direct {p5, p0}, Lcom/bytedance/sdk/openadsdk/component/reward/view/at;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;)V

    goto :goto_6

    :cond_7
    invoke-virtual {p3}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->noq()Z

    move-result p5

    if-eqz p5, :cond_8

    new-instance p5, Lcom/bytedance/sdk/openadsdk/component/reward/view/nu;

    invoke-direct {p5, p0}, Lcom/bytedance/sdk/openadsdk/component/reward/view/nu;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;)V

    goto :goto_6

    :cond_8
    new-instance p5, Lcom/bytedance/sdk/openadsdk/component/reward/view/ra;

    invoke-direct {p5, p0}, Lcom/bytedance/sdk/openadsdk/component/reward/view/ra;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;)V

    :goto_6
    iput-object p5, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->muf:Lcom/bytedance/sdk/openadsdk/component/reward/view/nu;

    .line 194
    new-instance p5, Lcom/bytedance/sdk/openadsdk/component/reward/view/fi;

    invoke-direct {p5, p0}, Lcom/bytedance/sdk/openadsdk/component/reward/view/fi;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;)V

    iput-object p5, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->vrj:Lcom/bytedance/sdk/openadsdk/component/reward/view/fi;

    .line 195
    new-instance p5, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;

    invoke-direct {p5, p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;)V

    iput-object p5, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->gm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;

    .line 196
    new-instance p5, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ct;

    invoke-direct {p5, p3, p2, p4, p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ct;-><init>(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Landroid/content/Context;Landroid/app/Activity;)V

    iput-object p5, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ay:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ct;

    .line 197
    new-instance p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/gf;

    invoke-direct {p1, p0, p3}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/gf;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ioy:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/gf;

    if-eqz p6, :cond_9

    .line 199
    iget-object p1, p6, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->lqi:Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;

    goto :goto_7

    :cond_9
    new-instance p1, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;

    invoke-direct {p1, p0}, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;)V

    :goto_7
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->lqi:Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;

    .line 200
    invoke-virtual {p1, p0}, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;)V

    .line 201
    new-instance p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;

    invoke-direct {p1, p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;)V

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->vg:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;

    .line 202
    new-instance p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/kus;

    invoke-direct {p1, p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/kus;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;)V

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->bmz:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/kus;

    .line 203
    new-instance p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/twf;

    invoke-direct {p1, p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/twf;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;)V

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ikw:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/twf;

    .line 204
    new-instance p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/noq;

    invoke-direct {p1, p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/noq;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;)V

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->uxe:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/noq;

    .line 205
    new-instance p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/nu;

    invoke-direct {p1, p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/nu;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;)V

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->jpc:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/nu;

    if-eqz p6, :cond_a

    .line 207
    iget-object p1, p6, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ft:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/yo;

    goto :goto_8

    :cond_a
    new-instance p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/yo;

    invoke-direct {p1, p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/yo;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;)V

    :goto_8
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ft:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/yo;

    .line 208
    invoke-virtual {p1, p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/yo;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;)V

    .line 209
    new-instance p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;

    invoke-direct {p1, p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;)V

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->wy:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;

    .line 210
    new-instance p1, Lcom/bytedance/sdk/openadsdk/twf/ra;

    invoke-direct {p1, p4}, Lcom/bytedance/sdk/openadsdk/twf/ra;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->uf:Lcom/bytedance/sdk/openadsdk/twf/ra;

    .line 211
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ra()V

    return-void
.end method

.method private ra()V
    .locals 2

    .line 285
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->mw:Landroid/app/Activity;

    new-instance v1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm$1;

    invoke-direct {v1, p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm$1;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;)V

    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/utils/gf;->kgy(Landroid/app/Activity;Lcom/bytedance/sdk/openadsdk/utils/gf$kgy;)Lcom/bytedance/sdk/openadsdk/utils/kus;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->xts:Lcom/bytedance/sdk/openadsdk/utils/kus;

    .line 301
    new-instance v1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm$2;

    invoke-direct {v1, p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm$2;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;)V

    invoke-interface {v0, v1}, Lcom/bytedance/sdk/openadsdk/utils/kus;->kgy(Lcom/bytedance/sdk/openadsdk/utils/vs;)V

    return-void
.end method


# virtual methods
.method public ahm()I
    .locals 1

    .line 161
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->xlt:I

    return v0
.end method

.method public ct()V
    .locals 6

    .line 226
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->dr:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gtz v0, :cond_0

    .line 227
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->dr:J

    .line 229
    :cond_0
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->qjb:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->dr:J

    sub-long/2addr v2, v4

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->qjb:J

    return-void
.end method

.method public fi()Lcom/bytedance/sdk/openadsdk/uq/yo;
    .locals 4

    .line 251
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->noq()Z

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    if-eqz v0, :cond_1

    .line 252
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->lqi:Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->kgy()Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 253
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->lqi:Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->kgy()Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->getAdShowTime()Lcom/bytedance/sdk/openadsdk/uq/yo;

    move-result-object v0

    return-object v0

    .line 255
    :cond_0
    new-instance v0, Lcom/bytedance/sdk/openadsdk/uq/yo;

    invoke-direct {v0}, Lcom/bytedance/sdk/openadsdk/uq/yo;-><init>()V

    .line 256
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3, v1}, Lcom/bytedance/sdk/openadsdk/uq/yo;->kgy(JF)V

    return-object v0

    .line 259
    :cond_1
    new-instance v0, Lcom/bytedance/sdk/openadsdk/uq/yo;

    invoke-direct {v0}, Lcom/bytedance/sdk/openadsdk/uq/yo;-><init>()V

    .line 260
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3, v1}, Lcom/bytedance/sdk/openadsdk/uq/yo;->kgy(JF)V

    return-object v0
.end method

.method public gf()Ljava/util/Map;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 266
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 267
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->lqi:Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->yjf()I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_0

    .line 268
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->lqi:Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->nu()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "dynamic_show_type"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 269
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->lqi:Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->kgy(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 271
    invoke-virtual {v1}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v2

    .line 272
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 273
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 275
    :try_start_0
    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v3

    .line 276
    const-string v4, "XOs5sBuoe8atS8c="

    const/16 v5, 0x114

    const-string v6, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48erThU4CibF/J7wpdLxVnCHKEmWukohw=="

    const-string v7, "aes6lBG4T9KMRvRSggWlME8="

    invoke-static {v3, v6, v7, v4, v5}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public kgy()I
    .locals 1

    .line 146
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->jvt:I

    return v0
.end method

.method public kgy(ILjava/lang/String;I)V
    .locals 0

    .line 155
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->xlt:I

    .line 156
    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->fxy:Ljava/lang/String;

    .line 157
    iput p3, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->jvt:I

    return-void
.end method

.method public kgy(Z)V
    .locals 1

    .line 215
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->xrn:Z

    .line 216
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ikw:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/twf;

    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/twf;->uq(Z)V

    return-void
.end method

.method public noq()J
    .locals 6

    .line 233
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->qjb:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->dr:J

    sub-long/2addr v2, v4

    add-long/2addr v0, v2

    return-wide v0
.end method

.method public rz()Z
    .locals 1

    .line 168
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->jvt:I

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public uq()V
    .locals 2

    .line 222
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->dr:J

    return-void
.end method

.method public yo()Z
    .locals 2

    .line 239
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->yx:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->oyj:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    if-eqz v0, :cond_0

    .line 240
    instance-of v1, v0, Lcom/bytedance/sdk/openadsdk/activity/single/ct;

    if-eqz v1, :cond_0

    .line 241
    check-cast v0, Lcom/bytedance/sdk/openadsdk/activity/single/ct;

    .line 242
    iget-boolean v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/ct;->kgy:Z

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    const/4 v0, 0x1

    return v0
.end method
