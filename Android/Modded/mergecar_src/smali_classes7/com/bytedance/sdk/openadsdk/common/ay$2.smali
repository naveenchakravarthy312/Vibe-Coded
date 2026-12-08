.class Lcom/bytedance/sdk/openadsdk/common/ay$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/common/ay;->rz()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/common/ay;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/common/ay;)V
    .locals 0

    .line 459
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/common/ay$2;->kgy:Lcom/bytedance/sdk/openadsdk/common/ay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 0

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 471
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/common/ay$2;->kgy:Lcom/bytedance/sdk/openadsdk/common/ay;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/bytedance/sdk/openadsdk/common/ay;->ahm(Lcom/bytedance/sdk/openadsdk/common/ay;Z)Z

    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 0

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 2

    .line 462
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/common/ay$2;->kgy:Lcom/bytedance/sdk/openadsdk/common/ay;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/bytedance/sdk/openadsdk/common/ay;->ahm(Lcom/bytedance/sdk/openadsdk/common/ay;Z)Z

    .line 463
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/common/ay$2;->kgy:Lcom/bytedance/sdk/openadsdk/common/ay;

    const/16 v1, 0x8

    invoke-static {p1, v1}, Lcom/bytedance/sdk/openadsdk/common/ay;->kgy(Lcom/bytedance/sdk/openadsdk/common/ay;I)V

    .line 464
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/common/ay$2;->kgy:Lcom/bytedance/sdk/openadsdk/common/ay;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Lcom/bytedance/sdk/openadsdk/common/ay;->kgy(Z)V

    .line 466
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/common/ay$2;->kgy:Lcom/bytedance/sdk/openadsdk/common/ay;

    invoke-static {p1, v0}, Lcom/bytedance/sdk/openadsdk/common/ay;->kgy(Lcom/bytedance/sdk/openadsdk/common/ay;Z)Z

    return-void
.end method
