.class Lcom/bytedance/sdk/openadsdk/component/reward/fpp;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/openadsdk/TTClientBidding;


# instance fields
.field private final kgy:Lcom/bytedance/sdk/openadsdk/component/reward/fi;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/kgy;)V
    .locals 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    new-instance v0, Lcom/bytedance/sdk/openadsdk/component/reward/fi;

    invoke-direct {v0, p1, p2}, Lcom/bytedance/sdk/openadsdk/component/reward/fi;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/kgy;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/fpp;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/fi;

    return-void
.end method


# virtual methods
.method public ahm()V
    .locals 1

    .line 26
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/fpp;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/fi;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/fi;->kgy()V

    return-void
.end method

.method public kgy()Lcom/bytedance/sdk/openadsdk/component/reward/fi;
    .locals 1

    .line 22
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/fpp;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/fi;

    return-object v0
.end method

.method public loss(Ljava/lang/Double;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 36
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/fpp;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/fi;

    invoke-virtual {v0, p1, p2, p3}, Lcom/bytedance/sdk/openadsdk/component/reward/fi;->loss(Ljava/lang/Double;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public win(Ljava/lang/Double;)V
    .locals 1

    .line 31
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/fpp;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/fi;

    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/component/reward/fi;->win(Ljava/lang/Double;)V

    return-void
.end method
