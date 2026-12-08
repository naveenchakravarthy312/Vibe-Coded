.class Lcom/bytedance/sdk/component/adexpress/dynamic/animation/kgy/uq$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/component/adexpress/dynamic/animation/kgy/uq;->rz()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Lcom/bytedance/sdk/component/adexpress/dynamic/animation/kgy/uq;

.field final synthetic kgy:Landroid/animation/ObjectAnimator;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/component/adexpress/dynamic/animation/kgy/uq;Landroid/animation/ObjectAnimator;)V
    .locals 0

    .line 50
    iput-object p1, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/animation/kgy/uq$1;->ahm:Lcom/bytedance/sdk/component/adexpress/dynamic/animation/kgy/uq;

    iput-object p2, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/animation/kgy/uq$1;->kgy:Landroid/animation/ObjectAnimator;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 0

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 0

    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 4

    .line 68
    iget-object p1, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/animation/kgy/uq$1;->kgy:Landroid/animation/ObjectAnimator;

    invoke-virtual {p1}, Landroid/animation/ObjectAnimator;->pause()V

    .line 69
    new-instance p1, Lcom/bytedance/sdk/component/adexpress/dynamic/animation/kgy/uq$kgy;

    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/animation/kgy/uq$1;->ahm:Lcom/bytedance/sdk/component/adexpress/dynamic/animation/kgy/uq;

    iget-object v1, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/animation/kgy/uq$1;->kgy:Landroid/animation/ObjectAnimator;

    invoke-direct {p1, v0, v1}, Lcom/bytedance/sdk/component/adexpress/dynamic/animation/kgy/uq$kgy;-><init>(Lcom/bytedance/sdk/component/adexpress/dynamic/animation/kgy/uq;Landroid/animation/ObjectAnimator;)V

    .line 70
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/animation/kgy/uq$1;->ahm:Lcom/bytedance/sdk/component/adexpress/dynamic/animation/kgy/uq;

    iget-object v0, v0, Lcom/bytedance/sdk/component/adexpress/dynamic/animation/kgy/uq;->ahm:Lcom/bytedance/sdk/component/adexpress/dynamic/uq/kgy;

    .line 71
    invoke-virtual {v0}, Lcom/bytedance/sdk/component/adexpress/dynamic/uq/kgy;->xh()D

    move-result-wide v0

    const-wide v2, 0x408f400000000000L    # 1000.0

    mul-double/2addr v0, v2

    double-to-long v0, v0

    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    .line 70
    invoke-static {p1, v0, v1, v2}, Lcom/bytedance/sdk/component/adexpress/uq/uq;->kgy(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    move-result-object v0

    .line 72
    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/component/adexpress/dynamic/animation/kgy/uq$kgy;->kgy(Ljava/util/concurrent/ScheduledFuture;)V

    .line 73
    iget-object p1, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/animation/kgy/uq$1;->ahm:Lcom/bytedance/sdk/component/adexpress/dynamic/animation/kgy/uq;

    invoke-static {p1}, Lcom/bytedance/sdk/component/adexpress/dynamic/animation/kgy/uq;->kgy(Lcom/bytedance/sdk/component/adexpress/dynamic/animation/kgy/uq;)Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 0

    return-void
.end method
