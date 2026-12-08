.class Lcom/bytedance/sdk/openadsdk/core/model/sx$7;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/core/model/sx;->kgy(ILcom/bytedance/sdk/component/adexpress/ahm/kus;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:F

.field final synthetic at:I

.field final synthetic ct:I

.field final synthetic fi:I

.field final synthetic gf:I

.field final synthetic kgy:Landroid/widget/LinearLayout$LayoutParams;

.field final synthetic kus:Lcom/bytedance/sdk/openadsdk/core/model/sx;

.field final synthetic noq:I

.field final synthetic nu:I

.field final synthetic ra:I

.field final synthetic rz:F

.field final synthetic twf:I

.field final synthetic uq:Landroid/widget/FrameLayout$LayoutParams;

.field final synthetic yo:I


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/core/model/sx;Landroid/widget/LinearLayout$LayoutParams;FFLandroid/widget/FrameLayout$LayoutParams;IIIIIIIII)V
    .locals 0

    .line 1272
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$7;->kus:Lcom/bytedance/sdk/openadsdk/core/model/sx;

    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$7;->kgy:Landroid/widget/LinearLayout$LayoutParams;

    iput p3, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$7;->ahm:F

    iput p4, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$7;->rz:F

    iput-object p5, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$7;->uq:Landroid/widget/FrameLayout$LayoutParams;

    iput p6, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$7;->ct:I

    iput p7, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$7;->noq:I

    iput p8, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$7;->yo:I

    iput p9, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$7;->fi:I

    iput p10, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$7;->gf:I

    iput p11, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$7;->ra:I

    iput p12, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$7;->nu:I

    iput p13, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$7;->at:I

    iput p14, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$7;->twf:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 4

    .line 1275
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 1277
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$7;->kgy:Landroid/widget/LinearLayout$LayoutParams;

    iget v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$7;->ahm:F

    iget v2, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$7;->rz:F

    sub-float/2addr v2, v1

    mul-float/2addr v2, p1

    add-float/2addr v1, v2

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 1278
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$7;->kus:Lcom/bytedance/sdk/openadsdk/core/model/sx;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->bmz(Lcom/bytedance/sdk/openadsdk/core/model/sx;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$7;->kgy:Landroid/widget/LinearLayout$LayoutParams;

    iget v1, v1, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    const/high16 v2, 0x42c80000    # 100.0f

    sub-float/2addr v2, v1

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 1279
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$7;->kus:Lcom/bytedance/sdk/openadsdk/core/model/sx;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ikw(Lcom/bytedance/sdk/openadsdk/core/model/sx;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1280
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$7;->kus:Lcom/bytedance/sdk/openadsdk/core/model/sx;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ikw(Lcom/bytedance/sdk/openadsdk/core/model/sx;)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$7;->kgy:Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1282
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$7;->kus:Lcom/bytedance/sdk/openadsdk/core/model/sx;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ft(Lcom/bytedance/sdk/openadsdk/core/model/sx;)Landroid/widget/FrameLayout;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1283
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$7;->kus:Lcom/bytedance/sdk/openadsdk/core/model/sx;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ft(Lcom/bytedance/sdk/openadsdk/core/model/sx;)Landroid/widget/FrameLayout;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$7;->kus:Lcom/bytedance/sdk/openadsdk/core/model/sx;

    invoke-static {v1}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->bmz(Lcom/bytedance/sdk/openadsdk/core/model/sx;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1285
    :cond_1
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$7;->kus:Lcom/bytedance/sdk/openadsdk/core/model/sx;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->bmz(Lcom/bytedance/sdk/openadsdk/core/model/sx;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    iget v0, v0, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    const/high16 v1, 0x41f00000    # 30.0f

    cmpg-float v0, v0, v1

    const/4 v1, 0x0

    if-gez v0, :cond_2

    .line 1286
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$7;->kus:Lcom/bytedance/sdk/openadsdk/core/model/sx;

    const/16 v2, 0x8

    invoke-static {v0, v2}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/sx;I)V

    goto :goto_0

    .line 1288
    :cond_2
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$7;->kus:Lcom/bytedance/sdk/openadsdk/core/model/sx;

    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/sx;I)V

    .line 1291
    :goto_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$7;->uq:Landroid/widget/FrameLayout$LayoutParams;

    iget v2, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$7;->ct:I

    iget v3, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$7;->noq:I

    sub-int/2addr v3, v2

    int-to-float v3, v3

    mul-float/2addr v3, p1

    float-to-int v3, v3

    add-int/2addr v2, v3

    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 1292
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$7;->uq:Landroid/widget/FrameLayout$LayoutParams;

    iget v2, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$7;->yo:I

    iget v3, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$7;->fi:I

    sub-int/2addr v3, v2

    int-to-float v3, v3

    mul-float/2addr v3, p1

    float-to-int v3, v3

    add-int/2addr v2, v3

    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 1293
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$7;->uq:Landroid/widget/FrameLayout$LayoutParams;

    iget v2, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$7;->gf:I

    iget v3, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$7;->ra:I

    sub-int/2addr v3, v2

    int-to-float v3, v3

    mul-float/2addr v3, p1

    float-to-int v3, v3

    add-int/2addr v2, v3

    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 1294
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$7;->uq:Landroid/widget/FrameLayout$LayoutParams;

    iget v2, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$7;->nu:I

    iget v3, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$7;->at:I

    sub-int/2addr v3, v2

    int-to-float v3, v3

    mul-float/2addr v3, p1

    float-to-int v3, v3

    add-int/2addr v2, v3

    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 1295
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$7;->kus:Lcom/bytedance/sdk/openadsdk/core/model/sx;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->uxe(Lcom/bytedance/sdk/openadsdk/core/model/sx;)Landroid/widget/FrameLayout;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 1296
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$7;->kus:Lcom/bytedance/sdk/openadsdk/core/model/sx;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->uxe(Lcom/bytedance/sdk/openadsdk/core/model/sx;)Landroid/widget/FrameLayout;

    move-result-object v0

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$7;->uq:Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1298
    :cond_3
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$7;->kus:Lcom/bytedance/sdk/openadsdk/core/model/sx;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->kgy(F)V

    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float p1, p1, v0

    if-nez p1, :cond_7

    .line 1301
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$7;->kus:Lcom/bytedance/sdk/openadsdk/core/model/sx;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->wy(Lcom/bytedance/sdk/openadsdk/core/model/sx;)Lcom/bytedance/sdk/openadsdk/core/ct/uq;

    move-result-object p1

    if-eqz p1, :cond_5

    .line 1302
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$7;->kus:Lcom/bytedance/sdk/openadsdk/core/model/sx;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->wy(Lcom/bytedance/sdk/openadsdk/core/model/sx;)Lcom/bytedance/sdk/openadsdk/core/ct/uq;

    move-result-object p1

    invoke-static {p1, v1}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->kgy(Landroid/view/View;I)V

    .line 1303
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$7;->kus:Lcom/bytedance/sdk/openadsdk/core/model/sx;

    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$7;->twf:I

    invoke-static {p1, v0}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ahm(Lcom/bytedance/sdk/openadsdk/core/model/sx;I)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 1304
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$7;->kus:Lcom/bytedance/sdk/openadsdk/core/model/sx;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->wy(Lcom/bytedance/sdk/openadsdk/core/model/sx;)Lcom/bytedance/sdk/openadsdk/core/ct/uq;

    move-result-object p1

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$7;->kus:Lcom/bytedance/sdk/openadsdk/core/model/sx;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ct(Lcom/bytedance/sdk/openadsdk/core/model/sx;)Landroid/app/Activity;

    move-result-object v0

    const-string v1, "tt_ad_zoom_down"

    invoke-static {v0, v1}, Lcom/bytedance/sdk/component/utils/ay;->rz(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/core/ct/uq;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1305
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$7;->kus:Lcom/bytedance/sdk/openadsdk/core/model/sx;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->wy(Lcom/bytedance/sdk/openadsdk/core/model/sx;)Lcom/bytedance/sdk/openadsdk/core/ct/uq;

    move-result-object p1

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/core/ct/uq;->setTag(Ljava/lang/Object;)V

    goto :goto_1

    .line 1307
    :cond_4
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$7;->kus:Lcom/bytedance/sdk/openadsdk/core/model/sx;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->wy(Lcom/bytedance/sdk/openadsdk/core/model/sx;)Lcom/bytedance/sdk/openadsdk/core/ct/uq;

    move-result-object p1

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$7;->kus:Lcom/bytedance/sdk/openadsdk/core/model/sx;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ct(Lcom/bytedance/sdk/openadsdk/core/model/sx;)Landroid/app/Activity;

    move-result-object v0

    const-string v1, "tt_ad_zoom_up"

    invoke-static {v0, v1}, Lcom/bytedance/sdk/component/utils/ay;->rz(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/core/ct/uq;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1308
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$7;->kus:Lcom/bytedance/sdk/openadsdk/core/model/sx;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->wy(Lcom/bytedance/sdk/openadsdk/core/model/sx;)Lcom/bytedance/sdk/openadsdk/core/ct/uq;

    move-result-object p1

    const/4 v0, 0x2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/core/ct/uq;->setTag(Ljava/lang/Object;)V

    .line 1311
    :cond_5
    :goto_1
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$7;->kus:Lcom/bytedance/sdk/openadsdk/core/model/sx;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->muf(Lcom/bytedance/sdk/openadsdk/core/model/sx;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object p1

    if-nez p1, :cond_6

    .line 1312
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$7;->kus:Lcom/bytedance/sdk/openadsdk/core/model/sx;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    invoke-static {p1, v0}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/sx;Ljava/util/concurrent/atomic/AtomicBoolean;)Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 1314
    :cond_6
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$7;->kus:Lcom/bytedance/sdk/openadsdk/core/model/sx;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->muf(Lcom/bytedance/sdk/openadsdk/core/model/sx;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object p1

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$7;->kus:Lcom/bytedance/sdk/openadsdk/core/model/sx;

    iget v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$7;->twf:I

    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ahm(Lcom/bytedance/sdk/openadsdk/core/model/sx;I)Z

    move-result v0

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    :cond_7
    return-void
.end method
