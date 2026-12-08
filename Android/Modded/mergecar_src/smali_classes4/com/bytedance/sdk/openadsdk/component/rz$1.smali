.class Lcom/bytedance/sdk/openadsdk/component/rz$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/component/rz;->ahm()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/component/rz;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/component/rz;)V
    .locals 0

    .line 151
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/rz$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/rz;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    const-string v0, "Pangle|SafeDK: Execution> Lcom/bytedance/sdk/openadsdk/component/rz$1;->onClick(Landroid/view/View;)V"

    invoke-static {v0}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;)I

    const-string v0, "com.bytedance.sdk"

    const-string v0, "com.bytedance.sdk"

    invoke-static {v0, p1}, Lcom/safedk/android/analytics/brandsafety/creatives/CreativeInfoManager;->onViewClicked(Ljava/lang/String;Landroid/view/View;)V

    invoke-virtual/range {p0 .. p1}, Lcom/bytedance/sdk/openadsdk/component/rz$1;->safedk_rz$1_onClick_0d4790bd28e0e3f82bfd0bc4e5f00e43(Landroid/view/View;)V

    return-void
.end method

.method public safedk_rz$1_onClick_0d4790bd28e0e3f82bfd0bc4e5f00e43(Landroid/view/View;)V
    .locals 4
    .param p1, "p0"    # Landroid/view/View;

    .line 155
    :try_start_0
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/utils/ahm;->ct()Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v0, "open_ad"

    if-eqz p1, :cond_0

    :try_start_1
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->uq()Lcom/bytedance/sdk/openadsdk/core/settings/nu;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->uf()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 156
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/rz$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/rz;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/rz;->kgy:Landroid/app/Activity;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/rz$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/rz;

    iget-object v1, v1, Lcom/bytedance/sdk/openadsdk/component/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {p1, v1, v0}, Lcom/bytedance/sdk/openadsdk/activity/single/IABLandingPageActivity;->kgy(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;)V

    return-void

    .line 158
    :cond_0
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/rz$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/rz;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/rz;->kgy:Landroid/app/Activity;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/rz$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/rz;

    iget-object v1, v1, Lcom/bytedance/sdk/openadsdk/component/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {p1, v1, v0}, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity;->ahm(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 160
    const-string v0, "VOAOmQq/Yg=="

    const/16 v1, 0xa0

    const-string v2, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48erThU4CibFw=="

    const-string v3, "ev49uhO5Z+aEZNZJhQelBVrgLJIGri2W"

    invoke-static {p1, v2, v3, v0, v1}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 161
    const-string v0, "AppOpenAdNativeManager"

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/bytedance/sdk/component/utils/sx;->rz(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
