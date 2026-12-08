.class public Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;
.super Landroid/view/ViewGroup$LayoutParams;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "kgy"
.end annotation


# instance fields
.field ahm:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private at:F

.field private ct:F

.field private dg:F

.field private fi:F

.field private fpp:F

.field private gf:F

.field kgy:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private kus:F

.field private noq:F

.field private nu:F

.field private ra:F

.field private rz:F

.field private twf:F

.field private um:F

.field private uq:F

.field private vs:F

.field private xh:F

.field private yo:F


# direct methods
.method public constructor <init>(II)V
    .locals 4

    .line 1099
    invoke-direct {p0, p1, p2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 1100
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;->kgy:Landroid/util/SparseArray;

    .line 1101
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;->ahm:Landroid/util/SparseArray;

    const/4 v0, -0x1

    const/4 v1, -0x2

    if-eq p1, v1, :cond_0

    if-eq p1, v0, :cond_0

    if-ltz p1, :cond_1

    .line 1104
    :cond_0
    iget-object v2, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;->kgy:Landroid/util/SparseArray;

    int-to-float p1, p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    const/16 v3, 0xf

    invoke-virtual {v2, v3, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :cond_1
    if-eq p2, v1, :cond_3

    if-eq p2, v0, :cond_3

    if-ltz p2, :cond_2

    goto :goto_0

    :cond_2
    return-void

    .line 1108
    :cond_3
    :goto_0
    iget-object p1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;->kgy:Landroid/util/SparseArray;

    int-to-float p2, p2

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    const/16 v0, 0x10

    invoke-virtual {p1, v0, p2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method

.method public constructor <init>(Landroid/view/ViewGroup$LayoutParams;)V
    .locals 3

    .line 1068
    invoke-direct {p0, p1}, Landroid/view/ViewGroup$LayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1069
    instance-of v0, p1, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;

    if-eqz v0, :cond_0

    .line 1070
    check-cast p1, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;

    iget-object v0, p1, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;->kgy:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->clone()Landroid/util/SparseArray;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;->kgy:Landroid/util/SparseArray;

    .line 1071
    iget-object p1, p1, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;->ahm:Landroid/util/SparseArray;

    invoke-virtual {p1}, Landroid/util/SparseArray;->clone()Landroid/util/SparseArray;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;->ahm:Landroid/util/SparseArray;

    return-void

    .line 1073
    :cond_0
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;->kgy:Landroid/util/SparseArray;

    .line 1074
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;->ahm:Landroid/util/SparseArray;

    .line 1077
    iget v0, p1, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-ltz v0, :cond_1

    .line 1078
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;->kgy:Landroid/util/SparseArray;

    iget v1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;->width:I

    int-to-float v1, v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const/16 v2, 0xf

    invoke-virtual {v0, v2, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 1080
    :cond_1
    iget p1, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-ltz p1, :cond_2

    .line 1081
    iget-object p1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;->kgy:Landroid/util/SparseArray;

    iget v0, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;->height:I

    int-to-float v0, v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    const/16 v1, 0x10

    invoke-virtual {p1, v1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :cond_2
    return-void
.end method


# virtual methods
.method public ahm(F)V
    .locals 2

    .line 1222
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;->fi:F

    .line 1223
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;->kgy:Landroid/util/SparseArray;

    const/4 v1, 0x6

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method

.method public at(F)V
    .locals 2

    .line 1312
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;->uq:F

    .line 1313
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;->kgy:Landroid/util/SparseArray;

    const/16 v1, 0x12

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method

.method public ct(F)V
    .locals 2

    .line 1249
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;->nu:F

    .line 1250
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;->kgy:Landroid/util/SparseArray;

    const/16 v1, 0x9

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method

.method public dg(F)V
    .locals 2

    .line 1380
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;->um:F

    .line 1381
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;->kgy:Landroid/util/SparseArray;

    const/16 v1, 0x1b

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method

.method public fi(F)V
    .locals 2

    .line 1276
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;->kus:F

    .line 1277
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;->kgy:Landroid/util/SparseArray;

    const/16 v1, 0xb

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method

.method public gf(F)V
    .locals 2

    .line 1285
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;->vs:F

    .line 1286
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;->kgy:Landroid/util/SparseArray;

    const/16 v1, 0xc

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method

.method public kgy(F)V
    .locals 2

    .line 1213
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;->yo:F

    .line 1214
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;->kgy:Landroid/util/SparseArray;

    const/4 v1, 0x5

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method

.method public kus(F)V
    .locals 2

    .line 1330
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;->noq:F

    .line 1331
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;->kgy:Landroid/util/SparseArray;

    const/16 v1, 0x14

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method

.method public noq(F)V
    .locals 2

    .line 1258
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;->at:F

    .line 1259
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;->kgy:Landroid/util/SparseArray;

    const/16 v1, 0xe

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method

.method public nu(F)V
    .locals 2

    .line 1303
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;->rz:F

    .line 1304
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;->kgy:Landroid/util/SparseArray;

    const/16 v1, 0x11

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method

.method public ra(F)V
    .locals 2

    .line 1294
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;->dg:F

    .line 1295
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;->kgy:Landroid/util/SparseArray;

    const/16 v1, 0xd

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method

.method public rz(F)V
    .locals 2

    .line 1231
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;->gf:F

    .line 1232
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;->kgy:Landroid/util/SparseArray;

    const/4 v1, 0x7

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method

.method public twf(F)V
    .locals 2

    .line 1321
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;->ct:F

    .line 1322
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;->kgy:Landroid/util/SparseArray;

    const/16 v1, 0x13

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method

.method public uq(F)V
    .locals 2

    .line 1240
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;->ra:F

    .line 1241
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;->kgy:Landroid/util/SparseArray;

    const/16 v1, 0x8

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method

.method public vs(F)V
    .locals 2

    .line 1371
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;->xh:F

    .line 1372
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;->kgy:Landroid/util/SparseArray;

    const/16 v1, 0x19

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method

.method public xh(F)V
    .locals 2

    .line 1389
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;->fpp:F

    .line 1390
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;->kgy:Landroid/util/SparseArray;

    const/16 v1, 0x1c

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method

.method public yo(F)V
    .locals 2

    .line 1267
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;->twf:F

    .line 1268
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;->kgy:Landroid/util/SparseArray;

    const/16 v1, 0xa

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method
