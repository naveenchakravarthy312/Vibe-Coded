.class Lcom/bytedance/sdk/openadsdk/component/reward/kgy$uq$1;
.super Lcom/bykv/vk/openvk/kgy/kgy/kgy/ct/ahm;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/component/reward/kgy$uq;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/component/reward/kgy$uq;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/component/reward/kgy$uq;)V
    .locals 0

    .line 536
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy$uq$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/kgy$uq;

    invoke-direct {p0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/ct/ahm;-><init>()V

    return-void
.end method


# virtual methods
.method public kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;I)V
    .locals 1

    .line 540
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy$uq$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/kgy$uq;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy$uq;->uq:Lcom/bytedance/sdk/openadsdk/component/reward/kgy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy;->kgy()Lcom/bytedance/sdk/openadsdk/component/reward/vs;

    move-result-object p1

    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy$uq$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/kgy$uq;

    iget-object p2, p2, Lcom/bytedance/sdk/openadsdk/component/reward/kgy$uq;->ahm:Lcom/bytedance/sdk/openadsdk/AdSlot;

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy$uq$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/kgy$uq;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy$uq;->rz:Lcom/bytedance/sdk/openadsdk/core/model/kgy;

    invoke-virtual {p1, p2, v0}, Lcom/bytedance/sdk/openadsdk/component/reward/vs;->kgy(Lcom/bytedance/sdk/openadsdk/AdSlot;Lcom/bytedance/sdk/openadsdk/core/model/kgy;)V

    return-void
.end method

.method public kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;ILjava/lang/String;)V
    .locals 0

    return-void
.end method
