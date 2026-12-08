.class Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/sdk/openadsdk/component/reward/uq;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "kgy"
.end annotation


# instance fields
.field private final ahm:Lcom/bykv/vk/openvk/kgy/kgy/kgy/ahm/kgy;

.field private ct:I

.field private fi:J

.field private gf:J

.field private final kgy:J

.field private noq:Landroid/os/CountDownTimer;

.field private final rz:Lcom/bytedance/sdk/openadsdk/uq/yo;

.field private uq:J

.field private yo:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$kgy;


# direct methods
.method public constructor <init>(JLcom/bykv/vk/openvk/kgy/kgy/kgy/ahm/kgy;Lcom/bytedance/sdk/openadsdk/uq/yo;)V
    .locals 1

    .line 407
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 401
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;->ct:I

    .line 408
    iput-wide p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;->kgy:J

    .line 409
    iput-object p3, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;->ahm:Lcom/bykv/vk/openvk/kgy/kgy/kgy/ahm/kgy;

    .line 410
    iput-object p4, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;->rz:Lcom/bytedance/sdk/openadsdk/uq/yo;

    return-void
.end method

.method static synthetic ahm(Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;)J
    .locals 2

    .line 391
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;->kgy:J

    return-wide v0
.end method

.method static synthetic ahm(Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;J)J
    .locals 0

    .line 391
    iput-wide p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;->uq:J

    return-wide p1
.end method

.method static synthetic ct(Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;)Lcom/bykv/vk/openvk/kgy/kgy/kgy/ahm/kgy;
    .locals 0

    .line 391
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;->ahm:Lcom/bykv/vk/openvk/kgy/kgy/kgy/ahm/kgy;

    return-object p0
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;I)I
    .locals 0

    .line 391
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;->ct:I

    return p1
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;)J
    .locals 2

    .line 391
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;->fi:J

    return-wide v0
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;J)J
    .locals 0

    .line 391
    iput-wide p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;->fi:J

    return-wide p1
.end method

.method static synthetic noq(Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;)Lcom/bytedance/sdk/openadsdk/uq/yo;
    .locals 0

    .line 391
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;->rz:Lcom/bytedance/sdk/openadsdk/uq/yo;

    return-object p0
.end method

.method static synthetic rz(Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;)J
    .locals 2

    .line 391
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;->uq:J

    return-wide v0
.end method

.method static synthetic uq(Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;)Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$kgy;
    .locals 0

    .line 391
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;->yo:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$kgy;

    return-object p0
.end method


# virtual methods
.method public ahm(J)V
    .locals 0

    .line 671
    iput-wide p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;->uq:J

    return-void
.end method

.method public ahm()Z
    .locals 2

    .line 582
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;->ct:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public at()V
    .locals 2

    const/4 v0, 0x2

    .line 510
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;->ct:I

    .line 511
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;->fi:J

    iput-wide v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;->uq:J

    .line 512
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;->noq:Landroid/os/CountDownTimer;

    if-eqz v0, :cond_0

    .line 513
    invoke-virtual {v0}, Landroid/os/CountDownTimer;->cancel()V

    const/4 v0, 0x0

    .line 514
    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;->noq:Landroid/os/CountDownTimer;

    :cond_0
    return-void
.end method

.method public ct()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public dg()J
    .locals 2

    .line 632
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;->kgy:J

    return-wide v0
.end method

.method public fi()Z
    .locals 1

    .line 617
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;->ct:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public gf()J
    .locals 2

    .line 414
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;->gf:J

    return-wide v0
.end method

.method public kgy(J)V
    .locals 0

    .line 418
    iput-wide p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;->gf:J

    return-void
.end method

.method public kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$kgy;)V
    .locals 0

    .line 675
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;->yo:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$kgy;

    return-void
.end method

.method public kgy()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public kus()J
    .locals 2

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public noq()Z
    .locals 2

    .line 607
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;->ct:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public nu()V
    .locals 12

    .line 459
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;->ct:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    return-void

    .line 462
    :cond_0
    iput v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;->ct:I

    .line 463
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;->dg()J

    move-result-wide v10

    .line 464
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;->uq:J

    cmp-long v0, v0, v10

    if-ltz v0, :cond_1

    const-wide/16 v0, 0x0

    .line 465
    iput-wide v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;->uq:J

    .line 467
    :cond_1
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;->uq:J

    sub-long v4, v10, v0

    .line 471
    new-instance v2, Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy$1;

    const-wide/16 v6, 0xc8

    move-wide v8, v4

    move-object v3, p0

    invoke-direct/range {v2 .. v11}, Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy$1;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;JJJJ)V

    iput-object v2, v3, Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;->noq:Landroid/os/CountDownTimer;

    .line 505
    invoke-virtual {v2}, Landroid/os/CountDownTimer;->start()Landroid/os/CountDownTimer;

    return-void
.end method

.method public ra()V
    .locals 2

    const-wide/16 v0, 0x0

    .line 453
    iput-wide v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;->fi:J

    .line 454
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;->nu()V

    return-void
.end method

.method public rz()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public twf()V
    .locals 2

    const/4 v0, 0x0

    .line 535
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;->ct:I

    .line 536
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;->noq:Landroid/os/CountDownTimer;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 537
    invoke-virtual {v0}, Landroid/os/CountDownTimer;->cancel()V

    .line 538
    iput-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;->noq:Landroid/os/CountDownTimer;

    .line 540
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;->yo:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$kgy;

    if-eqz v0, :cond_1

    .line 541
    iput-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;->yo:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$kgy;

    :cond_1
    return-void
.end method

.method public uq()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public vs()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public xh()J
    .locals 2

    .line 637
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;->fi:J

    return-wide v0
.end method

.method public yo()Z
    .locals 2

    .line 612
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;->ct:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
