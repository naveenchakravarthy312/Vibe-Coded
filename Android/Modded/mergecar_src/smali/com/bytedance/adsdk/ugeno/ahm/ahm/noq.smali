.class final Lcom/bytedance/adsdk/ugeno/ahm/ahm/noq;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field ahm:I

.field ct:[F

.field fi:[I

.field gf:[I

.field kgy:I

.field noq:[F

.field rz:[F

.field uq:[F

.field yo:[F


# direct methods
.method constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method kgy(I)V
    .locals 1

    .line 27
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ahm/ahm/noq;->rz:[F

    if-eqz v0, :cond_1

    array-length v0, v0

    if-ge v0, p1, :cond_0

    goto :goto_0

    :cond_0
    return-void

    .line 28
    :cond_1
    :goto_0
    new-array v0, p1, [F

    iput-object v0, p0, Lcom/bytedance/adsdk/ugeno/ahm/ahm/noq;->rz:[F

    .line 29
    new-array v0, p1, [F

    iput-object v0, p0, Lcom/bytedance/adsdk/ugeno/ahm/ahm/noq;->uq:[F

    .line 30
    new-array v0, p1, [F

    iput-object v0, p0, Lcom/bytedance/adsdk/ugeno/ahm/ahm/noq;->ct:[F

    .line 31
    new-array v0, p1, [F

    iput-object v0, p0, Lcom/bytedance/adsdk/ugeno/ahm/ahm/noq;->noq:[F

    .line 32
    new-array v0, p1, [F

    iput-object v0, p0, Lcom/bytedance/adsdk/ugeno/ahm/ahm/noq;->yo:[F

    .line 33
    new-array v0, p1, [I

    iput-object v0, p0, Lcom/bytedance/adsdk/ugeno/ahm/ahm/noq;->fi:[I

    .line 34
    new-array p1, p1, [I

    iput-object p1, p0, Lcom/bytedance/adsdk/ugeno/ahm/ahm/noq;->gf:[I

    return-void
.end method
