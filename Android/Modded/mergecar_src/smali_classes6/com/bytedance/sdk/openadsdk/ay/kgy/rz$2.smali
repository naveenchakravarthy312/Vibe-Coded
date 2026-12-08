.class Lcom/bytedance/sdk/openadsdk/ay/kgy/rz$2;
.super Lcom/bytedance/sdk/component/gf/ahm/rz;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/ay/kgy/rz;->rz()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/ay/kgy/rz;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/ay/kgy/rz;Ljava/lang/String;)V
    .locals 0

    .line 123
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/ay/kgy/rz$2;->kgy:Lcom/bytedance/sdk/openadsdk/ay/kgy/rz;

    invoke-direct {p0, p2}, Lcom/bytedance/sdk/component/gf/ahm/rz;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 127
    const-string v0, "model"

    const-string v1, ""

    const-string v2, "pag_plb_config"

    invoke-static {v2, v0, v1}, Lcom/bytedance/sdk/openadsdk/fpp/uq/kgy;->ahm(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 128
    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/ay/ahm/kgy;->ahm(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/ay/ahm/kgy;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 130
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/ay/kgy/rz$2;->kgy:Lcom/bytedance/sdk/openadsdk/ay/kgy/rz;

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static {v1, v0, v2, v3}, Lcom/bytedance/sdk/openadsdk/ay/kgy/rz;->kgy(Lcom/bytedance/sdk/openadsdk/ay/kgy/rz;Lcom/bytedance/sdk/openadsdk/ay/ahm/kgy;Lcom/bytedance/sdk/openadsdk/ay/ahm/kgy;I)V

    :cond_0
    return-void
.end method
