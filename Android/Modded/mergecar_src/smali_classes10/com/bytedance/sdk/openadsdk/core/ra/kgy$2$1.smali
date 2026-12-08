.class Lcom/bytedance/sdk/openadsdk/core/ra/kgy$2$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/openadsdk/um/uq;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/core/ra/kgy$2;->kgy(Lcom/bytedance/sdk/component/fi/ahm/rz;Lcom/bytedance/sdk/component/fi/ahm;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/core/ra/kgy$2;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/core/ra/kgy$2;)V
    .locals 0

    .line 113
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/ra/kgy$2$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/ra/kgy$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public kgy()Lcom/bytedance/sdk/openadsdk/um/ahm/kgy;
    .locals 3

    .line 116
    new-instance v0, Lcom/bytedance/sdk/openadsdk/um/ahm/kgy;

    invoke-direct {v0}, Lcom/bytedance/sdk/openadsdk/um/ahm/kgy;-><init>()V

    .line 117
    const-string v1, "compliance_status"

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/um/ahm/kgy;->ahm(Ljava/lang/String;)V

    .line 118
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/ra/kgy$2$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/ra/kgy$2;

    iget-object v1, v1, Lcom/bytedance/sdk/openadsdk/core/ra/kgy$2;->ahm:Lcom/bytedance/sdk/openadsdk/core/ra/kgy;

    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->kgy()Landroid/content/Context;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/bytedance/sdk/openadsdk/core/ra/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/core/ra/kgy;Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/um/ahm/kgy;->yo(Ljava/lang/String;)V

    return-object v0
.end method
