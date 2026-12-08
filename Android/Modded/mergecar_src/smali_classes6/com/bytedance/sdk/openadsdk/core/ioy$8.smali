.class Lcom/bytedance/sdk/openadsdk/core/ioy$8;
.super Lcom/bytedance/sdk/component/fi/kgy/kgy;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/core/ioy;->kgy(Lorg/json/JSONObject;Lcom/bytedance/sdk/openadsdk/core/ay$ahm;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Ljava/util/List;

.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/core/ay$ahm;

.field final synthetic rz:Lcom/bytedance/sdk/openadsdk/core/ioy;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/core/ioy;Lcom/bytedance/sdk/openadsdk/core/ay$ahm;Ljava/util/List;)V
    .locals 0

    .line 1825
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/ioy$8;->rz:Lcom/bytedance/sdk/openadsdk/core/ioy;

    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/ioy$8;->kgy:Lcom/bytedance/sdk/openadsdk/core/ay$ahm;

    iput-object p3, p0, Lcom/bytedance/sdk/openadsdk/core/ioy$8;->ahm:Ljava/util/List;

    invoke-direct {p0}, Lcom/bytedance/sdk/component/fi/kgy/kgy;-><init>()V

    return-void
.end method


# virtual methods
.method public kgy(Lcom/bytedance/sdk/component/fi/ahm/rz;Lcom/bytedance/sdk/component/fi/ahm;)V
    .locals 7

    .line 1828
    const-string v1, "VOAfkBCsZsmTTw=="

    const-string v2, "des5tBO1QMqQRpMM2g=="

    const-string v3, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0="

    if-eqz p2, :cond_7

    .line 1829
    invoke-virtual {p2}, Lcom/bytedance/sdk/component/fi/ahm;->noq()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p2}, Lcom/bytedance/sdk/component/fi/ahm;->uq()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 1831
    :try_start_0
    invoke-virtual {p2}, Lcom/bytedance/sdk/component/fi/ahm;->uq()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/safedk/android/internal/partials/PangleNetworkBridge;->jsonObjectInit(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    .line 1833
    const-string p2, "cypher"

    const/4 v0, -0x1

    invoke-virtual {p1, p2, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p2

    .line 1834
    const-string v0, "message"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1837
    invoke-static {p2, v0}, Lcom/bytedance/sdk/openadsdk/core/ioy;->kgy(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 1839
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v0, :cond_0

    .line 1841
    :try_start_1
    invoke-static {p2}, Lcom/safedk/android/internal/partials/PangleNetworkBridge;->jsonObjectInit(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object p1, v0

    goto :goto_0

    :catchall_0
    move-exception v0

    move-object p2, v0

    const/16 v0, 0x732

    .line 1842
    :try_start_2
    invoke-static {p2, v3, v2, v1, v0}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 1846
    :cond_0
    :goto_0
    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/ioy$ahm;->kgy(Lorg/json/JSONObject;)Lcom/bytedance/sdk/openadsdk/core/ioy$ahm;

    move-result-object p1

    .line 1847
    iget p2, p1, Lcom/bytedance/sdk/openadsdk/core/ioy$ahm;->kgy:I

    const/16 v0, 0x4e20

    if-eq p2, v0, :cond_1

    .line 1848
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/ioy$8;->kgy:Lcom/bytedance/sdk/openadsdk/core/ay$ahm;

    iget v0, p1, Lcom/bytedance/sdk/openadsdk/core/ioy$ahm;->kgy:I

    iget p1, p1, Lcom/bytedance/sdk/openadsdk/core/ioy$ahm;->kgy:I

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/gf;->kgy(I)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, v0, p1}, Lcom/bytedance/sdk/openadsdk/core/ay$ahm;->kgy(ILjava/lang/String;)V

    goto/16 :goto_2

    .line 1851
    :cond_1
    iget-object p2, p1, Lcom/bytedance/sdk/openadsdk/core/ioy$ahm;->rz:Lcom/bytedance/sdk/openadsdk/core/model/uxe;

    if-nez p2, :cond_2

    .line 1852
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/ioy$8;->rz:Lcom/bytedance/sdk/openadsdk/core/ioy;

    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/ioy$8;->kgy:Lcom/bytedance/sdk/openadsdk/core/ay$ahm;

    invoke-static {p1, p2}, Lcom/bytedance/sdk/openadsdk/core/ioy;->kgy(Lcom/bytedance/sdk/openadsdk/core/ioy;Lcom/bytedance/sdk/openadsdk/core/ay$ahm;)V

    goto/16 :goto_2

    .line 1856
    :cond_2
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/ioy$8;->kgy:Lcom/bytedance/sdk/openadsdk/core/ay$ahm;

    invoke-interface {p2, p1}, Lcom/bytedance/sdk/openadsdk/core/ay$ahm;->kgy(Lcom/bytedance/sdk/openadsdk/core/ioy$ahm;)V
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    move-object p1, v0

    const/16 p2, 0x742

    .line 1858
    invoke-static {p1, v3, v2, v1, p2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 1859
    const-string p2, "NetApiImpl"

    invoke-virtual {p1}, Lorg/json/JSONException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/bytedance/sdk/component/utils/sx;->rz(Ljava/lang/String;Ljava/lang/String;)V

    .line 1860
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/ioy$8;->rz:Lcom/bytedance/sdk/openadsdk/core/ioy;

    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/ioy$8;->kgy:Lcom/bytedance/sdk/openadsdk/core/ay$ahm;

    invoke-static {p1, p2}, Lcom/bytedance/sdk/openadsdk/core/ioy;->kgy(Lcom/bytedance/sdk/openadsdk/core/ioy;Lcom/bytedance/sdk/openadsdk/core/ay$ahm;)V

    .line 1862
    :goto_1
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/utils/ahm;->kgy()Z

    move-result p1

    if-nez p1, :cond_6

    .line 1863
    new-instance p1, Lcom/bytedance/sdk/openadsdk/core/ioy$8$1;

    invoke-direct {p1, p0}, Lcom/bytedance/sdk/openadsdk/core/ioy$8$1;-><init>(Lcom/bytedance/sdk/openadsdk/core/ioy$8;)V

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/um/rz;->ahm(Lcom/bytedance/sdk/openadsdk/um/uq;)V

    return-void

    :cond_3
    const/4 v0, -0x2

    .line 1874
    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/gf;->kgy(I)Ljava/lang/String;

    move-result-object v0

    .line 1875
    invoke-virtual {p2}, Lcom/bytedance/sdk/component/fi/ahm;->kgy()I

    move-result v3

    .line 1876
    invoke-virtual {p2}, Lcom/bytedance/sdk/component/fi/ahm;->noq()Z

    move-result v1

    if-nez v1, :cond_4

    invoke-virtual {p2}, Lcom/bytedance/sdk/component/fi/ahm;->ahm()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    .line 1877
    invoke-virtual {p2}, Lcom/bytedance/sdk/component/fi/ahm;->ahm()Ljava/lang/String;

    move-result-object v0

    :cond_4
    move-object v4, v0

    .line 1879
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/ioy$8;->kgy:Lcom/bytedance/sdk/openadsdk/core/ay$ahm;

    invoke-interface {v0, v3, v4}, Lcom/bytedance/sdk/openadsdk/core/ay$ahm;->kgy(ILjava/lang/String;)V

    .line 1881
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/utils/ahm;->kgy()Z

    move-result v0

    if-nez v0, :cond_5

    .line 1882
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/ioy$8$2;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/openadsdk/core/ioy$8$2;-><init>(Lcom/bytedance/sdk/openadsdk/core/ioy$8;)V

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/um/rz;->rz(Lcom/bytedance/sdk/openadsdk/um/uq;)V

    .line 1892
    :cond_5
    invoke-virtual {p2}, Lcom/bytedance/sdk/component/fi/ahm;->noq()Z

    move-result p2

    if-nez p2, :cond_6

    .line 1893
    invoke-virtual {p1}, Lcom/bytedance/sdk/component/fi/ahm/rz;->noq()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/bytedance/sdk/component/fi/ahm/rz;->rz()Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lcom/bytedance/sdk/openadsdk/core/ioy$8;->ahm:Ljava/util/List;

    const-string v1, "reward"

    invoke-static/range {v1 .. v6}, Lcom/bytedance/sdk/openadsdk/dg/kgy/ct;->kgy(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    :cond_6
    :goto_2
    return-void

    .line 1898
    :cond_7
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/utils/ahm;->kgy()Z

    move-result p2

    if-nez p2, :cond_8

    .line 1899
    new-instance p2, Lcom/bytedance/sdk/openadsdk/core/ioy$8$3;

    invoke-direct {p2, p0}, Lcom/bytedance/sdk/openadsdk/core/ioy$8$3;-><init>(Lcom/bytedance/sdk/openadsdk/core/ioy$8;)V

    invoke-static {p2}, Lcom/bytedance/sdk/openadsdk/um/rz;->rz(Lcom/bytedance/sdk/openadsdk/um/uq;)V

    .line 1908
    :cond_8
    invoke-virtual {p1}, Lcom/bytedance/sdk/component/fi/ahm/rz;->noq()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/bytedance/sdk/component/fi/ahm/rz;->rz()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/bytedance/sdk/openadsdk/core/ioy$8;->ahm:Ljava/util/List;

    const-string v0, "reward"

    const/4 v2, -0x1

    const-string v3, "response is null"

    invoke-static/range {v0 .. v5}, Lcom/bytedance/sdk/openadsdk/dg/kgy/ct;->kgy(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    .line 1909
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/ioy$8;->rz:Lcom/bytedance/sdk/openadsdk/core/ioy;

    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/ioy$8;->kgy:Lcom/bytedance/sdk/openadsdk/core/ay$ahm;

    invoke-static {p1, p2}, Lcom/bytedance/sdk/openadsdk/core/ioy;->kgy(Lcom/bytedance/sdk/openadsdk/core/ioy;Lcom/bytedance/sdk/openadsdk/core/ay$ahm;)V

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/component/fi/ahm/rz;Ljava/io/IOException;)V
    .locals 6

    if-eqz p2, :cond_0

    .line 1918
    invoke-virtual {p2}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    .line 1917
    :cond_0
    const-string p2, ""

    :goto_0
    move-object v3, p2

    .line 1921
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/ioy$8;->kgy:Lcom/bytedance/sdk/openadsdk/core/ay$ahm;

    const/4 v0, -0x2

    invoke-interface {p2, v0, v3}, Lcom/bytedance/sdk/openadsdk/core/ay$ahm;->kgy(ILjava/lang/String;)V

    if-eqz p1, :cond_1

    .line 1923
    invoke-virtual {p1}, Lcom/bytedance/sdk/component/fi/ahm/rz;->noq()Ljava/lang/String;

    move-result-object v1

    .line 1924
    invoke-static {v1}, Lcom/bytedance/sdk/openadsdk/utils/ioy;->kgy(Ljava/lang/String;)V

    .line 1926
    invoke-virtual {p1}, Lcom/bytedance/sdk/component/fi/ahm/rz;->rz()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/bytedance/sdk/openadsdk/core/ioy$8;->ahm:Ljava/util/List;

    const-string v0, "reward"

    const/4 v2, -0x1

    invoke-static/range {v0 .. v5}, Lcom/bytedance/sdk/openadsdk/dg/kgy/ct;->kgy(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    .line 1928
    :cond_1
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/utils/ahm;->kgy()Z

    move-result p1

    if-nez p1, :cond_2

    .line 1929
    new-instance p1, Lcom/bytedance/sdk/openadsdk/core/ioy$8$4;

    invoke-direct {p1, p0}, Lcom/bytedance/sdk/openadsdk/core/ioy$8$4;-><init>(Lcom/bytedance/sdk/openadsdk/core/ioy$8;)V

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/um/rz;->rz(Lcom/bytedance/sdk/openadsdk/um/uq;)V

    :cond_2
    return-void
.end method
