.class public Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field ahm:Z

.field private at:Z

.field private final ay:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

.field private bmz:Lcom/bytedance/sdk/openadsdk/uq/yo;

.field ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

.field private dg:I

.field private fi:Landroid/widget/FrameLayout;

.field private fpp:Ljava/lang/String;

.field private fpz:I

.field private ft:Z

.field private final gf:Ljava/lang/String;

.field private gm:Z

.field private volatile ikw:Z

.field private ioy:Z

.field private jpc:F

.field protected kgy:Z

.field private kus:Z

.field private lqi:Z

.field private final noq:Landroid/app/Activity;

.field private nu:J

.field private ra:J

.field final rz:Z

.field private sx:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private twf:Z

.field private uf:Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy$kgy;

.field private um:J

.field protected uq:Z

.field private final vg:Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy$kgy;

.field private vs:J

.field private wy:Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy$kgy;

.field private xh:J

.field private final yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;


# direct methods
.method public constructor <init>(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;)V
    .locals 3

    .line 139
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 57
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->kgy:Z

    .line 63
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->uq:Z

    const-wide/16 v1, -0x1

    .line 83
    iput-wide v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->vs:J

    const/4 v1, -0x1

    .line 85
    iput v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->dg:I

    .line 102
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->lqi:Z

    .line 104
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->fpz:I

    const/high16 v1, 0x3f800000    # 1.0f

    .line 105
    iput v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->jpc:F

    .line 106
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ft:Z

    .line 121
    new-instance v1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh$1;

    invoke-direct {v1, p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh$1;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;)V

    iput-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->vg:Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy$kgy;

    .line 577
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ikw:Z

    .line 140
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ay:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    .line 141
    iget-object v0, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->mw:Landroid/app/Activity;

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->noq:Landroid/app/Activity;

    .line 142
    iget-object v0, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 143
    iget-boolean v0, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->uq:Z

    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->rz:Z

    .line 144
    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ct:Ljava/lang/String;

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->gf:Ljava/lang/String;

    .line 145
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->sx:Ljava/util/HashSet;

    return-void
.end method

.method static synthetic ahm(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;)Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy$kgy;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->uf:Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy$kgy;

    return-object p0
.end method

