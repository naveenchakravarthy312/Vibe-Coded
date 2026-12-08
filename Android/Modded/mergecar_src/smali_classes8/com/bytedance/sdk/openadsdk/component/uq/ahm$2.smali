.class final Lcom/bytedance/sdk/openadsdk/component/uq/ahm$2;
.super Lcom/bytedance/sdk/component/gf/ahm/rz;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/component/uq/ahm;->kgy(Ljava/lang/String;IIZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic ahm:I

.field final synthetic kgy:Ljava/lang/String;

.field final synthetic rz:I

.field final synthetic uq:Z


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;IIZ)V
    .locals 0

    .line 106
    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/component/uq/ahm$2;->kgy:Ljava/lang/String;

    iput p3, p0, Lcom/bytedance/sdk/openadsdk/component/uq/ahm$2;->ahm:I

    iput p4, p0, Lcom/bytedance/sdk/openadsdk/component/uq/ahm$2;->rz:I

    iput-boolean p5, p0, Lcom/bytedance/sdk/openadsdk/component/uq/ahm$2;->uq:Z

    invoke-direct {p0, p1}, Lcom/bytedance/sdk/component/gf/ahm/rz;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 110
    :try_start_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/uq/ahm$2;->kgy:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 111
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/uq/ahm$2;->kgy:Ljava/lang/String;

    invoke-static {v1}, Lcom/safedk/android/internal/partials/PangleNetworkBridge;->jsonObjectInit(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 112
    const-string v1, "cypher"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 114
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->rz()Lcom/bytedance/sdk/openadsdk/core/ay;

    move-result-object v1

    invoke-interface {v1, v0}, Lcom/bytedance/sdk/openadsdk/core/ay;->kgy(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    :cond_0
    if-eqz v0, :cond_1

    .line 116
    const-string v1, "creatives"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 117
    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/kgy;->ahm(Lorg/json/JSONObject;)Lcom/bytedance/sdk/openadsdk/core/model/kgy;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 118
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/kgy;->noq()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 119
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/kgy;->yo()Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    move-result-object v0

    .line 120
    iget v1, p0, Lcom/bytedance/sdk/openadsdk/component/uq/ahm$2;->ahm:I

    iget v2, p0, Lcom/bytedance/sdk/openadsdk/component/uq/ahm$2;->rz:I

    iget-boolean v3, p0, Lcom/bytedance/sdk/openadsdk/component/uq/ahm$2;->uq:Z

    invoke-static {v0, v1, v2, v3}, Lcom/bytedance/sdk/openadsdk/component/uq/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;IIZ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    return-void

    :catchall_0
    move-exception v0

    .line 124
    const-string v1, "Sfsj"

    const/16 v2, 0x7c

    const-string v3, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48erThU4CibF/JlyIc="

    const-string v4, "b9oMhROTecKOa9NviQGvOk+qfw=="

    invoke-static {v0, v3, v4, v1, v2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method
