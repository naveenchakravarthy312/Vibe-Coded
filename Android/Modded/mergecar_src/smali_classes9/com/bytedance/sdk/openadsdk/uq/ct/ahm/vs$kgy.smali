.class public Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "kgy"
.end annotation


# instance fields
.field private ahm:J

.field private at:I

.field private ct:Z

.field private fi:I

.field private gf:I

.field private kgy:J

.field private kus:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/kgy;

.field private noq:J

.field private nu:I

.field private ra:I

.field private rz:J

.field private twf:Z

.field private uq:Z

.field private yo:Z


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 69
    iput-wide v0, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;->kgy:J

    .line 70
    iput-wide v0, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;->ahm:J

    .line 71
    iput-wide v0, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;->rz:J

    .line 83
    iput-wide v0, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;->noq:J

    const/4 v0, 0x0

    .line 85
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;->yo:Z

    .line 95
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;->twf:Z

    return-void
.end method

.method private dg()V
    .locals 7

    .line 109
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;->rz:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    iget-wide v4, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;->kgy:J

    cmp-long v6, v4, v0

    if-lez v6, :cond_0

    .line 110
    rem-long/2addr v4, v0

    iput-wide v4, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;->kgy:J

    cmp-long v2, v4, v2

    if-nez v2, :cond_0

    .line 112
    iput-wide v0, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;->kgy:J

    :cond_0
    return-void
.end method


# virtual methods
.method public ahm()J
    .locals 2

    .line 100
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;->kgy:J

    return-wide v0
.end method

.method public ahm(I)V
    .locals 0

    .line 147
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;->gf:I

    return-void
.end method

.method public ahm(J)V
    .locals 0

    .line 104
    iput-wide p1, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;->kgy:J

    .line 105
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;->dg()V

    return-void
.end method

.method public ahm(Z)V
    .locals 0

    .line 207
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;->uq:Z

    return-void
.end method

.method public at()Z
    .locals 1

    .line 191
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;->yo:Z

    return v0
.end method

.method public ct()I
    .locals 1

    .line 135
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;->fi:I

    return v0
.end method

.method public fi()I
    .locals 1

    .line 159
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;->ra:I

    return v0
.end method

.method public gf()I
    .locals 1

    .line 167
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;->nu:I

    return v0
.end method

.method public kgy()J
    .locals 2

    .line 76
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;->noq:J

    return-wide v0
.end method

.method public kgy(I)V
    .locals 0

    .line 139
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;->fi:I

    return-void
.end method

.method public kgy(J)V
    .locals 0

    .line 80
    iput-wide p1, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;->noq:J

    return-void
.end method

.method public kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/kgy;)V
    .locals 0

    .line 199
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;->kus:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/kgy;

    return-void
.end method

.method public kgy(Z)V
    .locals 0

    .line 195
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;->yo:Z

    return-void
.end method

.method public kus()Z
    .locals 1

    .line 211
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;->uq:Z

    return v0
.end method

.method public noq()I
    .locals 1

    .line 143
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;->gf:I

    return v0
.end method

.method public nu()Z
    .locals 1

    .line 183
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;->twf:Z

    return v0
.end method

.method public ra()I
    .locals 1

    .line 171
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;->at:I

    return v0
.end method

.method public rz()J
    .locals 2

    .line 118
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;->ahm:J

    return-wide v0
.end method

.method public rz(I)V
    .locals 0

    .line 163
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;->ra:I

    return-void
.end method

.method public rz(J)V
    .locals 0

    .line 122
    iput-wide p1, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;->ahm:J

    return-void
.end method

.method public rz(Z)V
    .locals 0

    .line 215
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;->ct:Z

    return-void
.end method

.method public twf()Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/kgy;
    .locals 1

    .line 203
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;->kus:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/kgy;

    return-object v0
.end method

.method public uq()J
    .locals 2

    .line 126
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;->rz:J

    return-wide v0
.end method

.method public uq(I)V
    .locals 0

    .line 175
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;->at:I

    return-void
.end method

.method public uq(J)V
    .locals 0

    .line 130
    iput-wide p1, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;->rz:J

    .line 131
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;->dg()V

    return-void
.end method

.method public vs()Z
    .locals 1

    .line 219
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;->ct:Z

    return v0
.end method

.method public yo()I
    .locals 6

    .line 151
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;->rz:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-gtz v2, :cond_0

    const/4 v0, 0x0

    return v0

    .line 154
    :cond_0
    iget-wide v2, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;->kgy:J

    const-wide/16 v4, 0x64

    mul-long/2addr v2, v4

    div-long/2addr v2, v0

    long-to-int v0, v2

    const/16 v1, 0x64

    .line 155
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    return v0
.end method
