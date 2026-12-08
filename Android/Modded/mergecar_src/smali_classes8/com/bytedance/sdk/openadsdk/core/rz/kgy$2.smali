.class Lcom/bytedance/sdk/openadsdk/core/rz/kgy$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/sdk/openadsdk/core/rz/kgy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/core/rz/kgy;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/core/rz/kgy;)V
    .locals 0

    .line 235
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$2;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/kgy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onViewAttachedToWindow(Landroid/view/View;)V
    .locals 2

    .line 238
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$2;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/kgy;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->rz(Lcom/bytedance/sdk/openadsdk/core/rz/kgy;)I

    move-result p1

    if-eqz p1, :cond_0

    .line 239
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$2;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/kgy;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->uq(Lcom/bytedance/sdk/openadsdk/core/rz/kgy;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 240
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$2;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/kgy;

    iget-object v0, p1, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/uq;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/rz/uq;->getCurView()Lcom/bytedance/sdk/openadsdk/core/gf/um;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$2;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/kgy;

    invoke-static {v1}, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->ahm(Lcom/bytedance/sdk/openadsdk/core/rz/kgy;)Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    move-result-object v1

    invoke-static {p1, v0, v1}, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/core/rz/kgy;Lcom/bytedance/sdk/openadsdk/core/gf/um;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    :cond_0
    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .locals 1

    .line 247
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$2;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/kgy;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->ct(Lcom/bytedance/sdk/openadsdk/core/rz/kgy;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 248
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$2;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/kgy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->noq()V

    return-void

    .line 250
    :cond_0
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$2;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/kgy;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/core/rz/kgy;I)I

    return-void
.end method
