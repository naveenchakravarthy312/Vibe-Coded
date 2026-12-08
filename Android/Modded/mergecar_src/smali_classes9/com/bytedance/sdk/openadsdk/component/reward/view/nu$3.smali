.class Lcom/bytedance/sdk/openadsdk/component/reward/view/nu$3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/animation/Animation$AnimationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/component/reward/view/nu;->kus()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/component/reward/view/nu;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/component/reward/view/nu;)V
    .locals 0

    .line 566
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/nu$3;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/view/nu;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/view/animation/Animation;)V
    .locals 0

    .line 574
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/nu$3;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/view/nu;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/view/nu;->rz:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->muf:Lcom/bytedance/sdk/openadsdk/component/reward/view/nu;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/view/nu;->twf()V

    return-void
.end method

.method public onAnimationRepeat(Landroid/view/animation/Animation;)V
    .locals 0

    return-void
.end method

.method public onAnimationStart(Landroid/view/animation/Animation;)V
    .locals 0

    return-void
.end method
