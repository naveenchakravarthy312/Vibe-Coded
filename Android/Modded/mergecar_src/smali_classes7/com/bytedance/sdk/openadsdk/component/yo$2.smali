.class Lcom/bytedance/sdk/openadsdk/component/yo$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/component/yo;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/kgy;Lcom/bytedance/sdk/openadsdk/core/model/rz;Lcom/bytedance/sdk/openadsdk/AdSlot;Lcom/bytedance/sdk/openadsdk/utils/mca;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Lcom/bytedance/sdk/openadsdk/core/model/kgy;

.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

.field final synthetic rz:Lcom/bytedance/sdk/openadsdk/component/yo;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/component/yo;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/core/model/kgy;)V
    .locals 0

    .line 226
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/yo$2;->rz:Lcom/bytedance/sdk/openadsdk/component/yo;

    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/component/yo$2;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iput-object p3, p0, Lcom/bytedance/sdk/openadsdk/component/yo$2;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/kgy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 229
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/yo$2;->rz:Lcom/bytedance/sdk/openadsdk/component/yo;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/component/yo;->kgy(Lcom/bytedance/sdk/openadsdk/component/yo;)Lcom/bytedance/sdk/openadsdk/core/model/bmz;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/model/bmz;->kgy(I)V

    .line 230
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/yo$2;->rz:Lcom/bytedance/sdk/openadsdk/component/yo;

    new-instance v1, Lcom/bytedance/sdk/openadsdk/component/ct/rz;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/yo$2;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/component/yo$2;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/kgy;

    const/4 v4, 0x1

    const/16 v5, 0x64

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/bytedance/sdk/openadsdk/component/ct/rz;-><init>(IILcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/core/model/kgy;)V

    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/component/yo;->kgy(Lcom/bytedance/sdk/openadsdk/component/yo;Lcom/bytedance/sdk/openadsdk/component/ct/rz;)V

    return-void
.end method
