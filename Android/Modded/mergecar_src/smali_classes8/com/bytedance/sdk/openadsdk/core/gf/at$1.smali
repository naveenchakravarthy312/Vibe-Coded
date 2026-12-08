.class final Lcom/bytedance/sdk/openadsdk/core/gf/at$1;
.super Lcom/bytedance/sdk/component/gf/ahm/rz;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/core/gf/at;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lorg/json/JSONObject;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Lorg/json/JSONObject;

.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;


# direct methods
.method constructor <init>(Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lorg/json/JSONObject;)V
    .locals 0

    .line 48
    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/at$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iput-object p3, p0, Lcom/bytedance/sdk/openadsdk/core/gf/at$1;->ahm:Lorg/json/JSONObject;

    invoke-direct {p0, p1}, Lcom/bytedance/sdk/component/gf/ahm/rz;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 51
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/at$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-nez v0, :cond_0

    goto :goto_0

    .line 54
    :cond_0
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ib()Lcom/bytedance/sdk/openadsdk/core/model/ikw;

    move-result-object v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 58
    :cond_1
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ikw;->noq()Lcom/bytedance/sdk/openadsdk/core/model/ikw$kgy;

    move-result-object v0

    if-nez v0, :cond_2

    :goto_0
    return-void

    .line 62
    :cond_2
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ahm()Lcom/bytedance/sdk/openadsdk/core/settings/nu;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->fpp()Ljava/lang/String;

    move-result-object v1

    .line 63
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ikw$kgy;->kgy()Lorg/json/JSONArray;

    move-result-object v2

    .line 64
    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/gf/at$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/core/gf/at$1;->ahm:Lorg/json/JSONObject;

    invoke-static {v3, v2, v1, v4}, Lcom/bytedance/sdk/openadsdk/core/gf/at;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lorg/json/JSONArray;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 66
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ikw$kgy;->ahm()Lorg/json/JSONArray;

    move-result-object v2

    .line 67
    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/gf/at$1;->ahm:Lorg/json/JSONObject;

    invoke-static {v2, v1, v3}, Lcom/bytedance/sdk/openadsdk/core/gf/at;->kgy(Lorg/json/JSONArray;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 69
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ikw$kgy;->rz()Lorg/json/JSONArray;

    move-result-object v0

    .line 70
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/at$1;->ahm:Lorg/json/JSONObject;

    invoke-static {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/gf/at;->ahm(Lorg/json/JSONArray;Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method
