.class Lcom/bytedance/sdk/openadsdk/core/settings/gf$3;
.super Lcom/bytedance/sdk/component/fi/kgy/kgy;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/core/settings/gf;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/core/settings/gf;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/core/settings/gf;)V
    .locals 0

    .line 125
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/settings/gf$3;->kgy:Lcom/bytedance/sdk/openadsdk/core/settings/gf;

    invoke-direct {p0}, Lcom/bytedance/sdk/component/fi/kgy/kgy;-><init>()V

    return-void
.end method


# virtual methods
.method public kgy(Lcom/bytedance/sdk/component/fi/ahm/rz;Lcom/bytedance/sdk/component/fi/ahm;)V
    .locals 10

    .line 128
    const-string v1, "VOAfkBCsZsmTTw=="

    const-string v2, "aOs5gQqybtSmT8NehCWhO1Cqfg=="

    const-string v3, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V/SiBF7VnwJM="

    invoke-virtual {p2}, Lcom/bytedance/sdk/component/fi/ahm;->kgy()I

    move-result v6

    .line 132
    invoke-virtual {p2}, Lcom/bytedance/sdk/component/fi/ahm;->uq()Ljava/lang/String;

    move-result-object v0

    .line 133
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->uq()Lcom/bytedance/sdk/openadsdk/core/settings/nu;

    move-result-object v4

    invoke-virtual {v4}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->pft()Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_0

    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/bmz;->kgy()Lcom/bytedance/sdk/openadsdk/core/vg;

    move-result-object v4

    invoke-interface {v4}, Lcom/bytedance/sdk/openadsdk/core/vg;->rz()I

    move-result v4

    if-ne v4, v5, :cond_0

    .line 135
    const-string v4, "Pangle_Debug_Mode"

    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->kgy()Landroid/content/Context;

    move-result-object v7

    invoke-static {v4, v0, v7}, Lcom/bytedance/sdk/openadsdk/utils/ftg;->kgy(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;)V

    .line 137
    :cond_0
    invoke-virtual {p2}, Lcom/bytedance/sdk/component/fi/ahm;->noq()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_3

    .line 140
    :try_start_0
    invoke-static {v0}, Lcom/safedk/android/internal/partials/PangleNetworkBridge;->jsonObjectInit(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const/16 v4, 0x8d

    .line 141
    invoke-static {v0, v3, v2, v1, v4}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const/4 v4, 0x0

    :goto_0
    if-eqz v4, :cond_4

    .line 155
    const-string p1, "cypher"

    const/4 v0, -0x1

    invoke-virtual {v4, p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    .line 156
    const-string v0, "message"

    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 157
    invoke-static {p1, v0}, Lcom/bytedance/sdk/openadsdk/core/ioy;->kgy(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 158
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 160
    :try_start_1
    invoke-static {p1}, Lcom/safedk/android/internal/partials/PangleNetworkBridge;->jsonObjectInit(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    move-object v4, v0

    goto :goto_1

    :catch_1
    move-exception v0

    const/16 v6, 0xa1

    .line 161
    invoke-static {v0, v3, v2, v1, v6}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 169
    :cond_1
    :goto_1
    :try_start_2
    invoke-virtual {p2}, Lcom/bytedance/sdk/component/fi/ahm;->rz()Ljava/util/Map;

    move-result-object p2

    .line 170
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/gf$3;->kgy:Lcom/bytedance/sdk/openadsdk/core/settings/gf;

    invoke-static {v0, p1, p2}, Lcom/bytedance/sdk/openadsdk/core/settings/gf;->kgy(Lcom/bytedance/sdk/openadsdk/core/settings/gf;Ljava/lang/String;Ljava/util/Map;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v0

    move-object p1, v0

    const/16 p2, 0xab

    .line 171
    invoke-static {p1, v3, v2, v1, p2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 179
    :goto_2
    :try_start_3
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/settings/gf$3;->kgy:Lcom/bytedance/sdk/openadsdk/core/settings/gf;

    invoke-virtual {p1, v4}, Lcom/bytedance/sdk/openadsdk/core/settings/gf;->kgy(Lorg/json/JSONObject;)Z

    .line 180
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->uq()Lcom/bytedance/sdk/openadsdk/core/settings/nu;

    move-result-object p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    invoke-virtual {p1, v6, v7}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->kgy(J)V

    .line 185
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/utils/ahm;->kgy()Z

    move-result p1

    if-nez p1, :cond_2

    .line 186
    new-instance p1, Lcom/bytedance/sdk/openadsdk/core/settings/gf$3$1;

    invoke-direct {p1, p0}, Lcom/bytedance/sdk/openadsdk/core/settings/gf$3$1;-><init>(Lcom/bytedance/sdk/openadsdk/core/settings/gf$3;)V

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/um/rz;->ahm(Lcom/bytedance/sdk/openadsdk/um/uq;)V

    .line 196
    :cond_2
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/utils/ioy;->ahm()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v0

    move-object p1, v0

    const/16 p2, 0xc5

    .line 197
    invoke-static {p1, v3, v2, v1, p2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 202
    :goto_3
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/settings/gf$3;->kgy:Lcom/bytedance/sdk/openadsdk/core/settings/gf;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/settings/gf;->kgy(Lcom/bytedance/sdk/openadsdk/core/settings/gf;)Lcom/bytedance/sdk/openadsdk/core/settings/gf$kgy;

    move-result-object p1

    invoke-interface {p1, v5}, Lcom/bytedance/sdk/openadsdk/core/settings/gf$kgy;->kgy(Z)V

    return-void

    :cond_3
    if-eqz p1, :cond_4

    .line 212
    invoke-virtual {p1}, Lcom/bytedance/sdk/component/fi/ahm/rz;->noq()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/utils/ioy;->kgy(Ljava/lang/String;)V

    .line 215
    :cond_4
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/utils/ahm;->kgy()Z

    move-result v0

    if-nez v0, :cond_5

    .line 216
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/settings/gf$3$2;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/openadsdk/core/settings/gf$3$2;-><init>(Lcom/bytedance/sdk/openadsdk/core/settings/gf$3;)V

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/um/rz;->rz(Lcom/bytedance/sdk/openadsdk/um/uq;)V

    .line 225
    :cond_5
    invoke-virtual {p2}, Lcom/bytedance/sdk/component/fi/ahm;->noq()Z

    move-result v0

    if-nez v0, :cond_6

    .line 226
    invoke-virtual {p1}, Lcom/bytedance/sdk/component/fi/ahm/rz;->noq()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p2}, Lcom/bytedance/sdk/component/fi/ahm;->ahm()Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x0

    const/4 v9, 0x0

    const-string v4, "settings_fetch"

    invoke-static/range {v4 .. v9}, Lcom/bytedance/sdk/openadsdk/dg/kgy/ct;->kgy(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    .line 228
    :cond_6
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/settings/gf$3;->kgy:Lcom/bytedance/sdk/openadsdk/core/settings/gf;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/settings/gf;->kgy(Lcom/bytedance/sdk/openadsdk/core/settings/gf;)Lcom/bytedance/sdk/openadsdk/core/settings/gf$kgy;

    move-result-object p1

    const/4 p2, 0x0

    invoke-interface {p1, p2}, Lcom/bytedance/sdk/openadsdk/core/settings/gf$kgy;->kgy(Z)V

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/component/fi/ahm/rz;Ljava/io/IOException;)V
    .locals 7

    .line 236
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/gf$3;->kgy:Lcom/bytedance/sdk/openadsdk/core/settings/gf;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/settings/gf;->kgy(Lcom/bytedance/sdk/openadsdk/core/settings/gf;)Lcom/bytedance/sdk/openadsdk/core/settings/gf$kgy;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/settings/gf$kgy;->kgy(Z)V

    .line 237
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/utils/ahm;->kgy()Z

    move-result v0

    if-nez v0, :cond_0

    .line 238
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/settings/gf$3$3;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/openadsdk/core/settings/gf$3$3;-><init>(Lcom/bytedance/sdk/openadsdk/core/settings/gf$3;)V

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/um/rz;->rz(Lcom/bytedance/sdk/openadsdk/um/uq;)V

    :cond_0
    if-eqz p1, :cond_2

    .line 248
    invoke-virtual {p1}, Lcom/bytedance/sdk/component/fi/ahm/rz;->noq()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/utils/ioy;->kgy(Ljava/lang/String;)V

    .line 249
    invoke-virtual {p1}, Lcom/bytedance/sdk/component/fi/ahm/rz;->noq()Ljava/lang/String;

    move-result-object v2

    if-eqz p2, :cond_1

    invoke-virtual {p2}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    move-object v4, p1

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v1, "settings_fetch"

    const/4 v3, -0x1

    invoke-static/range {v1 .. v6}, Lcom/bytedance/sdk/openadsdk/dg/kgy/ct;->kgy(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    :cond_2
    return-void
.end method
