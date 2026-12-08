.class Lcom/bytedance/sdk/openadsdk/core/widget/gm$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/core/widget/gm;->kgy(Landroid/content/Context;Landroid/view/View;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/core/widget/gm;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/core/widget/gm;)V
    .locals 0

    .line 86
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/widget/gm$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/widget/gm;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    const-string v0, "Pangle|SafeDK: Execution> Lcom/bytedance/sdk/openadsdk/core/widget/gm$1;->onClick(Landroid/view/View;)V"

    invoke-static {v0}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;)I

    const-string v0, "com.bytedance.sdk"

    const-string v0, "com.bytedance.sdk"

    invoke-static {v0, p1}, Lcom/safedk/android/analytics/brandsafety/creatives/CreativeInfoManager;->onViewClicked(Ljava/lang/String;Landroid/view/View;)V

    invoke-virtual/range {p0 .. p1}, Lcom/bytedance/sdk/openadsdk/core/widget/gm$1;->safedk_gm$1_onClick_a9e2f17e79aa18681338a92e9197a36f(Landroid/view/View;)V

    return-void
.end method

.method public safedk_gm$1_onClick_a9e2f17e79aa18681338a92e9197a36f(Landroid/view/View;)V
    .locals 2
    .param p1, "p0"    # Landroid/view/View;

    .line 90
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/widget/gm$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/widget/gm;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/widget/gm;->kgy(Lcom/bytedance/sdk/openadsdk/core/widget/gm;)V

    .line 91
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/widget/gm$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/widget/gm;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/widget/gm;->ahm(Lcom/bytedance/sdk/openadsdk/core/widget/gm;)Lcom/bytedance/sdk/openadsdk/core/kus/ahm/kgy;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 92
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/widget/gm$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/widget/gm;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/widget/gm;->ahm(Lcom/bytedance/sdk/openadsdk/core/widget/gm;)Lcom/bytedance/sdk/openadsdk/core/kus/ahm/kgy;

    move-result-object p1

    sget-object v0, Lcom/bytedance/sdk/openadsdk/core/widget/gm$kgy;->rz:Lcom/bytedance/sdk/openadsdk/core/widget/gm$kgy;

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/core/widget/gm$kgy;Ljava/lang/String;)V

    :cond_0
    return-void
.end method
