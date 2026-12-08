.class Lcom/bytedance/sdk/openadsdk/ct/kgy$4$1;
.super Lcom/bytedance/sdk/component/gf/ahm/rz;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/ct/kgy$4;->kgy(Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/api/reward/PAGRewardedRequest;Lcom/bytedance/sdk/openadsdk/api/reward/PAGRewardedAdLoadListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Lcom/bytedance/sdk/openadsdk/AdSlot;

.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/kgy/ct/ahm;

.field final synthetic rz:Lcom/bytedance/sdk/openadsdk/ct/kgy$4;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/ct/kgy$4;Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/kgy/ct/ahm;Lcom/bytedance/sdk/openadsdk/AdSlot;)V
    .locals 0

    .line 238
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/ct/kgy$4$1;->rz:Lcom/bytedance/sdk/openadsdk/ct/kgy$4;

    iput-object p3, p0, Lcom/bytedance/sdk/openadsdk/ct/kgy$4$1;->kgy:Lcom/bytedance/sdk/openadsdk/kgy/ct/ahm;

    iput-object p4, p0, Lcom/bytedance/sdk/openadsdk/ct/kgy$4$1;->ahm:Lcom/bytedance/sdk/openadsdk/AdSlot;

    invoke-direct {p0, p2}, Lcom/bytedance/sdk/component/gf/ahm/rz;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 242
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->uq()Lcom/bytedance/sdk/openadsdk/core/settings/nu;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->vs()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/bytedance/sdk/openadsdk/utils/ftg;->wy()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 243
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/ct/kgy$4$1;->kgy:Lcom/bytedance/sdk/openadsdk/kgy/ct/ahm;

    const/16 v1, -0x12

    const-string v2, "Blind mode does not allow requesting ads"

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/kgy/ct/ahm;->onError(ILjava/lang/String;)V

    return-void

    .line 248
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/ct/kgy$4$1;->kgy:Lcom/bytedance/sdk/openadsdk/kgy/ct/ahm;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/kgy/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/api/PAGLoadListener;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 251
    :cond_1
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/ct/kgy$4$1;->ahm:Lcom/bytedance/sdk/openadsdk/AdSlot;

    if-nez v0, :cond_2

    .line 252
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/ct/kgy$4$1;->kgy:Lcom/bytedance/sdk/openadsdk/kgy/ct/ahm;

    const/4 v1, -0x4

    const-string v2, "adslot is null"

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/kgy/ct/ahm;->onError(ILjava/lang/String;)V

    return-void

    :cond_2
    const/4 v1, 0x7

    .line 257
    :try_start_0
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/AdSlot;->setDurationSlotType(I)V

    .line 258
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/utils/ahm;->rz()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 260
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->kgy()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/um;->kgy(Landroid/content/Context;)Lcom/bytedance/sdk/openadsdk/component/reward/um;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/ct/kgy$4$1;->ahm:Lcom/bytedance/sdk/openadsdk/AdSlot;

    new-instance v2, Lcom/bytedance/sdk/openadsdk/component/reward/gf;

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/ct/kgy$4$1;->kgy:Lcom/bytedance/sdk/openadsdk/kgy/ct/ahm;

    invoke-direct {v2, v3}, Lcom/bytedance/sdk/openadsdk/component/reward/gf;-><init>(Lcom/bytedance/sdk/openadsdk/api/reward/PAGRewardedAdLoadListener;)V

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/component/reward/um;->kgy(Lcom/bytedance/sdk/openadsdk/AdSlot;Ljava/lang/Object;)V

    return-void

    .line 263
    :cond_3
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->kgy()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/xh;->kgy(Landroid/content/Context;)Lcom/bytedance/sdk/openadsdk/component/reward/xh;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/ct/kgy$4$1;->ahm:Lcom/bytedance/sdk/openadsdk/AdSlot;

    new-instance v2, Lcom/bytedance/sdk/openadsdk/component/reward/gf;

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/ct/kgy$4$1;->kgy:Lcom/bytedance/sdk/openadsdk/kgy/ct/ahm;

    invoke-direct {v2, v3}, Lcom/bytedance/sdk/openadsdk/component/reward/gf;-><init>(Lcom/bytedance/sdk/openadsdk/api/reward/PAGRewardedAdLoadListener;)V

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/component/reward/xh;->kgy(Lcom/bytedance/sdk/openadsdk/AdSlot;Lcom/bytedance/sdk/openadsdk/api/reward/PAGRewardedAdLoadListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 265
    const-string v1, "Sfsj"

    const/16 v2, 0x109

    const-string v3, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE4oQozxU/DQ="

    const-string v4, "esoDswK/fciSU5MJyEA="

    invoke-static {v0, v3, v4, v1, v2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method
