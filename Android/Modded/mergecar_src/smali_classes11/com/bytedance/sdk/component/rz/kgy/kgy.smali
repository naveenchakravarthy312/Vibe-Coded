.class public Lcom/bytedance/sdk/component/rz/kgy/kgy;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field ahm:J

.field ct:J

.field fi:J

.field kgy:J

.field noq:J

.field rz:J

.field uq:J

.field yo:J


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/sdk/component/rz/kgy/kgy;->kgy:J

    return-void
.end method


# virtual methods
.method public ahm()V
    .locals 2

    .line 25
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/sdk/component/rz/kgy/kgy;->uq:J

    return-void
.end method

.method public at()J
    .locals 2

    .line 65
    iget-wide v0, p0, Lcom/bytedance/sdk/component/rz/kgy/kgy;->fi:J

    return-wide v0
.end method

.method public ct()V
    .locals 2

    .line 37
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/sdk/component/rz/kgy/kgy;->noq:J

    return-void
.end method

.method public fi()J
    .locals 2

    .line 49
    iget-wide v0, p0, Lcom/bytedance/sdk/component/rz/kgy/kgy;->uq:J

    return-wide v0
.end method

.method public gf()J
    .locals 2

    .line 53
    iget-wide v0, p0, Lcom/bytedance/sdk/component/rz/kgy/kgy;->ct:J

    return-wide v0
.end method

.method public kgy()V
    .locals 2

    .line 21
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/sdk/component/rz/kgy/kgy;->rz:J

    return-void
.end method

.method public kus()J
    .locals 2

    .line 73
    iget-wide v0, p0, Lcom/bytedance/sdk/component/rz/kgy/kgy;->ahm:J

    return-wide v0
.end method

.method public noq()J
    .locals 2

    .line 41
    iget-wide v0, p0, Lcom/bytedance/sdk/component/rz/kgy/kgy;->noq:J

    return-wide v0
.end method

.method public nu()V
    .locals 2

    .line 61
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/sdk/component/rz/kgy/kgy;->yo:J

    return-void
.end method

.method public ra()J
    .locals 2

    .line 57
    iget-wide v0, p0, Lcom/bytedance/sdk/component/rz/kgy/kgy;->yo:J

    return-wide v0
.end method

.method public rz()V
    .locals 2

    .line 29
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/sdk/component/rz/kgy/kgy;->ct:J

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 82
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "RequestHttpTime{requestBuildTs="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcom/bytedance/sdk/component/rz/kgy/kgy;->kgy:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", asyncCallExecTs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/bytedance/sdk/component/rz/kgy/kgy;->ahm:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", requestStartExecTs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/bytedance/sdk/component/rz/kgy/kgy;->rz:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", requestConnectStartTs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/bytedance/sdk/component/rz/kgy/kgy;->uq:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", requestConnectFinishTs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/bytedance/sdk/component/rz/kgy/kgy;->ct:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", reqCallServerStartTs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/bytedance/sdk/component/rz/kgy/kgy;->yo:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", reqCallServerFinishTs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/bytedance/sdk/component/rz/kgy/kgy;->fi:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public twf()V
    .locals 2

    .line 69
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/sdk/component/rz/kgy/kgy;->fi:J

    return-void
.end method

.method public uq()J
    .locals 2

    .line 33
    iget-wide v0, p0, Lcom/bytedance/sdk/component/rz/kgy/kgy;->kgy:J

    return-wide v0
.end method

.method public vs()V
    .locals 2

    .line 77
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/sdk/component/rz/kgy/kgy;->ahm:J

    return-void
.end method

.method public yo()J
    .locals 2

    .line 45
    iget-wide v0, p0, Lcom/bytedance/sdk/component/rz/kgy/kgy;->rz:J

    return-wide v0
.end method
