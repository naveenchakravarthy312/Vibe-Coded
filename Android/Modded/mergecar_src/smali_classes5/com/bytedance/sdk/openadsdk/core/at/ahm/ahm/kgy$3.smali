.class Lcom/bytedance/sdk/openadsdk/core/at/ahm/ahm/kgy$3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/core/at/ahm/ahm/kgy;->kgy(ILjava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Lcom/bytedance/sdk/openadsdk/core/at/ahm/ahm/kgy;

.field final synthetic kgy:I


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/core/at/ahm/ahm/kgy;I)V
    .locals 0

    .line 364
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/ahm/ahm/kgy$3;->ahm:Lcom/bytedance/sdk/openadsdk/core/at/ahm/ahm/kgy;

    iput p2, p0, Lcom/bytedance/sdk/openadsdk/core/at/ahm/ahm/kgy$3;->kgy:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 6

    .line 367
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 368
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/ahm/ahm/kgy$3;->ahm:Lcom/bytedance/sdk/openadsdk/core/at/ahm/ahm/kgy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/at/ahm/ahm/kgy;->yo(Lcom/bytedance/sdk/openadsdk/core/at/ahm/ahm/kgy;)[F

    move-result-object v0

    iget v1, p0, Lcom/bytedance/sdk/openadsdk/core/at/ahm/ahm/kgy$3;->kgy:I

    aput p1, v0, v1

    .line 369
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/ahm/ahm/kgy$3;->ahm:Lcom/bytedance/sdk/openadsdk/core/at/ahm/ahm/kgy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/at/ahm/ahm/kgy;->fi(Lcom/bytedance/sdk/openadsdk/core/at/ahm/ahm/kgy;)[F

    move-result-object v0

    iget v1, p0, Lcom/bytedance/sdk/openadsdk/core/at/ahm/ahm/kgy$3;->kgy:I

    const/high16 v2, 0x42b40000    # 90.0f

    add-float/2addr p1, v2

    div-float/2addr p1, v2

    aput p1, v0, v1

    .line 370
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 371
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/ahm/ahm/kgy$3;->ahm:Lcom/bytedance/sdk/openadsdk/core/at/ahm/ahm/kgy;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/at/ahm/ahm/kgy;->noq(Lcom/bytedance/sdk/openadsdk/core/at/ahm/ahm/kgy;)J

    move-result-wide v2

    sub-long v2, v0, v2

    const-wide/16 v4, 0x10

    cmp-long p1, v2, v4

    if-ltz p1, :cond_0

    .line 372
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/ahm/ahm/kgy$3;->ahm:Lcom/bytedance/sdk/openadsdk/core/at/ahm/ahm/kgy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/at/ahm/ahm/kgy;->invalidate()V

    .line 373
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/ahm/ahm/kgy$3;->ahm:Lcom/bytedance/sdk/openadsdk/core/at/ahm/ahm/kgy;

    invoke-static {p1, v0, v1}, Lcom/bytedance/sdk/openadsdk/core/at/ahm/ahm/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/core/at/ahm/ahm/kgy;J)J

    :cond_0
    return-void
.end method
