.class Lcom/bytedance/sdk/openadsdk/core/widget/at$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/core/widget/at;->kgy()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/core/widget/at;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/core/widget/at;)V
    .locals 0

    .line 115
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/widget/at$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/widget/at;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    const-string v0, "Pangle|SafeDK: Execution> Lcom/bytedance/sdk/openadsdk/core/widget/at$1;->onClick(Landroid/view/View;)V"

    invoke-static {v0}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;)I

    const-string v0, "com.bytedance.sdk"

    const-string v0, "com.bytedance.sdk"

    invoke-static {v0, p1}, Lcom/safedk/android/analytics/brandsafety/creatives/CreativeInfoManager;->onViewClicked(Ljava/lang/String;Landroid/view/View;)V

    invoke-virtual/range {p0 .. p1}, Lcom/bytedance/sdk/openadsdk/core/widget/at$1;->safedk_at$1_onClick_85e35353af78a8dac00c348c5a837b1f(Landroid/view/View;)V

    return-void
.end method

.method public safedk_at$1_onClick_85e35353af78a8dac00c348c5a837b1f(Landroid/view/View;)V
    .locals 4
    .param p1, "p0"    # Landroid/view/View;

    .line 120
    :try_start_0
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/utils/ahm;->ct()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->uq()Lcom/bytedance/sdk/openadsdk/core/settings/nu;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->uf()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 121
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/widget/at$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/widget/at;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/widget/at;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/widget/at$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/widget/at;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/widget/at;->kgy(Lcom/bytedance/sdk/openadsdk/core/widget/at;)Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/widget/at$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/widget/at;

    invoke-static {v1}, Lcom/bytedance/sdk/openadsdk/core/widget/at;->ahm(Lcom/bytedance/sdk/openadsdk/core/widget/at;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v0, v1}, Lcom/bytedance/sdk/openadsdk/activity/single/IABLandingPageActivity;->kgy(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;)V

    return-void

    .line 123
    :cond_0
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/widget/at$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/widget/at;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/widget/at;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/widget/at$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/widget/at;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/widget/at;->kgy(Lcom/bytedance/sdk/openadsdk/core/widget/at;)Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/widget/at$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/widget/at;

    invoke-static {v1}, Lcom/bytedance/sdk/openadsdk/core/widget/at;->ahm(Lcom/bytedance/sdk/openadsdk/core/widget/at;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v0, v1}, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity;->ahm(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 125
    const-string v0, "VOAOmQq/Yg=="

    const/16 v1, 0x7d

    const-string v2, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V+SSRBLl9"

    const-string v3, "acgdmQKlaMWMT/Vcjxq1OHfvNJoWqC2W"

    invoke-static {p1, v2, v3, v0, v1}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method
