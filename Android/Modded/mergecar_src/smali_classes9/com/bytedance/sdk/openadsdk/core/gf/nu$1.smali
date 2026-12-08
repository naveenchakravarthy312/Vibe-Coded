.class Lcom/bytedance/sdk/openadsdk/core/gf/nu$1;
.super Lcom/bytedance/sdk/component/gf/ahm/rz;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/core/gf/nu;->noq(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Lcom/bytedance/sdk/openadsdk/core/gf/nu;

.field final synthetic kgy:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/core/gf/nu;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 142
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/nu$1;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/nu;

    iput-object p3, p0, Lcom/bytedance/sdk/openadsdk/core/gf/nu$1;->kgy:Ljava/lang/String;

    invoke-direct {p0, p2}, Lcom/bytedance/sdk/component/gf/ahm/rz;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 145
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/nu$1;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/nu;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/nu;->kgy(Lcom/bytedance/sdk/openadsdk/core/gf/nu;)Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/nu$1;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/nu;

    .line 146
    invoke-static {v1}, Lcom/bytedance/sdk/openadsdk/core/gf/nu;->ahm(Lcom/bytedance/sdk/openadsdk/core/gf/nu;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/nu$1;->kgy:Ljava/lang/String;

    const/4 v3, 0x0

    .line 145
    invoke-static {v0, v1, v2, v3}, Lcom/bytedance/sdk/openadsdk/uq/rz;->ahm(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method
