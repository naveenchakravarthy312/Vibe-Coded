.class Lcom/bytedance/sdk/openadsdk/component/ahm/kgy$1;
.super Lcom/bytedance/sdk/openadsdk/core/gm;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/component/ahm/kgy;->kgy(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/AdSlot;Lcom/bytedance/sdk/openadsdk/common/yo;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Landroid/content/Context;

.field final synthetic ct:Lcom/bytedance/sdk/openadsdk/component/ahm/kgy;

.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/common/yo;

.field final synthetic rz:Lcom/bytedance/sdk/openadsdk/AdSlot;

.field final synthetic uq:Lcom/bytedance/sdk/openadsdk/utils/mca;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/component/ahm/kgy;Lcom/bytedance/sdk/openadsdk/common/yo;Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/AdSlot;Lcom/bytedance/sdk/openadsdk/utils/mca;)V
    .locals 0

    .line 60
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/ahm/kgy$1;->ct:Lcom/bytedance/sdk/openadsdk/component/ahm/kgy;

    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/component/ahm/kgy$1;->kgy:Lcom/bytedance/sdk/openadsdk/common/yo;

    iput-object p3, p0, Lcom/bytedance/sdk/openadsdk/component/ahm/kgy$1;->ahm:Landroid/content/Context;

    iput-object p4, p0, Lcom/bytedance/sdk/openadsdk/component/ahm/kgy$1;->rz:Lcom/bytedance/sdk/openadsdk/AdSlot;

    iput-object p5, p0, Lcom/bytedance/sdk/openadsdk/component/ahm/kgy$1;->uq:Lcom/bytedance/sdk/openadsdk/utils/mca;

    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/gm;-><init>()V

    return-void
.end method


# virtual methods
.method public kgy(ILjava/lang/String;)V
    .locals 1

    .line 63
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/ahm/kgy$1;->kgy:Lcom/bytedance/sdk/openadsdk/common/yo;

    invoke-interface {v0, p1, p2}, Lcom/bytedance/sdk/openadsdk/common/yo;->onError(ILjava/lang/String;)V

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/core/model/kgy;Lcom/bytedance/sdk/openadsdk/core/model/rz;)V
    .locals 7

    .line 68
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/ahm/kgy$1;->ct:Lcom/bytedance/sdk/openadsdk/component/ahm/kgy;

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/component/ahm/kgy$1;->ahm:Landroid/content/Context;

    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/component/ahm/kgy$1;->rz:Lcom/bytedance/sdk/openadsdk/AdSlot;

    iget-object v5, p0, Lcom/bytedance/sdk/openadsdk/component/ahm/kgy$1;->kgy:Lcom/bytedance/sdk/openadsdk/common/yo;

    iget-object v6, p0, Lcom/bytedance/sdk/openadsdk/component/ahm/kgy$1;->uq:Lcom/bytedance/sdk/openadsdk/utils/mca;

    move-object v1, p1

    move-object v2, p2

    invoke-static/range {v0 .. v6}, Lcom/bytedance/sdk/openadsdk/component/ahm/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/component/ahm/kgy;Lcom/bytedance/sdk/openadsdk/core/model/kgy;Lcom/bytedance/sdk/openadsdk/core/model/rz;Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/AdSlot;Lcom/bytedance/sdk/openadsdk/common/yo;Lcom/bytedance/sdk/openadsdk/utils/mca;)V

    return-void
.end method
