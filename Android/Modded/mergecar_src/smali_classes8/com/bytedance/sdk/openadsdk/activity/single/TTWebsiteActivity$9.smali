.class Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$9;
.super Landroid/webkit/WebChromeClient;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Lcom/bytedance/sdk/openadsdk/core/ct/uq;

.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/core/ct/noq;

.field final synthetic rz:Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity;Lcom/bytedance/sdk/openadsdk/core/ct/noq;Lcom/bytedance/sdk/openadsdk/core/ct/uq;)V
    .locals 0

    .line 420
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$9;->rz:Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity;

    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$9;->kgy:Lcom/bytedance/sdk/openadsdk/core/ct/noq;

    iput-object p3, p0, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$9;->ahm:Lcom/bytedance/sdk/openadsdk/core/ct/uq;

    invoke-direct {p0}, Landroid/webkit/WebChromeClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/webkit/WebView;I)V
    .locals 2

    .line 423
    invoke-super {p0, p1, p2}, Landroid/webkit/WebChromeClient;->onProgressChanged(Landroid/webkit/WebView;I)V

    .line 424
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$9;->kgy:Lcom/bytedance/sdk/openadsdk/core/ct/noq;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$9;->rz:Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_2

    const/16 v0, 0x64

    const/4 v1, 0x0

    if-ne p2, v0, :cond_1

    .line 426
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$9;->kgy:Lcom/bytedance/sdk/openadsdk/core/ct/noq;

    const/16 v0, 0x8

    invoke-virtual {p2, v0}, Lcom/bytedance/sdk/openadsdk/core/ct/noq;->setVisibility(I)V

    .line 427
    invoke-virtual {p1}, Landroid/webkit/WebView;->canGoBack()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 428
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$9;->ahm:Lcom/bytedance/sdk/openadsdk/core/ct/uq;

    invoke-virtual {p1, v1}, Lcom/bytedance/sdk/openadsdk/core/ct/uq;->setVisibility(I)V

    .line 429
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$9;->ahm:Lcom/bytedance/sdk/openadsdk/core/ct/uq;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/openadsdk/core/ct/uq;->setClickable(Z)V

    return-void

    .line 431
    :cond_0
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$9;->ahm:Lcom/bytedance/sdk/openadsdk/core/ct/uq;

    const/4 p2, 0x4

    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/openadsdk/core/ct/uq;->setVisibility(I)V

    .line 432
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$9;->ahm:Lcom/bytedance/sdk/openadsdk/core/ct/uq;

    invoke-virtual {p1, v1}, Lcom/bytedance/sdk/openadsdk/core/ct/uq;->setClickable(Z)V

    return-void

    .line 435
    :cond_1
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$9;->kgy:Lcom/bytedance/sdk/openadsdk/core/ct/noq;

    invoke-virtual {p1, v1}, Lcom/bytedance/sdk/openadsdk/core/ct/noq;->setVisibility(I)V

    .line 436
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$9;->kgy:Lcom/bytedance/sdk/openadsdk/core/ct/noq;

    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/openadsdk/core/ct/noq;->setProgress(I)V

    :cond_2
    return-void
.end method
