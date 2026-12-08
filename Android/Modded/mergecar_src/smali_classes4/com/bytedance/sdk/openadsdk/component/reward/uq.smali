.class public Lcom/bytedance/sdk/openadsdk/component/reward/uq;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;
    }
.end annotation


# instance fields
.field private final ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

.field private ct:J

.field private fi:Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy$kgy;

.field private final kgy:Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;

.field private noq:Z

.field private final rz:Lcom/bykv/vk/openvk/kgy/kgy/kgy/ahm/kgy;

.field private uq:Z

.field private yo:J


# direct methods
.method public constructor <init>(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/uq/yo;)V
    .locals 7

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 37
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq;->uq:Z

    const-wide/16 v0, 0x0

    .line 38
    iput-wide v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq;->ct:J

    const/4 v2, 0x0

    .line 39
    iput-boolean v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq;->noq:Z

    .line 46
    new-instance v2, Lcom/bytedance/sdk/openadsdk/component/reward/uq$1;

    invoke-direct {v2, p0}, Lcom/bytedance/sdk/openadsdk/component/reward/uq$1;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/uq;)V

    iput-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq;->rz:Lcom/bykv/vk/openvk/kgy/kgy/kgy/ahm/kgy;

    .line 47
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 48
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->jw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;

    move-result-object p1

    const-wide/16 v3, 0xa

    if-eqz p1, :cond_0

    .line 49
    invoke-virtual {p1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->noq()D

    move-result-wide v5

    double-to-long v5, v5

    goto :goto_0

    :cond_0
    move-wide v5, v3

    :goto_0
    cmp-long v0, v5, v0

    if-gtz v0, :cond_1

    const-wide/high16 v0, 0x4024000000000000L    # 10.0

    .line 52
    invoke-virtual {p1, v0, v1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->kgy(D)V

    goto :goto_1

    :cond_1
    move-wide v3, v5

    .line 57
    :goto_1
    new-instance p1, Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;

    const-wide/16 v0, 0x3e8

    mul-long/2addr v3, v0

    invoke-direct {p1, v3, v4, v2, p2}, Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;-><init>(JLcom/bykv/vk/openvk/kgy/kgy/kgy/ahm/kgy;Lcom/bytedance/sdk/openadsdk/uq/yo;)V

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;

    return-void
.end method


# virtual methods
.method public ahm()V
    .locals 3

    .line 113
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;->at()V

    .line 114
    new-instance v0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;

    invoke-direct {v0}, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;-><init>()V

    .line 115
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/uq;->noq()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;->ahm(J)V

    .line 116
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/uq;->gf()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;->uq(J)V

    .line 117
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/uq;->yo()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;->rz(J)V

    .line 118
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/uq;->dg()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;->kgy(J)V

    .line 119
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq;->rz:Lcom/bykv/vk/openvk/kgy/kgy/kgy/ahm/kgy;

    invoke-static {v1, v0}, Lcom/bytedance/sdk/openadsdk/uq/ct/kgy/kgy;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/ahm/kgy;Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;)V

    .line 121
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq;->fi:Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy$kgy;

    if-eqz v0, :cond_0

    const/4 v1, 0x2

    .line 122
    invoke-interface {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy$kgy;->kgy(I)V

    :cond_0
    return-void
.end method

.method public at()Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/ahm;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public ct()V
    .locals 0

    .line 194
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/uq;->uq()V

    return-void
.end method

.method public dg()J
    .locals 2

    .line 61
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq;->yo:J

    return-wide v0
.end method

.method public fi()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public gf()J
    .locals 2

    .line 257
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;->dg()J

    move-result-wide v0

    return-wide v0
.end method

.method public kgy()V
    .locals 1

    .line 383
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;->ra()V

    return-void
.end method

.method public kgy(J)V
    .locals 1

    .line 102
    iput-wide p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq;->yo:J

    .line 103
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;

    if-eqz v0, :cond_0

    .line 104
    invoke-virtual {v0, p1, p2}, Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;->kgy(J)V

    :cond_0
    return-void
.end method

.method public kgy(Landroid/graphics/SurfaceTexture;)V
    .locals 0

    return-void
.end method

.method public kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$kgy;)V
    .locals 1

    .line 370
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;

    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$kgy;)V

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy$kgy;)V
    .locals 0

    .line 378
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq;->fi:Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy$kgy;

    return-void
