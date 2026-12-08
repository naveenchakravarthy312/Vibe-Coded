.class public Lcom/bytedance/adsdk/ahm/yo;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/adsdk/ahm/yo$kgy;,
        Lcom/bytedance/adsdk/ahm/yo$ahm;,
        Lcom/bytedance/adsdk/ahm/yo$rz;
    }
.end annotation


# instance fields
.field private final ahm:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private at:F

.field private ct:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/bytedance/adsdk/ahm/rz/rz;",
            ">;"
        }
    .end annotation
.end field

.field private dg:Lcom/bytedance/adsdk/ahm/yo$rz;

.field private fi:Landroid/util/LongSparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LongSparseArray<",
            "Lcom/bytedance/adsdk/ahm/rz/rz/ct;",
            ">;"
        }
    .end annotation
.end field

.field private fpp:Lcom/bytedance/adsdk/ahm/yo$ahm;

.field private gf:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/bytedance/adsdk/ahm/rz/rz/ct;",
            ">;"
        }
    .end annotation
.end field

.field private final kgy:Lcom/bytedance/adsdk/ahm/um;

.field private kus:Z

.field private noq:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/bytedance/adsdk/ahm/rz/noq;",
            ">;"
        }
    .end annotation
.end field

.field private nu:F

.field private ra:Landroid/graphics/Rect;

.field private rz:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/bytedance/adsdk/ahm/rz/rz/ct;",
            ">;>;"
        }
    .end annotation
.end field

.field private twf:F

.field private um:Lcom/bytedance/adsdk/ahm/yo$kgy;

.field private uq:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/bytedance/adsdk/ahm/ra;",
            ">;"
        }
    .end annotation
.end field

.field private vs:I

.field private xh:Ljava/lang/String;

.field private yo:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/bytedance/adsdk/ahm/rz/uq;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    new-instance v0, Lcom/bytedance/adsdk/ahm/um;

    invoke-direct {v0}, Lcom/bytedance/adsdk/ahm/um;-><init>()V

    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/yo;->kgy:Lcom/bytedance/adsdk/ahm/um;

    .line 49
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/yo;->ahm:Ljava/util/HashSet;

    const/4 v0, 0x0

    .line 74
    iput v0, p0, Lcom/bytedance/adsdk/ahm/yo;->vs:I

    .line 77
    const-string v0, ""

    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/yo;->xh:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public ahm()I
    .locals 1

    .line 134
    iget v0, p0, Lcom/bytedance/adsdk/ahm/yo;->vs:I

    return v0
.end method

.method public ahm(Ljava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/bytedance/adsdk/ahm/rz/rz/ct;",
            ">;"
        }
    .end annotation

    .line 210
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/yo;->rz:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    return-object p1
.end method

.method public ahm(Z)V
    .locals 1

    .line 143
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/yo;->kgy:Lcom/bytedance/adsdk/ahm/um;

    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ahm/um;->kgy(Z)V

    return-void
.end method

.method public at()F
    .locals 1

    .line 200
    iget v0, p0, Lcom/bytedance/adsdk/ahm/yo;->twf:F

    return v0
.end method

.method public ct()F
    .locals 2

    .line 162
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/yo;->xh()F

    move-result v0

    iget v1, p0, Lcom/bytedance/adsdk/ahm/yo;->twf:F

    div-float/2addr v0, v1

    const/high16 v1, 0x447a0000    # 1000.0f

    mul-float/2addr v0, v1

    float-to-long v0, v0

    long-to-float v0, v0

    return v0
.end method

.method public dg()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/bytedance/adsdk/ahm/ra;",
            ">;"
        }
    .end annotation

    .line 247
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/yo;->uq:Ljava/util/Map;

    return-object v0
.end method

.method public fi()Lcom/bytedance/adsdk/ahm/yo$rz;
    .locals 1

    .line 184
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/yo;->dg:Lcom/bytedance/adsdk/ahm/yo$rz;

    return-object v0
.end method

.method public gf()Ljava/lang/String;
    .locals 1

    .line 188
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/yo;->xh:Ljava/lang/String;

    return-object v0
