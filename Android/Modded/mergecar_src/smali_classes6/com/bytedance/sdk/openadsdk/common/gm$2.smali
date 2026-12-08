.class Lcom/bytedance/sdk/openadsdk/common/gm$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/common/gm;->ahm()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/common/gm;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/common/gm;)V
    .locals 0

    .line 108
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/common/gm$2;->kgy:Lcom/bytedance/sdk/openadsdk/common/gm;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    const-string v0, "Pangle|SafeDK: Execution> Lcom/bytedance/sdk/openadsdk/common/gm$2;->onClick(Landroid/view/View;)V"

    invoke-static {v0}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;)I

    const-string v0, "com.bytedance.sdk"

    const-string v0, "com.bytedance.sdk"

    invoke-static {v0, p1}, Lcom/safedk/android/analytics/brandsafety/creatives/CreativeInfoManager;->onViewClicked(Ljava/lang/String;Landroid/view/View;)V

    invoke-virtual/range {p0 .. p1}, Lcom/bytedance/sdk/openadsdk/common/gm$2;->safedk_gm$2_onClick_228650c2279ef99e9957a82de44705ac(Landroid/view/View;)V

    return-void
.end method

.method public safedk_gm$2_onClick_228650c2279ef99e9957a82de44705ac(Landroid/view/View;)V
    .locals 0
    .param p1, "p0"    # Landroid/view/View;

    .line 111
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/common/gm$2;->kgy:Lcom/bytedance/sdk/openadsdk/common/gm;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/common/gm;->kgy()V

    return-void
.end method
