.class public Lcom/bytedance/sdk/openadsdk/core/model/fpz$kgy;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/sdk/openadsdk/core/model/fpz;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "kgy"
.end annotation


# instance fields
.field private ahm:I

.field private ct:I

.field private kgy:I

.field private rz:I

.field private uq:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 238
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static kgy(Lorg/json/JSONObject;)Lcom/bytedance/sdk/openadsdk/core/model/fpz$kgy;
    .locals 3

    .line 246
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/model/fpz$kgy;

    invoke-direct {v0}, Lcom/bytedance/sdk/openadsdk/core/model/fpz$kgy;-><init>()V

    if-nez p0, :cond_0

    return-object v0

    .line 250
    :cond_0
    const-string v1, "padding_left"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v0, Lcom/bytedance/sdk/openadsdk/core/model/fpz$kgy;->kgy:I

    .line 251
    const-string v1, "padding_right"

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v0, Lcom/bytedance/sdk/openadsdk/core/model/fpz$kgy;->ahm:I

    .line 252
    const-string v1, "padding_top"

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v0, Lcom/bytedance/sdk/openadsdk/core/model/fpz$kgy;->rz:I

    .line 253
    const-string v1, "padding_bottom"

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v0, Lcom/bytedance/sdk/openadsdk/core/model/fpz$kgy;->uq:I

    .line 254
    const-string v1, "card_spacing"

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    invoke-static {v2, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    iput p0, v0, Lcom/bytedance/sdk/openadsdk/core/model/fpz$kgy;->ct:I

    return-object v0
.end method


# virtual methods
.method public ahm()I
    .locals 1

    .line 263
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/fpz$kgy;->rz:I

    return v0
.end method

.method public ct()I
    .locals 1

    .line 275
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/fpz$kgy;->ct:I

    return v0
.end method

.method public kgy()I
    .locals 1

    .line 259
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/fpz$kgy;->uq:I

    return v0
.end method

.method public rz()I
    .locals 1

    .line 267
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/fpz$kgy;->kgy:I

    return v0
.end method

.method public uq()I
    .locals 1

    .line 271
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/fpz$kgy;->ahm:I

    return v0
.end method