.end method

.method public kgy(ZI)V
    .locals 0

    .line 186
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/uq;->uq()V

    return-void
.end method

.method public kgy(ZLjava/lang/String;)V
    .locals 0

    .line 324
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq;->noq:Z

    return-void
.end method

.method public kgy(F)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;)Z
    .locals 4

    .line 202
    invoke-virtual {p1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->nu()Z

    move-result v0

    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq;->noq:Z

    .line 203
    invoke-virtual {p1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->ra()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    .line 204
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;

    invoke-virtual {p1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->ra()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;->ahm(J)V

    .line 206
    :cond_0
    const-string v0, "player_force_raw_url"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/lqi/ct;->kgy(Ljava/lang/String;I)I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_1

    move v1, v2

    :cond_1
    invoke-virtual {p1, v1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->ahm(Z)V

    .line 207
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq;->rz:Lcom/bykv/vk/openvk/kgy/kgy/kgy/ahm/kgy;

    invoke-static {v0, v1, p1}, Lcom/bytedance/sdk/openadsdk/uq/ct/kgy/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bykv/vk/openvk/kgy/kgy/kgy/ahm/kgy;Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;)V

    .line 208
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;->nu()V

    .line 209
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq;->fi:Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy$kgy;

    if-eqz p1, :cond_2

    .line 210
    invoke-interface {p1, v2}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy$kgy;->kgy(I)V

    :cond_2
    return v2
.end method

.method public kus()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public noq()J
    .locals 2

    .line 217
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;->xh()J

    move-result-wide v0

    return-wide v0
.end method

.method public nu()Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy;
    .locals 1

    .line 299
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;

    return-object v0
.end method

.method public ra()I
    .locals 4

    .line 267
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;)J

    move-result-wide v0

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;

    invoke-static {v2}, Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;->ahm(Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;)J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/uq/kgy;->kgy(JJ)I

    move-result v0

    return v0
.end method

.method public rz()V
    .locals 3

    .line 155
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;->nu()V

    .line 156
    new-instance v0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;

    invoke-direct {v0}, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;-><init>()V

    .line 157
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/uq;->noq()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;->ahm(J)V

    .line 158
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/uq;->gf()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;->uq(J)V

    .line 159
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/uq;->yo()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;->rz(J)V

    .line 160
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq;->rz:Lcom/bykv/vk/openvk/kgy/kgy/kgy/ahm/kgy;

    invoke-static {v1, v0}, Lcom/bytedance/sdk/openadsdk/uq/ct/kgy/kgy;->ahm(Lcom/bykv/vk/openvk/kgy/kgy/kgy/ahm/kgy;Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;)V

    .line 161
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq;->fi:Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy$kgy;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    .line 162
    invoke-interface {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy$kgy;->kgy(I)V

    :cond_0
    return-void
.end method

.method public twf()Z
    .locals 1

    .line 328
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;->ahm()Z

    move-result v0

    return v0
.end method

.method public uq()V
    .locals 1

    .line 178
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/uq$kgy;->twf()V

    return-void
.end method

.method public vs()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public xh()Lcom/bykv/vk/openvk/kgy/kgy/kgy/ahm/kgy;
    .locals 1

    .line 374
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/uq;->rz:Lcom/bykv/vk/openvk/kgy/kgy/kgy/ahm/kgy;

    return-object v0
.end method

.method public yo()J
    .locals 2

    const-wide/16 v0, 0x0

    return-wide v0
.end method
