.class public Lcom/bytedance/adsdk/ahm/rz/kgy/gf;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/adsdk/ahm/rz/kgy/twf;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/bytedance/adsdk/ahm/rz/kgy/twf<",
        "Landroid/graphics/PointF;",
        "Landroid/graphics/PointF;",
        ">;"
    }
.end annotation


# instance fields
.field private final ahm:Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;

.field private final kgy:Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;


# direct methods
.method public constructor <init>(Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;)V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput-object p1, p0, Lcom/bytedance/adsdk/ahm/rz/kgy/gf;->kgy:Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;

    .line 19
    iput-object p2, p0, Lcom/bytedance/adsdk/ahm/rz/kgy/gf;->ahm:Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;

    return-void
.end method


# virtual methods
.method public ahm()Z
    .locals 1

    .line 29
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/kgy/gf;->kgy:Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;->ahm()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/kgy/gf;->ahm:Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;->ahm()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public kgy()Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy<",
            "Landroid/graphics/PointF;",
            "Landroid/graphics/PointF;",
            ">;"
        }
    .end annotation

    .line 33
    new-instance v0, Lcom/bytedance/adsdk/ahm/kgy/ahm/kus;

    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/rz/kgy/gf;->kgy:Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;

    .line 34
    invoke-virtual {v1}, Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;->kgy()Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;

    move-result-object v1

    iget-object v2, p0, Lcom/bytedance/adsdk/ahm/rz/kgy/gf;->ahm:Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;

    invoke-virtual {v2}, Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;->kgy()Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/bytedance/adsdk/ahm/kgy/ahm/kus;-><init>(Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;)V

    return-object v0
.end method

.method public rz()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/bytedance/adsdk/ahm/yo/kgy<",
            "Landroid/graphics/PointF;",
            ">;>;"
        }
    .end annotation

    .line 24
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Cannot call getKeyframes on AnimatableSplitDimensionPathValue."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
