.class Lcom/bytedance/sdk/openadsdk/core/rz/gf$3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/core/rz/gf;->kgy(Lcom/bytedance/sdk/openadsdk/core/gf/dg;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/core/rz/gf;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/core/rz/gf;)V
    .locals 0

    .line 176
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/gf$3;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/gf;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    const-string v0, "Pangle|SafeDK: Execution> Lcom/bytedance/sdk/openadsdk/core/rz/gf$3;->onClick(Landroid/view/View;)V"

    invoke-static {v0}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;)I

    const-string v0, "com.bytedance.sdk"

    const-string v0, "com.bytedance.sdk"

    invoke-static {v0, p1}, Lcom/safedk/android/analytics/brandsafety/creatives/CreativeInfoManager;->onViewClicked(Ljava/lang/String;Landroid/view/View;)V

    invoke-virtual/range {p0 .. p1}, Lcom/bytedance/sdk/openadsdk/core/rz/gf$3;->safedk_gf$3_onClick_49afe6aaae63d69870d632f64a392e8c(Landroid/view/View;)V

    return-void
.end method

.method public safedk_gf$3_onClick_49afe6aaae63d69870d632f64a392e8c(Landroid/view/View;)V
    .locals 0
    .param p1, "p0"    # Landroid/view/View;

    .line 179
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/gf$3;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/gf;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/rz/gf;->kgy()V

    return-void
.end method
