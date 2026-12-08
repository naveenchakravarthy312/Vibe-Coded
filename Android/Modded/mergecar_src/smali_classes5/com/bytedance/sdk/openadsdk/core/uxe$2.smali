.class Lcom/bytedance/sdk/openadsdk/core/uxe$2;
.super Lcom/bytedance/sdk/component/gf/ahm/rz;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/core/uxe;->vs(Lorg/json/JSONObject;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

.field final synthetic kgy:Lorg/json/JSONObject;

.field final synthetic rz:Lcom/bytedance/sdk/openadsdk/core/uxe;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/core/uxe;Ljava/lang/String;Lorg/json/JSONObject;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V
    .locals 0

    .line 2681
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/uxe$2;->rz:Lcom/bytedance/sdk/openadsdk/core/uxe;

    iput-object p3, p0, Lcom/bytedance/sdk/openadsdk/core/uxe$2;->kgy:Lorg/json/JSONObject;

    iput-object p4, p0, Lcom/bytedance/sdk/openadsdk/core/uxe$2;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-direct {p0, p2}, Lcom/bytedance/sdk/component/gf/ahm/rz;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 14

    .line 2684
    const-string v0, "pag_json_data"

    const-string v1, "ad_extra_data"

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/uxe$2;->kgy:Lorg/json/JSONObject;

    const-string v3, "extJson"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_8

    .line 2685
    const-string v3, "category"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_8

    .line 2686
    const-string v4, "tag"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_8

    .line 2687
    const-string v5, "label"

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_8

    .line 2688
    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 2689
    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 2690
    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 2692
    iget-object v6, p0, Lcom/bytedance/sdk/openadsdk/core/uxe$2;->kgy:Lorg/json/JSONObject;

    const-string v7, "value"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v6

    .line 2693
    iget-object v8, p0, Lcom/bytedance/sdk/openadsdk/core/uxe$2;->kgy:Lorg/json/JSONObject;

    const-string v9, "extValue"

    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v8

    .line 2696
    :try_start_0
    const-string v10, "ua_policy"

    iget-object v11, p0, Lcom/bytedance/sdk/openadsdk/core/uxe$2;->rz:Lcom/bytedance/sdk/openadsdk/core/uxe;

    invoke-static {v11}, Lcom/bytedance/sdk/openadsdk/core/uxe;->rz(Lcom/bytedance/sdk/openadsdk/core/uxe;)I

    move-result v11

    invoke-virtual {v2, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 2698
    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 2699
    invoke-static {v10}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_0

    new-instance v10, Lorg/json/JSONObject;

    invoke-direct {v10}, Lorg/json/JSONObject;-><init>()V

    goto :goto_0

    :cond_0
    invoke-static {v10}, Lcom/safedk/android/internal/partials/PangleNetworkBridge;->jsonObjectInit(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v11

    move-object v10, v11

    .line 2700
    :goto_0
    invoke-virtual {v10, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 2701
    invoke-static {v11}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v12

    if-eqz v12, :cond_1

    new-instance v11, Lorg/json/JSONObject;

    invoke-direct {v11}, Lorg/json/JSONObject;-><init>()V

    goto :goto_1

    :cond_1
    invoke-static {v11}, Lcom/safedk/android/internal/partials/PangleNetworkBridge;->jsonObjectInit(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v12

    move-object v11, v12

    .line 2703
    :goto_1
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/noq;->ahm()Z

    move-result v12

    if-eqz v12, :cond_2

    .line 2704
    const-string v12, "_l_s_t"

    invoke-static {}, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/noq;->kgy()I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-virtual {v11, v12, v13}, Lorg/json/JSONObject;->putOpt(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 2706
    :cond_2
    invoke-virtual {v11}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v0, v11}, Lorg/json/JSONObject;->putOpt(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 2707
    invoke-virtual {v10}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v1, v0}, Lorg/json/JSONObject;->putOpt(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    .line 2708
    const-string v1, "Sfsj"

    const/16 v10, 0xa94

    const-string v11, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0="

    const-string v12, "b9oMmweuZs6EZdVXiRK0bAq+"

    invoke-static {v0, v11, v12, v1, v10}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 2710
    :goto_2
    const-string v0, "trigger sendLogV3, extJson is:"

    filled-new-array {v0, v2}, [Ljava/lang/Object;

    .line 2714
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->kgy()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/at;->kgy(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 2715
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "click"

    invoke-static {v5, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/uxe$2;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-eqz v0, :cond_3

    .line 2716
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->aan()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x1

    .line 2717
    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/fpz/kgy;->kgy(Ljava/util/List;Z)Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/uxe$2;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->wzd()Ljava/lang/String;

    move-result-object v1

    iget-object v10, p0, Lcom/bytedance/sdk/openadsdk/core/uxe$2;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    const/4 v11, 0x2

    invoke-static {v0, v11, v1, v10}, Lcom/bytedance/sdk/openadsdk/uq/kgy/ahm;->kgy(Ljava/util/List;ILjava/lang/String;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    .line 2720
    :cond_3
    invoke-static {v5}, Lcom/bytedance/sdk/openadsdk/core/nu/rz;->rz(Ljava/lang/String;)V

    .line 2722
    new-instance v0, Lcom/bytedance/sdk/openadsdk/uq/kgy$kgy;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/uxe$2;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-direct {v0, v10, v11, v1}, Lcom/bytedance/sdk/openadsdk/uq/kgy$kgy;-><init>(JLcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    .line 2723
    invoke-virtual {v0, v3}, Lcom/bytedance/sdk/openadsdk/uq/kgy$kgy;->uq(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/uq/kgy$kgy;

    move-result-object v0

    .line 2724
    invoke-virtual {v0, v4}, Lcom/bytedance/sdk/openadsdk/uq/kgy$kgy;->ahm(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/uq/kgy$kgy;

    move-result-object v0

    .line 2725
    invoke-virtual {v0, v5}, Lcom/bytedance/sdk/openadsdk/uq/kgy$kgy;->rz(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/uq/kgy$kgy;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/uxe$2;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    const-string v3, ""

    if-nez v1, :cond_4

    move-object v1, v3

    goto :goto_3

    .line 2726
    :cond_4
    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->uny()Ljava/lang/String;

    move-result-object v1

    :goto_3
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/uq/kgy$kgy;->kgy(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/uq/kgy$kgy;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/uxe$2;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    const/4 v4, 0x0

    if-nez v1, :cond_5

    move-object v1, v4

    goto :goto_4

    .line 2727
    :cond_5
    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->qz()Ljava/util/List;

    move-result-object v1

    :goto_4
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/uq/kgy$kgy;->kgy(Ljava/util/List;)Lcom/bytedance/sdk/openadsdk/uq/kgy$kgy;

    move-result-object v0

    .line 2728
    invoke-static {v6, v7}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/uq/kgy$kgy;->ct(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/uq/kgy$kgy;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/uxe$2;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-nez v1, :cond_6

    move-object v1, v3

    goto :goto_5

    .line 2729
    :cond_6
    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->gg()Ljava/lang/String;

    move-result-object v1

    :goto_5
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/uq/kgy$kgy;->fi(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/uq/kgy$kgy;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/uxe$2;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-nez v1, :cond_7

    goto :goto_6

    .line 2730
    :cond_7
    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->wh()Ljava/lang/String;

    move-result-object v3

    :goto_6
    invoke-virtual {v0, v3}, Lcom/bytedance/sdk/openadsdk/uq/kgy$kgy;->yo(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/uq/kgy$kgy;

    move-result-object v0

    .line 2731
    invoke-static {v8, v9}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/uq/kgy$kgy;->noq(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/uq/kgy$kgy;

    move-result-object v0

    .line 2732
    invoke-virtual {v0, v2}, Lcom/bytedance/sdk/openadsdk/uq/kgy$kgy;->kgy(Lorg/json/JSONObject;)Lcom/bytedance/sdk/openadsdk/uq/kgy$kgy;

    move-result-object v0

    .line 2733
    invoke-virtual {v0, v4}, Lcom/bytedance/sdk/openadsdk/uq/kgy$kgy;->kgy(Lcom/bytedance/sdk/openadsdk/uq/ahm/kgy;)V

    :cond_8
    return-void
.end method
