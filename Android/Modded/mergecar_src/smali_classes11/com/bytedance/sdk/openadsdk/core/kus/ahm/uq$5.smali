.class Lcom/bytedance/sdk/openadsdk/core/kus/ahm/uq$5;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/core/kus/ahm/uq;->uq()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/uq;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/uq;)V
    .locals 0

    .line 209
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/uq$5;->kgy:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/uq;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    const-string v0, "Pangle|SafeDK: Execution> Lcom/bytedance/sdk/openadsdk/core/kus/ahm/uq$5;->onClick(Landroid/view/View;)V"

    invoke-static {v0}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;)I

    const-string v0, "com.bytedance.sdk"

    const-string v0, "com.bytedance.sdk"

    invoke-static {v0, p1}, Lcom/safedk/android/analytics/brandsafety/creatives/CreativeInfoManager;->onViewClicked(Ljava/lang/String;Landroid/view/View;)V

    invoke-virtual/range {p0 .. p1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/uq$5;->safedk_uq$5_onClick_0fd4fc5a863dc8600793f7cec1081a80(Landroid/view/View;)V

    return-void
.end method

.method public safedk_uq$5_onClick_0fd4fc5a863dc8600793f7cec1081a80(Landroid/view/View;)V
    .locals 2
    .param p1, "p0"    # Landroid/view/View;

    .line 213
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/uq$5;->kgy:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/uq;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/uq;->dg()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 214
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/uq$5;->kgy:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/uq;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/uq;->fpz:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/kgy;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/uq$5;->kgy:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/uq;

    invoke-interface {v0, v1, p1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/kgy;->ahm(Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/ahm;Landroid/view/View;)V

    :cond_0
    return-void
.end method
