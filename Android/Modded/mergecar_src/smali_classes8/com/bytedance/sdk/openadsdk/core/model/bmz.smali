.class public Lcom/bytedance/sdk/openadsdk/core/model/bmz;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public ahm:J

.field private at:J

.field private ct:J

.field private fi:J

.field private gf:J

.field public kgy:Z

.field private noq:J

.field private nu:I

.field private ra:J

.field private rz:Lcom/bytedance/sdk/openadsdk/utils/mca;

.field private twf:I

.field private uq:Lcom/bytedance/sdk/openadsdk/utils/mca;

.field private yo:J


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/utils/mca;->rz()Lcom/bytedance/sdk/openadsdk/utils/mca;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/bmz;->rz:Lcom/bytedance/sdk/openadsdk/utils/mca;

    .line 8
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/utils/mca;->rz()Lcom/bytedance/sdk/openadsdk/utils/mca;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/bmz;->uq:Lcom/bytedance/sdk/openadsdk/utils/mca;

    return-void
.end method


# virtual methods
.method public ahm()J
    .locals 2

    .line 51
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/bmz;->ct:J

    return-wide v0
.end method

.method public declared-synchronized ahm(I)V
    .locals 0

    monitor-enter p0

    .line 95
    :try_start_0
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/bmz;->twf:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 96
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public ahm(J)V
    .locals 0

    .line 87
    iput-wide p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/bmz;->at:J

    return-void
.end method

.method public ahm(Lcom/bytedance/sdk/openadsdk/utils/mca;)V
    .locals 2

    .line 38
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/bmz;->uq:Lcom/bytedance/sdk/openadsdk/utils/mca;

    .line 39
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/bmz;->rz:Lcom/bytedance/sdk/openadsdk/utils/mca;

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/utils/mca;->kgy(Lcom/bytedance/sdk/openadsdk/utils/mca;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/bmz;->gf:J

    return-void
.end method

.method public ct()J
    .locals 2

    .line 63
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/bmz;->fi:J

    return-wide v0
.end method

.method public fi()I
    .locals 1

    .line 79
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/bmz;->nu:I

    return v0
.end method

.method public gf()J
    .locals 2

    .line 91
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/bmz;->at:J

    return-wide v0
.end method

.method public kgy()Lcom/bytedance/sdk/openadsdk/utils/mca;
    .locals 1

    .line 43
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/bmz;->rz:Lcom/bytedance/sdk/openadsdk/utils/mca;

    return-object v0
.end method

.method public kgy(I)V
    .locals 0

    .line 83
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/bmz;->nu:I

    return-void
.end method

.method public kgy(J)V
    .locals 0

    .line 75
    iput-wide p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/bmz;->ra:J

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/utils/mca;)V
    .locals 0

    .line 34
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/bmz;->rz:Lcom/bytedance/sdk/openadsdk/utils/mca;

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/utils/mca;Lcom/bytedance/sdk/openadsdk/utils/mca;ILcom/bytedance/sdk/openadsdk/utils/mca;)V
    .locals 2

    .line 27
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/bmz;->rz:Lcom/bytedance/sdk/openadsdk/utils/mca;

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/utils/mca;->kgy(Lcom/bytedance/sdk/openadsdk/utils/mca;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/bmz;->ct:J

    .line 28
    invoke-virtual {p2, p1}, Lcom/bytedance/sdk/openadsdk/utils/mca;->kgy(Lcom/bytedance/sdk/openadsdk/utils/mca;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/bmz;->noq:J

    int-to-long v0, p3

    .line 29
    iput-wide v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/bmz;->yo:J

    .line 30
    invoke-virtual {p4, p2}, Lcom/bytedance/sdk/openadsdk/utils/mca;->kgy(Lcom/bytedance/sdk/openadsdk/utils/mca;)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/bmz;->fi:J

    return-void
.end method

.method public noq()J
    .locals 2

    .line 67
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/bmz;->gf:J

    return-wide v0
.end method

.method public declared-synchronized ra()I
    .locals 1

    monitor-enter p0

    .line 99
    :try_start_0
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/bmz;->twf:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public rz()J
    .locals 2

    .line 55
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/bmz;->noq:J

    return-wide v0
.end method

.method public uq()J
    .locals 2

    .line 59
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/bmz;->yo:J

    return-wide v0
.end method

.method public yo()J
    .locals 2

    .line 71
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/bmz;->ra:J

    return-wide v0
.end method
