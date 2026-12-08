.class public Lcom/bytedance/sdk/openadsdk/fpz/ahm/kgy;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final ahm:I

.field private final kgy:I

.field private final rz:F


# direct methods
.method public constructor <init>(IIF)V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/fpz/ahm/kgy;->kgy:I

    .line 16
    iput p2, p0, Lcom/bytedance/sdk/openadsdk/fpz/ahm/kgy;->ahm:I

    .line 17
    iput p3, p0, Lcom/bytedance/sdk/openadsdk/fpz/ahm/kgy;->rz:F

    return-void
.end method

.method public static kgy(Lcom/bytedance/sdk/openadsdk/fpz/ahm/kgy;)Lorg/json/JSONObject;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 21
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 22
    const-string v1, "width"

    iget v2, p0, Lcom/bytedance/sdk/openadsdk/fpz/ahm/kgy;->kgy:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 23
    const-string v1, "height"

    iget v2, p0, Lcom/bytedance/sdk/openadsdk/fpz/ahm/kgy;->ahm:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 24
    iget p0, p0, Lcom/bytedance/sdk/openadsdk/fpz/ahm/kgy;->rz:F

    float-to-double v1, p0

    const-string p0, "alpha"

    invoke-virtual {v0, p0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    return-object v0
.end method
