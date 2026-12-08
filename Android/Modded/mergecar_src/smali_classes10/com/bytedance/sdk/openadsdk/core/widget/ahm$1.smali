.class Lcom/bytedance/sdk/openadsdk/core/widget/ahm$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/core/widget/ahm;->kgy()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/core/widget/ahm;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/core/widget/ahm;)V
    .locals 0

    .line 154
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/widget/ahm$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/widget/ahm;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    const-string v0, "Pangle|SafeDK: Execution> Lcom/bytedance/sdk/openadsdk/core/widget/ahm$1;->onClick(Landroid/view/View;)V"

    invoke-static {v0}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;)I

    const-string v0, "com.bytedance.sdk"

    const-string v0, "com.bytedance.sdk"

    invoke-static {v0, p1}, Lcom/safedk/android/analytics/brandsafety/creatives/CreativeInfoManager;->onViewClicked(Ljava/lang/String;Landroid/view/View;)V

    invoke-virtual/range {p0 .. p1}, Lcom/bytedance/sdk/openadsdk/core/widget/ahm$1;->safedk_ahm$1_onClick_c09b311f7e0842c2326336c9564a07a3(Landroid/view/View;)V

    return-void
.end method

.method public safedk_ahm$1_onClick_c09b311f7e0842c2326336c9564a07a3(Landroid/view/View;)V
    .locals 0
    .param p1, "p0"    # Landroid/view/View;

    .line 157
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/widget/ahm$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/widget/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/core/widget/ahm;->kgy:Lcom/bytedance/sdk/openadsdk/core/widget/ahm$ahm;

    if-eqz p1, :cond_0

    .line 158
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/widget/ahm$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/widget/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/core/widget/ahm;->kgy:Lcom/bytedance/sdk/openadsdk/core/widget/ahm$ahm;

    invoke-interface {p1}, Lcom/bytedance/sdk/openadsdk/core/widget/ahm$ahm;->kgy()V

    :cond_0
    return-void
.end method