.method private ahm(JJ)V
    .locals 5

    .line 233
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->dg:I

    int-to-long v0, v0

    sub-long/2addr v0, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(J)J

    move-result-wide v0

    long-to-int v0, v0

    .line 234
    iget v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->dg:I

    if-ltz v1, :cond_2

    const/16 v2, 0x1f4

    if-gt v0, v2, :cond_2

    int-to-long v3, v1

    cmp-long p3, v3, p3

    if-lez p3, :cond_0

    goto :goto_1

    :cond_0
    if-ge v0, v2, :cond_2

    .line 237
    iget-object p3, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->sx:Ljava/util/HashSet;

    iget-object p4, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->fpp:Ljava/lang/String;

    invoke-virtual {p3, p4}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_2

    .line 238
    iget p3, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->dg:I

    int-to-long p3, p3

    cmp-long p1, p3, p1

    if-lez p1, :cond_1

    .line 239
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/kus;->rz()Landroid/os/Handler;

    move-result-object p1

    new-instance p2, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh$2;

    invoke-direct {p2, p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh$2;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;)V

    int-to-long p3, v0

    invoke-virtual {p1, p2, p3, p4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    .line 247
    :cond_1
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->vrj()V

    .line 248
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ay:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->lqi:Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;

    iget p2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->dg:I

    iget-object p3, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->fpp:Ljava/lang/String;

    invoke-virtual {p1, p2, p3}, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->kgy(ILjava/lang/String;)V

    .line 250
    :goto_0
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->sx:Ljava/util/HashSet;

    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->fpp:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    :cond_2
    :goto_1
    return-void
.end method

.method static synthetic ct(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;)Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ay:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    return-object p0
.end method

.method private gg()V
    .locals 2

    .line 331
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    if-eqz v0, :cond_2

    invoke-interface {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;->nu()Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 334
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    invoke-interface {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;->noq()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ra:J

    .line 335
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    invoke-interface {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;->nu()Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy;

    move-result-object v0

    invoke-interface {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy;->rz()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    .line 336
    invoke-interface {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;->nu()Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy;

    move-result-object v0

    invoke-interface {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy;->ahm()Z

    move-result v0

    if-nez v0, :cond_2

    .line 337
    :cond_1
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    invoke-interface {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;->ahm()V

    .line 338
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    invoke-interface {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;->uq()V

    const/4 v0, 0x1

    .line 339
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->kgy:Z

    :cond_2
    :goto_0
    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;)Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy$kgy;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->wy:Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy$kgy;

    return-object p0
.end method

.method private kgy(JZ)Z
    .locals 2

    .line 644
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->jw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 649
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->noq(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Lcom/bytedance/sdk/openadsdk/core/kus/kgy/ahm;

    move-result-object v0

    .line 650
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->wzd()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->ahm(Ljava/lang/String;)V

    .line 651
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->fi:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->ahm(I)V

    .line 652
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->fi:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->rz(I)V

    .line 653
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->bcr()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->rz(Ljava/lang/String;)V

    .line 654
    invoke-virtual {v0, p1, p2}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->kgy(J)V

    .line 655
    invoke-virtual {v0, p3}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->kgy(Z)V

    .line 656
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    invoke-interface {p1, v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;)Z

    move-result p1

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method static synthetic rz(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;)I
    .locals 0

    .line 46
    iget p0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->dg:I

    return p0
.end method

.method private sm()V
    .locals 2

    .line 812
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    instance-of v1, v0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;

    if-eqz v1, :cond_0

    .line 813
    check-cast v0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->vg:Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy$kgy;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy$kgy;)V

    return-void

    .line 814
    :cond_0
    instance-of v1, v0, Lcom/bytedance/sdk/openadsdk/component/reward/uq;

    if-eqz v1, :cond_1

    .line 815
    check-cast v0, Lcom/bytedance/sdk/openadsdk/component/reward/uq;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->vg:Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy$kgy;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/component/reward/uq;->kgy(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy$kgy;)V

    :cond_1
    return-void
.end method

.method static synthetic uq(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;)Ljava/lang/String;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->fpp:Ljava/lang/String;

    return-object p0
.end method


# virtual methods
.method public ahm()J
    .locals 2

    .line 88
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->xh:J

    return-wide v0
.end method

.method public ahm(J)V
    .locals 0

    .line 280
    iput-wide p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ra:J

    return-void
.end method

.method protected ahm(Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;)V
    .locals 3

    .line 734
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->wy()Z

    move-result v0

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    .line 736
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->vs()J

    move-result-wide v0

    const/4 v2, 0x1

    invoke-interface {p1, v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;->kgy(JZ)Z

    :cond_0
    return-void
.end method

.method public ahm(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy$kgy;)V
    .locals 0

    .line 807
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->uf:Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy$kgy;

    .line 808
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->sm()V

    return-void
.end method

.method public ahm(Z)V
    .locals 1

    .line 364
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    if-eqz v0, :cond_0

    .line 365
    invoke-interface {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;->ahm()V

    .line 366
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->twf:Z

    :cond_0
    return-void
.end method

.method public at()Z
    .locals 1

    .line 260
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->kgy:Z

    return v0
.end method

.method public ay()V
    .locals 1

    .line 371
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    if-eqz v0, :cond_0

    .line 372
    invoke-interface {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;->ahm()V

    :cond_0
    return-void
.end method

.method public bmz()Z
    .locals 1

    .line 579
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ikw:Z

    return v0
.end method

.method public ct()Lcom/bytedance/sdk/openadsdk/uq/yo;
    .locals 1

    .line 134
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->bmz:Lcom/bytedance/sdk/openadsdk/uq/yo;

    return-object v0
.end method

.method public ct(Z)V
    .locals 2

    .line 840
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->kus:Z

    .line 841
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    instance-of v1, v0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;

    if-eqz v1, :cond_0

    .line 842
    check-cast v0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;

    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->noq(Z)V

    :cond_0
    return-void
.end method

.method public dg()V
    .locals 5

    .line 289
    :try_start_0
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->noq()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 290
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    invoke-interface {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;->ahm()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception v0

    .line 292
    const-string v1, "VOAdlBavbA=="

    const/16 v2, 0x124

    const-string v3, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48erThU4CibF/J7wpdLxVnCHKEmWukohw=="

    const-string v4, "aes6lBG4T9KMRuFUiBSvGFfvNJARkWjJgU3STw=="

    invoke-static {v0, v3, v4, v1, v2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 293
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "RewardFullVideoPlayerManager onPause throw Exception :"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/bytedance/sdk/component/utils/sx;->rz(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public dta()V
    .locals 2

    .line 778
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    instance-of v1, v0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;

    if-eqz v1, :cond_0

    .line 779
    check-cast v0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->ftg()V

    :cond_0
    return-void
.end method

.method public fi()Lcom/bykv/vk/openvk/kgy/kgy/kgy/ahm/kgy;
    .locals 2

    .line 188
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    if-eqz v0, :cond_1

    .line 189
    instance-of v1, v0, Lcom/bytedance/sdk/openadsdk/component/reward/uq;

    if-eqz v1, :cond_0

    .line 190
    check-cast v0, Lcom/bytedance/sdk/openadsdk/component/reward/uq;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/uq;->xh()Lcom/bykv/vk/openvk/kgy/kgy/kgy/ahm/kgy;

    move-result-object v0

    return-object v0

    .line 192
    :cond_0
    invoke-interface {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;->at()Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/ahm;

    move-result-object v0

    return-object v0

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public fpp()V
    .locals 1

    .line 344
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    if-nez v0, :cond_0

    return-void

    .line 347
    :cond_0
    invoke-interface {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;->uq()V

    const/4 v0, 0x0

    .line 348
    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    return-void
.end method

.method public fpz()I
    .locals 1

    .line 408
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    if-eqz v0, :cond_0

    .line 409
    invoke-interface {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;->fi()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public ft()J
    .locals 2

    .line 455
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    if-eqz v0, :cond_0

    .line 456
    invoke-interface {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;->gf()J

    move-result-wide v0

    return-wide v0

    :cond_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public ftg()V
    .locals 2

    .line 759
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    instance-of v1, v0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;

    if-eqz v1, :cond_0

    .line 760
    check-cast v0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->muf()V

    :cond_0
    return-void
.end method

.method public gbb()V
    .locals 2

    .line 772
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    instance-of v1, v0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;

    if-eqz v1, :cond_0

    .line 773
    check-cast v0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->mca()V

    :cond_0
    return-void
.end method

.method public gf()Z
    .locals 1

    .line 201
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;->nu()Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    invoke-interface {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;->nu()Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy;

    move-result-object v0

    invoke-interface {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy;->yo()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public gm()V
    .locals 1

    .line 358
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    if-eqz v0, :cond_0

    .line 359
    invoke-interface {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;->rz()V

    :cond_0
    return-void
.end method

.method public ikw()V
    .locals 5

    .line 582
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->fpz:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    return-void

    .line 585
    :cond_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 587
    :try_start_0
    const-string v1, "switch"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 588
    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->kgy(Lorg/json/JSONObject;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 589
    const-string v1, "VOAegQysWcuBU+RNiRSk"

    const/16 v2, 0x24d

    const-string v3, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48erThU4CibF/J7wpdLxVnCHKEmWukohw=="

    const-string v4, "aes6lBG4T9KMRuFUiBSvGFfvNJARkWjJgU3STw=="

    invoke-static {v0, v3, v4, v1, v2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 590
    const-string v1, "TTAD.RFVideoPlayerMag"

    const-string v2, "onStopPlaySpeed: "

    invoke-static {v1, v2, v0}, Lcom/bytedance/sdk/component/utils/sx;->kgy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public ioy()J
    .locals 2

    .line 395
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    if-eqz v0, :cond_0

    .line 396
    invoke-interface {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;->gf()J

    move-result-wide v0

    return-wide v0

    :cond_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public jc()Z
    .locals 1

    .line 836
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->at:Z

    return v0
.end method

.method public jpc()J
    .locals 4

    .line 416
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    if-eqz v0, :cond_0

    .line 417
    invoke-interface {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;->gf()J

    move-result-wide v0

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    invoke-interface {v2}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;->yo()J

    move-result-wide v2

    add-long/2addr v0, v2

    return-wide v0

    :cond_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public kgy()J
    .locals 2

    .line 75
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->vs:J

    return-wide v0
.end method

.method public kgy(II)V
    .locals 3

    .line 301
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    if-eqz v0, :cond_0

    .line 302
    new-instance v0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;

    invoke-direct {v0}, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;-><init>()V

    .line 303
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->xh()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;->rz(J)V

    .line 304
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->jpc()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;->uq(J)V

    .line 305
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->twf()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;->ahm(J)V

    .line 306
    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;->kgy(I)V

    .line 307
    invoke-virtual {v0, p2}, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;->ahm(I)V

    .line 308
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    invoke-interface {p1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;->at()Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/ahm;

    move-result-object p1

    invoke-static {p1, v0}, Lcom/bytedance/sdk/openadsdk/uq/ct/kgy/kgy;->uq(Lcom/bykv/vk/openvk/kgy/kgy/kgy/ahm/kgy;Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;)V

    :cond_0
    return-void
.end method

.method public kgy(ILjava/lang/String;)V
    .locals 0

    .line 255
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->dg:I

    .line 256
    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->fpp:Ljava/lang/String;

    return-void
.end method

.method public kgy(J)V
    .locals 0

    .line 79
    iput-wide p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->vs:J

    return-void
.end method

.method public kgy(JJ)V
    .locals 2

    .line 217
    iput-wide p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->nu:J

    .line 219
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ikw:Z

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->mw()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->noq()Z

    move-result v0

    if-nez v0, :cond_0

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-lez v0, :cond_1

    .line 221
    :cond_0
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->nu()V

    .line 223
    :cond_1
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ahm(JJ)V

    return-void
.end method

.method public kgy(Landroid/widget/FrameLayout;Lcom/bytedance/sdk/openadsdk/uq/yo;)V
    .locals 3

    .line 149
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->gm:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 152
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->gm:Z

    .line 153
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->fi:Landroid/widget/FrameLayout;

    .line 154
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->iql()Lcom/bytedance/sdk/openadsdk/core/model/vg;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 155
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->iql()Lcom/bytedance/sdk/openadsdk/core/model/vg;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/vg;->ahm()I

    move-result p1

    iput p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->fpz:I

    .line 156
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->iql()Lcom/bytedance/sdk/openadsdk/core/model/vg;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/vg;->kgy()F

    move-result p1

    iput p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->jpc:F

    .line 158
    :cond_1
    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->bmz:Lcom/bytedance/sdk/openadsdk/uq/yo;

    .line 159
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ct(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 160
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ft:Z

    .line 161
    new-instance p1, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->noq:Landroid/app/Activity;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->fi:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-direct {p1, v0, v1, v2, p2}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;-><init>(Landroid/content/Context;Landroid/view/ViewGroup;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/uq/yo;)V

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    .line 162
    iget-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ioy:Z

    invoke-virtual {p0, p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->uq(Z)V

    .line 163
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->sm()V

    .line 164
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    check-cast p1, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;

    iget-boolean p2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->kus:Z

    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->noq(Z)V

    return-void

    :cond_2
    const/4 p1, 0x0

    .line 166
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ft:Z

    .line 167
    new-instance p1, Lcom/bytedance/sdk/openadsdk/component/reward/uq;

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-direct {p1, v0, p2}, Lcom/bytedance/sdk/openadsdk/component/reward/uq;-><init>(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/uq/yo;)V

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    .line 168
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->sm()V

    return-void
.end method

.method public kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$kgy;)V
    .locals 1

    .line 383
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    if-eqz v0, :cond_0

    .line 384
    invoke-interface {v0, p1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$kgy;)V

    :cond_0
    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/component/reward/ahm/ahm;)V
    .locals 6

    .line 532
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ay:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->gf:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 537
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ay:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-boolean v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->lb:Z

    if-nez v0, :cond_1

    goto :goto_0

    .line 542
    :cond_1
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ay:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->rz(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    .line 548
    :cond_2
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ay:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ct(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v0

    .line 549
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ay:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v1, v1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->lqi:Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->uq()Z

    move-result v1

    .line 550
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->uq()Lcom/bytedance/sdk/openadsdk/core/settings/nu;

    move-result-object v2

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ay:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget v3, v3, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->noq:I

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->kus(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x1

    if-nez v0, :cond_3

    if-ne v2, v3, :cond_3

    if-eqz v1, :cond_3

    goto :goto_0

    .line 556
    :cond_3
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ay:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->uq(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_0

    .line 560
    :cond_4
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->uq:Z

    if-eqz v0, :cond_5

    goto :goto_0

    .line 564
    :cond_5
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/ahm/ahm;->ct()Z

    move-result p1

    if-nez p1, :cond_6

    :goto_0
    return-void

    .line 567
    :cond_6
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ay:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->gm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->nu()V

    .line 568
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object p1

    const/16 v0, 0x12c

    .line 569
    iput v0, p1, Landroid/os/Message;->what:I

    .line 571
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->uq()Lcom/bytedance/sdk/openadsdk/core/settings/nu;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->gg()I

    move-result v0

    int-to-long v0, v0

    const-wide/16 v4, 0x3e8

    mul-long/2addr v0, v4

    .line 572
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ay:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v2, v2, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->wl:Lcom/bytedance/sdk/component/utils/ft;

    invoke-virtual {v2, p1, v0, v1}, Lcom/bytedance/sdk/component/utils/ft;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 573
    iput-boolean v3, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ikw:Z

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;)V
    .locals 4

    const/4 v0, 0x0

    .line 692
    :try_start_0
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->uq:Z

    .line 693
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->at()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 694
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->gg()V

    .line 695
    invoke-virtual {p0, p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ahm(Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;)V

    return-void

    .line 698
    :cond_0
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->gf()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 699
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->gm()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    return-void

    :catchall_0
    move-exception p1

    .line 701
    const-string v0, "WOEjgQqyfMKmWNhQqQmwOl79PqMKuX4="

    const/16 v1, 0x2bd

    const-string v2, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48erThU4CibF/J7wpdLxVnCHKEmWukohw=="

    const-string v3, "aes6lBG4T9KMRuFUiBSvGFfvNJARkWjJgU3STw=="

    invoke-static {p1, v2, v3, v0, v1}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 702
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onContinue throw Exception :"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "TTAD.RFVideoPlayerMag"

    invoke-static {v0, p1}, Lcom/bytedance/sdk/component/utils/sx;->rz(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy$kgy;)V
    .locals 0

    .line 802
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->wy:Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy$kgy;

    .line 803
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->sm()V

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/uq/yo;)V
    .locals 0

    .line 173
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->bmz:Lcom/bytedance/sdk/openadsdk/uq/yo;

    return-void
.end method

.method public kgy(Ljava/lang/String;Z)V
    .locals 10

    .line 429
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    if-eqz v0, :cond_3

    .line 430
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->twf()J

    move-result-wide v0

    .line 431
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->pxt()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 432
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ay:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->noq()J

    move-result-wide v0

    :cond_0
    move-wide v5, v0

    .line 434
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    .line 435
    invoke-interface {v1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;->yo()J

    move-result-wide v1

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    .line 436
    invoke-interface {v3}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;->nu()Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy;

    move-result-object v3

    .line 434
    invoke-static {v0, v1, v2, v3}, Lcom/bytedance/sdk/openadsdk/utils/ftg;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;JLcom/bykv/vk/openvk/kgy/kgy/kgy/kgy;)Lorg/json/JSONObject;

    move-result-object v8

    .line 438
    :try_start_0
    const-string v0, "auto_click"

    invoke-virtual {v8, v0, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    if-nez p2, :cond_2

    .line 441
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ay:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-boolean p2, p2, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->uq:Z

    if-eqz p2, :cond_1

    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ay:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p2, p2, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 442
    invoke-virtual {p2}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ydm()I

    move-result p2

    goto :goto_0

    :cond_1
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ay:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p2, p2, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {p2}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->kvd()I

    move-result p2

    :goto_0
    long-to-int v0, v5

    .line 441
    invoke-static {v8, p2, v0}, Lcom/bytedance/sdk/openadsdk/uq/rz;->kgy(Lorg/json/JSONObject;II)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    move-object p2, v0

    .line 445
    const-string v0, "SOsjkTC3YNejRt5ehzS2LVX6"

    const/16 v1, 0x1bd

    const-string v2, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48erThU4CibF/J7wpdLxVnCHKEmWukohw=="

    const-string v3, "aes6lBG4T9KMRuFUiBSvGFfvNJARkWjJgU3STw=="

    invoke-static {p2, v2, v3, v0, v1}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 447
    :cond_2
    :goto_1
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->gf:Ljava/lang/String;

    .line 448
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->lqi()I

    move-result v7

    iget-object v9, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->bmz:Lcom/bytedance/sdk/openadsdk/uq/yo;

    move-object v4, p1

    .line 447
    invoke-static/range {v2 .. v9}, Lcom/bytedance/sdk/openadsdk/uq/rz;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Ljava/lang/String;JILorg/json/JSONObject;Lcom/bytedance/sdk/openadsdk/uq/yo;)V

    .line 449
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->jpc()J

    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->lqi()I

    .line 451
    :cond_3
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->gbb()V

    return-void
.end method

.method public kgy(Z)V
    .locals 0

    .line 284
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->kgy:Z

    return-void
.end method

.method public kgy(ZLcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;Z)V
    .locals 1

    .line 711
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->twf:Z

    if-nez v0, :cond_1

    if-eqz p3, :cond_0

    if-nez p1, :cond_0

    iget-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->uq:Z

    if-eqz p1, :cond_1

    :cond_0
    return-void

    .line 714
    :cond_1
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->gf()Z

    move-result p1

    const-string p3, "TTAD.RFVideoPlayerMag"

    if-eqz p1, :cond_2

    .line 715
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->gm()V

    .line 716
    const-string p1, "resumeOrRestartVideo: continue play"

    invoke-static {p3, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 718
    :cond_2
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->gg()V

    .line 719
    invoke-virtual {p0, p2}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ahm(Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;)V

    .line 720
    const-string p1, "resumeOrRestartVideo: recreate video player & exec play"

    invoke-static {p3, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    const/4 p1, 0x0

    .line 722
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->twf:Z

    return-void
.end method

.method public kgy(ZLjava/lang/String;)V
    .locals 1

    .line 389
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    if-eqz v0, :cond_0

    .line 390
    invoke-interface {v0, p1, p2}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;->kgy(ZLjava/lang/String;)V

    :cond_0
    return-void
.end method

.method public kgy(JZLjava/util/Map;Lcom/bytedance/sdk/openadsdk/component/reward/ahm/ahm;)Z
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JZ",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Lcom/bytedance/sdk/openadsdk/component/reward/ahm/ahm;",
            ")Z"
        }
    .end annotation

    .line 498
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->uf()Z

    move-result v0

    const-string v1, "show_ad_fail"

    const/4 v2, 0x0

    if-nez v0, :cond_0

    .line 499
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ay:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ay:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p2, p2, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ct:Ljava/lang/String;

    const-string p3, "video_controller_not_ready"

    invoke-static {p1, v1, p2, p3}, Lcom/bytedance/sdk/openadsdk/uq/ra;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return v2

    .line 502
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ay:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->uq(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    if-eqz p3, :cond_2

    .line 505
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->vg()Z

    move-result v0

    if-nez v0, :cond_3

    .line 507
    :cond_2
    invoke-virtual {p0, p5}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/ahm/ahm;)V

    .line 511
    :cond_3
    :try_start_0
    iget-object p5, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ay:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-boolean p5, p5, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->tp:Z

    invoke-direct {p0, p1, p2, p5}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->kgy(JZ)Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 512
    :try_start_1
    iput-boolean v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->at:Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception p2

    move v2, p1

    goto :goto_0

    :catch_1
    move-exception p2

    .line 513
    :goto_0
    const-string p1, "S+IsjDW1bcKP"

    const/16 p5, 0x201

    const-string v0, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48erThU4CibF/J7wpdLxVnCHKEmWukohw=="

    const-string v3, "aes6lBG4T9KMRuFUiBSvGFfvNJARkWjJgU3STw=="

    invoke-static {p2, v0, v3, p1, p5}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 514
    const-string p1, "TTAD.RFVideoPlayerMag"

    const-string p5, "playVideo: "

    invoke-static {p1, p5, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move p1, v2

    :goto_1
    if-eqz p1, :cond_4

    if-nez p3, :cond_4

    .line 517
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ay:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p2, p2, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->jpc:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/nu;

    invoke-virtual {p2, p4}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/nu;->kgy(Ljava/util/Map;)V

    goto :goto_2

    :cond_4
    if-nez p1, :cond_5

    .line 521
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ay:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p2, p2, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object p3, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ay:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p3, p3, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ct:Ljava/lang/String;

    const-string p4, "video_play_fail"

    invoke-static {p2, v1, p3, p4}, Lcom/bytedance/sdk/openadsdk/uq/ra;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    :goto_2
    return p1
.end method

.method public kgy(Lorg/json/JSONObject;)Z
    .locals 9

    .line 594
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    if-eqz p1, :cond_8

    iget v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->fpz:I

    const/4 v2, 0x1

    if-eq v0, v2, :cond_0

    const/4 v3, 0x2

    if-eq v0, v3, :cond_0

    goto/16 :goto_2

    .line 598
    :cond_0
    const-string v0, "switch"

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    .line 599
    const-string v3, "speed"

    const-wide/16 v4, 0x0

    invoke-virtual {p1, v3, v4, v5}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v3

    double-to-float p1, v3

    iput p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->jpc:F

    const/4 v3, 0x0

    cmpg-float p1, p1, v3

    if-gtz p1, :cond_1

    .line 601
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ay:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->iql()Lcom/bytedance/sdk/openadsdk/core/model/vg;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 602
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ay:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->iql()Lcom/bytedance/sdk/openadsdk/core/model/vg;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/vg;->kgy()F

    move-result p1

    iput p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->jpc:F

    :cond_1
    if-nez v0, :cond_3

    const/high16 p1, 0x3f800000    # 1.0f

    .line 606
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->jpc:F

    .line 608
    iget-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->lqi:Z

    if-eqz p1, :cond_4

    .line 609
    iget-wide v3, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->xh:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    iget-wide v7, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->um:J

    sub-long/2addr v5, v7

    add-long/2addr v3, v5

    iput-wide v3, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->xh:J

    .line 610
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    if-eqz p1, :cond_2

    .line 611
    invoke-interface {p1, v3, v4}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;->kgy(J)V

    .line 613
    :cond_2
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ay:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->mca:Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;

    if-eqz p1, :cond_4

    .line 614
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ay:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->mca:Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;

    invoke-interface {p1, v1}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;->uq(Z)V

    goto :goto_0

    :cond_3
    if-ne v0, v2, :cond_4

    .line 619
    iget-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->lqi:Z

    if-nez p1, :cond_4

    .line 620
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iput-wide v3, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->um:J

    .line 621
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ay:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->mca:Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;

    if-eqz p1, :cond_4

    .line 622
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ay:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->mca:Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;

    invoke-interface {p1, v2}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;->uq(Z)V

    :cond_4
    :goto_0
    if-ne v0, v2, :cond_5

    move p1, v2

    goto :goto_1

    :cond_5
    move p1, v1

    .line 630
    :goto_1
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->lqi:Z

    .line 631
    iget p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->fpz:I

    if-ne p1, v2, :cond_6

    return v2

    .line 634
    :cond_6
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    if-nez p1, :cond_7

    return v1

    .line 637
    :cond_7
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->jpc:F

    invoke-interface {p1, v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;->kgy(F)Z

    move-result p1

    return p1

    .line 595
    :cond_8
    :goto_2
    iput-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->lqi:Z

    return v1
.end method

.method public kus()J
    .locals 2

    .line 272
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->nu:J

    return-wide v0
.end method

.method public lb()V
    .locals 2

    .line 826
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;->nu()Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 829
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    invoke-interface {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;->noq()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ra:J

    .line 830
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->sx()V

    const/4 v0, 0x1

    .line 831
    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->kgy(Z)V

    .line 832
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->at:Z

    :cond_1
    :goto_0
    return-void
.end method

.method public lqi()I
    .locals 1

    .line 402
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    if-eqz v0, :cond_0

    .line 403
    invoke-interface {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;->ra()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public mca()D
    .locals 5

    .line 743
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->fpz()Lcom/bytedance/sdk/openadsdk/core/model/gm;

    move-result-object v0

    .line 744
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v1}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->uq(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v1

    if-eqz v1, :cond_0

    if-eqz v0, :cond_0

    .line 745
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/gm;->ahm()J

    move-result-wide v0

    long-to-double v0, v0

    goto :goto_0

    .line 747
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->jw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 749
    invoke-virtual {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->noq()D

    move-result-wide v1

    invoke-virtual {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->ay()I

    move-result v0

    int-to-double v3, v0

    mul-double v0, v1, v3

    goto :goto_0

    :cond_1
    const-wide/16 v0, 0x0

    .line 752
    :goto_0
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ay:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v2, v2, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->vf:Lcom/bytedance/sdk/openadsdk/component/reward/at;

    if-eqz v2, :cond_2

    .line 753
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ay:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v2, v2, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->vf:Lcom/bytedance/sdk/openadsdk/component/reward/at;

    double-to-long v3, v0

    invoke-virtual {v2, v3, v4}, Lcom/bytedance/sdk/openadsdk/component/reward/at;->kgy(J)V

    :cond_2
    return-wide v0
.end method

.method public muf()V
    .locals 1

    const/4 v0, 0x0

    .line 668
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->lqi:Z

    .line 669
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->fpp()V

    return-void
.end method

.method public mw()Z
    .locals 1

    .line 725
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;->nu()Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 726
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    invoke-interface {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;->nu()Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy;

    move-result-object v0

    invoke-interface {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy;->kgy()Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public noq()Z
    .locals 1

    .line 180
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;->nu()Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    invoke-interface {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;->nu()Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy;

    move-result-object v0

    invoke-interface {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy;->noq()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public nu()V
    .locals 2

    const/4 v0, 0x0

    .line 226
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ikw:Z

    .line 227
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ay:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->wl:Lcom/bytedance/sdk/component/utils/ft;

    if-eqz v0, :cond_0

    .line 228
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ay:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->wl:Lcom/bytedance/sdk/component/utils/ft;

    const/16 v1, 0x12c

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/utils/ft;->removeMessages(I)V

    :cond_0
    return-void
.end method

.method public ra()Z
    .locals 1

    .line 212
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;->kus()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public rz(Z)V
    .locals 0

    .line 660
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ahm:Z

    return-void
.end method

.method public rz()Z
    .locals 1

    .line 109
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->lqi:Z

    return v0
.end method

.method public sx()V
    .locals 1

    .line 352
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    if-eqz v0, :cond_0

    .line 353
    invoke-interface {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;->ct()V

    :cond_0
    return-void
.end method

.method public tp()V
    .locals 1

    .line 820
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    if-eqz v0, :cond_0

    .line 821
    invoke-interface {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;->kgy()V

    :cond_0
    return-void
.end method

.method public twf()J
    .locals 2

    .line 264
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    if-eqz v0, :cond_0

    .line 265
    invoke-interface {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;->noq()J

    move-result-wide v0

    return-wide v0

    .line 267
    :cond_0
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ra:J

    return-wide v0
.end method

.method public uf()Z
    .locals 1

    .line 487
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public um()Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy;
    .locals 1

    .line 320
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    if-eqz v0, :cond_0

    .line 321
    invoke-interface {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;->nu()Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public uq(Z)V
    .locals 1

    .line 787
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ioy:Z

    .line 788
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    instance-of v0, v0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_1

    .line 793
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->jw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->ay()I

    move-result p1

    .line 794
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    check-cast v0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;

    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->ahm(I)V

    return-void

    .line 796
    :cond_1
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->jw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->ra(I)V

    .line 797
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    check-cast p1, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->ahm(I)V

    return-void
.end method

.method public uq()Z
    .locals 4

    .line 113
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ft:Z

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    .line 114
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->lqi:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->fpz:I

    if-ne v0, v2, :cond_0

    return v2

    :cond_0
    return v1

    .line 116
    :cond_1
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->lqi:Z

    if-eqz v0, :cond_3

    iget v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->fpz:I

    const/4 v3, 0x2

    if-eq v0, v3, :cond_2

    if-ne v0, v2, :cond_3

    :cond_2
    return v2

    :cond_3
    return v1
.end method

.method public uxe()Z
    .locals 1

    .line 664
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ahm:Z

    return v0
.end method

.method public vg()Z
    .locals 1

    .line 491
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;->nu()Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public vrj()V
    .locals 5

    .line 677
    :try_start_0
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->noq()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 678
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->uq:Z

    .line 679
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ay()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-void

    :catch_0
    move-exception v0

    .line 681
    const-string v1, "S+84hgaae8iNb89NnhSzO23nKII="

    const/16 v2, 0x2a9

    const-string v3, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48erThU4CibF/J7wpdLxVnCHKEmWukohw=="

    const-string v4, "aes6lBG4T9KMRuFUiBSvGFfvNJARkWjJgU3STw=="

    invoke-static {v0, v3, v4, v1, v2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 682
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onPause throw Exception :"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TTAD.RFVideoPlayerMag"

    invoke-static {v1, v0}, Lcom/bytedance/sdk/component/utils/sx;->rz(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public vs()J
    .locals 2

    .line 276
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ra:J

    return-wide v0
.end method

.method public wl()Landroid/view/View;
    .locals 2

    .line 765
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    instance-of v1, v0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;

    if-eqz v1, :cond_0

    .line 766
    check-cast v0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->mw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/noq/ahm;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public wy()Z
    .locals 4

    .line 462
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    .line 463
    invoke-interface {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;->nu()Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy;

    move-result-object v0

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    .line 464
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    invoke-interface {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;->nu()Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy;

    move-result-object v0

    .line 465
    invoke-interface {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy;->yo()Z

    move-result v3

    if-nez v3, :cond_0

    invoke-interface {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy;->fi()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 466
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    instance-of v1, v0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;

    if-eqz v1, :cond_1

    .line 467
    check-cast v0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->vrj()V

    :cond_1
    return v2

    .line 473
    :cond_2
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->at()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 474
    invoke-virtual {p0, v1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->kgy(Z)V

    .line 475
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    instance-of v1, v0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;

    if-eqz v1, :cond_3

    .line 476
    check-cast v0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->vrj()V

    :cond_3
    return v2

    :cond_4
    return v1
.end method

.method public xh()J
    .locals 2

    .line 312
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    if-eqz v0, :cond_0

    .line 313
    invoke-interface {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;->yo()J

    move-result-wide v0

    return-wide v0

    :cond_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public yo()Z
    .locals 1

    .line 184
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;->twf()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
