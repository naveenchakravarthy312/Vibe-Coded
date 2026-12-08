.class Lcom/bytedance/sdk/openadsdk/activity/single/fi$7;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/openadsdk/core/widget/fpp$kgy;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/activity/single/fi;->naw()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/activity/single/fi;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/activity/single/fi;)V
    .locals 0

    .line 655
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi$7;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public ahm()V
    .locals 2

    .line 664
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi$7;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->yo:Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    if-eqz v0, :cond_0

    .line 665
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi$7;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->yo:Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->uf()V

    .line 667
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi$7;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->uq(I)V

    return-void
.end method

.method public ct()V
    .locals 2

    .line 686
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi$7;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->uq(I)V

    return-void
.end method

.method public kgy()V
    .locals 2

    .line 658
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi$7;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->lqi()Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->rz(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;)V

    return-void
.end method

.method public noq()V
    .locals 2

    .line 692
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi$7;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->uq(I)V

    return-void
.end method

.method public rz()V
    .locals 2

    .line 673
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi$7;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->yo:Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    if-eqz v0, :cond_0

    .line 674
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi$7;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->yo:Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->vg()V

    .line 676
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi$7;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->uq(I)V

    return-void
.end method

.method public uq()I
    .locals 1

    .line 681
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi$7;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->yo:Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi$7;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->yo:Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->bmz()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
