.class Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct$4;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->uq()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;)V
    .locals 0

    .line 368
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct$4;->kgy:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    const-string v0, "Pangle|SafeDK: Execution> Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct$4;->onClick(Landroid/view/View;)V"

    invoke-static {v0}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;)I

    const-string v0, "com.bytedance.sdk"

    const-string v0, "com.bytedance.sdk"

    invoke-static {v0, p1}, Lcom/safedk/android/analytics/brandsafety/creatives/CreativeInfoManager;->onViewClicked(Ljava/lang/String;Landroid/view/View;)V

    invoke-virtual/range {p0 .. p1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct$4;->safedk_ct$4_onClick_c41ab38da655d979d3e52a3bd0998d5e(Landroid/view/View;)V

    return-void
.end method

.method public safedk_ct$4_onClick_c41ab38da655d979d3e52a3bd0998d5e(Landroid/view/View;)V
    .locals 2
    .param p1, "p0"    # Landroid/view/View;

    .line 372
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct$4;->kgy:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->dg()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 374
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct$4;->kgy:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->twf:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct$4;->kgy:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->twf:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 377
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct$4;->kgy:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->fpz:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/kgy;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct$4;->kgy:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    invoke-interface {v0, v1, p1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/kgy;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/ahm;Landroid/view/View;)V

    :cond_1
    :goto_0
    return-void
.end method
