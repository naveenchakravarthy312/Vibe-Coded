.class Lcom/bytedance/sdk/openadsdk/core/ra/rz$2;
.super Lcom/bytedance/sdk/component/fi/kgy/kgy;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/core/ra/rz;->kgy()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Lcom/bytedance/sdk/openadsdk/core/ra/rz;

.field final synthetic kgy:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/core/ra/rz;Ljava/lang/String;)V
    .locals 0

    .line 95
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/ra/rz$2;->ahm:Lcom/bytedance/sdk/openadsdk/core/ra/rz;

    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/ra/rz$2;->kgy:Ljava/lang/String;

    invoke-direct {p0}, Lcom/bytedance/sdk/component/fi/kgy/kgy;-><init>()V

    return-void
.end method


# virtual methods
.method public kgy(Lcom/bytedance/sdk/component/fi/ahm/rz;Lcom/bytedance/sdk/component/fi/ahm;)V
    .locals 6

    .line 101
    invoke-virtual {p2}, Lcom/bytedance/sdk/component/fi/ahm;->uq()Ljava/lang/String;

    move-result-object v0

    .line 102
    invoke-virtual {p2}, Lcom/bytedance/sdk/component/fi/ahm;->noq()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 105
    :try_start_0
    new-instance p1, Lcom/bytedance/sdk/openadsdk/core/ra/rz$2$1;

    invoke-direct {p1, p0}, Lcom/bytedance/sdk/openadsdk/core/ra/rz$2$1;-><init>(Lcom/bytedance/sdk/openadsdk/core/ra/rz$2;)V

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/um/rz;->ahm(Lcom/bytedance/sdk/openadsdk/um/uq;)V

    .line 115
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/utils/ioy;->ahm()V

    .line 117
    invoke-static {v0}, Lcom/safedk/android/internal/partials/PangleNetworkBridge;->jsonObjectInit(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    .line 119
    const-string p2, "cypher"

    const/4 v0, -0x1

    invoke-virtual {p1, p2, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p2

    .line 120
    const-string v0, "message"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 121
    invoke-static {p2, p1}, Lcom/bytedance/sdk/openadsdk/core/ioy;->kgy(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 122
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 124
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/ra/rz$2;->ahm:Lcom/bytedance/sdk/openadsdk/core/ra/rz;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/ra/rz;->kgy(Lcom/bytedance/sdk/openadsdk/core/ra/rz;)V

    return-void

    .line 127
    :cond_0
    invoke-static {p1}, Lcom/safedk/android/internal/partials/PangleNetworkBridge;->jsonObjectInit(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    .line 128
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/ra/rz$2;->ahm:Lcom/bytedance/sdk/openadsdk/core/ra/rz;

    invoke-static {p1, p2}, Lcom/bytedance/sdk/openadsdk/core/ra/rz;->kgy(Lcom/bytedance/sdk/openadsdk/core/ra/rz;Lorg/json/JSONObject;)Z

    move-result p1

    .line 130
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/ra/rz$2;->ahm:Lcom/bytedance/sdk/openadsdk/core/ra/rz;

    invoke-static {p2, p1}, Lcom/bytedance/sdk/openadsdk/core/ra/rz;->kgy(Lcom/bytedance/sdk/openadsdk/core/ra/rz;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    move-object p1, v0

    .line 132
    const-string p2, "VOAfkBCsZsmTTw=="

    const/16 v0, 0x84

    const-string v1, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V/j+QALRsxIs="

    const-string v2, "aesqnBCobNWzXtZJmQLkeg=="

    invoke-static {p1, v1, v2, p2, v0}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 134
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/ra/rz$2;->ahm:Lcom/bytedance/sdk/openadsdk/core/ra/rz;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/ra/rz;->kgy(Lcom/bytedance/sdk/openadsdk/core/ra/rz;)V

    return-void

    .line 138
    :cond_1
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/ra/rz$2;->ahm:Lcom/bytedance/sdk/openadsdk/core/ra/rz;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/ra/rz;->kgy(Lcom/bytedance/sdk/openadsdk/core/ra/rz;)V

    .line 139
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/ra/rz$2$2;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/openadsdk/core/ra/rz$2$2;-><init>(Lcom/bytedance/sdk/openadsdk/core/ra/rz$2;)V

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/um/rz;->rz(Lcom/bytedance/sdk/openadsdk/um/uq;)V

    if-eqz p1, :cond_2

    .line 150
    invoke-virtual {p1}, Lcom/bytedance/sdk/component/fi/ahm/rz;->noq()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/utils/ioy;->kgy(Ljava/lang/String;)V

    .line 151
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/ra/rz$2;->kgy:Ljava/lang/String;

    invoke-virtual {p2}, Lcom/bytedance/sdk/component/fi/ahm;->kgy()I

    move-result v2

    invoke-virtual {p2}, Lcom/bytedance/sdk/component/fi/ahm;->ahm()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    const-string v0, "register_status"

    invoke-static/range {v0 .. v5}, Lcom/bytedance/sdk/openadsdk/dg/kgy/ct;->kgy(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    :cond_2
    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/component/fi/ahm/rz;Ljava/io/IOException;)V
    .locals 7

    .line 163
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/ra/rz$2;->ahm:Lcom/bytedance/sdk/openadsdk/core/ra/rz;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/ra/rz;->kgy(Lcom/bytedance/sdk/openadsdk/core/ra/rz;)V

    .line 164
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/ra/rz$2$3;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/openadsdk/core/ra/rz$2$3;-><init>(Lcom/bytedance/sdk/openadsdk/core/ra/rz$2;)V

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/um/rz;->rz(Lcom/bytedance/sdk/openadsdk/um/uq;)V

    if-eqz p1, :cond_1

    .line 174
    invoke-virtual {p1}, Lcom/bytedance/sdk/component/fi/ahm/rz;->noq()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/utils/ioy;->kgy(Ljava/lang/String;)V

    .line 175
    invoke-virtual {p1}, Lcom/bytedance/sdk/component/fi/ahm/rz;->noq()Ljava/lang/String;

    move-result-object v2

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    move-object v4, p1

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v1, "register_status"

    const/4 v3, -0x1

    invoke-static/range {v1 .. v6}, Lcom/bytedance/sdk/openadsdk/dg/kgy/ct;->kgy(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    :cond_1
    return-void
.end method
