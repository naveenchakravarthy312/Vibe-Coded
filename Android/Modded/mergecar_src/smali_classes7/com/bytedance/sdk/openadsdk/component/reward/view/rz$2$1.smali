.class Lcom/bytedance/sdk/openadsdk/component/reward/view/rz$2$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/component/reward/view/rz$2;->kgy(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Lcom/bytedance/sdk/openadsdk/component/reward/view/rz$2;

.field final synthetic kgy:I


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/component/reward/view/rz$2;I)V
    .locals 0

    .line 87
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz$2$1;->ahm:Lcom/bytedance/sdk/openadsdk/component/reward/view/rz$2;

    iput p2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz$2$1;->kgy:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 90
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz$2$1;->ahm:Lcom/bytedance/sdk/openadsdk/component/reward/view/rz$2;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz$2;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->uf:Lcom/bytedance/sdk/component/adexpress/ahm/uq;

    instance-of v0, v0, Lcom/bytedance/sdk/openadsdk/core/at/noq/noq;

    if-eqz v0, :cond_1

    .line 91
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz$2$1;->kgy:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 92
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz$2$1;->ahm:Lcom/bytedance/sdk/openadsdk/component/reward/view/rz$2;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz$2;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->uf:Lcom/bytedance/sdk/component/adexpress/ahm/uq;

    check-cast v0, Lcom/bytedance/sdk/openadsdk/core/at/noq/noq;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/at/noq/noq;->gf()V

    return-void

    :cond_0
    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 94
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz$2$1;->ahm:Lcom/bytedance/sdk/openadsdk/component/reward/view/rz$2;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz$2;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->uf:Lcom/bytedance/sdk/component/adexpress/ahm/uq;

    check-cast v0, Lcom/bytedance/sdk/openadsdk/core/at/noq/noq;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/at/noq/noq;->ra()V

    :cond_1
    return-void
.end method
