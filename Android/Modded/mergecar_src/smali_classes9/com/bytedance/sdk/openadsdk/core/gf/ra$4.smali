.class final Lcom/bytedance/sdk/openadsdk/core/gf/ra$4;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/component/ra/kgy/ahm;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/core/gf/ra;->kgy()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 307
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public kgy(Lcom/bytedance/sdk/component/ra/ahm/kgy;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;J)V
    .locals 2

    move-object v0, p1

    .line 316
    new-instance p1, Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-direct {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;-><init>()V

    .line 317
    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ra/ahm/kgy;->ahm()I

    move-result v1

    invoke-virtual {p1, v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->vg(I)V

    .line 318
    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ra/ahm/kgy;->rz()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ft(Ljava/lang/String;)V

    .line 319
    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ra/ahm/kgy;->uq()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->lqi(Ljava/lang/String;)V

    .line 320
    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ra/ahm/kgy;->ct()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->fpz(Ljava/lang/String;)V

    .line 321
    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ra/ahm/kgy;->kgy()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->sx(I)V

    .line 322
    invoke-static/range {p1 .. p6}, Lcom/bytedance/sdk/openadsdk/uq/rz;->ahm(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;J)V

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/component/ra/ahm/kgy;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    .locals 6

    if-eqz p1, :cond_0

    .line 333
    new-instance v2, Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-direct {v2}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;-><init>()V

    .line 334
    invoke-virtual {p1}, Lcom/bytedance/sdk/component/ra/ahm/kgy;->ahm()I

    move-result v0

    invoke-virtual {v2, v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->vg(I)V

    .line 335
    invoke-virtual {p1}, Lcom/bytedance/sdk/component/ra/ahm/kgy;->rz()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ft(Ljava/lang/String;)V

    .line 336
    invoke-virtual {p1}, Lcom/bytedance/sdk/component/ra/ahm/kgy;->uq()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->lqi(Ljava/lang/String;)V

    .line 337
    invoke-virtual {p1}, Lcom/bytedance/sdk/component/ra/ahm/kgy;->ct()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->fpz(Ljava/lang/String;)V

    .line 338
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    new-instance v5, Lcom/bytedance/sdk/openadsdk/core/gf/ra$4$1;

    invoke-direct {v5, p0, p3, p5, p4}, Lcom/bytedance/sdk/openadsdk/core/gf/ra$4$1;-><init>(Lcom/bytedance/sdk/openadsdk/core/gf/ra$4;Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    move-object v3, p2

    move-object v4, p3

    invoke-static/range {v0 .. v5}, Lcom/bytedance/sdk/openadsdk/uq/rz;->kgy(JLcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/dg/ahm/ahm;)V

    :cond_0
    return-void
.end method

.method public kgy(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 1

    .line 310
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/utils/ahm;->fi()Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    move-result-object v0

    .line 311
    invoke-static {v0, p1, p2, p3}, Lcom/bytedance/sdk/openadsdk/uq/rz;->rz(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method
