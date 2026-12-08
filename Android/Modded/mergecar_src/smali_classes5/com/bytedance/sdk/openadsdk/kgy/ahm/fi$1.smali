.class Lcom/bytedance/sdk/openadsdk/kgy/ahm/fi$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/kgy/ahm/fi;->kgy(Landroid/view/ViewGroup;Ljava/util/List;Ljava/util/List;Ljava/util/List;Landroid/view/View;Lcom/bytedance/sdk/openadsdk/kgy/ahm/noq;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Lcom/bytedance/sdk/openadsdk/kgy/ahm/fi;

.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/kgy/ahm/noq;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/kgy/ahm/fi;Lcom/bytedance/sdk/openadsdk/kgy/ahm/noq;)V
    .locals 0

    .line 237
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/fi$1;->ahm:Lcom/bytedance/sdk/openadsdk/kgy/ahm/fi;

    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/fi$1;->kgy:Lcom/bytedance/sdk/openadsdk/kgy/ahm/noq;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    const-string v0, "Pangle|SafeDK: Execution> Lcom/bytedance/sdk/openadsdk/kgy/ahm/fi$1;->onClick(Landroid/view/View;)V"

    invoke-static {v0}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;)I

    const-string v0, "com.bytedance.sdk"

    const-string v0, "com.bytedance.sdk"

    invoke-static {v0, p1}, Lcom/safedk/android/analytics/brandsafety/creatives/CreativeInfoManager;->onViewClicked(Ljava/lang/String;Landroid/view/View;)V

    invoke-virtual/range {p0 .. p1}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/fi$1;->safedk_fi$1_onClick_80bd1d343ea0dcd7271d372f9d3f2f9c(Landroid/view/View;)V

    return-void
.end method

.method public safedk_fi$1_onClick_80bd1d343ea0dcd7271d372f9d3f2f9c(Landroid/view/View;)V
    .locals 2
    .param p1, "p0"    # Landroid/view/View;

    .line 240
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/utils/ft;->kgy()Ljava/lang/String;

    move-result-object p1

    .line 241
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/fi$1;->ahm:Lcom/bytedance/sdk/openadsdk/kgy/ahm/fi;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/fi;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    new-instance v1, Lcom/bytedance/sdk/openadsdk/kgy/ahm/fi$1$1;

    invoke-direct {v1, p0, p1}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/fi$1$1;-><init>(Lcom/bytedance/sdk/openadsdk/kgy/ahm/fi$1;Ljava/lang/String;)V

    invoke-static {v0, p1, v1}, Lcom/bytedance/sdk/openadsdk/activity/single/TTDelegateActivity;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/core/rz/yo$kgy;)V

    return-void
.end method
