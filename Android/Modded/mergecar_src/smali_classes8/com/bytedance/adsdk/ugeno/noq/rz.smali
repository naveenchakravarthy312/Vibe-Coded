.class public Lcom/bytedance/adsdk/ugeno/noq/rz;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field ahm:I

.field at:I

.field ct:I

.field dg:I

.field fi:I

.field gf:I

.field kgy:I

.field kus:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field noq:I

.field nu:F

.field ra:F

.field rz:I

.field twf:I

.field um:Z

.field uq:I

.field vs:I

.field xh:Z

.field yo:I


# direct methods
.method constructor <init>()V
    .locals 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const v0, 0x7fffffff

    .line 35
    iput v0, p0, Lcom/bytedance/adsdk/ugeno/noq/rz;->kgy:I

    .line 37
    iput v0, p0, Lcom/bytedance/adsdk/ugeno/noq/rz;->ahm:I

    const/high16 v0, -0x80000000

    .line 39
    iput v0, p0, Lcom/bytedance/adsdk/ugeno/noq/rz;->rz:I

    .line 41
    iput v0, p0, Lcom/bytedance/adsdk/ugeno/noq/rz;->uq:I

    .line 88
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/adsdk/ugeno/noq/rz;->kus:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public ahm()I
    .locals 2

    .line 134
    iget v0, p0, Lcom/bytedance/adsdk/ugeno/noq/rz;->fi:I

    iget v1, p0, Lcom/bytedance/adsdk/ugeno/noq/rz;->gf:I

    sub-int/2addr v0, v1

    return v0
.end method

.method public kgy()I
    .locals 1

    .line 118
    iget v0, p0, Lcom/bytedance/adsdk/ugeno/noq/rz;->yo:I

    return v0
.end method

.method kgy(Landroid/view/View;IIII)V
    .locals 4

    .line 171
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Lcom/bytedance/adsdk/ugeno/noq/ahm;

    .line 172
    iget v1, p0, Lcom/bytedance/adsdk/ugeno/noq/rz;->kgy:I

    invoke-virtual {p1}, Landroid/view/View;->getLeft()I

    move-result v2

    invoke-interface {v0}, Lcom/bytedance/adsdk/ugeno/noq/ahm;->twf()I

    move-result v3

    sub-int/2addr v2, v3

    sub-int/2addr v2, p2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result p2

    iput p2, p0, Lcom/bytedance/adsdk/ugeno/noq/rz;->kgy:I

    .line 173
    iget p2, p0, Lcom/bytedance/adsdk/ugeno/noq/rz;->ahm:I

    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result v1

    invoke-interface {v0}, Lcom/bytedance/adsdk/ugeno/noq/ahm;->kus()I

    move-result v2

    sub-int/2addr v1, v2

    sub-int/2addr v1, p3

    invoke-static {p2, v1}, Ljava/lang/Math;->min(II)I

    move-result p2

    iput p2, p0, Lcom/bytedance/adsdk/ugeno/noq/rz;->ahm:I

    .line 174
    iget p2, p0, Lcom/bytedance/adsdk/ugeno/noq/rz;->rz:I

    invoke-virtual {p1}, Landroid/view/View;->getRight()I

    move-result p3

    invoke-interface {v0}, Lcom/bytedance/adsdk/ugeno/noq/ahm;->vs()I

    move-result v1

    add-int/2addr p3, v1

    add-int/2addr p3, p4

    invoke-static {p2, p3}, Ljava/lang/Math;->max(II)I

    move-result p2

    iput p2, p0, Lcom/bytedance/adsdk/ugeno/noq/rz;->rz:I

    .line 175
    iget p2, p0, Lcom/bytedance/adsdk/ugeno/noq/rz;->uq:I

    .line 176
    invoke-virtual {p1}, Landroid/view/View;->getBottom()I

    move-result p1

    invoke-interface {v0}, Lcom/bytedance/adsdk/ugeno/noq/ahm;->dg()I

    move-result p3

    add-int/2addr p1, p3

    add-int/2addr p1, p5

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/bytedance/adsdk/ugeno/noq/rz;->uq:I

    return-void
.end method
