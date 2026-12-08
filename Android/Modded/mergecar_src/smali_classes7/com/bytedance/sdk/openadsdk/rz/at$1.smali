.class Lcom/bytedance/sdk/openadsdk/rz/at$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/rz/at;->kgy(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/rz/at;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/rz/at;)V
    .locals 0

    .line 90
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/rz/at$1;->kgy:Lcom/bytedance/sdk/openadsdk/rz/at;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    const-string v0, "Pangle|SafeDK: Execution> Lcom/bytedance/sdk/openadsdk/rz/at$1;->onClick(Landroid/view/View;)V"

    invoke-static {v0}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;)I

    const-string v0, "com.bytedance.sdk"

    const-string v0, "com.bytedance.sdk"

    invoke-static {v0, p1}, Lcom/safedk/android/analytics/brandsafety/creatives/CreativeInfoManager;->onViewClicked(Ljava/lang/String;Landroid/view/View;)V

    invoke-virtual/range {p0 .. p1}, Lcom/bytedance/sdk/openadsdk/rz/at$1;->safedk_at$1_onClick_b1c161921dfefa32243a40ff5da0f5f8(Landroid/view/View;)V

    return-void
.end method

.method public safedk_at$1_onClick_b1c161921dfefa32243a40ff5da0f5f8(Landroid/view/View;)V
    .locals 3
    .param p1, "p0"    # Landroid/view/View;

    .line 93
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/rz/at$1;->kgy:Lcom/bytedance/sdk/openadsdk/rz/at;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/rz/at;->kgy(Lcom/bytedance/sdk/openadsdk/rz/at;)Lcom/bytedance/sdk/openadsdk/core/ct/ahm;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/ct/ahm;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 94
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/rz/at$1;->kgy:Lcom/bytedance/sdk/openadsdk/rz/at;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/rz/at;->ahm(Lcom/bytedance/sdk/openadsdk/rz/at;)Lcom/bytedance/sdk/openadsdk/rz/at$kgy;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 95
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/rz/at$1;->kgy:Lcom/bytedance/sdk/openadsdk/rz/at;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/rz/at;->ahm(Lcom/bytedance/sdk/openadsdk/rz/at;)Lcom/bytedance/sdk/openadsdk/rz/at$kgy;

    move-result-object v0

    const/4 v1, 0x4

    sget-object v2, Lcom/bytedance/sdk/openadsdk/rz/ra;->kgy:Lcom/bytedance/sdk/openadsdk/FilterWord;

    invoke-interface {v0, v1, v2, p1}, Lcom/bytedance/sdk/openadsdk/rz/at$kgy;->kgy(ILcom/bytedance/sdk/openadsdk/FilterWord;Ljava/lang/String;)V

    .line 97
    :cond_0
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/rz/at$1;->kgy:Lcom/bytedance/sdk/openadsdk/rz/at;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/rz/at;->dismiss()V

    return-void
.end method
