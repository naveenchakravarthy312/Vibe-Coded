.class Lcom/bytedance/sdk/openadsdk/uq/twf$1;
.super Lcom/bytedance/sdk/openadsdk/dg/ahm/kgy;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/uq/twf;->kgy(Ljava/lang/String;Lorg/json/JSONObject;J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Lorg/json/JSONObject;

.field final synthetic ct:Lcom/bytedance/sdk/openadsdk/uq/twf;

.field final synthetic kgy:J

.field final synthetic rz:Ljava/lang/String;

.field final synthetic uq:I


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/uq/twf;JLorg/json/JSONObject;Ljava/lang/String;I)V
    .locals 0

    .line 738
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/uq/twf$1;->ct:Lcom/bytedance/sdk/openadsdk/uq/twf;

    iput-wide p2, p0, Lcom/bytedance/sdk/openadsdk/uq/twf$1;->kgy:J

    iput-object p4, p0, Lcom/bytedance/sdk/openadsdk/uq/twf$1;->ahm:Lorg/json/JSONObject;

    iput-object p5, p0, Lcom/bytedance/sdk/openadsdk/uq/twf$1;->rz:Ljava/lang/String;

    iput p6, p0, Lcom/bytedance/sdk/openadsdk/uq/twf$1;->uq:I

    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/dg/ahm/kgy;-><init>()V

    return-void
.end method


# virtual methods
.method public ahm()Lorg/json/JSONObject;
    .locals 3

    .line 741
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/uq/twf$1;->ct:Lcom/bytedance/sdk/openadsdk/uq/twf;

    iget-wide v1, p0, Lcom/bytedance/sdk/openadsdk/uq/twf$1;->kgy:J

    invoke-static {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/uq/twf;->kgy(Lcom/bytedance/sdk/openadsdk/uq/twf;J)Lorg/json/JSONObject;

    move-result-object v0

    return-object v0
.end method

.method public kgy()Lorg/json/JSONObject;
    .locals 2

    .line 751
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/uq/twf$1;->ct:Lcom/bytedance/sdk/openadsdk/uq/twf;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/uq/twf$1;->rz:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/uq/twf;->kgy(Lcom/bytedance/sdk/openadsdk/uq/twf;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    return-object v0
.end method

.method public rz()Lorg/json/JSONObject;
    .locals 4

    .line 746
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/uq/twf$1;->ct:Lcom/bytedance/sdk/openadsdk/uq/twf;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/uq/twf$1;->ahm:Lorg/json/JSONObject;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/uq/twf$1;->rz:Ljava/lang/String;

    iget v3, p0, Lcom/bytedance/sdk/openadsdk/uq/twf$1;->uq:I

    invoke-static {v0, v1, v2, v3}, Lcom/bytedance/sdk/openadsdk/uq/twf;->kgy(Lcom/bytedance/sdk/openadsdk/uq/twf;Lorg/json/JSONObject;Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    return-object v0
.end method
