.class Lcom/bytedance/sdk/openadsdk/activity/single/yo$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/openadsdk/component/reward/top/ahm;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/activity/single/yo;->b_()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Lcom/bytedance/sdk/openadsdk/activity/single/yo;

.field final synthetic kgy:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/activity/single/yo;Landroid/view/View;)V
    .locals 0

    .line 139
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/yo$2;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/yo;

    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/yo$2;->kgy:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public ahm(Landroid/view/View;)V
    .locals 0

    .line 157
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/yo$2;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/yo;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/activity/single/yo;->f_()V

    return-void
.end method

.method public kgy(Landroid/view/View;)V
    .locals 3

    .line 147
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/yo$2;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/yo;

    iget-object v0, p1, Lcom/bytedance/sdk/openadsdk/activity/single/yo;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->rz(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {p1, v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/activity/single/yo;->kgy(Lcom/bytedance/sdk/openadsdk/activity/single/yo;ZZLjava/lang/Runnable;)Z

    return-void
.end method

.method public kgy(Landroid/view/View;Ljava/lang/String;)V
    .locals 0

    .line 152
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/yo$2;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/yo;

    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/openadsdk/activity/single/yo;->kgy(Ljava/lang/String;)V

    return-void
.end method

.method public rz(Landroid/view/View;)V
    .locals 0

    .line 162
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/yo$2;->kgy:Landroid/view/View;

    if-eqz p1, :cond_0

    .line 163
    invoke-virtual {p1}, Landroid/view/View;->performClick()Z

    :cond_0
    return-void
.end method

.method public uq(Landroid/view/View;)V
    .locals 1

    .line 169
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/yo$2;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/yo;

    iget-object v0, p1, Lcom/bytedance/sdk/openadsdk/activity/single/yo;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/activity/single/yo;->ahm(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;)V

    return-void
.end method
