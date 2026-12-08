.class Lcom/bytedance/sdk/openadsdk/core/model/sx$10;
.super Lcom/bytedance/sdk/openadsdk/core/widget/kgy/uq;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/core/model/sx;->at()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/core/model/sx;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/core/model/sx;Lcom/bytedance/sdk/openadsdk/core/uxe;Lcom/bytedance/sdk/openadsdk/uq/twf;Lcom/bytedance/sdk/openadsdk/common/ct;)V
    .locals 0

    .line 458
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$10;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/sx;

    invoke-direct {p0, p2, p3, p4}, Lcom/bytedance/sdk/openadsdk/core/widget/kgy/uq;-><init>(Lcom/bytedance/sdk/openadsdk/core/uxe;Lcom/bytedance/sdk/openadsdk/uq/twf;Lcom/bytedance/sdk/openadsdk/common/ct;)V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/webkit/WebView;I)V
    .locals 0

    .line 461
    invoke-super {p0, p1, p2}, Lcom/bytedance/sdk/openadsdk/core/widget/kgy/uq;->onProgressChanged(Landroid/webkit/WebView;I)V

    .line 462
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$10;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/sx;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ct(Lcom/bytedance/sdk/openadsdk/core/model/sx;)Landroid/app/Activity;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$10;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/sx;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ct(Lcom/bytedance/sdk/openadsdk/core/model/sx;)Landroid/app/Activity;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Activity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_0

    const/16 p1, 0x64

    if-ne p2, p1, :cond_0

    .line 464
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$10;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/sx;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->noq(Lcom/bytedance/sdk/openadsdk/core/model/sx;)V

    .line 467
    :cond_0
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$10;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/sx;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->kus(Lcom/bytedance/sdk/openadsdk/core/model/sx;)Lcom/bytedance/sdk/openadsdk/common/at;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 468
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$10;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/sx;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->kus(Lcom/bytedance/sdk/openadsdk/core/model/sx;)Lcom/bytedance/sdk/openadsdk/common/at;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/openadsdk/common/at;->kgy(I)V

    :cond_1
    return-void
.end method
