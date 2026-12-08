.class Lcom/bytedance/sdk/openadsdk/component/reward/noq$rz$1;
.super Lcom/bykv/vk/openvk/kgy/kgy/kgy/ct/ahm;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/component/reward/noq$rz;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/component/reward/noq$rz;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/component/reward/noq$rz;)V
    .locals 0

    .line 470
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/noq$rz$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/noq$rz;

    invoke-direct {p0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/ct/ahm;-><init>()V

    return-void
.end method


# virtual methods
.method public kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;I)V
    .locals 1

    .line 473
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->kgy()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/ct;->kgy(Landroid/content/Context;)Lcom/bytedance/sdk/openadsdk/component/reward/ct;

    move-result-object p1

    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/noq$rz$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/noq$rz;

    iget-object p2, p2, Lcom/bytedance/sdk/openadsdk/component/reward/noq$rz;->ahm:Lcom/bytedance/sdk/openadsdk/AdSlot;

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/noq$rz$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/noq$rz;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/noq$rz;->rz:Lcom/bytedance/sdk/openadsdk/core/model/kgy;

    invoke-virtual {p1, p2, v0}, Lcom/bytedance/sdk/openadsdk/component/reward/ct;->kgy(Lcom/bytedance/sdk/openadsdk/AdSlot;Lcom/bytedance/sdk/openadsdk/core/model/kgy;)V

    return-void
.end method

.method public kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;ILjava/lang/String;)V
    .locals 0

    return-void
.end method
