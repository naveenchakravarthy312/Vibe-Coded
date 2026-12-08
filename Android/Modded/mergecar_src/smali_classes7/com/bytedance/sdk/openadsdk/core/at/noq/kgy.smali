.class public Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy;
.super Lcom/bytedance/sdk/component/adexpress/ahm/twf;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy$kgy;
    }
.end annotation


# instance fields
.field private ahm:Lcom/bytedance/adsdk/ugeno/core/um;

.field private ct:Z

.field private kgy:Lorg/json/JSONObject;

.field private rz:F

.field private uq:F


# direct methods
.method public constructor <init>(Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy$kgy;)V
    .locals 1

    .line 20
    invoke-direct {p0, p1}, Lcom/bytedance/sdk/component/adexpress/ahm/twf;-><init>(Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;)V

    .line 21
    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy$kgy;->kgy(Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy$kgy;)Lorg/json/JSONObject;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy;->kgy:Lorg/json/JSONObject;

    .line 22
    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy$kgy;->ahm(Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy$kgy;)Lcom/bytedance/adsdk/ugeno/core/um;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy;->ahm:Lcom/bytedance/adsdk/ugeno/core/um;

    .line 23
    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy$kgy;->rz(Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy$kgy;)F

    move-result v0

    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy;->rz:F

    .line 24
    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy$kgy;->uq(Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy$kgy;)F

    move-result v0

    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy;->uq:F

    .line 25
    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy$kgy;->ct(Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy$kgy;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy;->ct:Z

    return-void
.end method


# virtual methods
.method public bmz()F
    .locals 1

    .line 33
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy;->uq:F

    return v0
.end method

.method public ikw()Lorg/json/JSONObject;
    .locals 1

    .line 37
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy;->kgy:Lorg/json/JSONObject;

    return-object v0
.end method

.method public muf()Z
    .locals 1

    .line 45
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy;->ct:Z

    return v0
.end method

.method public uxe()Lcom/bytedance/adsdk/ugeno/core/um;
    .locals 1

    .line 41
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy;->ahm:Lcom/bytedance/adsdk/ugeno/core/um;

    return-object v0
.end method

.method public vg()F
    .locals 1

    .line 29
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy;->rz:F

    return v0
.end method
