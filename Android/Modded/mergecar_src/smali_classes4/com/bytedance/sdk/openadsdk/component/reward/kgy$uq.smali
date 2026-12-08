.class public Lcom/bytedance/sdk/openadsdk/component/reward/kgy$uq;
.super Lcom/bytedance/sdk/component/gf/ahm/rz;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/sdk/openadsdk/component/reward/kgy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "uq"
.end annotation


# instance fields
.field final ahm:Lcom/bytedance/sdk/openadsdk/AdSlot;

.field final kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

.field final rz:Lcom/bytedance/sdk/openadsdk/core/model/kgy;

.field final synthetic uq:Lcom/bytedance/sdk/openadsdk/component/reward/kgy;


# direct methods
.method public constructor <init>(Lcom/bytedance/sdk/openadsdk/component/reward/kgy;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/AdSlot;Lcom/bytedance/sdk/openadsdk/core/model/kgy;)V
    .locals 0

    .line 517
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy$uq;->uq:Lcom/bytedance/sdk/openadsdk/component/reward/kgy;

    .line 518
    const-string p1, "VideoPreloadTask"

    invoke-direct {p0, p1}, Lcom/bytedance/sdk/component/gf/ahm/rz;-><init>(Ljava/lang/String;)V

    .line 519
    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy$uq;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 520
    iput-object p3, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy$uq;->ahm:Lcom/bytedance/sdk/openadsdk/AdSlot;

    .line 521
    iput-object p4, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy$uq;->rz:Lcom/bytedance/sdk/openadsdk/core/model/kgy;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 526
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy$uq;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-nez v0, :cond_0

    goto :goto_0

    .line 529
    :cond_0
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->jw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 531
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy$uq;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->noq(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Lcom/bytedance/sdk/openadsdk/core/kus/kgy/ahm;

    move-result-object v0

    .line 533
    const-string v1, "material_meta"

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy$uq;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0, v1, v2}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->kgy(Ljava/lang/String;Ljava/lang/Object;)V

    .line 534
    const-string v1, "ad_slot"

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy$uq;->ahm:Lcom/bytedance/sdk/openadsdk/AdSlot;

    invoke-virtual {v0, v1, v2}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->kgy(Ljava/lang/String;Ljava/lang/Object;)V

    .line 536
    new-instance v1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy$uq$1;

    invoke-direct {v1, p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy$uq$1;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/kgy$uq;)V

    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/kus/ct/kgy;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;Lcom/bykv/vk/openvk/kgy/kgy/kgy/ct/kgy$kgy;)V

    :cond_1
    :goto_0
    return-void
.end method