.end method

.method public kgy(F)F
    .locals 2

    .line 174
    iget v0, p0, Lcom/bytedance/adsdk/ahm/yo;->nu:F

    iget v1, p0, Lcom/bytedance/adsdk/ahm/yo;->at:F

    invoke-static {v0, v1, p1}, Lcom/bytedance/adsdk/ahm/noq/ct;->kgy(FFF)F

    move-result p1

    return p1
.end method

.method public kgy(J)Lcom/bytedance/adsdk/ahm/rz/rz/ct;
    .locals 1

    .line 152
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/yo;->fi:Landroid/util/LongSparseArray;

    invoke-virtual {v0, p1, p2}, Landroid/util/LongSparseArray;->get(J)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/bytedance/adsdk/ahm/rz/rz/ct;

    return-object p1
.end method

.method public kgy(I)V
    .locals 1

    .line 118
    iget v0, p0, Lcom/bytedance/adsdk/ahm/yo;->vs:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/bytedance/adsdk/ahm/yo;->vs:I

    return-void
.end method

.method public kgy(Landroid/graphics/Rect;FFFLjava/util/List;Landroid/util/LongSparseArray;Ljava/util/Map;Ljava/util/Map;Landroid/util/SparseArray;Ljava/util/Map;Ljava/util/List;Lcom/bytedance/adsdk/ahm/yo$rz;Ljava/lang/String;Lcom/bytedance/adsdk/ahm/yo$kgy;Lcom/bytedance/adsdk/ahm/yo$ahm;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Rect;",
            "FFF",
            "Ljava/util/List<",
            "Lcom/bytedance/adsdk/ahm/rz/rz/ct;",
            ">;",
            "Landroid/util/LongSparseArray<",
            "Lcom/bytedance/adsdk/ahm/rz/rz/ct;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/bytedance/adsdk/ahm/rz/rz/ct;",
            ">;>;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/bytedance/adsdk/ahm/ra;",
            ">;",
            "Landroid/util/SparseArray<",
            "Lcom/bytedance/adsdk/ahm/rz/uq;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/bytedance/adsdk/ahm/rz/rz;",
            ">;",
            "Ljava/util/List<",
            "Lcom/bytedance/adsdk/ahm/rz/noq;",
            ">;",
            "Lcom/bytedance/adsdk/ahm/yo$rz;",
            "Ljava/lang/String;",
            "Lcom/bytedance/adsdk/ahm/yo$kgy;",
            "Lcom/bytedance/adsdk/ahm/yo$ahm;",
            ")V"
        }
    .end annotation

    .line 88
    iput-object p1, p0, Lcom/bytedance/adsdk/ahm/yo;->ra:Landroid/graphics/Rect;

    .line 89
    iput p2, p0, Lcom/bytedance/adsdk/ahm/yo;->nu:F

    .line 90
    iput p3, p0, Lcom/bytedance/adsdk/ahm/yo;->at:F

    .line 91
    iput p4, p0, Lcom/bytedance/adsdk/ahm/yo;->twf:F

    .line 92
    iput-object p5, p0, Lcom/bytedance/adsdk/ahm/yo;->gf:Ljava/util/List;

    .line 93
    iput-object p6, p0, Lcom/bytedance/adsdk/ahm/yo;->fi:Landroid/util/LongSparseArray;

    .line 94
    iput-object p7, p0, Lcom/bytedance/adsdk/ahm/yo;->rz:Ljava/util/Map;

    .line 95
    iput-object p8, p0, Lcom/bytedance/adsdk/ahm/yo;->uq:Ljava/util/Map;

    .line 96
    iput-object p9, p0, Lcom/bytedance/adsdk/ahm/yo;->yo:Landroid/util/SparseArray;

    .line 97
    iput-object p10, p0, Lcom/bytedance/adsdk/ahm/yo;->ct:Ljava/util/Map;

    .line 98
    iput-object p11, p0, Lcom/bytedance/adsdk/ahm/yo;->noq:Ljava/util/List;

    .line 99
    iput-object p12, p0, Lcom/bytedance/adsdk/ahm/yo;->dg:Lcom/bytedance/adsdk/ahm/yo$rz;

    .line 100
    iput-object p13, p0, Lcom/bytedance/adsdk/ahm/yo;->xh:Ljava/lang/String;

    .line 101
    iput-object p14, p0, Lcom/bytedance/adsdk/ahm/yo;->um:Lcom/bytedance/adsdk/ahm/yo$kgy;

    .line 102
    iput-object p15, p0, Lcom/bytedance/adsdk/ahm/yo;->fpp:Lcom/bytedance/adsdk/ahm/yo$ahm;

    return-void
