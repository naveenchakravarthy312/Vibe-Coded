.class public Lcom/bytedance/sdk/openadsdk/core/model/xh;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/sdk/openadsdk/core/model/xh$kgy;
    }
.end annotation


# instance fields
.field private ahm:Lcom/bytedance/sdk/openadsdk/core/model/xh$kgy;

.field private kgy:Lcom/bytedance/sdk/openadsdk/core/model/xh$kgy;


# direct methods
.method public constructor <init>(Lorg/json/JSONObject;)V
    .locals 3

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-nez p1, :cond_0

    goto :goto_0

    .line 23
    :cond_0
    const-string v0, "easy_playable"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 24
    const-string v1, "components"

    if-eqz v0, :cond_1

    .line 25
    new-instance v2, Lcom/bytedance/sdk/openadsdk/core/model/xh$kgy;

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-direct {v2, v0}, Lcom/bytedance/sdk/openadsdk/core/model/xh$kgy;-><init>(Lorg/json/JSONObject;)V

    iput-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/model/xh;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/xh$kgy;

    .line 28
    :cond_1
    const-string v0, "popup"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 30
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/model/xh$kgy;

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-direct {v0, p1}, Lcom/bytedance/sdk/openadsdk/core/model/xh$kgy;-><init>(Lorg/json/JSONObject;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/xh;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/xh$kgy;

    :cond_2
    :goto_0
    return-void
.end method

.method public static ahm(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Lcom/bytedance/sdk/openadsdk/core/model/xh$kgy;
    .locals 1

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 59
    :cond_0
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->eia()Lcom/bytedance/sdk/openadsdk/core/model/xh;

    move-result-object p0

    if-nez p0, :cond_1

    return-object v0

    .line 63
    :cond_1
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/model/xh;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/xh$kgy;

    return-object p0
.end method

.method public static kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z
    .locals 1

    const/4 v0, 0x0

    .line 35
    invoke-static {p0, v0}, Lcom/bytedance/sdk/openadsdk/core/model/xh;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Z)Z

    move-result p0

    return p0
.end method

.method public static kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Z)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 42
    :cond_0
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->eia()Lcom/bytedance/sdk/openadsdk/core/model/xh;

    move-result-object p0

    if-nez p0, :cond_1

    return v0

    :cond_1
    const/4 v1, 0x1

    if-eqz p1, :cond_3

    .line 47
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/model/xh;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/xh$kgy;

    if-eqz p0, :cond_2

    .line 48
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/model/xh$kgy;->kgy()Z

    move-result p0

    if-eqz p0, :cond_2

    return v1

    :cond_2
    return v0

    .line 50
    :cond_3
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/model/xh;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/xh$kgy;

    if-eqz p0, :cond_4

    .line 51
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/model/xh$kgy;->kgy()Z

    move-result p0

    if-eqz p0, :cond_4

    return v1

    :cond_4
    return v0
.end method

.method public static rz(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Lcom/bytedance/sdk/openadsdk/core/model/xh$kgy;
    .locals 1

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 70
    :cond_0
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->eia()Lcom/bytedance/sdk/openadsdk/core/model/xh;

    move-result-object p0

    if-nez p0, :cond_1

    return-object v0

    .line 74
    :cond_1
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/model/xh;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/xh$kgy;

    return-object p0
.end method
