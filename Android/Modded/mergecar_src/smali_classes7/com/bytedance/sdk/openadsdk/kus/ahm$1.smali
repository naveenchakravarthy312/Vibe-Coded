.class Lcom/bytedance/sdk/openadsdk/kus/ahm$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/kus/ahm;->twf()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/kus/ahm;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/kus/ahm;)V
    .locals 0

    .line 236
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/kus/ahm$1;->kgy:Lcom/bytedance/sdk/openadsdk/kus/ahm;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    const-string v0, "Pangle|SafeDK: Execution> Lcom/bytedance/sdk/openadsdk/kus/ahm$1;->onClick(Landroid/view/View;)V"

    invoke-static {v0}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;)I

    const-string v0, "com.bytedance.sdk"

    const-string v0, "com.bytedance.sdk"

    invoke-static {v0, p1}, Lcom/safedk/android/analytics/brandsafety/creatives/CreativeInfoManager;->onViewClicked(Ljava/lang/String;Landroid/view/View;)V

    invoke-virtual/range {p0 .. p1}, Lcom/bytedance/sdk/openadsdk/kus/ahm$1;->safedk_ahm$1_onClick_b1f0e23d26c086ac2e474b62b09da1bb(Landroid/view/View;)V

    return-void
.end method

.method public safedk_ahm$1_onClick_b1f0e23d26c086ac2e474b62b09da1bb(Landroid/view/View;)V
    .locals 2
    .param p1, "p0"    # Landroid/view/View;

    .line 240
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/kus/ahm$1;->kgy:Lcom/bytedance/sdk/openadsdk/kus/ahm;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/kus/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/kus/ahm;)Lcom/bytedance/sdk/openadsdk/common/ay;

    move-result-object p1

    const-string v0, "onSelectPrivacy"

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/common/ay;->uq(Ljava/lang/String;)V

    .line 241
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/kus/ahm$1;->kgy:Lcom/bytedance/sdk/openadsdk/kus/ahm;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/kus/ahm;->ahm(Lcom/bytedance/sdk/openadsdk/kus/ahm;)Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/kus/ahm$1;->kgy:Lcom/bytedance/sdk/openadsdk/kus/ahm;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/kus/ahm;->rz(Lcom/bytedance/sdk/openadsdk/kus/ahm;)Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/kus/ahm$1;->kgy:Lcom/bytedance/sdk/openadsdk/kus/ahm;

    invoke-static {v1}, Lcom/bytedance/sdk/openadsdk/kus/ahm;->rz(Lcom/bytedance/sdk/openadsdk/kus/ahm;)Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ct()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v0, v1}, Lcom/bytedance/sdk/openadsdk/activity/single/IABLandingPageActivity;->ahm(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;)V

    return-void
.end method
