.class Lcom/bytedance/sdk/openadsdk/core/gf/nu$2;
.super Lcom/bytedance/sdk/component/gf/ahm/rz;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/core/gf/nu;->noq()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/core/gf/nu;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/core/gf/nu;Ljava/lang/String;)V
    .locals 0

    .line 178
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/nu$2;->kgy:Lcom/bytedance/sdk/openadsdk/core/gf/nu;

    invoke-direct {p0, p2}, Lcom/bytedance/sdk/component/gf/ahm/rz;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 181
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/nu$2;->kgy:Lcom/bytedance/sdk/openadsdk/core/gf/nu;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/nu;->kgy(Lcom/bytedance/sdk/openadsdk/core/gf/nu;)Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/nu$2;->kgy:Lcom/bytedance/sdk/openadsdk/core/gf/nu;

    .line 182
    invoke-static {v1}, Lcom/bytedance/sdk/openadsdk/core/gf/nu;->ahm(Lcom/bytedance/sdk/openadsdk/core/gf/nu;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "dynamic_backup_render"

    const/4 v3, 0x0

    .line 181
    invoke-static {v0, v1, v2, v3}, Lcom/bytedance/sdk/openadsdk/uq/rz;->ahm(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method
