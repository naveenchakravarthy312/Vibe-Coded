.class public Lcom/bytedance/sdk/openadsdk/core/model/ft;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public ahm:I

.field public at:Ljava/lang/String;

.field public ct:Lorg/json/JSONArray;

.field public fi:Lorg/json/JSONObject;

.field public gf:I

.field public final kgy:Ljava/lang/String;

.field public noq:Z

.field public nu:Lcom/bytedance/sdk/openadsdk/core/model/bmz;

.field public final ra:Lcom/bytedance/sdk/openadsdk/utils/mca;

.field public rz:I

.field public twf:Lcom/bytedance/sdk/openadsdk/core/sx;

.field public uq:I

.field public yo:Lorg/json/JSONObject;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/utils/ftg;->ct()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/ft;->kgy:Ljava/lang/String;

    const/4 v0, -0x1

    .line 21
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/ft;->ahm:I

    .line 22
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/ft;->rz:I

    .line 23
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/ft;->uq:I

    const/4 v0, 0x0

    .line 24
    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/ft;->ct:Lorg/json/JSONArray;

    .line 27
    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/ft;->yo:Lorg/json/JSONObject;

    .line 29
    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/ft;->fi:Lorg/json/JSONObject;

    const/4 v0, 0x1

    .line 30
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/ft;->gf:I

    .line 32
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/utils/mca;->ahm()Lcom/bytedance/sdk/openadsdk/utils/mca;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/ft;->ra:Lcom/bytedance/sdk/openadsdk/utils/mca;

    return-void
.end method