.end method

.method public kgy(Ljava/lang/String;)V
    .locals 1

    .line 108
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/yo;->ahm:Ljava/util/HashSet;

    invoke-virtual {v0, p1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public kgy(Z)V
    .locals 0

    .line 113
    iput-boolean p1, p0, Lcom/bytedance/adsdk/ahm/yo;->kus:Z

    return-void
.end method

.method public kgy()Z
    .locals 1

    .line 126
    iget-boolean v0, p0, Lcom/bytedance/adsdk/ahm/yo;->kus:Z

    return v0
.end method

.method public kus()Landroid/util/SparseArray;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/SparseArray<",
            "Lcom/bytedance/adsdk/ahm/rz/uq;",
            ">;"
        }
    .end annotation

    .line 214
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/yo;->yo:Landroid/util/SparseArray;

    return-object v0
.end method

.method public noq()F
    .locals 1

    .line 166
    iget v0, p0, Lcom/bytedance/adsdk/ahm/yo;->nu:F

    return v0
.end method

.method public nu()Lcom/bytedance/adsdk/ahm/yo$kgy;
    .locals 1

    .line 196
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/yo;->um:Lcom/bytedance/adsdk/ahm/yo$kgy;

    return-object v0
.end method

.method public ra()Lcom/bytedance/adsdk/ahm/yo$ahm;
    .locals 1

    .line 192
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/yo;->fpp:Lcom/bytedance/adsdk/ahm/yo$ahm;

    return-object v0
.end method

.method public rz(Ljava/lang/String;)Lcom/bytedance/adsdk/ahm/rz/noq;
    .locals 4

    .line 227
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/yo;->noq:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 229
    iget-object v2, p0, Lcom/bytedance/adsdk/ahm/yo;->noq:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bytedance/adsdk/ahm/rz/noq;

    .line 230
    invoke-virtual {v2, p1}, Lcom/bytedance/adsdk/ahm/rz/noq;->kgy(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    return-object v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public rz()Lcom/bytedance/adsdk/ahm/um;
    .locals 1

    .line 147
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/yo;->kgy:Lcom/bytedance/adsdk/ahm/um;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 258
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "LottieComposition:\n"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 259
    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/yo;->gf:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bytedance/adsdk/ahm/rz/rz/ct;

    .line 260
    const-string v3, "\t"

    invoke-virtual {v2, v3}, Lcom/bytedance/adsdk/ahm/rz/rz/ct;->kgy(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 262
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public twf()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/bytedance/adsdk/ahm/rz/rz/ct;",
            ">;"
        }
    .end annotation

    .line 204
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/yo;->gf:Ljava/util/List;

    return-object v0
.end method

.method public uq()Landroid/graphics/Rect;
    .locals 1

    .line 157
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/yo;->ra:Landroid/graphics/Rect;

    return-object v0
.end method

.method public vs()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/bytedance/adsdk/ahm/rz/rz;",
            ">;"
        }
    .end annotation

    .line 218
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/yo;->ct:Ljava/util/Map;

    return-object v0
.end method

.method public xh()F
    .locals 2

    .line 251
    iget v0, p0, Lcom/bytedance/adsdk/ahm/yo;->at:F

    iget v1, p0, Lcom/bytedance/adsdk/ahm/yo;->nu:F

    sub-float/2addr v0, v1

    return v0
.end method

.method public yo()F
    .locals 1

    .line 170
    iget v0, p0, Lcom/bytedance/adsdk/ahm/yo;->at:F

    return v0
.end method
