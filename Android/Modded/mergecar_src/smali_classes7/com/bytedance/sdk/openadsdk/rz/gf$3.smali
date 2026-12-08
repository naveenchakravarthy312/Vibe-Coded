.class Lcom/bytedance/sdk/openadsdk/rz/gf$3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/rz/gf;->ahm(Landroid/content/Context;)Lcom/bytedance/sdk/openadsdk/core/ct/fi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/rz/gf;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/rz/gf;)V
    .locals 0

    .line 187
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/rz/gf$3;->kgy:Lcom/bytedance/sdk/openadsdk/rz/gf;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    const-string v0, "Pangle|SafeDK: Execution> Lcom/bytedance/sdk/openadsdk/rz/gf$3;->onClick(Landroid/view/View;)V"

    invoke-static {v0}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;)I

    const-string v0, "com.bytedance.sdk"

    const-string v0, "com.bytedance.sdk"

    invoke-static {v0, p1}, Lcom/safedk/android/analytics/brandsafety/creatives/CreativeInfoManager;->onViewClicked(Ljava/lang/String;Landroid/view/View;)V

    invoke-virtual/range {p0 .. p1}, Lcom/bytedance/sdk/openadsdk/rz/gf$3;->safedk_gf$3_onClick_559fa176ac1e39181481165f76504e61(Landroid/view/View;)V

    return-void
.end method

.method public safedk_gf$3_onClick_559fa176ac1e39181481165f76504e61(Landroid/view/View;)V
    .locals 0
    .param p1, "p0"    # Landroid/view/View;

    .line 190
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/rz/gf$3;->kgy:Lcom/bytedance/sdk/openadsdk/rz/gf;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/rz/gf;->kgy(Lcom/bytedance/sdk/openadsdk/rz/gf;)Lcom/bytedance/sdk/openadsdk/rz/ra;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/rz/ra;->uq()V

    return-void
.end method
