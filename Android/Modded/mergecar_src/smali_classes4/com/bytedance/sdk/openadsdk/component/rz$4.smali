.class Lcom/bytedance/sdk/openadsdk/component/rz$4;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/component/rz;->yo()V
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

    .line 200
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/rz$4;->kgy:Lcom/bytedance/sdk/openadsdk/component/rz;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    const-string v0, "Pangle|SafeDK: Execution> Lcom/bytedance/sdk/openadsdk/component/rz$4;->onClick(Landroid/view/View;)V"

    invoke-static {v0}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;)I

    const-string v0, "com.bytedance.sdk"

    const-string v0, "com.bytedance.sdk"

    invoke-static {v0, p1}, Lcom/safedk/android/analytics/brandsafety/creatives/CreativeInfoManager;->onViewClicked(Ljava/lang/String;Landroid/view/View;)V

    invoke-virtual/range {p0 .. p1}, Lcom/bytedance/sdk/openadsdk/component/rz$4;->safedk_rz$4_onClick_b1fea0266e6a090ff46d11af382037e2(Landroid/view/View;)V

    return-void
.end method

.method public safedk_rz$4_onClick_b1fea0266e6a090ff46d11af382037e2(Landroid/view/View;)V
    .locals 1
    .param p1, "p0"    # Landroid/view/View;

    .line 203
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/rz$4;->kgy:Lcom/bytedance/sdk/openadsdk/component/rz;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/rz;->ct:Lcom/bytedance/sdk/openadsdk/component/kgy;

    if-eqz v0, :cond_0

    .line 204
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/rz$4;->kgy:Lcom/bytedance/sdk/openadsdk/component/rz;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/rz;->ct:Lcom/bytedance/sdk/openadsdk/component/kgy;

    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/component/kgy;->kgy(Landroid/view/View;)V

    :cond_0
    return-void
.end method
