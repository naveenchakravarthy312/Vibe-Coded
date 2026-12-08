.class Lcom/bytedance/sdk/openadsdk/component/ahm$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/openadsdk/api/PAGExpressAdWrapperListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/component/ahm;->kgy(Landroid/view/ViewGroup;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/component/ahm;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/component/ahm;)V
    .locals 0

    .line 64
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/ahm$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/ahm;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAdClicked()V
    .locals 0

    return-void
.end method

.method public onAdDismissed()V
    .locals 0

    return-void
.end method

.method public onAdShow(Landroid/view/View;I)V
    .locals 0

    return-void
.end method

.method public onRenderFail(Landroid/view/View;Ljava/lang/String;I)V
    .locals 0

    .line 77
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/ahm$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/ahm;->ct:Lcom/bytedance/sdk/openadsdk/component/kgy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/kgy;->ct()V

    return-void
.end method

.method public onRenderSuccess(Landroid/view/View;FF)V
    .locals 0

    .line 82
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/ahm$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/ahm;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/component/ahm;)Lcom/bytedance/sdk/openadsdk/component/gf/ahm;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/gf/ahm;->lqi()Z

    move-result p1

    if-nez p1, :cond_3

    .line 83
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/ahm$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->bmz()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 84
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/ahm$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/ahm;->ct:Lcom/bytedance/sdk/openadsdk/component/kgy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/kgy;->uq()V

    return-void

    .line 87
    :cond_0
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/ahm$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/ahm;

    iget-boolean p1, p1, Lcom/bytedance/sdk/openadsdk/component/ahm;->rz:Z

    if-eqz p1, :cond_2

    .line 88
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/ahm$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/ahm;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/component/ahm;)Lcom/bytedance/sdk/openadsdk/component/gf/ahm;

    move-result-object p2

    invoke-virtual {p2}, Lcom/bytedance/sdk/openadsdk/component/gf/ahm;->getVideoFrameLayout()Landroid/widget/FrameLayout;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/openadsdk/component/ahm;->kgy(Landroid/widget/FrameLayout;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 89
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/ahm$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/ahm;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/component/ahm;)Lcom/bytedance/sdk/openadsdk/component/gf/ahm;

    move-result-object p1

    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/component/ahm$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/ahm;

    invoke-virtual {p2}, Lcom/bytedance/sdk/openadsdk/component/ahm;->fi()Lcom/bytedance/sdk/openadsdk/component/fi/rz;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/openadsdk/component/gf/ahm;->setVideoManager(Lcom/bytedance/sdk/openadsdk/component/fi/rz;)V

    .line 90
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/ahm$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/ahm;->ct:Lcom/bytedance/sdk/openadsdk/component/kgy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/kgy;->uq()V

    return-void

    .line 92
    :cond_1
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/ahm$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/ahm;->ct:Lcom/bytedance/sdk/openadsdk/component/kgy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/kgy;->ct()V

    return-void

    .line 95
    :cond_2
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/ahm$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/ahm;->ct:Lcom/bytedance/sdk/openadsdk/component/kgy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/kgy;->uq()V

    return-void

    .line 98
    :cond_3
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/ahm$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/ahm;

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lcom/bytedance/sdk/openadsdk/component/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/component/ahm;Z)Z

    .line 99
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/ahm$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/ahm;

    iget-object p2, p1, Lcom/bytedance/sdk/openadsdk/component/ahm;->uq:Landroid/widget/FrameLayout;

    invoke-static {p1, p2}, Lcom/bytedance/sdk/openadsdk/component/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/component/ahm;Landroid/view/ViewGroup;)V

    .line 100
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/ahm$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/ahm;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/ahm;->ahm(Lcom/bytedance/sdk/openadsdk/component/ahm;)V

    .line 101
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/ahm$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/ahm;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/ahm;->rz(Lcom/bytedance/sdk/openadsdk/component/ahm;)V

    return-void
.end method
