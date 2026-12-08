.class Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm$4;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->onRenderSuccess(Landroid/view/View;FF)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;)V
    .locals 0

    .line 424
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm$4;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    const-string v0, "Pangle|SafeDK: Execution> Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm$4;->onClick(Landroid/view/View;)V"

    invoke-static {v0}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;)I

    const-string v0, "com.bytedance.sdk"

    const-string v0, "com.bytedance.sdk"

    invoke-static {v0, p1}, Lcom/safedk/android/analytics/brandsafety/creatives/CreativeInfoManager;->onViewClicked(Ljava/lang/String;Landroid/view/View;)V

    invoke-virtual/range {p0 .. p1}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm$4;->safedk_ahm$4_onClick_584b862d26c9727d76f81d1582ebf000(Landroid/view/View;)V

    return-void
.end method

.method public safedk_ahm$4_onClick_584b862d26c9727d76f81d1582ebf000(Landroid/view/View;)V
    .locals 1
    .param p1, "p0"    # Landroid/view/View;

    .line 427
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm$4;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->uq:Landroid/app/Activity;

    if-eqz p1, :cond_1

    .line 428
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm$4;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm$4;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;->ahm()Lcom/bytedance/sdk/openadsdk/core/gf/gm;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 429
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm$4;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;->ahm()Lcom/bytedance/sdk/openadsdk/core/gf/gm;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/core/gf/gm;->setDirectDestroyWebView(Z)V

    .line 431
    :cond_0
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm$4;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->kus()V

    .line 432
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm$4;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->uq:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->finish()V

    :cond_1
    return-void
.end method
