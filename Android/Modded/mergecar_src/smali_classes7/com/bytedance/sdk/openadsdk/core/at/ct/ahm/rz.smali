.class public Lcom/bytedance/sdk/openadsdk/core/at/ct/ahm/rz;
.super Lcom/bytedance/adsdk/ugeno/ct/uq/rz;
.source "SourceFile"


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 11
    invoke-direct {p0, p1}, Lcom/bytedance/adsdk/ugeno/ct/uq/rz;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public varargs kgy([Ljava/lang/Object;)Z
    .locals 4

    .line 16
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/ct/ahm/rz;->kgy:Lcom/bytedance/adsdk/ugeno/ct/at;

    if-eqz p1, :cond_0

    .line 17
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/ct/ahm/rz;->kgy:Lcom/bytedance/adsdk/ugeno/ct/at;

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/ct/ahm/rz;->ahm:Lcom/bytedance/adsdk/ugeno/ahm/rz;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/at/ct/ahm/rz;->noq:Ljava/lang/String;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/at/ct/ahm/rz;->rz:Lcom/bytedance/adsdk/ugeno/ct/yo;

    invoke-virtual {v2}, Lcom/bytedance/adsdk/ugeno/ct/yo;->ahm()Ljava/util/List;

    move-result-object v2

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/at/ct/ahm/rz;->rz:Lcom/bytedance/adsdk/ugeno/ct/yo;

    invoke-interface {p1, v0, v1, v2, v3}, Lcom/bytedance/adsdk/ugeno/ct/at;->kgy(Lcom/bytedance/adsdk/ugeno/ahm/rz;Ljava/lang/String;Ljava/util/List;Lcom/bytedance/adsdk/ugeno/ct/yo;)V

    :cond_0
    const/4 p1, 0x0

    return p1
.end method
