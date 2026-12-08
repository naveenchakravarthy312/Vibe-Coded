.class final Lcom/bytedance/sdk/openadsdk/uq/rz$20;
.super Lcom/bytedance/sdk/openadsdk/dg/ahm/kgy;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/uq/rz;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Lorg/json/JSONObject;

.field final synthetic kgy:J


# direct methods
.method constructor <init>(JLorg/json/JSONObject;)V
    .locals 0

    .line 1047
    iput-wide p1, p0, Lcom/bytedance/sdk/openadsdk/uq/rz$20;->kgy:J

    iput-object p3, p0, Lcom/bytedance/sdk/openadsdk/uq/rz$20;->ahm:Lorg/json/JSONObject;

    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/dg/ahm/kgy;-><init>()V

    return-void
.end method


# virtual methods
.method public ahm()Lorg/json/JSONObject;
    .locals 6

    .line 1050
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 1052
    :try_start_0
    const-string v1, "duration"

    iget-wide v2, p0, Lcom/bytedance/sdk/openadsdk/uq/rz$20;->kgy:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v1

    .line 1053
    const-string v2, "XOs5sBuoQ9SPRA=="

    const/16 v3, 0x41d

    const-string v4, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE4kHpSZP"

    const-string v5, "euoIgwayfeqBRNZaiQPkegw="

    invoke-static {v1, v4, v5, v2, v3}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    return-object v0
.end method

.method public rz()Lorg/json/JSONObject;
    .locals 1

    .line 1060
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/uq/rz$20;->ahm:Lorg/json/JSONObject;

    return-object v0
.end method
