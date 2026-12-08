.class Lcom/bytedance/sdk/openadsdk/core/rz/ahm$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/core/rz/ahm;->ra()Landroid/view/View$OnClickListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/core/rz/ahm;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/core/rz/ahm;)V
    .locals 0

    .line 756
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ahm$2;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/ahm;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    const-string v0, "Pangle|SafeDK: Execution> Lcom/bytedance/sdk/openadsdk/core/rz/ahm$2;->onClick(Landroid/view/View;)V"

    invoke-static {v0}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;)I

    const-string v0, "com.bytedance.sdk"

    const-string v0, "com.bytedance.sdk"

    invoke-static {v0, p1}, Lcom/safedk/android/analytics/brandsafety/creatives/CreativeInfoManager;->onViewClicked(Ljava/lang/String;Landroid/view/View;)V

    invoke-virtual/range {p0 .. p1}, Lcom/bytedance/sdk/openadsdk/core/rz/ahm$2;->safedk_ahm$2_onClick_1cb1ff8caac8431c12af4c0da0b1a1b0(Landroid/view/View;)V

    return-void
.end method

.method public safedk_ahm$2_onClick_1cb1ff8caac8431c12af4c0da0b1a1b0(Landroid/view/View;)V
    .locals 2
    .param p1, "p0"    # Landroid/view/View;

    .line 759
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/utils/ahm;->ct()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->uq()Lcom/bytedance/sdk/openadsdk/core/settings/nu;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->uf()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 760
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ahm$2;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/ahm;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/rz/ahm;->ahm(Lcom/bytedance/sdk/openadsdk/core/rz/ahm;)Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ahm$2;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/ahm;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/rz/ahm;->rz(Lcom/bytedance/sdk/openadsdk/core/rz/ahm;)Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ahm$2;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/ahm;

    invoke-static {v1}, Lcom/bytedance/sdk/openadsdk/core/rz/ahm;->uq(Lcom/bytedance/sdk/openadsdk/core/rz/ahm;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v0, v1}, Lcom/bytedance/sdk/openadsdk/activity/single/IABLandingPageActivity;->kgy(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;)V

    return-void

    .line 762
    :cond_0
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ahm$2;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/ahm;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/rz/ahm;->ct(Lcom/bytedance/sdk/openadsdk/core/rz/ahm;)Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ahm$2;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/ahm;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/rz/ahm;->noq(Lcom/bytedance/sdk/openadsdk/core/rz/ahm;)Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ahm$2;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/ahm;

    invoke-static {v1}, Lcom/bytedance/sdk/openadsdk/core/rz/ahm;->yo(Lcom/bytedance/sdk/openadsdk/core/rz/ahm;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v0, v1}, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity;->ahm(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;)V

    return-void
.end method
