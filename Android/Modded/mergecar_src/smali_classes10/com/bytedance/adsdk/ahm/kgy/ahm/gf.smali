.class public Lcom/bytedance/adsdk/ahm/kgy/ahm/gf;
.super Lcom/bytedance/adsdk/ahm/yo/kgy;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/bytedance/adsdk/ahm/yo/kgy<",
        "Landroid/graphics/PointF;",
        ">;"
    }
.end annotation


# instance fields
.field private final nu:Lcom/bytedance/adsdk/ahm/yo/kgy;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/bytedance/adsdk/ahm/yo/kgy<",
            "Landroid/graphics/PointF;",
            ">;"
        }
    .end annotation
.end field

.field private ra:Landroid/graphics/Path;


# direct methods
.method public constructor <init>(Lcom/bytedance/adsdk/ahm/yo;Lcom/bytedance/adsdk/ahm/yo/kgy;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bytedance/adsdk/ahm/yo;",
            "Lcom/bytedance/adsdk/ahm/yo/kgy<",
            "Landroid/graphics/PointF;",
            ">;)V"
        }
    .end annotation

    .line 18
    iget-object v2, p2, Lcom/bytedance/adsdk/ahm/yo/kgy;->kgy:Ljava/lang/Object;

    iget-object v3, p2, Lcom/bytedance/adsdk/ahm/yo/kgy;->ahm:Ljava/lang/Object;

    iget-object v4, p2, Lcom/bytedance/adsdk/ahm/yo/kgy;->rz:Landroid/view/animation/Interpolator;

    iget-object v5, p2, Lcom/bytedance/adsdk/ahm/yo/kgy;->uq:Landroid/view/animation/Interpolator;

    iget-object v6, p2, Lcom/bytedance/adsdk/ahm/yo/kgy;->ct:Landroid/view/animation/Interpolator;

    iget v7, p2, Lcom/bytedance/adsdk/ahm/yo/kgy;->noq:F

    iget-object v8, p2, Lcom/bytedance/adsdk/ahm/yo/kgy;->yo:Ljava/lang/Float;

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v8}, Lcom/bytedance/adsdk/ahm/yo/kgy;-><init>(Lcom/bytedance/adsdk/ahm/yo;Ljava/lang/Object;Ljava/lang/Object;Landroid/view/animation/Interpolator;Landroid/view/animation/Interpolator;Landroid/view/animation/Interpolator;FLjava/lang/Float;)V

    .line 20
    iput-object p2, v0, Lcom/bytedance/adsdk/ahm/kgy/ahm/gf;->nu:Lcom/bytedance/adsdk/ahm/yo/kgy;

    .line 21
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/kgy/ahm/gf;->kgy()V

    return-void
.end method


# virtual methods
.method ahm()Landroid/graphics/Path;
    .locals 1

    .line 38
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/kgy/ahm/gf;->ra:Landroid/graphics/Path;

    return-object v0
.end method

.method public kgy()V
    .locals 4

    .line 27
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/kgy/ahm/gf;->ahm:Ljava/lang/Object;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/kgy/ahm/gf;->kgy:Ljava/lang/Object;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/kgy/ahm/gf;->kgy:Ljava/lang/Object;

    check-cast v0, Landroid/graphics/PointF;

    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/kgy/ahm/gf;->ahm:Ljava/lang/Object;

    check-cast v1, Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->x:F

    iget-object v2, p0, Lcom/bytedance/adsdk/ahm/kgy/ahm/gf;->ahm:Ljava/lang/Object;

    check-cast v2, Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->y:F

    .line 28
    invoke-virtual {v0, v1, v2}, Landroid/graphics/PointF;->equals(FF)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 29
    :goto_0
    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/kgy/ahm/gf;->kgy:Ljava/lang/Object;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/kgy/ahm/gf;->ahm:Ljava/lang/Object;

    if-eqz v1, :cond_1

    if-nez v0, :cond_1

    .line 30
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/kgy/ahm/gf;->kgy:Ljava/lang/Object;

    check-cast v0, Landroid/graphics/PointF;

    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/kgy/ahm/gf;->ahm:Ljava/lang/Object;

    check-cast v1, Landroid/graphics/PointF;

    iget-object v2, p0, Lcom/bytedance/adsdk/ahm/kgy/ahm/gf;->nu:Lcom/bytedance/adsdk/ahm/yo/kgy;

    iget-object v2, v2, Lcom/bytedance/adsdk/ahm/yo/kgy;->fi:Landroid/graphics/PointF;

    iget-object v3, p0, Lcom/bytedance/adsdk/ahm/kgy/ahm/gf;->nu:Lcom/bytedance/adsdk/ahm/yo/kgy;

    iget-object v3, v3, Lcom/bytedance/adsdk/ahm/yo/kgy;->gf:Landroid/graphics/PointF;

    invoke-static {v0, v1, v2, v3}, Lcom/bytedance/adsdk/ahm/noq/noq;->kgy(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;)Landroid/graphics/Path;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/kgy/ahm/gf;->ra:Landroid/graphics/Path;

    :cond_1
    return-void
.end method
