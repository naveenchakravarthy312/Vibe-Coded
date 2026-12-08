.class public Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/kgy;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private ahm:Ljava/lang/String;

.field private ct:Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/rz;

.field private kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

.field private noq:Z

.field private rz:Lorg/json/JSONObject;

.field private uq:Lorg/json/JSONObject;


# direct methods
.method public constructor <init>(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    .locals 1

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 17
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/kgy;->noq:Z

    .line 20
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/kgy;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 21
    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/kgy;->ahm:Ljava/lang/String;

    .line 22
    iput-object p3, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/kgy;->rz:Lorg/json/JSONObject;

    .line 23
    iput-object p4, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/kgy;->uq:Lorg/json/JSONObject;

    return-void
.end method


# virtual methods
.method public ahm()Ljava/lang/String;
    .locals 1

    .line 36
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/kgy;->ahm:Ljava/lang/String;

    return-object v0
.end method

.method public ct()Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/rz;
    .locals 1

    .line 62
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/kgy;->ct:Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/rz;

    return-object v0
.end method

.method public kgy()Lcom/bytedance/sdk/openadsdk/core/model/ioy;
    .locals 1

    .line 28
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/kgy;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    return-object v0
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/rz;)V
    .locals 0

    .line 66
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/kgy;->ct:Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/rz;

    return-void
.end method

.method public kgy(Z)V
    .locals 0

    .line 74
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/kgy;->noq:Z

    return-void
.end method

.method public noq()Z
    .locals 1

    .line 70
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/kgy;->noq:Z

    return v0
.end method

.method public rz()Lorg/json/JSONObject;
    .locals 1

    .line 44
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/kgy;->rz:Lorg/json/JSONObject;

    if-nez v0, :cond_0

    .line 45
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/kgy;->rz:Lorg/json/JSONObject;

    .line 47
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/kgy;->rz:Lorg/json/JSONObject;

    return-object v0
.end method

.method public uq()Lorg/json/JSONObject;
    .locals 1

    .line 51
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/kgy;->uq:Lorg/json/JSONObject;

    if-nez v0, :cond_0

    .line 52
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/kgy;->uq:Lorg/json/JSONObject;

    .line 54
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/kgy;->uq:Lorg/json/JSONObject;

    return-object v0
.end method

.method public yo()V
    .locals 1

    .line 78
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/kgy;->ct:Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/rz;

    if-eqz v0, :cond_0

    .line 79
    invoke-virtual {v0, p0}, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/rz;->kgy(Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/kgy;)V

    :cond_0
    return-void
.end method
