.class public final Lcom/bytedance/adsdk/ugeno/ahm/ahm/ahm$uq;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/adsdk/ugeno/ahm/ahm/ahm;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "uq"
.end annotation


# instance fields
.field public final ahm:F

.field public final at:Lcom/bytedance/adsdk/ugeno/ahm/ahm/ahm$kgy;

.field public final ct:F

.field public final fi:F

.field public final gf:F

.field public final kgy:Ljava/lang/String;

.field public final noq:F

.field public final nu:F

.field public final ra:F

.field public final rz:F

.field public final uq:F

.field public final yo:F


# direct methods
.method private constructor <init>(Ljava/lang/String;FFFFFFFFFFLcom/bytedance/adsdk/ugeno/ahm/ahm/ahm$kgy;)V
    .locals 0

    .line 246
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 247
    iput-object p1, p0, Lcom/bytedance/adsdk/ugeno/ahm/ahm/ahm$uq;->kgy:Ljava/lang/String;

    .line 248
    iput p2, p0, Lcom/bytedance/adsdk/ugeno/ahm/ahm/ahm$uq;->ahm:F

    .line 249
    iput p3, p0, Lcom/bytedance/adsdk/ugeno/ahm/ahm/ahm$uq;->rz:F

    .line 250
    iput p4, p0, Lcom/bytedance/adsdk/ugeno/ahm/ahm/ahm$uq;->uq:F

    .line 251
    iput p5, p0, Lcom/bytedance/adsdk/ugeno/ahm/ahm/ahm$uq;->ct:F

    .line 252
    iput p6, p0, Lcom/bytedance/adsdk/ugeno/ahm/ahm/ahm$uq;->noq:F

    .line 253
    iput p7, p0, Lcom/bytedance/adsdk/ugeno/ahm/ahm/ahm$uq;->yo:F

    .line 254
    iput p8, p0, Lcom/bytedance/adsdk/ugeno/ahm/ahm/ahm$uq;->fi:F

    .line 255
    iput p9, p0, Lcom/bytedance/adsdk/ugeno/ahm/ahm/ahm$uq;->gf:F

    .line 256
    iput p10, p0, Lcom/bytedance/adsdk/ugeno/ahm/ahm/ahm$uq;->ra:F

    .line 257
    iput p11, p0, Lcom/bytedance/adsdk/ugeno/ahm/ahm/ahm$uq;->nu:F

    .line 258
    iput-object p12, p0, Lcom/bytedance/adsdk/ugeno/ahm/ahm/ahm$uq;->at:Lcom/bytedance/adsdk/ugeno/ahm/ahm/ahm$kgy;

    return-void
.end method

.method static kgy(Landroid/content/Context;Lorg/json/JSONObject;)Lcom/bytedance/adsdk/ugeno/ahm/ahm/ahm$uq;
    .locals 16

    move-object/from16 v0, p1

    .line 262
    const-string v1, "name"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 263
    const-string v1, "birthRate"

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v5

    double-to-float v5, v5

    .line 264
    const-string v1, "lifetime"

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v6

    double-to-float v6, v6

    .line 265
    const-string v1, "lifetimeRange"

    const-wide/16 v7, 0x0

    invoke-virtual {v0, v1, v7, v8}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v9

    double-to-float v1, v9

    .line 266
    const-string v9, "scale"

    invoke-virtual {v0, v9, v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v2

    double-to-float v2, v2

    .line 267
    const-string v3, "scaleRange"

    invoke-virtual {v0, v3, v7, v8}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v9

    double-to-float v9, v9

    .line 268
    const-string v3, "velocity"

    invoke-virtual {v0, v3, v7, v8}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v10

    double-to-float v10, v10

    .line 269
    const-string v3, "velocityRange"

    invoke-virtual {v0, v3, v7, v8}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v11

    double-to-float v11, v11

    .line 270
    const-string v3, "emissionRange"

    invoke-virtual {v0, v3, v7, v8}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v12

    double-to-float v12, v12

    .line 271
    const-string v3, "alphaRange"

    invoke-virtual {v0, v3, v7, v8}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v13

    double-to-float v13, v13

    .line 272
    const-string v3, "alphaSpeed"

    invoke-virtual {v0, v3, v7, v8}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v7

    double-to-float v14, v7

    .line 273
    const-string v3, "content"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    move-object/from16 v3, p0

    invoke-static {v3, v0}, Lcom/bytedance/adsdk/ugeno/ahm/ahm/ahm$kgy;->kgy(Landroid/content/Context;Lorg/json/JSONObject;)Lcom/bytedance/adsdk/ugeno/ahm/ahm/ahm$kgy;

    move-result-object v15

    .line 274
    new-instance v3, Lcom/bytedance/adsdk/ugeno/ahm/ahm/ahm$uq;

    move v7, v1

    move v8, v2

    invoke-direct/range {v3 .. v15}, Lcom/bytedance/adsdk/ugeno/ahm/ahm/ahm$uq;-><init>(Ljava/lang/String;FFFFFFFFFFLcom/bytedance/adsdk/ugeno/ahm/ahm/ahm$kgy;)V

    return-object v3
.end method
