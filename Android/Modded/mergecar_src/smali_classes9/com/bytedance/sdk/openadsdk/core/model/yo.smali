.class public Lcom/bytedance/sdk/openadsdk/core/model/yo;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private ahm:I

.field private kgy:I

.field private rz:J

.field private uq:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x2

    .line 14
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/yo;->kgy:I

    const/4 v0, 0x1

    .line 15
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/yo;->ahm:I

    const/4 v0, -0x1

    .line 26
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/yo;->uq:I

    return-void
.end method


# virtual methods
.method public ahm()I
    .locals 1

    .line 29
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/yo;->kgy:I

    return v0
.end method

.method public ahm(I)V
    .locals 0

    .line 33
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/yo;->kgy:I

    return-void
.end method

.method public kgy()I
    .locals 1

    .line 19
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/yo;->uq:I

    return v0
.end method

.method public kgy(I)V
    .locals 0

    .line 23
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/yo;->uq:I

    return-void
.end method

.method public kgy(J)V
    .locals 0

    .line 45
    iput-wide p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/yo;->rz:J

    return-void
.end method

.method public rz()J
    .locals 2

    .line 49
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/yo;->rz:J

    return-wide v0
.end method

.method public rz(I)V
    .locals 0

    .line 41
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/yo;->ahm:I

    return-void
.end method
