.class public final Lcom/bytedance/sdk/openadsdk/component/fi/kgy;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private ahm:J

.field private ct:J

.field private kgy:F

.field private rz:J

.field private uq:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public ahm()F
    .locals 1

    .line 36
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/component/fi/kgy;->kgy:F

    return v0
.end method

.method public ahm(J)V
    .locals 0

    .line 50
    iput-wide p1, p0, Lcom/bytedance/sdk/openadsdk/component/fi/kgy;->ahm:J

    return-void
.end method

.method public kgy()J
    .locals 2

    .line 26
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/component/fi/kgy;->ct:J

    return-wide v0
.end method

.method public kgy(F)V
    .locals 2

    .line 40
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setTotalTime() called with: time = ["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "open_ad"

    filled-new-array {v1, v0}, [Ljava/lang/Object;

    .line 41
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/component/fi/kgy;->kgy:F

    return-void
.end method

.method public kgy(J)V
    .locals 0

    .line 30
    iput-wide p1, p0, Lcom/bytedance/sdk/openadsdk/component/fi/kgy;->ct:J

    return-void
.end method

.method public kgy(Z)V
    .locals 0

    .line 20
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/component/fi/kgy;->uq:Z

    return-void
.end method

.method public rz()J
    .locals 2

    .line 45
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/component/fi/kgy;->ahm:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const-string v1, "getCurrentTime() currentTime ="

    filled-new-array {v1, v0}, [Ljava/lang/Object;

    .line 46
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/component/fi/kgy;->ahm:J

    return-wide v0
.end method

.method public rz(J)V
    .locals 0

    .line 59
    iput-wide p1, p0, Lcom/bytedance/sdk/openadsdk/component/fi/kgy;->rz:J

    return-void
.end method

.method public uq()J
    .locals 2

    .line 54
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/component/fi/kgy;->rz:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const-string v1, "getVideoPlayTime() videoPlayTime ="

    filled-new-array {v1, v0}, [Ljava/lang/Object;

    .line 55
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/component/fi/kgy;->rz:J

    return-wide v0
.end method
