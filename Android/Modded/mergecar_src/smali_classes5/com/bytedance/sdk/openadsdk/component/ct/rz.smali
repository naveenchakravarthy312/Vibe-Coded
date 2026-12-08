.class public Lcom/bytedance/sdk/openadsdk/component/ct/rz;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private ahm:I

.field private ct:I

.field private kgy:I

.field private noq:Ljava/lang/String;

.field private rz:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

.field private uq:Lcom/bytedance/sdk/openadsdk/core/model/kgy;

.field private yo:Z


# direct methods
.method public constructor <init>(IIILjava/lang/String;)V
    .locals 0

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/component/ct/rz;->kgy:I

    .line 42
    iput p2, p0, Lcom/bytedance/sdk/openadsdk/component/ct/rz;->ahm:I

    .line 43
    iput p3, p0, Lcom/bytedance/sdk/openadsdk/component/ct/rz;->ct:I

    .line 44
    iput-object p4, p0, Lcom/bytedance/sdk/openadsdk/component/ct/rz;->noq:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(IILcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/core/model/kgy;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/component/ct/rz;->kgy:I

    .line 35
    iput p2, p0, Lcom/bytedance/sdk/openadsdk/component/ct/rz;->ahm:I

    .line 36
    iput-object p3, p0, Lcom/bytedance/sdk/openadsdk/component/ct/rz;->rz:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 37
    iput-object p4, p0, Lcom/bytedance/sdk/openadsdk/component/ct/rz;->uq:Lcom/bytedance/sdk/openadsdk/core/model/kgy;

    return-void
.end method


# virtual methods
.method public ahm()I
    .locals 1

    .line 60
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/component/ct/rz;->kgy:I

    return v0
.end method

.method public ct()I
    .locals 1

    .line 85
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/component/ct/rz;->ct:I

    return v0
.end method

.method public kgy()Lcom/bytedance/sdk/openadsdk/core/model/kgy;
    .locals 1

    .line 48
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/ct/rz;->uq:Lcom/bytedance/sdk/openadsdk/core/model/kgy;

    return-object v0
.end method

.method public kgy(Z)V
    .locals 0

    .line 52
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/component/ct/rz;->yo:Z

    return-void
.end method

.method public noq()Ljava/lang/String;
    .locals 1

    .line 93
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/ct/rz;->noq:Ljava/lang/String;

    return-object v0
.end method

.method public rz()I
    .locals 1

    .line 69
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/component/ct/rz;->ahm:I

    return v0
.end method

.method public uq()Lcom/bytedance/sdk/openadsdk/core/model/ioy;
    .locals 1

    .line 77
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/ct/rz;->rz:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    return-object v0
.end method
