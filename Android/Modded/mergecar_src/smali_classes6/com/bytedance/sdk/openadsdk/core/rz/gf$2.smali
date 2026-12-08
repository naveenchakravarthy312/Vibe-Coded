.class Lcom/bytedance/sdk/openadsdk/core/rz/gf$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/core/rz/gf;->kgy(Lcom/bytedance/sdk/openadsdk/core/gf/dg;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/core/rz/gf;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/core/rz/gf;)V
    .locals 0

    .line 164
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/gf$2;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/gf;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    const-string v0, "Pangle|SafeDK: Execution> Lcom/bytedance/sdk/openadsdk/core/rz/gf$2;->onClick(Landroid/view/View;)V"

    invoke-static {v0}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;)I

    const-string v0, "com.bytedance.sdk"

    const-string v0, "com.bytedance.sdk"

    invoke-static {v0, p1}, Lcom/safedk/android/analytics/brandsafety/creatives/CreativeInfoManager;->onViewClicked(Ljava/lang/String;Landroid/view/View;)V

    invoke-virtual/range {p0 .. p1}, Lcom/bytedance/sdk/openadsdk/core/rz/gf$2;->safedk_gf$2_onClick_d08b36a013c37f59db6a9d9e7940f5a5(Landroid/view/View;)V

    return-void
.end method

.method public safedk_gf$2_onClick_d08b36a013c37f59db6a9d9e7940f5a5(Landroid/view/View;)V
    .locals 2
    .param p1, "p0"    # Landroid/view/View;

    .line 167
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/utils/ahm;->ct()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->uq()Lcom/bytedance/sdk/openadsdk/core/settings/nu;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->uf()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 168
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/gf$2;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/gf;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/rz/gf;->ahm(Lcom/bytedance/sdk/openadsdk/core/rz/gf;)Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/gf$2;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/gf;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/rz/gf;->rz(Lcom/bytedance/sdk/openadsdk/core/rz/gf;)Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/gf$2;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/gf;

    invoke-static {v1}, Lcom/bytedance/sdk/openadsdk/core/rz/gf;->uq(Lcom/bytedance/sdk/openadsdk/core/rz/gf;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v0, v1}, Lcom/bytedance/sdk/openadsdk/activity/single/IABLandingPageActivity;->kgy(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;)V

    return-void

    .line 170
    :cond_0
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/gf$2;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/gf;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/rz/gf;->ct(Lcom/bytedance/sdk/openadsdk/core/rz/gf;)Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/gf$2;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/gf;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/rz/gf;->noq(Lcom/bytedance/sdk/openadsdk/core/rz/gf;)Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/gf$2;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/gf;

    invoke-static {v1}, Lcom/bytedance/sdk/openadsdk/core/rz/gf;->yo(Lcom/bytedance/sdk/openadsdk/core/rz/gf;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v0, v1}, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity;->ahm(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;)V

    return-void
.end method
